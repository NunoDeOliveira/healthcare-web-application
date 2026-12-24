#!/usr/bin/env bash
set -euo pipefail

: "${SUSCRIP:?Missing subscription}"
: "${KV_NAME:?Missing Key Vault name}"

ACTIVE=$(az account show --query id -o tsv)
[[ "$ACTIVE" == "$SUSCRIP" ]] || exit 1

CERT_DIR="/etc/letsencrypt/live/medicorecare.duckdns.org"
CERT_NAME="cert-medicorecare"
RG="rg-medicore-sec"

read -rp "Type IMPORT CERTIFICATE to continue: " CONFIRM
[[ "$CONFIRM" == "IMPORT CERTIFICATE" ]] || exit 1

VAULT_ID=$(az keyvault show \
    -g "$RG" -n "$KV_NAME" \
    --subscription "$SUSCRIP" \
    --query id -o tsv)

USER_ID=$(az ad signed-in-user show --query id -o tsv)

umask 077
PFX=$(mktemp --suffix=.pfx)
ROLE_ID=""
RULE_ADDED=false

cleanup() {
    rm -f "$PFX"

    if [[ "$RULE_ADDED" == true ]]; then
        az keyvault network-rule remove \
            -g "$RG" -n "$KV_NAME" \
            --subscription "$SUSCRIP" \
            --ip-address "$IP" -o none ||
            echo "WARNING: Firewall cleanup failed." >&2
    fi

    if [[ -n "$ROLE_ID" ]]; then
        az role assignment delete \
            --ids "$ROLE_ID" \
            --subscription "$SUSCRIP" ||
            echo "WARNING: RBAC cleanup failed." >&2
    fi
}

trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# Generate temporary PFX
sudo openssl pkcs12 -export \
    -in "$CERT_DIR/fullchain.pem" \
    -inkey "$CERT_DIR/privkey.pem" \
    -passout pass: > "$PFX"

# Check existing permissions
ROLE_COUNT=$(az role assignment list \
    --assignee-object-id "$USER_ID" \
    --scope "$VAULT_ID" \
    --subscription "$SUSCRIP" \
    --include-inherited \
    --query "length([?roleDefinitionName=='Key Vault Certificates Officer' || roleDefinitionName=='Key Vault Administrator'])" \
    -o tsv)

if [[ "$ROLE_COUNT" == 0 ]]; then
    ROLE_ID=$(az role assignment create \
        --assignee-object-id "$USER_ID" \
        --assignee-principal-type User \
        --role "Key Vault Certificates Officer" \
        --scope "$VAULT_ID" \
        --subscription "$SUSCRIP" \
        --query id -o tsv)
fi

# Authorize current public IP
IP=$(curl -4fsS --max-time 15 https://api.ipify.org)

RULE_COUNT=$(az keyvault show \
    -g "$RG" -n "$KV_NAME" \
    --subscription "$SUSCRIP" \
    --query "length(properties.networkAcls.ipRules[?value=='$IP' || value=='$IP/32'])" \
    -o tsv)

if [[ "$RULE_COUNT" == 0 ]]; then
    az keyvault network-rule add \
        -g "$RG" -n "$KV_NAME" \
        --subscription "$SUSCRIP" \
        --ip-address "$IP" -o none

    RULE_ADDED=true
fi

# Retry while RBAC and firewall changes propagate
for attempt in {1..20}; do
    if az keyvault certificate import \
        --subscription "$SUSCRIP" \
        --vault-name "$KV_NAME" \
        --name "$CERT_NAME" \
        --file "$PFX" -o none; then

        echo "Certificate imported successfully."
        exit 0
    fi

    echo "Import attempt $attempt/20 failed."
    sleep 30
done

exit 1
