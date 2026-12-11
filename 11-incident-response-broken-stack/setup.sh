#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"
STACK_DIR="$LAB_DIR/prod-stack"

if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
  echo "[ERROR] Docker or Docker Compose v2 is not available."
  exit 1
fi

echo "[INFO] Provisioning Module 11 (Broken Production Stack)..."
if [[ -d "$STACK_DIR" ]]; then
  (cd "$STACK_DIR" && docker compose down -v >/dev/null 2>&1 || true)
fi
docker rm -f legacy-proxy >/dev/null 2>&1 || true

chmod -R u+w "$LAB_DIR" >/dev/null 2>&1 || true
rm -rf "$LAB_DIR" "$ANSWERS_DIR"
mkdir -p "$ANSWERS_DIR" "$STACK_DIR/nginx" "$STACK_DIR/backend" "$STACK_DIR/static" "$STACK_DIR/uploads"

# Bug 1: Rogue container squatting on port 8080
docker pull nginx:alpine >/dev/null
docker pull redis:alpine >/dev/null
docker pull python:3-alpine >/dev/null
docker run -d --name legacy-proxy -p 8080:80 nginx:alpine >/dev/null

# Static portal (Bug 2: broken file permission 000 -> 403 Forbidden)
echo "<h1>SpaceDock Production Portal</h1>" > "$STACK_DIR/static/index.html"
chmod 000 "$STACK_DIR/static/index.html"

# Uploads dir (Bug 3: read-only directory 555 -> Permission denied)
chmod 555 "$STACK_DIR/uploads"

# Backend app (valid Python server; DO NOT need to edit app.py)
cat <<'EOF' > "$STACK_DIR/backend/app.py"
import os, json
from http.server import BaseHTTPRequestHandler, HTTPServer

EXPECTED_SECRET = "PROD-KEY-2026"

class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path == "/api/health":
            secret = os.environ.get("API_SECRET", "")
            if secret != EXPECTED_SECRET:
                self.send_response(500)
                self.end_headers()
                self.wfile.write(b'{"status":"error","reason":"invalid or missing API_SECRET"}')
                return
            self.send_response(200)
            self.send_header("Content-Type", "application/json")
            self.end_headers()
            self.wfile.write(b'{"status":"ok","auth":"verified"}')
        elif self.path == "/api/write":
            try:
                with open("/app/uploads/proof.txt", "w") as f:
                    f.write("UPLOAD_OK\n")
                self.send_response(200)
                self.end_headers()
                self.wfile.write(b'{"write":"ok"}')
            except Exception as e:
                self.send_response(500)
                self.end_headers()
                self.wfile.write(f'{{"error":"{e}"}}'.encode())
        else:
            self.send_response(404)
            self.end_headers()
            self.wfile.write(b"Not Found")

    def log_message(self, format, *args):
        print(f"[BACKEND] {self.address_string()} - {format % args}", flush=True)

if __name__ == "__main__":
    HTTPServer(("0.0.0.0", 8000), Handler).serve_forever()
EOF

# Bug 4: Typo in .env (API_SECRT instead of API_SECRET)
cat <<'EOF' > "$STACK_DIR/.env"
API_SECRT=PROD-KEY-2026
GATEWAY_PORT=8080
EOF

# Bug 5: Nginx upstream typo (backnd:8001 instead of backend:8000)
cat <<'EOF' > "$STACK_DIR/nginx/default.conf"
server {
    listen 80;
    root /usr/share/nginx/html;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    location /api/ {
        proxy_pass http://backnd:8001;
        proxy_set_header Host $host;
    }
}
EOF

# Bug 6 (network isolation), Bug 7 (broken healthcheck), Bug 8 (no volume on cache)
cat <<'EOF' > "$STACK_DIR/compose.yaml"
services:
  gateway:
    image: nginx:alpine
    ports:
      - "${GATEWAY_PORT}:80"
    volumes:
      - ./nginx/default.conf:/etc/nginx/conf.d/default.conf:ro
      - ./static:/usr/share/nginx/html:ro
    networks:
      - frontend-net

  backend:
    image: python:3-alpine
    user: "1000:1000"
    working_dir: /app
    command: ["python3", "app.py"]
    environment:
      - API_SECRET=${API_SECRET}
    volumes:
      - ./backend:/app:ro
      - ./uploads:/app/uploads
    depends_on:
      cache:
        condition: service_healthy
    networks:
      - backend-net

  cache:
    image: redis:alpine
    healthcheck:
      test: ["CMD", "redis-cli", "pong"]
      interval: 5s
      timeout: 3s
      retries: 3
    networks:
      - backend-net

networks:
  frontend-net:
  backend-net:
EOF

echo "=========================================================="
echo "  Module 11 Setup complete! Production is DOWN."
echo "  Read SOAL.md, investigate lab/prod-stack/, and verify:"
echo "    bash check.sh"
echo "=========================================================="
