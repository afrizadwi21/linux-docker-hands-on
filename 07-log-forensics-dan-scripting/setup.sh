#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker tidak tersedia atau daemon tidak berjalan."
  exit 1
fi

echo "[INFO] Menyiapkan lab Modul 07..."
rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR" "$LAB_DIR/logs" "$LAB_DIR/configs" "$LAB_DIR/scripts"

cat <<'EOF' > "$LAB_DIR/logs/access.log"
10.0.0.5 GET /index.html 200 1200
10.0.0.8 POST /api/pay 500 350
10.0.0.5 GET /about.html 200 800
10.0.0.9 GET /api/crash 500 450
10.0.0.5 GET /style.css 200 600
10.0.0.8 GET /dashboard 200 2100
EOF

cat <<'EOF' > "$LAB_DIR/configs/app.conf"
# Konfigurasi Aplikasi SpaceDock
APP_ENV=staging
API_URL=https://staging.spacedock.local
# Batas koneksi
MAX_CONN=100
EOF

docker rm -f sim-proxy sim-worker sim-dead-1 sim-dead-2 >/dev/null 2>&1 || true
docker volume rm -f vol-penting >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null

docker volume create vol-penting >/dev/null
docker run --rm -v vol-penting:/data alpine:latest sh -c 'echo "DB_RAHASIA_OK" > /data/rahasia.db'

docker run -d --name sim-proxy alpine:latest sh -c '
  echo "[ACCESS] 192.168.1.10 200 /home"
  echo "[ACCESS] 192.168.1.11 404 /hilang"
  echo "[ACCESS] 192.168.1.12 404 /rahasia"
  echo "[ACCESS] 192.168.1.10 200 /login"
  sleep 3600
' >/dev/null
docker run -d --name sim-worker alpine:latest sleep 3600 >/dev/null
docker run --name sim-dead-1 alpine:latest echo "dead1" >/dev/null
docker run --name sim-dead-2 alpine:latest echo "dead2" >/dev/null

echo "=========================================================="
echo "  Setup Modul 07 selesai! Baca SOAL.md lalu cek dengan:"
echo "    bash check.sh"
echo "=========================================================="
