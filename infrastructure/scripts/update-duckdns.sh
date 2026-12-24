#!/usr/bin/env bash
set -euo pipefail

IP=$(az network public-ip show \
  -g rg-medicore-net \
  -n public-ip-agw \
  --query ipAddress -o tsv)

[[ "$IP" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]] || {
  echo "ERROR: IP pública no disponible"
  exit 1
}

TOKEN=$(<"$HOME/.config/medicore/duckdns-token")

RESULT=$(printf \
  'url = "https://www.duckdns.org/update?domains=medicarecore&token=%s&ip=%s"\n' \
  "$TOKEN" "$IP" | curl -fsS --config -)

[[ "$RESULT" == "OK" ]] || {
  echo "ERROR: DuckDNS rechazó la actualización"
  exit 1
}

echo "DuckDNS actualizado: medicarecore.duckdns.org → $IP"
