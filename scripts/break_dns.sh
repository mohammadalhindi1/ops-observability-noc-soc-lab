#!/usr/bin/env bash
set -euo pipefail
echo "[dns] Breaking DNS inside nginx container (demo)..."
docker exec -it nginx sh -c "echo 'nameserver 203.0.113.1' > /etc/resolv.conf"
echo "[dns] DNS broken."
