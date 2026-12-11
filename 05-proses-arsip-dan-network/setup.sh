#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker tidak tersedia atau daemon tidak berjalan."
  exit 1
fi

echo "[INFO] Menyiapkan lab Modul 05..."
rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR" "$LAB_DIR/project/src" "$LAB_DIR/assets" "$LAB_DIR/extracted-tar" "$LAB_DIR/extracted-zip"

echo "print('hello')" > "$LAB_DIR/project/src/main.py"
dd if=/dev/zero bs=1024 count=32 2>/dev/null | tr '\0' 'B' > "$LAB_DIR/project/data.bin"
echo "icon" > "$LAB_DIR/assets/icon.svg"
echo "font" > "$LAB_DIR/assets/font.woff"

docker rm -f api-server proxy-bridge worker-terbatas >/dev/null 2>&1 || true
docker network rm net-backend net-frontend >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "=========================================================="
echo "  Setup Modul 05 selesai! Baca SOAL.md lalu cek dengan:"
echo "    bash check.sh"
echo "=========================================================="
