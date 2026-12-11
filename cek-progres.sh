#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================================="
echo "   LINUX + DOCKER BOOTCAMP PROGRESS SUMMARY (MODULES 01 - 12)"
echo "=================================================================="
printf "%-46s | %-12s | %s\n" "Module" "Status" "Score"
echo "------------------------------------------------------------------"

TOTAL_MODULES=0
PASSED_MODULES=0

for dir in "$SCRIPT_DIR"/[0-9][0-9]-*/; do
  [[ -d "$dir" ]] || continue
  TOTAL_MODULES=$((TOTAL_MODULES + 1))
  name="$(basename "$dir")"

  if [[ ! -d "$dir/answers" ]]; then
    printf "%-46s | %-12s | %s\n" "$name" "NOT STARTED" "0 / -"
    continue
  fi

  OUTPUT="$(bash "$dir/check.sh" 2>&1 || true)"
  SCORE="$(grep -oE '[0-9]+ / [0-9]+ PASS' <<< "$OUTPUT" | tail -n 1 || echo '? / ?')"

  if grep -qE '0 / [0-9]+ PASS' <<< "$SCORE"; then
    printf "%-46s | %-12s | %s\n" "$name" "INCOMPLETE" "$SCORE"
  elif grep -qE '([0-9]+) / \1 PASS' <<< "$SCORE"; then
    printf "%-46s | %-12s | %s\n" "$name" "PASSED" "$SCORE"
    PASSED_MODULES=$((PASSED_MODULES + 1))
  else
    printf "%-46s | %-12s | %s\n" "$name" "IN PROGRESS" "$SCORE"
  fi
done

echo "------------------------------------------------------------------"
echo "Modules Passed: $PASSED_MODULES / $TOTAL_MODULES"
echo "Tip: Enter any NOT STARTED module and run 'bash setup.sh' to begin."
echo "=================================================================="
