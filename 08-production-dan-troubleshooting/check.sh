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
echo "  Module 08 Verification: Production & Troubleshooting"
echo "=========================================================="

# Mission 1
if docker image inspect app-bersih:1.0 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/01-ls-app.txt" ]] && \
   grep -q "app.js" "$ANSWERS_DIR/01-ls-app.txt" && ! grep -q "node_modules" "$ANSWERS_DIR/01-ls-app.txt" && ! grep -q "secrets" "$ANSWERS_DIR/01-ls-app.txt"; then
  report_pass 1 ".dockerignore excluded node_modules, .git, secrets, and *.log!"
else
  report_fail 1 "Ensure .dockerignore works and answers/01-ls-app.txt excludes node_modules/secrets."
fi

# Mission 2
if docker image inspect app-multi:1.0 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/02-size.txt" ]] && \
   grep -qi "AS builder" "$LAB_DIR/multi-stage/Dockerfile" && grep -q "COPY --from=builder" "$LAB_DIR/multi-stage/Dockerfile"; then
  report_pass 2 "Multi-stage Dockerfile app-multi:1.0 built!"
else
  report_fail 2 "Ensure lab/multi-stage/Dockerfile uses 'AS builder' & 'COPY --from=builder' and answers/02-size.txt exists."
fi

# Mission 3
if docker image inspect health-web:1.0 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/03-health.txt" ]] && grep -q "healthy" "$ANSWERS_DIR/03-health.txt"; then
  report_pass 3 "HEALTHCHECK active and web-sehat is healthy!"
else
  report_fail 3 "Build health-web:1.0 and save 'healthy' status to answers/03-health.txt."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-exitcode.txt" && -f "$ANSWERS_DIR/04-restarts.txt" ]] && \
   grep -qw "42" "$ANSWERS_DIR/04-exitcode.txt" && grep -qw "0" "$ANSWERS_DIR/04-restarts.txt"; then
  report_pass 4 "Inspected ExitCode (42) and RestartCount (0)!"
else
  report_fail 4 "Check answers/04-exitcode.txt (42) and answers/04-restarts.txt (0)."
fi

# Mission 5
FC_RUN="$(docker inspect -f '{{.State.Running}}' fixed-cmd 2>/dev/null || echo 'missing')"
if [[ -f "$ANSWERS_DIR/05-rootcause.txt" ]] && grep -q "salah_perintah" "$ANSWERS_DIR/05-rootcause.txt" && [[ "$FC_RUN" == "true" ]]; then
  report_pass 5 "Debugged broken-cmd and launched fixed-cmd!"
else
  report_fail 5 "Check answers/05-rootcause.txt and ensure fixed-cmd is running."
fi

# Mission 6
FE_RUN="$(docker inspect -f '{{.State.Running}}' fixed-env 2>/dev/null || echo 'missing')"
FE_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' fixed-env 2>/dev/null || echo '')"
if [[ -f "$ANSWERS_DIR/06-missing-env.txt" ]] && grep -q "DB_HOST" "$ANSWERS_DIR/06-missing-env.txt" && [[ "$FE_RUN" == "true" ]] && grep -q '^DB_HOST=localhost$' <<< "$FE_ENV"; then
  report_pass 6 "Debugged broken-env and launched fixed-env (DB_HOST=localhost)!"
else
  report_fail 6 "Check answers/06-missing-env.txt (DB_HOST) and ensure fixed-env runs with DB_HOST=localhost."
fi

# Mission 7
PW_RUN="$(docker inspect -f '{{.State.Running}}' port-winner 2>/dev/null || echo 'missing')"
PW_PORT="$(docker port port-winner 80/tcp 2>/dev/null || echo '')"
if ! docker inspect port-blocker >/dev/null 2>&1 && [[ "$PW_RUN" == "true" && "$PW_PORT" == *":8099"* ]]; then
  report_pass 7 "Resolved port 8099 conflict and launched port-winner!"
else
  report_fail 7 "Remove port-blocker and run port-winner on 8099:80."
fi

# Mission 8
if docker image inspect fixed-perm:1.0 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/08-perm-ok.txt" ]] && grep -q "PERM_FIXED_OK" "$ANSWERS_DIR/08-perm-ok.txt"; then
  report_pass 8 "Fixed Dockerfile permissions and ran fixed-perm:1.0!"
else
  report_fail 8 "Build fixed-perm:1.0 and save output to answers/08-perm-ok.txt."
fi

# Mission 9
if [[ -f "$ANSWERS_DIR/09-policy.txt" ]] && grep -q "unless-stopped" "$ANSWERS_DIR/09-policy.txt"; then
  report_pass 9 "Restart policy unless-stopped on web-resilient verified!"
else
  report_fail 9 "answers/09-policy.txt missing 'unless-stopped'."
fi

# Mission 10
if [[ -f "$ANSWERS_DIR/10-final-audit.txt" ]] && \
   grep -q "web-sehat" "$ANSWERS_DIR/10-final-audit.txt" && \
   grep -q "fixed-cmd" "$ANSWERS_DIR/10-final-audit.txt" && \
   grep -q "fixed-env" "$ANSWERS_DIR/10-final-audit.txt" && \
   grep -q "port-winner" "$ANSWERS_DIR/10-final-audit.txt" && \
   grep -q "web-resilient" "$ANSWERS_DIR/10-final-audit.txt"; then
  report_pass 10 "Final Production Audit complete and all services Up!"
else
  report_fail 10 "answers/10-final-audit.txt missing required running containers."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🏆 CONGRATULATIONS! Module 08 PASSED 100%!" && exit 0
exit 1
