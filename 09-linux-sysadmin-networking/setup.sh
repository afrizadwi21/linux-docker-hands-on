#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker tidak tersedia atau daemon tidak berjalan."
  exit 1
fi

echo "[INFO] Menyiapkan lab Modul 09..."
rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR" "$LAB_DIR/configs"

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
echo "  Setup Modul 09 selesai! Baca SOAL.md lalu cek dengan:"
echo "    bash check.sh"
echo "=========================================================="
