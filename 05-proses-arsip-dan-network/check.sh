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
echo "  Module 05 Verification: Processes, Archives & Network"
echo "=========================================================="

# Mission 1
if [[ -f "$ANSWERS_DIR/01-project.tar.gz" ]] && [[ -n "$(find "$LAB_DIR/extracted-tar" -name 'main.py' 2>/dev/null)" ]]; then
  report_pass 1 "tar.gz archive created and extracted to extracted-tar/!"
else
  report_fail 1 "Ensure answers/01-project.tar.gz exists and is extracted to lab/extracted-tar/."
fi

# Mission 2
if [[ -f "$ANSWERS_DIR/02-assets.zip" ]] && [[ -n "$(find "$LAB_DIR/extracted-zip" -name 'icon.svg' 2>/dev/null)" ]]; then
  report_pass 2 "zip archive created and extracted to extracted-zip/!"
else
  report_fail 2 "Ensure answers/02-assets.zip exists and is extracted to lab/extracted-zip/."
fi

# Mission 3
if [[ -f "$ANSWERS_DIR/03-df.txt" && -f "$ANSWERS_DIR/03-du.txt" ]] && grep -qi "Filesystem" "$ANSWERS_DIR/03-df.txt" && grep -q "project" "$ANSWERS_DIR/03-du.txt"; then
  report_pass 3 "Disk monitoring (df -h and du -sh) recorded!"
else
  report_fail 3 "Check answers/03-df.txt and answers/03-du.txt."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-pid.txt" ]] && [[ -n "$(tr -d '[:space:]' < "$ANSWERS_DIR/04-pid.txt")" ]] && ! pgrep -f "sleep 9876" >/dev/null 2>&1; then
  report_pass 4 "PID recorded and 'sleep 9876' terminated!"
else
  report_fail 4 "Record PID in answers/04-pid.txt and terminate 'sleep 9876'."
fi

# Mission 5
if docker network inspect net-backend >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/05-networks.txt" ]] && grep -q "net-backend" "$ANSWERS_DIR/05-networks.txt" && grep -q "net-frontend" "$ANSWERS_DIR/05-networks.txt"; then
  report_pass 5 "Custom networks created and recorded!"
else
  report_fail 5 "Ensure net-backend exists and both networks appear in answers/05-networks.txt."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-dns-ok.txt" ]] && grep -qi "Welcome to nginx" "$ANSWERS_DIR/06-dns-ok.txt"; then
  report_pass 6 "Container DNS resolution on net-backend succeeded!"
else
  report_fail 6 "answers/06-dns-ok.txt missing Nginx page from http://api-server."
fi

# Mission 7
if [[ -f "$ANSWERS_DIR/07-isolasi.txt" ]] && [[ -s "$ANSWERS_DIR/07-isolasi.txt" ]]; then
  report_pass 7 "Network isolation verified and recorded!"
else
  report_fail 7 "answers/07-isolasi.txt missing cross-network failure error."
fi

# Mission 8
if [[ -f "$ANSWERS_DIR/08-limits.txt" ]] && grep -q "134217728" "$ANSWERS_DIR/08-limits.txt"; then
  report_pass 8 "Memory limit --memory=128m (134217728 bytes) verified!"
else
  report_fail 8 "answers/08-limits.txt missing 134217728 from worker-terbatas."
fi

# Mission 9
if [[ -f "$ANSWERS_DIR/09-top.txt" && -f "$ANSWERS_DIR/09-stats.txt" ]] && grep -qi "nginx" "$ANSWERS_DIR/09-top.txt" && grep -q "api-server" "$ANSWERS_DIR/09-stats.txt"; then
  report_pass 9 "Container process and resource stats saved!"
else
  report_fail 9 "Check answers/09-top.txt and answers/09-stats.txt."
fi

# Mission 10
if ! docker inspect proxy-bridge >/dev/null 2>&1 && ! docker inspect worker-terbatas >/dev/null 2>&1 && ! docker network inspect net-frontend >/dev/null 2>&1; then
  report_pass 10 "Cleanup of proxy-bridge, worker-terbatas, and net-frontend complete!"
else
  report_fail 10 "Ensure proxy-bridge, worker-terbatas, and net-frontend are removed."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 05 PASSED 100%!" && exit 0
exit 1
