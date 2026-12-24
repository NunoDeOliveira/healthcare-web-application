#!/usr/bin/env bash
set -euo pipefail

: "${SUSCRIP:?Missing subscription}"

: "${SQL_SERVER_NAME:?Missing SQL server name}"

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
KEY="$HOME/.ssh/id_ed25519_medicore"

IP=$(az network public-ip show --subscription "$SUSCRIP" \
    -g rg-medicore-app \
    -n pip-medicore-backend-temp \
    --query ipAddress -o tsv)

test -n "$IP"
test -f "$KEY"

HOST="azureuser@$IP"

# Obtain the trusted SSH host key through Azure.
KNOWN_HOSTS=$(mktemp)
trap 'rm -f "$KNOWN_HOSTS"' EXIT

HOST_KEY=$(az vm run-command invoke --subscription "$SUSCRIP" \
    -g rg-medicore-app \
    -n vm-medicore-backend \
    --command-id RunShellScript \
    --scripts 'cat /etc/ssh/ssh_host_ed25519_key.pub' \
    --query 'value[0].message' -o tsv |
    awk '$1 == "ssh-ed25519" {print $1, $2}')

test -n "$HOST_KEY"

printf '%s %s\n' "$IP" "$HOST_KEY" > "$KNOWN_HOSTS"

SSH_OPTS=(
    -i "$KEY"
    -o IdentitiesOnly=yes
    -o BatchMode=yes
    -o ConnectTimeout=10
    -o StrictHostKeyChecking=yes
    -o UserKnownHostsFile="$KNOWN_HOSTS"
    -o GlobalKnownHostsFile=/dev/null
)

echo "Waiting for SSH..."

for attempt in {1..30}; do
    if ssh "${SSH_OPTS[@]}" "$HOST" true; then
        break
    fi
    sleep 10
done

echo "Waiting for Cloud-init..."
ssh "${SSH_OPTS[@]}" "$HOST" \
    'timeout 900 cloud-init status --wait'

echo "Uploading backend..."
ssh "${SSH_OPTS[@]}" "$HOST" \
    'mkdir -p ~/medicore-backend'

cd "$ROOT/web-app/backend"

scp "${SSH_OPTS[@]}" \
    main.py init_db.py sql_bootstrap.py \
    requirements.txt Dockerfile.medicore \
    Dockerfile.medicore.dockerignore \
    compose.medicore.yaml \
    "$HOST:medicore-backend/"


printf 'AZURE_SQL_SERVER=%s.database.windows.net\n' "$SQL_SERVER_NAME" |
    ssh -T "${SSH_OPTS[@]}" "$HOST" \
    'umask 077; cat > ~/medicore-backend/medicore.env'

echo "Building Docker image..."
ssh "${SSH_OPTS[@]}" "$HOST" \
    'cd ~/medicore-backend &&
     sudo docker compose --env-file medicore.env -f compose.medicore.yaml build'

echo "Backend image prepared."

echo "Obtaining Managed Identity..."

PRINCIPAL_ID=$(az vm show --subscription "$SUSCRIP" \
    -g rg-medicore-app \
    -n vm-medicore-backend \
    --query identity.principalId -o tsv)

CLIENT_ID=""

for attempt in {1..30}; do
    if CLIENT_ID=$(az ad sp show --subscription "$SUSCRIP" \
        --id "$PRINCIPAL_ID" \
        --query appId -o tsv 2>/dev/null); then
        if [[ -n "$CLIENT_ID" ]]; then
            break
        fi
    fi

    echo "Waiting for Managed Identity ($attempt/30)..."
    sleep 10
done

test -n "$CLIENT_ID"

: "${MEDICORE_SQL_ADMIN_PASSWORD:?Missing SQL password}"

REMOTE_COMPOSE="cd ~/medicore-backend && sudo docker compose --env-file medicore.env -f compose.medicore.yaml"

revoke_ddl() {
    printf '%s\n' "$MEDICORE_SQL_ADMIN_PASSWORD" |
        ssh -T "${SSH_OPTS[@]}" "$HOST" \
        "$REMOTE_COMPOSE run --rm -T api python sql_bootstrap.py --revoke-ddl"
}

echo "Configuring SQL permissions..."

trap 'revoke_ddl; rm -f "$KNOWN_HOSTS"' EXIT

printf '%s\n' "$MEDICORE_SQL_ADMIN_PASSWORD" |
    ssh -T "${SSH_OPTS[@]}" "$HOST" \
    "$REMOTE_COMPOSE run --rm -T api python sql_bootstrap.py --client-id $CLIENT_ID"

echo "Initializing database..."

ssh "${SSH_OPTS[@]}" "$HOST" \
    "$REMOTE_COMPOSE run --rm -T api python init_db.py"

echo "Removing temporary DDL permissions..."

revoke_ddl
trap 'rm -f "$KNOWN_HOSTS"' EXIT

unset MEDICORE_SQL_ADMIN_PASSWORD

echo "Starting FastAPI..."

ssh "${SSH_OPTS[@]}" "$HOST" \
    "$REMOTE_COMPOSE up -d --wait --wait-timeout 180"

echo "Validating backend and database..."

ssh "${SSH_OPTS[@]}" "$HOST" \
    'curl -fsS http://10.0.1.84/health &&
     curl -fsS http://10.0.1.84/ready'

echo "Backend deployment completed."
