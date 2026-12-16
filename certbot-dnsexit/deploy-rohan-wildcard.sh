#!/usr/bin/env bash
set -euo pipefail
SRC="/etc/letsencrypt/live/rohan-wildcard"
DST="/home/ubuntu/Workspace/authelia/nginx/ssl"
install -m 0644 "$SRC/fullchain.pem" "$DST/rohan-wildcard.crt"
install -m 0600 "$SRC/privkey.pem" "$DST/rohan-wildcard.key"
docker exec authelia-nginx nginx -t >/dev/null 2>&1 || true
docker exec authelia-nginx nginx -s reload >/dev/null 2>&1 || true
