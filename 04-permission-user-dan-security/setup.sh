#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 04 lab..."
chmod -R u+w "$LAB_DIR" >/dev/null 2>&1 || true
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/scripts" "$LAB_DIR/secrets" "$LAB_DIR/configs" "$LAB_DIR/links" "$LAB_DIR/secure-app" "$LAB_DIR/shared-out"

echo '#!/bin/sh\necho "Deploying..."' > "$LAB_DIR/scripts/deploy.sh"
echo '#!/bin/sh\necho "Backing up..."' > "$LAB_DIR/scripts/backup.sh"
chmod 644 "$LAB_DIR/scripts/deploy.sh" "$LAB_DIR/scripts/backup.sh"

echo "SECRET_API_KEY=12345" > "$LAB_DIR/secrets/api.key"
echo "DB_PASS=secret" > "$LAB_DIR/secrets/db.pass"
chmod 644 "$LAB_DIR/secrets/api.key" "$LAB_DIR/secrets/db.pass"

echo "ENV=PRODUCTION" > "$LAB_DIR/configs/prod.conf"
chmod 555 "$LAB_DIR/shared-out"

cat <<'EOF' > "$LAB_DIR/secure-app/app.sh"
#!/bin/sh
whoami
EOF

docker rm -f ro-box >/dev/null 2>&1 || true
docker rmi -f spacedock-secure:1.0 >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "=========================================================="
echo "  Module 04 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
