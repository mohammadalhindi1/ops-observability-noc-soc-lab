#!/usr/bin/env bash
set -euo pipefail
echo "[dns] Restoring DNS inside nginx container (demo)..."
docker exec -it nginx sh -c "echo 'nameserver 8.8.8.8' > /etc/resolv.conf"
echo "[dns] DNS restored."
