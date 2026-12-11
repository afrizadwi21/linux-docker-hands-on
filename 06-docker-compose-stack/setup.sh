#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  echo "[ERROR] Docker atau Docker Compose v2 tidak tersedia."
  exit 1
fi

echo "[INFO] Menyiapkan lab Modul 06..."
if [[ -d "$LAB_DIR/stack" ]]; then
  (cd "$LAB_DIR/stack" && docker compose down -v >/dev/null 2>&1 || true)
fi
if [[ -d "$LAB_DIR/worker-stack" ]]; then
  (cd "$LAB_DIR/worker-stack" && docker compose down -v >/dev/null 2>&1 || true)
fi

rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR" "$LAB_DIR/stack" "$LAB_DIR/worker-stack"

cat <<'EOF' > "$LAB_DIR/worker-stack/compose.yaml"
services:
  worker:
    image: alpine:latest
    command: sleep 3600
EOF

docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null
docker pull redis:alpine >/dev/null

echo "=========================================================="
echo "  Setup Modul 06 selesai! Baca SOAL.md lalu cek dengan:"
echo "    bash check.sh"
echo "=========================================================="
