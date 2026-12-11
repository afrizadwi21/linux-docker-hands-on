#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 09 lab..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/configs"

cat <<'EOF' > "$LAB_DIR/configs/v1.conf"
PORT=8080
MODE=staging
TIMEOUT=30
EOF

cat <<'EOF' > "$LAB_DIR/configs/v2.conf"
PORT=8080
MODE=production
TIMEOUT=60
EOF

docker rm -f sysadmin-box net-target >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

docker run -d --name net-target -p 8097:80 nginx:alpine >/dev/null

echo "=========================================================="
echo "  Module 09 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
