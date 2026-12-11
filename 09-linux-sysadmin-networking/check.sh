#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Mission $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Mission $1 - $2"; }

echo "=========================================================="
echo "  Module 09 Verification: Linux Sysadmin & Networking"
echo "=========================================================="

# Mission 1
if [[ -f "$ANSWERS_DIR/01-salinan.conf" && -f "$ANSWERS_DIR/01-diff.txt" ]] && \
   grep -q "MODE=staging" "$ANSWERS_DIR/01-salinan.conf" && grep -q "production" "$ANSWERS_DIR/01-diff.txt"; then
  report_pass 1 "tee and diff v1.conf vs v2.conf succeeded!"
else
  report_fail 1 "Check answers/01-salinan.conf and answers/01-diff.txt."
fi

# Mission 2
if [[ -f "$ANSWERS_DIR/02-token.txt" ]] && grep -q "TOKEN-PRO-99" "$ANSWERS_DIR/02-token.txt"; then
  report_pass 2 "Exported environment variable inherited by sub-shell!"
else
  report_fail 2 "answers/02-token.txt missing TOKEN-PRO-99."
fi

# Mission 3
if [[ -f "$ANSWERS_DIR/03-chown.txt" ]] && grep -q "operator" "$ANSWERS_DIR/03-chown.txt" && grep -q "devops" "$ANSWERS_DIR/03-chown.txt"; then
  report_pass 3 "User/group creation and chown /opt/deploy in sysadmin-box verified!"
else
  report_fail 3 "answers/03-chown.txt missing operator:devops ownership on /opt/deploy."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-ram.txt" && -f "$ANSWERS_DIR/04-uptime.txt" ]] && \
   grep -qi "Mem:" "$ANSWERS_DIR/04-ram.txt" && grep -qi "load average" "$ANSWERS_DIR/04-uptime.txt"; then
  report_pass 4 "RAM (free -h) and uptime monitoring saved!"
else
  report_fail 4 "Check answers/04-ram.txt and answers/04-uptime.txt."
fi

# Mission 5
if [[ -f "$ANSWERS_DIR/05-port.txt" && -f "$ANSWERS_DIR/05-ip.txt" ]] && \
   grep -q "8097" "$ANSWERS_DIR/05-port.txt" && grep -q "127.0.0.1" "$ANSWERS_DIR/05-ip.txt"; then
  report_pass 5 "Port 8097 and network interface inspection saved!"
else
  report_fail 5 "Check answers/05-port.txt (8097) and answers/05-ip.txt."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-header.txt" && -f "$ANSWERS_DIR/06-status.txt" ]] && \
   grep -qi "HTTP/" "$ANSWERS_DIR/06-header.txt" && grep -qw "200" "$ANSWERS_DIR/06-status.txt"; then
  report_pass 6 "HTTP headers and status code 200 verified!"
else
  report_fail 6 "Check answers/06-header.txt (HTTP/) and answers/06-status.txt (200)."
fi

# Mission 7
if [[ -f "$ANSWERS_DIR/07-nginx.conf" ]] && grep -q "worker_processes" "$ANSWERS_DIR/07-nginx.conf"; then
  report_pass 7 "Container <-> host file copy (docker cp) succeeded!"
else
  report_fail 7 "answers/07-nginx.conf missing nginx.conf from net-target."
fi

# Mission 8
if [[ -f "$ANSWERS_DIR/08-ping.txt" && -f "$ANSWERS_DIR/08-dns.txt" ]] && \
   grep -q "2 packets transmitted" "$ANSWERS_DIR/08-ping.txt" && grep -q "127.0.0.1" "$ANSWERS_DIR/08-dns.txt"; then
  report_pass 8 "Ping (2 packets) and localhost resolution verified!"
else
  report_fail 8 "Check answers/08-ping.txt and answers/08-dns.txt."
fi

# Mission 9
if [[ -f "$ANSWERS_DIR/09-jq.txt" ]] && grep -qi "jq-" "$ANSWERS_DIR/09-jq.txt"; then
  report_pass 9 "jq installed and tested inside sysadmin-box!"
else
  report_fail 9 "answers/09-jq.txt missing jq version output."
fi

# Mission 10
if [[ -f "$ANSWERS_DIR/10-passwd.txt" ]] && grep -q "operator:" "$ANSWERS_DIR/10-passwd.txt" && ! docker inspect net-target >/dev/null 2>&1; then
  report_pass 10 "/etc/passwd audit and net-target cleanup complete!"
else
  report_fail 10 "Check answers/10-passwd.txt (operator) and ensure net-target is removed."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 09 PASSED 100%!" && exit 0
exit 1
