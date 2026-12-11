#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_DIR="$SCRIPT_DIR/lab/prod-stack"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=6

report_pass() { echo "[PASS] Ticket $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Ticket $1 - $2"; }

echo "=========================================================="
echo "  Module 11 Verification: Production Incident Response"
echo "=========================================================="

# Ticket 1: Rogue container gone & http://localhost:8080/ returns 200 with portal text
PORTAL_CODE="$(curl -s -o /tmp/m11_portal.out -w '%{http_code}' http://localhost:8080/ 2>/dev/null || echo '000')"
if docker inspect legacy-proxy >/dev/null 2>&1; then
  report_fail 1 "Rogue container 'legacy-proxy' still exists. Remove it first."
elif [[ "$PORTAL_CODE" == "200" ]] && grep -q "SpaceDock Production Portal" /tmp/m11_portal.out 2>/dev/null; then
  report_pass 1 "Production portal online (HTTP 200) on port 8080!"
else
  report_fail 1 "http://localhost:8080/ returned HTTP $PORTAL_CODE (expected 200 with 'SpaceDock Production Portal')."
fi
rm -f /tmp/m11_portal.out

# Ticket 2: /api/health returns 200 with status ok and auth verified
API_CODE="$(curl -s -o /tmp/m11_api.out -w '%{http_code}' http://localhost:8080/api/health 2>/dev/null || echo '000')"
if [[ "$API_CODE" == "200" ]] && grep -q '"status":"ok"' /tmp/m11_api.out 2>/dev/null && grep -q '"auth":"verified"' /tmp/m11_api.out 2>/dev/null; then
  report_pass 2 "Backend API /api/health returned HTTP 200 (status ok, auth verified)!"
else
  report_fail 2 "http://localhost:8080/api/health returned HTTP $API_CODE (body: $(cat /tmp/m11_api.out 2>/dev/null || true))."
fi
rm -f /tmp/m11_api.out

# Ticket 3: cache healthy and depends_on service_healthy intact
CACHE_CID="$(cd "$STACK_DIR" && docker compose ps -q cache 2>/dev/null || echo '')"
CACHE_HEALTH="$(docker inspect -f '{{.State.Health.Status}}' "$CACHE_CID" 2>/dev/null || echo 'none')"
if [[ -n "$CACHE_CID" && "$CACHE_HEALTH" == "healthy" ]] && grep -q "service_healthy" "$STACK_DIR/compose.yaml"; then
  report_pass 3 "Cache service is healthy and startup dependency is enforced!"
else
  report_fail 3 "Cache health status is '$CACHE_HEALTH' (expected 'healthy') with service_healthy dependency."
fi

# Ticket 4: Redis persistence across restart & volume mounted
CACHE_MOUNTS="$(docker inspect -f '{{range .Mounts}}{{.Destination}} {{end}}' "$CACHE_CID" 2>/dev/null || echo '')"
if [[ "$CACHE_MOUNTS" != *"/data"* ]]; then
  report_fail 4 "No volume is mounted at /data on the cache service."
else
  (cd "$STACK_DIR" && docker compose exec -T cache redis-cli save >/dev/null 2>&1 || true)
  (cd "$STACK_DIR" && docker compose restart cache >/dev/null 2>&1 || true)
  sleep 2
  REDIS_VAL="$(cd "$STACK_DIR" && docker compose exec -T cache redis-cli get incident_fixed 2>/dev/null | tr -d '[:space:]' || echo '')"
  if [[ "$REDIS_VAL" == "YES" ]]; then
    report_pass 4 "Redis key incident_fixed=YES survived restart with persistent volume!"
  else
    report_fail 4 "Key 'incident_fixed' is '$REDIS_VAL' after restart (expected 'YES')."
  fi
fi

# Ticket 5: /api/write succeeds and writes UPLOAD_OK
WRITE_CODE="$(curl -s -o /tmp/m11_write.out -w '%{http_code}' http://localhost:8080/api/write 2>/dev/null || echo '000')"
if [[ "$WRITE_CODE" == "200" && -f "$STACK_DIR/uploads/proof.txt" ]] && grep -q "UPLOAD_OK" "$STACK_DIR/uploads/proof.txt"; then
  report_pass 5 "Backend write to /app/uploads/proof.txt succeeded (HTTP 200)!"
else
  report_fail 5 "/api/write returned HTTP $WRITE_CODE or lab/prod-stack/uploads/proof.txt missing UPLOAD_OK."
fi
rm -f /tmp/m11_write.out

# Ticket 6: Post-mortem report with >= 5 root causes mentioned
PM="$ANSWERS_DIR/postmortem.md"
if [[ ! -f "$PM" ]]; then
  report_fail 6 "answers/postmortem.md not found."
else
  HITS=0
  for kw in "port" "network" "upstream|nginx|backnd|8001" "env|secret" "permission|chmod" "health" "volume|persist"; do
    grep -qiE "$kw" "$PM" && HITS=$((HITS + 1))
  done
  if [[ "$HITS" -ge 5 ]]; then
    report_pass 6 "Post-mortem report documents $HITS root causes!"
  else
    report_fail 6 "answers/postmortem.md only mentions $HITS root causes (need at least 5)."
  fi
fi

echo "----------------------------------------------------------"
echo "Incident Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🔥 INCIDENT RESOLVED! Module 11 PASSED 100%!" && exit 0
exit 1
