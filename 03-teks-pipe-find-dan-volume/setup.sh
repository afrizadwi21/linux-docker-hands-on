#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker tidak tersedia atau daemon tidak berjalan."
  exit 1
fi

echo "[INFO] Menyiapkan lab Modul 03..."
rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR" "$LAB_DIR/data" "$LAB_DIR/sistem/rahasia" "$LAB_DIR/sistem/sub" "$LAB_DIR/web-konten"

printf "/api/login\n/api/users\n/api/login\n/health\n/api/users\n/api/login\n/api/orders\n" > "$LAB_DIR/data/akses.txt"
printf "andi,andi@mail.com,admin\nbudi,budi@mail.com,devops\ncitra,citra@mail.com,viewer\n" > "$LAB_DIR/data/users.csv"
printf "baris1\nbaris2\n" > "$LAB_DIR/data/catatan.txt"

echo "port=8080" > "$LAB_DIR/sistem/rahasia/app.conf"
echo "mode=prod" > "$LAB_DIR/sistem/sub/db.conf"
touch "$LAB_DIR/sistem/sampah1.tmp" "$LAB_DIR/sistem/sub/sampah2.tmp"
dd if=/dev/zero bs=1024 count=15 2>/dev/null | tr '\0' 'X' > "$LAB_DIR/sistem/file-gemuk.dat"
echo "<h1>Halaman Awal</h1>" > "$LAB_DIR/web-konten/index.html"

docker rm -f web-bind config-reader >/dev/null 2>&1 || true
docker volume rm -f vol-data-app vol-log-app >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "=========================================================="
echo "  Setup Modul 03 selesai! Baca SOAL.md lalu cek dengan:"
echo "    bash check.sh"
echo "=========================================================="
