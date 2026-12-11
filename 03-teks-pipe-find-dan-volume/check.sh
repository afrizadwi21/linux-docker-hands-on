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
echo "  Module 03 Verification: Text, Find & Docker Volumes"
echo "=========================================================="

# Mission 1
if [[ -f "$ANSWERS_DIR/01-freq.txt" && -f "$ANSWERS_DIR/01-unik.txt" ]] && \
   grep -q "3 /api/login" "$ANSWERS_DIR/01-freq.txt" && \
   [[ "$(wc -l < "$ANSWERS_DIR/01-unik.txt")" -eq 4 ]]; then
  report_pass 1 "Endpoint frequency and unique list created!"
else
  report_fail 1 "Check answers/01-freq.txt (3 /api/login) and answers/01-unik.txt (4 unique lines)."
fi

# Mission 2
if [[ -f "$ANSWERS_DIR/02-kolom.txt" && -f "$ANSWERS_DIR/02-kapital.txt" ]] && \
   grep -q "andi,admin" "$ANSWERS_DIR/02-kolom.txt" && \
   grep -q "ANDI,ADMIN" "$ANSWERS_DIR/02-kapital.txt"; then
  report_pass 2 "Column extraction and uppercase conversion succeeded!"
else
  report_fail 2 "Check answers/02-kolom.txt and answers/02-kapital.txt."
fi

# Mission 3
if [[ -f "$ANSWERS_DIR/03-conf.txt" && -f "$ANSWERS_DIR/03-besar.txt" ]] && \
   grep -q "app.conf" "$ANSWERS_DIR/03-conf.txt" && grep -q "db.conf" "$ANSWERS_DIR/03-conf.txt" && \
   grep -q "file-gemuk.dat" "$ANSWERS_DIR/03-besar.txt"; then
  report_pass 3 "Found .conf files and files >10KB!"
else
  report_fail 3 "Check answers/03-conf.txt and answers/03-besar.txt."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-err.txt" && -f "$ANSWERS_DIR/04-all.txt" ]] && \
   grep -qi "jalur-palsu" "$ANSWERS_DIR/04-err.txt" && \
   grep -q "users.csv" "$ANSWERS_DIR/04-all.txt" && grep -qi "jalur-palsu" "$ANSWERS_DIR/04-all.txt"; then
  report_pass 4 "Stderr and combined stdout+stderr redirection verified!"
else
  report_fail 4 "Check answers/04-err.txt and answers/04-all.txt."
fi

# Mission 5
if docker volume inspect vol-data-app >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/05-volumes.txt" ]] && grep -q "vol-data-app" "$ANSWERS_DIR/05-volumes.txt" && grep -q "vol-log-app" "$ANSWERS_DIR/05-volumes.txt"; then
  report_pass 5 "Named volumes created and recorded!"
else
  report_fail 5 "Ensure vol-data-app exists and both volumes appear in answers/05-volumes.txt."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-persisten.txt" ]] && grep -q "DATA-PERSISTEN-OK" "$ANSWERS_DIR/06-persisten.txt"; then
  report_pass 6 "Cross-container data persistence verified!"
else
  report_fail 6 "answers/06-persisten.txt missing DATA-PERSISTEN-OK from vol-data-app."
fi

# Mission 7
WB_RUN="$(docker inspect -f '{{.State.Running}}' web-bind 2>/dev/null || echo 'missing')"
WB_PORT="$(docker port web-bind 80/tcp 2>/dev/null || echo '')"
WB_HTML="$(docker exec web-bind cat /usr/share/nginx/html/index.html 2>/dev/null || echo '')"
if [[ "$WB_RUN" == "true" && "$WB_PORT" == *":8092"* && "$WB_HTML" == *"Live Bind Mount OK"* ]]; then
  report_pass 7 "web-bind on port 8092 serves 'Live Bind Mount OK'!"
else
  report_fail 7 "Run web-bind on 8092:80 bind-mounting lab/web-konten containing 'Live Bind Mount OK'."
fi

# Mission 8
CR_RUN="$(docker inspect -f '{{.State.Running}}' config-reader 2>/dev/null || echo 'missing')"
if [[ "$CR_RUN" == "true" && -f "$ANSWERS_DIR/08-ro-error.txt" ]] && grep -qiE "read-only|permission" "$ANSWERS_DIR/08-ro-error.txt"; then
  report_pass 8 "Read-only bind mount (:ro) verified!"
else
  report_fail 8 "Run config-reader with :ro mount and save write error to answers/08-ro-error.txt."
fi

# Mission 9
TMP_LEFT="$(find "$LAB_DIR/sistem" -name '*.tmp' 2>/dev/null | wc -l)"
if [[ -f "$ANSWERS_DIR/09-total-baris.txt" ]] && grep -q "total" "$ANSWERS_DIR/09-total-baris.txt" && [[ "$TMP_LEFT" -eq 0 ]]; then
  report_pass 9 "Bulk line count and *.tmp cleanup succeeded!"
else
  report_fail 9 "Check answers/09-total-baris.txt and delete all *.tmp files under lab/sistem."
fi

# Mission 10
if [[ -f "$ANSWERS_DIR/10-backup-vol.tar.gz" ]] && ! docker volume inspect vol-log-app >/dev/null 2>&1; then
  report_pass 10 "Volume backed up to .tar.gz and vol-log-app removed!"
else
  report_fail 10 "Ensure answers/10-backup-vol.tar.gz exists and vol-log-app is removed."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 03 PASSED 100%!" && exit 0
exit 1
