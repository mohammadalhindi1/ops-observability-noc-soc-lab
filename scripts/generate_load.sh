#!/usr/bin/env bash
set -euo pipefail
echo "[load] Generating CPU load (may trigger HighCPU)..."
docker run --rm -it alpine sh -c "apk add --no-cache stress-ng >/dev/null && stress-ng --cpu 2 --timeout 120"
