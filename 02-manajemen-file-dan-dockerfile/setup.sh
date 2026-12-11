#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 02 lab..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR"
mkdir -p "$LAB_DIR/template/aset-bawaan" "$LAB_DIR/inbox" "$LAB_DIR/folder-rusak/sub" "$LAB_DIR/cli-tool"

echo "<h1>SpaceDock Web v1</h1>" > "$LAB_DIR/template/index.html"
echo "logo-placeholder" > "$LAB_DIR/template/aset-bawaan/logo.txt"
echo "style-placeholder" > "$LAB_DIR/template/aset-bawaan/style.css"

echo "This is the SpaceDock project README." > "$LAB_DIR/inbox/draft-readme.txt"
echo "log 1" > "$LAB_DIR/inbox/app.log"
echo "log 2" > "$LAB_DIR/inbox/error.log"
touch "$LAB_DIR/inbox/img_1.png" "$LAB_DIR/inbox/img_2.png" "$LAB_DIR/inbox/img_3.png" "$LAB_DIR/inbox/img_10.png"
touch "$LAB_DIR/inbox/temp_a.tmp" "$LAB_DIR/inbox/temp_b.tmp"
touch "$LAB_DIR/folder-rusak/sub/rusak.dat"

cat <<'EOF' > "$LAB_DIR/cli-tool/info.sh"
#!/bin/sh
echo "CLI_TOOL_READY"
curl --version | head -n 1
EOF

docker rm -f app-v1 >/dev/null 2>&1 || true
docker rmi -f spacedock-app:v1 spacedock-app:latest spacedock-cli:1.0 busybox:latest >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "=========================================================="
echo "  Module 02 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
