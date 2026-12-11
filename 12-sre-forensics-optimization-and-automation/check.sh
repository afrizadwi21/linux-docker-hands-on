#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=6

report_pass() { echo "[PASS] Gate $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Gate $1 - $2"; }

echo "=========================================================="
echo "  Module 12 Verification: SRE Forensics, Hardening & Ops"
echo "=========================================================="

# Gate 1: Brute-force attackers (>15 401/403) -> 185.220.101.9 (22) & 45.33.32.156 (18), NOT 10.0.0.50 (10)
if [[ -f "$ANSWERS_DIR/01-attackers.txt" ]] && \
   grep -q "185.220.101.9" "$ANSWERS_DIR/01-attackers.txt" && \
   grep -q "45.33.32.156" "$ANSWERS_DIR/01-attackers.txt" && \
   ! grep -q "10.0.0.50" "$ANSWERS_DIR/01-attackers.txt"; then
  report_pass 1 "Brute-force attacker IPs accurately identified (excluding <15 noise)!"
else
  report_fail 1 "answers/01-attackers.txt must include 185.220.101.9 & 45.33.32.156 and exclude 10.0.0.50."
fi

# Gate 2: Exact 5xx error rate (15 / 200 = 7.50%)
if [[ -f "$ANSWERS_DIR/02-error-rate.txt" ]] && grep -q "7.50" "$ANSWERS_DIR/02-error-rate.txt"; then
  report_pass 2 "5xx error rate (7.50%) calculated accurately!"
else
  report_fail 2 "answers/02-error-rate.txt must contain 7.50 (exact 2-decimal 5xx percentage)."
fi

# Gate 3: Top 3 slowest endpoints (/api/reports/export, /api/checkout, /api/search)
if [[ -f "$ANSWERS_DIR/03-slowest-endpoints.txt" ]]; then
  L1="$(sed -n '1p' "$ANSWERS_DIR/03-slowest-endpoints.txt")"
  L2="$(sed -n '2p' "$ANSWERS_DIR/03-slowest-endpoints.txt")"
  L3="$(sed -n '3p' "$ANSWERS_DIR/03-slowest-endpoints.txt")"
  if [[ "$L1" == *"/api/reports/export"* && "$L2" == *"/api/checkout"* && "$L3" == *"/api/search"* ]]; then
    report_pass 3 "Top 3 slowest endpoints ranked accurately by average latency!"
  else
    report_fail 3 "answers/03-slowest-endpoints.txt top 3 order is incorrect."
  fi
else
  report_fail 3 "answers/03-slowest-endpoints.txt not found."
fi

# Gate 4: Hardened image prod-hardened:1.0 (<65MB, non-root, HEALTHCHECK, no secrets/.git/.log, HTTP 200)
if ! docker image inspect prod-hardened:1.0 >/dev/null 2>&1; then
  report_fail 4 "Image prod-hardened:1.0 has not been built."
else
  SIZE_BYTES="$(docker image inspect -f '{{.Size}}' prod-hardened:1.0 2>/dev/null || echo 999999999)"
  IMG_USER="$(docker image inspect -f '{{.Config.User}}' prod-hardened:1.0 2>/dev/null || echo '')"
  IMG_HC="$(docker image inspect -f '{{.Config.Healthcheck}}' prod-hardened:1.0 2>/dev/null || echo '<nil>')"
  docker rm -f prod-hardened-test >/dev/null 2>&1 || true
  docker run -d --name prod-hardened-test -p 18080:8080 prod-hardened:1.0 >/dev/null 2>&1 || true
  sleep 2
  BODY="$(curl -s http://localhost:18080/ 2>/dev/null || echo '')"
  LEAKED="$(docker exec prod-hardened-test sh -c 'ls -d /app/.git /app/secrets /app/dev.log 2>/dev/null || true' 2>/dev/null || echo '')"
  docker rm -f prod-hardened-test >/dev/null 2>&1 || true

  if [[ "$SIZE_BYTES" -ge 68157440 ]]; then
    report_fail 4 "prod-hardened:1.0 is too large ($((SIZE_BYTES / 1048576)) MB; must be < 65 MB)."
  elif [[ -z "$IMG_USER" || "$IMG_USER" == "root" || "$IMG_USER" == "0" ]]; then
    report_fail 4 "prod-hardened:1.0 must run as a non-root USER (now: '$IMG_USER')."
  elif [[ "$IMG_HC" == "<nil>" || -z "$IMG_HC" ]]; then
    report_fail 4 "prod-hardened:1.0 is missing a HEALTHCHECK instruction."
  elif [[ -n "$LEAKED" ]]; then
    report_fail 4 "Sensitive/unwanted files leaked into image: $LEAKED"
  elif [[ "$BODY" != *"HARDENED_OK"* ]]; then
    report_fail 4 "prod-hardened:1.0 did not return HARDENED_OK on port 8080."
  else
    report_pass 4 "prod-hardened:1.0 passed all 5 production hardening gates ($((SIZE_BYTES / 1048576)) MB, user=$IMG_USER)!"
  fi
fi

# Gate 5: Idempotent smart-backup.sh (error handling + retention keep=2)
BKP_SCRIPT="$LAB_DIR/scripts/smart-backup.sh"
if [[ ! -x "$BKP_SCRIPT" ]]; then
  report_fail 5 "lab/scripts/smart-backup.sh not found or not executable."
else
  TEST_BKP_DIR="$LAB_DIR/tmp-bkp-test"
  rm -rf "$TEST_BKP_DIR"
  if "$BKP_SCRIPT" nonexistent-vol-xyz "$TEST_BKP_DIR" 2 >/dev/null 2>&1; then
    report_fail 5 "smart-backup.sh must exit non-zero when given a non-existent volume."
  else
    for _ in 1 2 3 4; do
      "$BKP_SCRIPT" vol-sre "$TEST_BKP_DIR" 2 >/dev/null 2>&1 || true
      sleep 1
    done
    BKP_COUNT="$(find "$TEST_BKP_DIR" -maxdepth 1 -name 'vol-sre_*.tar.gz' 2>/dev/null | wc -l)"
    if [[ "$BKP_COUNT" -eq 2 ]]; then
      report_pass 5 "smart-backup.sh validated errors and enforced retention policy (kept exactly 2 archives)!"
    else
      report_fail 5 "Expected exactly 2 archives after 4 runs with keep=2, found $BKP_COUNT."
    fi
  fi
  rm -rf "$TEST_BKP_DIR"
fi

# Gate 6: Live watchdog.sh auto-remediation
WD_SCRIPT="$LAB_DIR/scripts/watchdog.sh"
if [[ ! -x "$WD_SCRIPT" ]]; then
  report_fail 6 "lab/scripts/watchdog.sh not found or not executable."
else
  rm -f "$ANSWERS_DIR/04-watchdog.log"
  docker stop watchdog-target >/dev/null 2>&1 || true
  "$WD_SCRIPT" watchdog-target >/dev/null 2>&1 || true
  ST1="$(docker inspect -f '{{.State.Running}}' watchdog-target 2>/dev/null || echo 'false')"
  "$WD_SCRIPT" watchdog-target >/dev/null 2>&1 || true
  if [[ "$ST1" == "true" && -f "$ANSWERS_DIR/04-watchdog.log" ]] && \
     grep -q "\[RECOVERED\].*watchdog-target" "$ANSWERS_DIR/04-watchdog.log" && \
     grep -q "\[OK\].*watchdog-target" "$ANSWERS_DIR/04-watchdog.log"; then
    report_pass 6 "watchdog.sh auto-recovered stopped container and logged [RECOVERED] & [OK]!"
  else
    report_fail 6 "watchdog.sh failed to restart watchdog-target or log [RECOVERED] & [OK] to answers/04-watchdog.log."
  fi
fi

echo "----------------------------------------------------------"
echo "SRE Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🏆 ELITE SRE! Module 12 PASSED 100%!" && exit 0
exit 1
