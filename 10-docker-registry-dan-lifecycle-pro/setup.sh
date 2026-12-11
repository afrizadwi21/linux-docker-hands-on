#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 10 lab..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/arg-app" "$LAB_DIR/entry-app"

for c in dirty-box local-registry; do
  docker rm -f "$c" >/dev/null 2>&1 || true
done
for img in arg-demo:2.5 greeter:1.0 snapshot-app:v1 imported-fs:v1 localhost:5000/arg-demo:2.5; do
  docker rmi -f "$img" >/dev/null 2>&1 || true
done

docker pull alpine:latest >/dev/null
docker pull registry:2 >/dev/null

docker run -d --name dirty-box alpine:latest sh -c '
  mkdir -p /opt
  echo "PERUBAHAN_DARI_CONTAINER" > /opt/perubahan.txt
  sleep 3600
' >/dev/null

echo "=========================================================="
echo "  Module 10 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
