#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  echo "[ERROR] Docker or Docker Compose v2 is not available."
  exit 1
fi

echo "[INFO] Provisioning Module 06 lab..."
if [[ -d "$LAB_DIR/stack" ]]; then
  (cd "$LAB_DIR/stack" && docker compose down -v >/dev/null 2>&1 || true)
fi
if [[ -d "$LAB_DIR/worker-stack" ]]; then
  (cd "$LAB_DIR/worker-stack" && docker compose down -v >/dev/null 2>&1 || true)
fi

rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/stack" "$LAB_DIR/worker-stack"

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
echo "  Module 06 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
