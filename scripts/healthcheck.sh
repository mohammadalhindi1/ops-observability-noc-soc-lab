#!/usr/bin/env bash
set -euo pipefail

URL="${1:-http://localhost:8080}"
echo "[healthcheck] Checking: $URL"
code=$(curl -s -o /dev/null -w "%{http_code}" "$URL" || true)

if [[ "$code" == "200" ]]; then
  echo "[healthcheck] OK (200)"
  exit 0
fi

echo "[healthcheck] FAIL (code=$code)"
exit 1
