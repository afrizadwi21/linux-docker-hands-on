#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning Module 12 (SRE Forensics, Hardening & Automation)..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR"
mkdir -p "$ANSWERS_DIR" "$LAB_DIR/forensics" "$LAB_DIR/hardening/.git" "$LAB_DIR/hardening/secrets" "$LAB_DIR/scripts"

# Generate deterministic 200-line prod-access.log:
# - 185.220.101.9 : 22x 401/403 (attacker #1)
# - 45.33.32.156  : 18x 401/403 (attacker #2)
# - 10.0.0.50     : 10x 401 (NOT > 15, must NOT appear!)
# - 5xx errors    : 15x 500/503 out of 200 total -> exact 7.50%
# - Top 3 slowest endpoints:
#     /api/reports/export  avg = 850 ms
#     /api/checkout        avg = 420 ms
#     /api/search          avg = 210 ms
#     /api/login           avg = 45 ms
#     /health              avg = 12 ms
LOG="$LAB_DIR/forensics/prod-access.log"
: > "$LOG"
for i in $(seq 1 22); do
  st=$( (( i % 2 == 0 )) && echo 401 || echo 403 )
  echo "2026-12-11T02:01:$(printf '%02d' $((i % 60)))Z 185.220.101.9 POST /api/login $st 45" >> "$LOG"
done
for i in $(seq 1 18); do
  echo "2026-12-11T02:02:$(printf '%02d' $((i % 60)))Z 45.33.32.156 POST /api/login 401 45" >> "$LOG"
done
for i in $(seq 1 10); do
  echo "2026-12-11T02:03:$(printf '%02d' $((i % 60)))Z 10.0.0.50 POST /api/login 401 45" >> "$LOG"
done
for i in $(seq 1 10); do
  echo "2026-12-11T02:04:$(printf '%02d' $((i % 60)))Z 10.0.0.12 GET /api/reports/export 500 850" >> "$LOG"
done
for i in $(seq 1 5); do
  echo "2026-12-11T02:05:$(printf '%02d' $((i % 60)))Z 10.0.0.15 POST /api/checkout 503 420" >> "$LOG"
done
for i in $(seq 1 25); do
  echo "2026-12-11T02:06:$(printf '%02d' $((i % 60)))Z 10.0.0.20 GET /api/checkout 200 420" >> "$LOG"
done
for i in $(seq 1 40); do
  echo "2026-12-11T02:07:$(printf '%02d' $((i % 60)))Z 10.0.0.21 GET /api/search 200 210" >> "$LOG"
done
for i in $(seq 1 70); do
  echo "2026-12-11T02:08:$(printf '%02d' $((i % 60)))Z 10.0.0.22 GET /health 200 12" >> "$LOG"
done

# Hardening challenge files
echo "ref: refs/heads/main" > "$LAB_DIR/hardening/.git/HEAD"
echo "PRIVATE_KEY=SUPER_SECRET" > "$LAB_DIR/hardening/secrets/key.pem"
echo "debug trace" > "$LAB_DIR/hardening/dev.log"

cat <<'EOF' > "$LAB_DIR/hardening/server.py"
from http.server import BaseHTTPRequestHandler, HTTPServer

class H(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.end_headers()
        self.wfile.write(b"HARDENED_OK\n")

    def log_message(self, *args):
        pass

if __name__ == "__main__":
    HTTPServer(("0.0.0.0", 8080), H).serve_forever()
EOF

cat <<'EOF' > "$LAB_DIR/hardening/Dockerfile.bad"
# Deliberately bloated & insecure Dockerfile - DO NOT use as-is!
FROM python:3
WORKDIR /app
COPY . /app
CMD ["python3", "server.py"]
EOF

docker rm -f watchdog-target prod-hardened-test >/dev/null 2>&1 || true
docker rmi -f prod-hardened:1.0 >/dev/null 2>&1 || true
docker volume rm -f vol-sre >/dev/null 2>&1 || true

docker pull alpine:latest >/dev/null
docker pull python:3-alpine >/dev/null

docker volume create vol-sre >/dev/null
docker run --rm -v vol-sre:/data alpine:latest sh -c 'echo "SRE_DATA_OK" > /data/state.txt'
docker run -d --name watchdog-target alpine:latest sleep 3600 >/dev/null

echo "=========================================================="
echo "  Module 12 Setup complete! Read SOAL.md and check with:"
echo "    bash check.sh"
echo "=========================================================="
