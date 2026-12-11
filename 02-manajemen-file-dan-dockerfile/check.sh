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
echo "  Module 02 Verification: File Management & Dockerfile"
echo "=========================================================="

# Mission 1
if [[ -d "$LAB_DIR/proyek-web/src/assets" && -d "$LAB_DIR/proyek-web/config" && -d "$LAB_DIR/proyek-web/logs" && -d "$LAB_DIR/proyek-web/arsip" && -f "$LAB_DIR/proyek-web/config/db.env" ]]; then
  if [[ -f "$LAB_DIR/proyek-web/config/app.env" || -f "$LAB_DIR/proyek-web/config/prod.env" ]]; then
    report_pass 1 "Project structure and initial .env files created!"
  else
    report_fail 1 "app.env (or prod.env after Mission 3) not found in config/."
  fi
else
  report_fail 1 "proyek-web directory structure or db.env is incomplete."
fi

# Mission 2
if [[ -f "$LAB_DIR/template/index.html" && -f "$LAB_DIR/template/aset-bawaan/logo.txt" && -f "$LAB_DIR/proyek-web/src/index.html" && -f "$LAB_DIR/proyek-web/src/assets/aset-bawaan/logo.txt" ]]; then
  report_pass 2 "Templates copied and originals kept intact!"
else
  report_fail 2 "Copy index.html and aset-bawaan/ into proyek-web/src/ without removing template/."
fi

# Mission 3
if [[ ! -f "$LAB_DIR/inbox/draft-readme.txt" && -f "$LAB_DIR/proyek-web/README.md" && ! -f "$LAB_DIR/proyek-web/config/app.env" && -f "$LAB_DIR/proyek-web/config/prod.env" ]]; then
  report_pass 3 "README.md moved/renamed and app.env renamed to prod.env!"
else
  report_fail 3 "Move draft-readme.txt -> proyek-web/README.md and rename app.env -> prod.env."
fi

# Mission 4
if [[ ! -f "$LAB_DIR/inbox/app.log" && ! -f "$LAB_DIR/inbox/error.log" && -f "$LAB_DIR/proyek-web/logs/app.log" && -f "$LAB_DIR/proyek-web/logs/error.log" && -f "$LAB_DIR/proyek-web/src/assets/img_1.png" && -f "$LAB_DIR/proyek-web/src/assets/img_3.png" && -f "$LAB_DIR/inbox/img_10.png" ]]; then
  report_pass 4 "Wildcard bulk moves (* and ?) succeeded!"
else
  report_fail 4 "Move *.log to logs/ and only single-digit img_?.png (keep img_10.png) to src/assets/."
fi

# Mission 5
if [[ ! -f "$LAB_DIR/inbox/temp_a.tmp" && ! -f "$LAB_DIR/inbox/temp_b.tmp" && ! -d "$LAB_DIR/folder-rusak" ]]; then
  report_pass 5 "temp_*.tmp files and folder-rusak removed!"
else
  report_fail 5 "Ensure all temp_*.tmp files and folder-rusak/ are deleted."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-images.txt" ]] && grep -q "busybox" "$ANSWERS_DIR/06-images.txt"; then
  report_pass 6 "Local images list containing busybox saved!"
else
  report_fail 6 "answers/06-images.txt missing image list with busybox."
fi

# Mission 7
DF="$LAB_DIR/proyek-web/Dockerfile"
if [[ -f "$DF" ]] && grep -qi "FROM nginx:alpine" "$DF" && grep -qi "APP_ENV=staging" "$DF" && grep -qi "COPY" "$DF"; then
  report_pass 7 "proyek-web Dockerfile is valid!"
else
  report_fail 7 "Check lab/proyek-web/Dockerfile (FROM nginx:alpine, ENV APP_ENV=staging, COPY src/)."
fi

# Mission 8
APP_RUN="$(docker inspect -f '{{.State.Running}}' app-v1 2>/dev/null || echo 'missing')"
APP_PORT="$(docker port app-v1 80/tcp 2>/dev/null || echo '')"
if docker image inspect spacedock-app:v1 >/dev/null 2>&1 && [[ "$APP_RUN" == "true" && "$APP_PORT" == *":8091"* ]]; then
  report_pass 8 "spacedock-app:v1 built and app-v1 running on port 8091!"
else
  report_fail 8 "Build spacedock-app:v1 and run container app-v1 on port 8091:80."
fi

# Mission 9
if docker image inspect spacedock-cli:1.0 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/09-cli.txt" ]] && grep -q "CLI_TOOL_READY" "$ANSWERS_DIR/09-cli.txt" && grep -qi "curl" "$ANSWERS_DIR/09-cli.txt"; then
  report_pass 9 "spacedock-cli:1.0 built and executed!"
else
  report_fail 9 "Build spacedock-cli:1.0 and save its output to answers/09-cli.txt."
fi

# Mission 10
if docker image inspect spacedock-app:latest >/dev/null 2>&1 && ! docker image inspect busybox:latest >/dev/null 2>&1; then
  report_pass 10 "Tagged spacedock-app:latest and removed busybox:latest!"
else
  report_fail 10 "Tag spacedock-app:latest and remove busybox:latest."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 02 PASSED 100%!" && exit 0
exit 1
