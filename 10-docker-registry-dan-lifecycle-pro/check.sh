#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Mission $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Mission $1 - $2"; }

echo "=========================================================="
echo "  Module 10 Verification: Registry & Lifecycle Pro"
echo "=========================================================="

# Mission 1
if docker image inspect arg-demo:2.5 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/01-arg.txt" ]] && grep -q "2.5" "$ANSWERS_DIR/01-arg.txt"; then
  report_pass 1 "Build with --build-arg APP_VER=2.5 succeeded!"
else
  report_fail 1 "Build arg-demo:2.5 and save output containing 2.5 to answers/01-arg.txt."
fi

# Mission 2
if [[ -f "$ANSWERS_DIR/02-default.txt" && -f "$ANSWERS_DIR/02-custom.txt" ]] && \
   grep -q "Halo Guest" "$ANSWERS_DIR/02-default.txt" && grep -q "Halo DevOps" "$ANSWERS_DIR/02-custom.txt"; then
  report_pass 2 "ENTRYPOINT + CMD (default & override) verified!"
else
  report_fail 2 "Check answers/02-default.txt (Halo Guest) and answers/02-custom.txt (Halo DevOps)."
fi

# Mission 3
if [[ -f "$ANSWERS_DIR/03-history.txt" && -f "$ANSWERS_DIR/03-diff.txt" ]] && grep -q "perubahan.txt" "$ANSWERS_DIR/03-diff.txt"; then
  report_pass 3 "Image history and container diff audited!"
else
  report_fail 3 "Check answers/03-history.txt and answers/03-diff.txt (perubahan.txt)."
fi

# Mission 4
if docker image inspect snapshot-app:v1 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/04-snapshot.txt" ]] && grep -q "PERUBAHAN_DARI_CONTAINER" "$ANSWERS_DIR/04-snapshot.txt"; then
  report_pass 4 "Container snapshot via docker commit succeeded!"
else
  report_fail 4 "Ensure snapshot-app:v1 exists and answers/04-snapshot.txt contains PERUBAHAN_DARI_CONTAINER."
fi

# Mission 5
if [[ -f "$ANSWERS_DIR/05-greeter.tar" ]] && docker image inspect greeter:1.0 >/dev/null 2>&1; then
  report_pass 5 "docker save and docker load of greeter:1.0 succeeded!"
else
  report_fail 5 "Ensure answers/05-greeter.tar exists and greeter:1.0 is loaded back."
fi

# Mission 6
if [[ -f "$ANSWERS_DIR/06-dirty-fs.tar" ]] && docker image inspect imported-fs:v1 >/dev/null 2>&1; then
  report_pass 6 "docker export and docker import into imported-fs:v1 succeeded!"
else
  report_fail 6 "Ensure answers/06-dirty-fs.tar and imported-fs:v1 exist."
fi

# Mission 7
if [[ -f "$ANSWERS_DIR/07-catalog-empty.txt" ]] && grep -q "repositories" "$ANSWERS_DIR/07-catalog-empty.txt"; then
  report_pass 7 "Local registry (registry:2) running and queried!"
else
  report_fail 7 "answers/07-catalog-empty.txt missing repositories JSON from localhost:5000."
fi

# Mission 8
if [[ -f "$ANSWERS_DIR/08-catalog-filled.txt" ]] && grep -q "arg-demo" "$ANSWERS_DIR/08-catalog-filled.txt"; then
  report_pass 8 "Image pushed to local registry!"
else
  report_fail 8 "answers/08-catalog-filled.txt missing 'arg-demo'."
fi

# Mission 9
if docker image inspect localhost:5000/arg-demo:2.5 >/dev/null 2>&1 && [[ -f "$ANSWERS_DIR/09-pulled.txt" ]] && grep -q "2.5" "$ANSWERS_DIR/09-pulled.txt"; then
  report_pass 9 "Image pulled from local registry and executed!"
else
  report_fail 9 "Pull localhost:5000/arg-demo:2.5 and save output to answers/09-pulled.txt."
fi

# Mission 10
if [[ -f "$ANSWERS_DIR/10-system-df.txt" ]] && grep -qi "Images" "$ANSWERS_DIR/10-system-df.txt" && \
   ! docker inspect dirty-box >/dev/null 2>&1 && ! docker inspect local-registry >/dev/null 2>&1; then
  report_pass 10 "docker system df audit and cleanup complete!"
else
  report_fail 10 "Check answers/10-system-df.txt and remove dirty-box & local-registry."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🏆 CONGRATULATIONS! You completed all 10 Modules of the Linux + Docker Bootcamp!" && exit 0
exit 1
