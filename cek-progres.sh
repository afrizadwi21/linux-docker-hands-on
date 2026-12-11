#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "=================================================================="
echo "   REKAP PROGRES BOOTCAMP LINUX + DOCKER (MODUL 01 - 10)"
echo "=================================================================="
printf "%-38s | %-12s | %s\n" "Modul" "Status" "Skor"
echo "------------------------------------------------------------------"

TOTAL_MODUL=0
LULUS_MODUL=0

for dir in "$SCRIPT_DIR"/[0-9][0-9]-*/; do
  [[ -d "$dir" ]] || continue
  TOTAL_MODUL=$((TOTAL_MODUL + 1))
  name="$(basename "$dir")"

  if [[ ! -d "$dir/jawaban" ]]; then
    printf "%-38s | %-12s | %s\n" "$name" "BELUM MULAI" "0 / -"
    continue
  fi

  OUTPUT="$(bash "$dir/check.sh" 2>&1 || true)"
  SKOR="$(grep -oE '[0-9]+ / [0-9]+ PASS' <<< "$OUTPUT" | tail -n 1 || echo '? / ?')"

  if grep -qE '0 / [0-9]+ PASS' <<< "$SKOR"; then
    printf "%-38s | %-12s | %s\n" "$name" "BELUM SELESAI" "$SKOR"
  elif grep -qE '([0-9]+) / \1 PASS' <<< "$SKOR"; then
    printf "%-38s | %-12s | %s\n" "$name" "LULUS (PASS)" "$SKOR"
    LULUS_MODUL=$((LULUS_MODUL + 1))
  else
    printf "%-38s | %-12s | %s\n" "$name" "PROGRES" "$SKOR"
  fi
done

echo "------------------------------------------------------------------"
echo "Total Modul Lulus: $LULUS_MODUL / $TOTAL_MODUL"
echo "Tips: Jalankan 'bash setup.sh' di dalam modul yang berstatus BELUM MULAI."
echo "=================================================================="
