#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Mission $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Mission $1 - $2"; }

echo "=========================================================="
echo "  Module 06 Verification: Docker Compose Stack"
echo "=========================================================="

# Mission 1
if [[ -f "$LAB_DIR/stack/.env" && -f "$ANSWERS_DIR/01-config.txt" ]] && grep -q "WEB_PORT=8095" "$LAB_DIR/stack/.env" && grep -q "8095" "$ANSWERS_DIR/01-config.txt"; then
  report_pass 1 ".env file and Compose config validation succeeded!"
else
  report_fail 1 "Ensure lab/stack/.env (WEB_PORT=8095) and answers/01-config.txt are valid."
fi

# Mission 2
CY="$LAB_DIR/stack/compose.yaml"
if [[ -f "$CY" ]] && grep -q "nginx:alpine" "$CY" && grep -q "redis:alpine" "$CY" && grep -q "stack-net" "$CY"; then
  report_pass 2 "web, cache, and stack-net defined in compose.yaml!"
else
  report_fail 2 "Check compose.yaml for nginx:alpine, redis:alpine, and stack-net."
fi

# Mission 3
if [[ -f "$CY" ]] && grep -q "cache-data" "$CY" && grep -q "healthcheck" "$CY" && grep -q "service_healthy" "$CY"; then
  report_pass 3 "Named volume cache-data, healthcheck, and depends_on configured!"
else
  report_fail 3 "Ensure compose.yaml includes cache-data, healthcheck, and depends_on condition: service_healthy."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-compose-ps.txt" ]] && grep -q "web" "$ANSWERS_DIR/04-compose-ps.txt" && grep -q "cache" "$ANSWERS_DIR/04-compose-ps.txt"; then
  report_pass 4 "Stack is up and status recorded in 04-compose-ps.txt!"
else
  report_fail 4 "answers/04-compose-ps.txt missing Compose service status."
fi

# Mission 5
if [[ -f "$ANSWERS_DIR/05-redis.txt" && -f "$ANSWERS_DIR/05-web.txt" ]] && grep -q "PONG" "$ANSWERS_DIR/05-redis.txt" && grep -qi "Welcome to nginx" "$ANSWERS_DIR/05-web.txt"; then
  report_pass 5 "Redis (PONG) and Nginx (8095) verified!"
else
  report_fail 5 "Check answers/05-redis.txt (PONG) and answers/05-web.txt (Welcome to nginx)."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-logs.txt" ]] && grep -qi "Ready to accept connections" "$ANSWERS_DIR/06-logs.txt" && grep -qi "nginx" "$ANSWERS_DIR/06-logs.txt"; then
  report_pass 6 "Logs from both cache and web collected!"
else
  report_fail 6 "answers/06-logs.txt must contain logs from both cache and web."
fi

# Mission 7
if [[ -f "$ANSWERS_DIR/07-redis-data.txt" ]] && grep -q "BERHASIL" "$ANSWERS_DIR/07-redis-data.txt"; then
  report_pass 7 "status_misi=BERHASIL written and read from Redis!"
else
  report_fail 7 "answers/07-redis-data.txt missing BERHASIL."
fi

# Mission 8
if [[ -f "$ANSWERS_DIR/08-after-restart.txt" ]] && grep -q "BERHASIL" "$ANSWERS_DIR/08-after-restart.txt"; then
  report_pass 8 "Redis data persisted across restart!"
else
  report_fail 8 "answers/08-after-restart.txt missing BERHASIL after restart."
fi

# Mission 9
if [[ -f "$ANSWERS_DIR/09-scale.txt" ]] && [[ "$(grep -c "worker" "$ANSWERS_DIR/09-scale.txt")" -ge 3 ]]; then
  report_pass 9 "worker scaled to 3 replicas in 09-scale.txt!"
else
  report_fail 9 "answers/09-scale.txt must show at least 3 worker instances."
fi

# Mission 10
WS_LEFT="$(cd "$LAB_DIR/worker-stack" && docker compose ps -q 2>/dev/null | wc -l)"
if [[ "$WS_LEFT" -eq 0 ]]; then
  report_pass 10 "worker-stack cleanly torn down!"
else
  report_fail 10 "worker-stack still has active containers. Tear it down with volumes."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 06 PASSED 100%!" && exit 0
exit 1
