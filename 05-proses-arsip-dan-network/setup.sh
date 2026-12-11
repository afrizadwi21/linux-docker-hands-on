#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 05 lab..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/project/src" "$LAB_DIR/assets" "$LAB_DIR/extracted-tar" "$LAB_DIR/extracted-zip"

echo "print('hello')" > "$LAB_DIR/project/src/main.py"
dd if=/dev/zero bs=1024 count=32 2>/dev/null | tr '\0' 'B' > "$LAB_DIR/project/data.bin"
echo "icon" > "$LAB_DIR/assets/icon.svg"
echo "font" > "$LAB_DIR/assets/font.woff"

docker rm -f api-server proxy-bridge worker-terbatas >/dev/null 2>&1 || true
docker network rm net-backend net-frontend >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "=========================================================="
echo "  Module 05 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
