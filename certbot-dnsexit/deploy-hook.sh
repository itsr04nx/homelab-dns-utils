#!/usr/bin/env bash
# Publish the renewed share wildcard certificate into the nginx mount and
# reload nginx. Runs after certonly and after every renewal.
set -euo pipefail

SRC="/etc/letsencrypt/live/share-wildcard"
DST="/home/ubuntu/Workspace/authelia/nginx/ssl"

install -m 0644 "$SRC/fullchain.pem" "$DST/share.crt"
install -m 0600 "$SRC/privkey.pem" "$DST/share.key"

docker exec authelia-nginx nginx -t >/dev/null 2>&1 || true
docker exec authelia-nginx nginx -s reload >/dev/null 2>&1 || true
