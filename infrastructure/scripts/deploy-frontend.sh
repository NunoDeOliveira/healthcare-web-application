#!/usr/bin/env bash
set -euo pipefail

: "${SUSCRIP:?Missing subscription}"
: "${FRONTEND_NAME:?Missing frontend name}"

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
TEMP_DIR=$(mktemp -d)
trap 'rm -rf "$TEMP_DIR"' EXIT

cd "$ROOT/web-app/frontend"

echo "Packaging frontend..."

zip -qr "$TEMP_DIR/frontend.zip" \
    package.json server.js public

echo "Configuring build automation..."

az webapp config appsettings set --subscription "$SUSCRIP" \
    -g rg-medicore-app \
    -n "$FRONTEND_NAME" \
    --settings SCM_DO_BUILD_DURING_DEPLOYMENT=true \
    --output none

echo "Deploying frontend..."

az webapp deploy --subscription "$SUSCRIP" \
    -g rg-medicore-app \
    -n "$FRONTEND_NAME" \
    --src-path "$TEMP_DIR/frontend.zip" \
    --type zip \
    --restart true

echo "Frontend deployment completed."
