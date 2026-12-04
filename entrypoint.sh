#!/bin/sh
set -e
if [ -z "$UUID" ]; then
  echo "ERROR: UUID env var is required" >&2
  exit 1
fi
sed -i "s/__UUID__/$UUID/g" /usr/local/xray/config.json
exec /usr/local/xray/xray run -config /usr/local/xray/config.json
