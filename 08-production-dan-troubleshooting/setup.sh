#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 08 lab..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/app-besar/node_modules/pkg" "$LAB_DIR/app-besar/.git" "$LAB_DIR/app-besar/secrets" \
         "$LAB_DIR/multi-stage" "$LAB_DIR/health-app" "$LAB_DIR/broken-perm"

echo "console.log('app');" > "$LAB_DIR/app-besar/app.js"
echo "heavy" > "$LAB_DIR/app-besar/node_modules/pkg/big.js"
echo "gitdata" > "$LAB_DIR/app-besar/.git/HEAD"
echo "key" > "$LAB_DIR/app-besar/secrets/prod.key"
echo "debug" > "$LAB_DIR/app-besar/debug.log"
cat <<'EOF' > "$LAB_DIR/app-besar/Dockerfile"
FROM alpine:latest
WORKDIR /app
COPY . /app
CMD ["ls", "-la", "/app"]
EOF

cat <<'EOF' > "$LAB_DIR/multi-stage/README.txt"
In the builder stage (alpine:latest), create /build and write /build/app.bin:
  printf '#!/bin/sh\necho "MULTI_STAGE_OK"\n' > /build/app.bin && chmod +x /build/app.bin
In the final stage (alpine:latest), copy only /build/app.bin from builder to /usr/local/bin/app.bin.
EOF

cat <<'EOF' > "$LAB_DIR/broken-perm/start.sh"
#!/bin/sh
echo "PERM_FIXED_OK"
EOF
chmod 644 "$LAB_DIR/broken-perm/start.sh"
cat <<'EOF' > "$LAB_DIR/broken-perm/Dockerfile"
FROM alpine:latest
WORKDIR /app
COPY start.sh /app/start.sh
CMD ["/app/start.sh"]
EOF

for c in web-sehat broken-exit broken-cmd fixed-cmd broken-env fixed-env port-blocker port-winner web-resilient; do
  docker rm -f "$c" >/dev/null 2>&1 || true
done
docker rmi -f app-bersih:1.0 app-multi:1.0 health-web:1.0 fixed-perm:1.0 >/dev/null 2>&1 || true
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

docker run --name broken-exit alpine:latest sh -c "exit 42" >/dev/null 2>&1 || true
docker run --name broken-cmd alpine:latest sh -c "echo 'ERROR: command salah_perintah not found'; exit 127" >/dev/null 2>&1 || true
docker run --name broken-env alpine:latest sh -c 'if [ -z "${DB_HOST:-}" ]; then echo "FATAL: env DB_HOST is required!"; exit 1; fi' >/dev/null 2>&1 || true
docker run -d --name port-blocker -p 8099:80 nginx:alpine >/dev/null

echo "=========================================================="
echo "  Module 08 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
