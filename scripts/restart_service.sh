#!/usr/bin/env bash
set -euo pipefail

SERVICE="${1:-nginx}"
echo "[restart] Restarting: $SERVICE"
docker restart "$SERVICE"
echo "[restart] Done."
