#!/usr/bin/env bash
# Certbot DNS-01 authenticator for rohan.run.place via the DNSExit API.
# Adds the _acme-challenge TXT record and waits until all authoritative
# nameservers serve the exact validation value.
set -euo pipefail

CLI="/home/ubuntu/Workspace/utils/DNSExit/cli.py"
DOMAIN="${CERTBOT_DOMAIN#\*.}"
FQDN="_acme-challenge.${DOMAIN}"
NAME="${FQDN%.rohan.run.place}"

python3 "$CLI" add \
  --record-type TXT \
  --name "$NAME" \
  --content "$CERTBOT_VALIDATION" \
  --ttl 1 \
  --overwrite >/dev/null

for _ in $(seq 1 90); do
  all_ok=1
  for ns in ns10.dnsexit.com ns11.dnsexit.com ns12.dnsexit.com ns13.dnsexit.com; do
    if ! dig +short TXT "$FQDN" "@$ns" 2>/dev/null \
        | tr -d '"' | grep -Fxq "$CERTBOT_VALIDATION"; then
      all_ok=0
      break
    fi
  done
  if [ "$all_ok" -eq 1 ]; then
    sleep 10
    exit 0
  fi
  sleep 3
done

echo "TXT record $FQDN did not propagate to all NS in time" >&2
exit 1
