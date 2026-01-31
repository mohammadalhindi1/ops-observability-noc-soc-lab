#!/usr/bin/env bash
set -euo pipefail
FILE="${1:-/tmp/bigfile}"
SIZE_MB="${2:-2048}"
echo "[disk] Filling disk: $FILE size=${SIZE_MB}MB"
dd if=/dev/zero of="$FILE" bs=1M count="$SIZE_MB" status=progress
echo "[disk] Done. Remove with: rm -f $FILE"
