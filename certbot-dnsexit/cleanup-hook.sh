#!/usr/bin/env bash
# Certbot DNS-01 cleanup for rohan.run.place.
set -euo pipefail

CLI="/home/ubuntu/Workspace/utils/DNSExit/cli.py"
DOMAIN="${CERTBOT_DOMAIN#\*.}"
FQDN="_acme-challenge.${DOMAIN}"
NAME="${FQDN%.rohan.run.place}"

python3 "$CLI" delete --record-type TXT --name "$NAME" >/dev/null 2>&1 || true
