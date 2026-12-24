"""Preview and deploy the MediCore Azure workload."""

import argparse
import json
import os
import shlex
import shutil
import socket
import ssl
import urllib.parse
import urllib.request
import subprocess
import sys
import time
import ipaddress
from getpass import getpass
from pathlib import Path


#####################################################################
# Configuration
#####################################################################

PARAMETERS = Path(__file__).resolve().parents[1] / 'parameters/workload.bicepparam'
PARENT = 'medicore-workload'
CHILD = 'deploy-app-service-plan-f1'
GROUP = 'rg-medicore-app'
ACTIVE = ('Running', 'Accepted')
FINISHED = ('Succeeded', 'Failed', 'Canceled')
POLL_SECONDS = 30
MAX_FAILURES = 3

# Permanent Foundation resources and public DNS configuration.
FOUNDATION_IDENTITY_RG = 'rg-medicore-sec'
FOUNDATION_IDENTITY_NAME = 'id-app-gw-kv'
KV_NAME = os.environ.get("KV_NAME")
CERT_SECRET_ID = f"https://{KV_NAME}.vault.azure.net/secrets/cert-medicorecare"
DOMAIN = 'medicorecare.duckdns.org'
PUBLIC_IP_RG = 'rg-medicore-net'
PUBLIC_IP_NAME = 'public-ip-agw'
TOKEN_FILE = Path.home() / '.config/medicore/duckdns-token'


#####################################################################
# Run Azure CLI commands written like terminal commands
#####################################################################

def az(command, missing_ok=False):
    args = shlex.split(command)

    if args[1] != "account" and "--subscription" not in args:
        args.extend(["--subscription", os.environ["SUSCRIP"]])

    result = subprocess.run(
        args,
        capture_output=True,
        text=True
    )

    if result.returncode != 0:
        if missing_ok and any(
            code in result.stderr
            for code in ('DeploymentNotFound', 'ResourceNotFound', 'ResourceGroupNotFound')
        ):
            return None

        raise RuntimeError(result.stderr.strip() or 'Azure CLI command failed.')

    return json.loads(result.stdout) if result.stdout.strip() else {}


############################################################
# Foundation references and DNS/TLS post-deployment checks
############################################################

def foundation_parameters(environment):
    # The user-assigned managed identity is retained in Foundation.
    identity = az(
        f'az identity show -g {FOUNDATION_IDENTITY_RG} -n {FOUNDATION_IDENTITY_NAME} '
        '--query id --output json'
    )
    if not identity:
        raise RuntimeError('Foundation managed identity not found.')
    environment['MEDICORE_MANAGED_IDENTITY_ID'] = identity
    environment['MEDICORE_CERTIFICATE_SECRET_ID'] = CERT_SECRET_ID
    print(f'Foundation identity: {FOUNDATION_IDENTITY_NAME}', flush=True)
    print(f'Certificate secret: {CERT_SECRET_ID}', flush=True)


def require_duckdns_token():
    if not TOKEN_FILE.is_file():
        raise RuntimeError(f'Missing DuckDNS token file: {TOKEN_FILE}')
    token = TOKEN_FILE.read_text().strip()
    if not token:
        raise RuntimeError(f'Empty DuckDNS token file: {TOKEN_FILE}')
    return token


def update_duckdns(ip, token):
    query = urllib.parse.urlencode({
        'domains': 'medicorecare', 'token': token, 'ip': ip,
    })
    url = 'https://www.duckdns.org/update?' + query
    try:
        with urllib.request.urlopen(url, timeout=20) as response:
            reply = response.read().decode('ascii', errors='replace').strip()
    except OSError as error:
        raise RuntimeError(f'DuckDNS request failed: {error}') from error
    if reply != 'OK':
        raise RuntimeError(f'DuckDNS returned {reply!r}; check account, domain and token.')
    print(f'DuckDNS: {DOMAIN} -> {ip} (OK)', flush=True)


def validate_dns(ip):
    # Public resolvers can lag briefly after DuckDNS returns OK.
    for attempt in range(12):
        if shutil.which('dig'):
            resolved = []
            for nameserver in ('1.1.1.1', '8.8.8.8'):
                check = subprocess.run(
                    ['dig', '+short', 'A', DOMAIN, '@' + nameserver],
                    capture_output=True, text=True, timeout=10,
                )
                resolved.append(set(check.stdout.split()) if check.returncode == 0 else set())
            match = all(ip in records for records in resolved)
        else:
            try:
                match = ip in socket.gethostbyname_ex(DOMAIN)[2]
            except OSError:
                match = False
        if match:
            print(f'DNS: {DOMAIN} resolves to {ip}', flush=True)
            return
        print(f'DNS propagation not finished ({attempt + 1}/12)', flush=True)
        time.sleep(10)
    raise RuntimeError('DNS still does not resolve to the new gateway IP.')


def validate_tls(ip):
    # Connect to the new gateway IP with SNI and full CA/hostname validation.
    context = ssl.create_default_context()
    for attempt in range(12):
        try:
            with socket.create_connection((ip, 443), timeout=12) as connection:
                with context.wrap_socket(connection, server_hostname=DOMAIN) as tls:
                    print(f'TLS: certificate valid for {DOMAIN}; {tls.version()}', flush=True)
                    return
        except (OSError, ssl.SSLError) as error:
            print(f'TLS not ready ({attempt + 1}/12): {error}', flush=True)
            time.sleep(10)
    raise RuntimeError('HTTPS listener did not present a valid certificate for the domain.')


def post_deploy():
    token = require_duckdns_token()
    ip = az(
        f'az network public-ip show -g {PUBLIC_IP_RG} -n {PUBLIC_IP_NAME} '
        '--query ipAddress --output json'
    )
    if not isinstance(ip, str) or not ip.strip():
        raise RuntimeError('Application Gateway public IP is not available.')
    print(f'Application Gateway public IP: {ip}', flush=True)
    update_duckdns(ip, token)
    validate_dns(ip)
    validate_tls(ip)
    print('DNS + TLS validation passed.', flush=True)
    print('Backend health and /api/centers require the VM and FastAPI running.', flush=True)


############################################################
# Read the current deployment status
##############################################################

def deployment(subscription, kind):
    if kind == 'sub':
        command = f"""
        az deployment sub show
          --name {PARENT}
          --subscription {subscription}
          --output json
        """
    else:
        command = f"""
        az deployment group show
          --resource-group {GROUP}
          --name {CHILD}
          --subscription {subscription}
          --output json
        """

    return az(command, missing_ok=True)


def state(item):
    if item is None:
        return None
    return item['properties']['provisioningState']


################################################################################
# Read Failed events for one deployment correlation ID
###############################################################################

def failures(subscription, correlation_id, kind):
    command = f"""
    az monitor activity-log list
      --correlation-id {correlation_id}
      --offset 7d
      --max-events 1000
      --subscription {subscription}
      --output json
    """

    if kind == 'group':
        command += f' --resource-group {GROUP}'

    events = az(command)
    result = {}

    for event in events:
        if event.get('status', {}).get('value') != 'Failed':
            continue

        event_id = event.get('eventDataId') or event.get('id')
        if not event_id:
            raise RuntimeError('A Failed activity-log event has no event ID.')

        result[event_id] = event

    return result


def error_details(event):
    http_code = event.get('subStatus', {}).get('value', 'Unknown')
    raw_message = event.get('properties', {}).get('statusMessage', '')

    if isinstance(raw_message, str):
        try:
            raw_message = json.loads(raw_message)
        except (ValueError, TypeError):
            return http_code, raw_message or 'No error message available.'

    if isinstance(raw_message, dict):
        error = raw_message.get('error', raw_message)
        if isinstance(error, dict):
            code = error.get('code') or http_code
            message = error.get('message') or str(raw_message)
            return code, message

    return http_code, str(raw_message)


###############################################################################
# Cancel active deployments and verify the cancellation
################################################################################

def cancel(subscription):
    child = deployment(subscription, 'group')
    if state(child) in ACTIVE:
        print('Requesting App Service Plan cancellation...', flush=True)
        az(f"""
        az deployment group cancel
          --resource-group {GROUP}
          --name {CHILD}
          --subscription {subscription}
        """)

    parent = deployment(subscription, 'sub')
    if state(parent) in ACTIVE:
        print('Requesting workload cancellation...', flush=True)
        az(f"""
        az deployment sub cancel
          --name {PARENT}
          --subscription {subscription}
        """)

    for attempt in range(12):
        parent_state = state(deployment(subscription, 'sub'))
        child_state = state(deployment(subscription, 'group'))

        if parent_state not in ACTIVE and child_state not in ACTIVE:
            print(f'Final states: workload={parent_state}, plan={child_state}', flush=True)
            return

        time.sleep(10)

    print('WARNING: cancellation requested but not yet confirmed.', flush=True)


#############################################################################################
# Monitor current deployments until Azure reports a final status
#############################################################################################

def monitor(subscription, started_new=False):
    printed = set()
    known_failures = {}
    tracked_ids = {}
    child_was_active = False
    deployment_seen = False
    parent_was_active = started_new
    missing_checks = 0

    while True:
        parent = deployment(subscription, 'sub')
        child = deployment(subscription, 'group')
        parent_state = state(parent)
        child_state = state(child)

        if parent is not None and (started_new or parent_state in ACTIVE):
            parent_was_active = True

        if (parent_was_active and parent is not None) or child_state in ACTIVE:
            deployment_seen = True

        if child_state in ACTIVE:
            child_was_active = True

        if parent_was_active and parent is not None:
            correlation = parent['properties'].get('correlationId')
            if not correlation:
                raise RuntimeError('Workload deployment has no correlationId.')
            tracked_ids['sub'] = correlation

        if child_was_active and child is not None:
            correlation = child['properties'].get('correlationId')
            if not correlation:
                raise RuntimeError('App Service Plan deployment has no correlationId.')
            tracked_ids['group'] = correlation

        for kind, correlation_id in tracked_ids.items():
            events = failures(subscription, correlation_id, kind)
            known_failures.update(events)

        for event_id, event in known_failures.items():
            if event_id not in printed:
                code, message = error_details(event)
                operation = event.get('operationName', {}).get('value', 'Unknown')
                print(f'FAILED [{code}] {operation}: {message[:500]}', flush=True)
                printed.add(event_id)

        print(
            f'Workload: {parent_state} | App Service Plan: {child_state} '
            f'| Failed events: {len(known_failures)}/{MAX_FAILURES}',
            flush=True
        )

        if len(known_failures) >= MAX_FAILURES:
            print('Failure limit reached. Requesting cancellation...', flush=True)
            cancel(subscription)
            return 1

        if not deployment_seen:
            missing_checks += 1
            if missing_checks >= 10:
                raise RuntimeError('Deployment not found after starting it.')
        else:
            parent_finished = not parent_was_active or parent_state in FINISHED
            child_finished = not child_was_active or child_state in FINISHED

            if parent_finished and child_finished:
                if (parent_was_active and parent_state == 'Failed') or (child_was_active and child_state == 'Failed'):
                    print('Final result: Failed.', flush=True)
                    return 1
                if (parent_was_active and parent_state == 'Canceled') or (child_was_active and child_state == 'Canceled'):
                    print('Final result: Canceled.', flush=True)
                    return 1
                if ((parent_was_active and parent_state == 'Succeeded')
                        or (child_was_active and child_state == 'Succeeded')):
                    print('Final result: Succeeded.', flush=True)
                    return 0

        time.sleep(POLL_SECONDS)


##########################################################################################################
# Validate subscription and preview the deployment
##########################################################################################################

def prepare_foundation(subscription, execute):
    exists = az(
        f"az group exists --name {FOUNDATION_IDENTITY_RG} "
        f"--subscription {subscription} --output json"
    )

    if exists:
        print("Foundation group already exists. Verify existing resources.")
        return 0

    template = PARAMETERS.parents[1] / "foundation/security-main.bicep"

    command = [
        "az", "deployment", "sub",
        "create" if execute else "what-if",
        "--subscription", subscription,
        "--location", "spaincentral",
        "--template-file", str(template),
        "--parameters", f"keyVaultName={KV_NAME}"
    ]

    if execute:
        if input("Type DEPLOY FOUNDATION: ") != "DEPLOY FOUNDATION":
            return 1

    subprocess.run(command, check=True)
    return 0


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--execute', action='store_true')
    parser.add_argument('--prepare-foundation', action='store_true')
    args = parser.parse_args()

    if not PARAMETERS.is_file():
        raise RuntimeError(f'Missing parameter file: {PARAMETERS}')

    subscription = os.environ.get("SUSCRIP")
    sku = os.environ.get("APP_SERV")

    if not subscription:
        raise RuntimeError("Missing SUSCRIP variable.")

    if sku not in ("F1", "B1"):
        raise RuntimeError("APP_SERV must be F1 or B1.")

    account = az('az account show --output json')

    if account["id"] != subscription or account["state"] != "Enabled":
        raise RuntimeError("Active subscription mismatch or disabled.")

    print(f'Subscription: {account["name"]}', flush=True)
    print(f'App Service SKU: {sku}', flush=True)

    environment = os.environ.copy()
    if not KV_NAME:
        raise RuntimeError("Missing KV_NAME variable.")

    if args.prepare_foundation:
        return prepare_foundation(subscription, args.execute)

    foundation_parameters(environment)
    admin = az(
        "az ad signed-in-user show "
        "--query '{login:userPrincipalName,sid:id}' --output json"
    )

    admin["tenantId"] = account["tenantId"]

    if not all(admin.get(k) for k in ("login", "sid", "tenantId")):
        raise RuntimeError("Invalid Entra administrator configuration.")

    environment["MEDICORE_SQL_ENTRA_ADMIN"] = json.dumps(admin)
    print(f'SQL Entra administrator: {admin["login"]}', flush=True)

    ssh_key = Path.home() / ".ssh/id_ed25519_medicore.pub"
    if not ssh_key.is_file():
        raise RuntimeError(f"Missing SSH public key: {ssh_key}")
    environment["MEDICORE_SSH_PUBLIC_KEY"] = ssh_key.read_text().strip()

    public_ip = urllib.request.urlopen(
        'https://api.ipify.org',
        timeout=10
    ).read().decode().strip()

    environment['MEDICORE_SSH_CIDR'] = (
        f'{ipaddress.IPv4Address(public_ip)}/32'
    )
    print('SSH source:', environment['MEDICORE_SSH_CIDR'])

    if args.execute:
        require_duckdns_token()

    password = getpass('Azure SQL administrator password: ')
    if not password:
        raise RuntimeError('SQL administrator password cannot be empty.')

    environment['MEDICORE_SQL_ADMIN_PASSWORD'] = password
    del password

    command = f"""
    az deployment sub what-if
      --subscription {subscription}
      --location spaincentral
      --parameters {shlex.quote(str(PARAMETERS))}
    """

    print('\nWHAT-IF:', flush=True)
    subprocess.run(shlex.split(command), check=True, env=environment)

    if not args.execute:
        print('Preview only. No deployment started.', flush=True)
        return 0

    if input('Type DEPLOY WORKLOAD to continue: ').strip() != 'DEPLOY WORKLOAD':
        print('Deployment cancelled by user.', flush=True)
        return 0

    ###################################################################################
    # Resume an active deployment or start a new one
    ####################################################################################

    parent = deployment(subscription, 'sub')
    child = deployment(subscription, 'group')

    started_new = False
    if state(parent) in ACTIVE or state(child) in ACTIVE:
        print('Active deployment found. Monitoring without restarting.', flush=True)
    else:
        command = f"""
        az deployment sub create
          --name {PARENT}
          --subscription {subscription}
          --location spaincentral
          --parameters {shlex.quote(str(PARAMETERS))}
          --no-wait
        """

        print('\nSTART DEPLOYMENT:', flush=True)
        subprocess.run(shlex.split(command), check=True, env=environment)
        started_new = True

    result = monitor(subscription, started_new)
    if result == 0:
        subprocess.run(["bash", str(Path(__file__).with_name("deploy-backend.sh"))], check=True, env=environment)
        subprocess.run(["bash", str(Path(__file__).with_name("deploy-frontend.sh"))], check=True)
        print('\nPOST-DEPLOY: DuckDNS and TLS', flush=True)
        post_deploy()
        subprocess.run([sys.executable, str(Path(__file__).with_name("test-deployment.py"))], check=True)
    return result


#################################################################################################
# Error handling
#################################################################################################

if __name__ == '__main__':
    try:
        sys.exit(run())
    except (RuntimeError, subprocess.CalledProcessError, FileNotFoundError) as error:
        print(f'ERROR: {error}', file=sys.stderr)
        sys.exit(1)
    except KeyboardInterrupt:
        print('Monitoring stopped. Azure deployment may still be active.', file=sys.stderr)
        sys.exit(130)
