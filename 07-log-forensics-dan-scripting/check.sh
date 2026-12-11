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
echo "  Module 07 Verification: Log Forensics & Bash Automation"
echo "=========================================================="

# Mission 1
if [[ -f "$ANSWERS_DIR/01-error500.txt" && -f "$ANSWERS_DIR/01-total-bytes.txt" ]] && \
   grep -q "/api/pay" "$ANSWERS_DIR/01-error500.txt" && grep -q "/api/crash" "$ANSWERS_DIR/01-error500.txt" && \
   grep -qw "5500" "$ANSWERS_DIR/01-total-bytes.txt"; then
  report_pass 1 "500 errors and total bytes (5500) extracted!"
else
  report_fail 1 "Check answers/01-error500.txt and answers/01-total-bytes.txt (5500)."
fi

# Mission 2
if [[ -f "$ANSWERS_DIR/02-top-ip.txt" && -f "$ANSWERS_DIR/02-juara-ip.txt" ]] && grep -q "10.0.0.5" "$ANSWERS_DIR/02-juara-ip.txt"; then
  report_pass 2 "Top IP aggregation (10.0.0.5) verified!"
else
  report_fail 2 "Check answers/02-top-ip.txt and answers/02-juara-ip.txt (10.0.0.5)."
fi

# Mission 3
if grep -q "production" "$LAB_DIR/configs/app.conf" && ! grep -q "staging" "$LAB_DIR/configs/app.conf" && \
   [[ -f "$ANSWERS_DIR/03-clean.conf" ]] && ! grep -q '^#' "$ANSWERS_DIR/03-clean.conf" && grep -q "production" "$ANSWERS_DIR/03-clean.conf"; then
  report_pass 3 "In-place replacement and comment removal succeeded!"
else
  report_fail 3 "Ensure app.conf uses production and answers/03-clean.conf has no # comments."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-404.txt" ]] && grep -q "/hilang" "$ANSWERS_DIR/04-404.txt" && ! grep -q "\[ACCESS\]" "$ANSWERS_DIR/04-404.txt"; then
  report_pass 4 "404 log filtering and prefix stripping succeeded!"
else
  report_fail 4 "answers/04-404.txt must contain 404 lines without [ACCESS] prefix."
fi

# Mission 5
if [[ -x "$LAB_DIR/scripts/cek-container.sh" && -f "$ANSWERS_DIR/05-cek.txt" ]] && grep -q "UP: sim-proxy" "$ANSWERS_DIR/05-cek.txt"; then
  report_pass 5 "cek-container.sh is executable and returned UP: sim-proxy!"
else
  report_fail 5 "Ensure cek-container.sh (+x) and answers/05-cek.txt contains 'UP: sim-proxy'."
fi

# Mission 6
if [[ -x "$LAB_DIR/scripts/cek-semua.sh" && -f "$ANSWERS_DIR/06-semua.txt" ]] && \
   grep -q "UP: sim-proxy" "$ANSWERS_DIR/06-semua.txt" && grep -q "DOWN: tidak-ada" "$ANSWERS_DIR/06-semua.txt"; then
  report_pass 6 "cek-semua.sh loop script succeeded!"
else
  report_fail 6 "Ensure cek-semua.sh (+x) and answers/06-semua.txt shows UP & DOWN."
fi

# Mission 7
if [[ -x "$LAB_DIR/scripts/backup-vol.sh" && -f "$ANSWERS_DIR/vol-penting.tar.gz" ]]; then
  report_pass 7 "backup-vol.sh backed up vol-penting!"
else
  report_fail 7 "Ensure backup-vol.sh (+x) and answers/vol-penting.tar.gz exist."
fi

# Mission 8
if [[ -x "$LAB_DIR/scripts/bersihkan-exited.sh" ]] && ! docker inspect sim-dead-1 >/dev/null 2>&1 && ! docker inspect sim-dead-2 >/dev/null 2>&1; then
  report_pass 8 "bersihkan-exited.sh removed dead containers!"
else
  report_fail 8 "Ensure bersihkan-exited.sh (+x) ran and sim-dead-1/2 are removed."
fi

# Mission 9
if [[ -f "$ANSWERS_DIR/09-image-list.txt" && -f "$ANSWERS_DIR/09-image-count.txt" ]] && grep -q "alpine" "$ANSWERS_DIR/09-image-list.txt"; then
  report_pass 9 "Formatted image list & line count saved!"
else
  report_fail 9 "Check answers/09-image-list.txt and answers/09-image-count.txt."
fi

# Mission 10
if [[ -x "$LAB_DIR/scripts/laporan.sh" && -f "$ANSWERS_DIR/10-laporan.txt" ]] && grep -q "10.0.0.5" "$ANSWERS_DIR/10-laporan.txt"; then
  report_pass 10 "laporan.sh generated the automated summary report!"
else
  report_fail 10 "Ensure laporan.sh (+x) and answers/10-laporan.txt exist."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 07 PASSED 100%!" && exit 0
exit 1
