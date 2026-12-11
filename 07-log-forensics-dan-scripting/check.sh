#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Misi $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Misi $1 - $2"; }

echo "=========================================================="
echo "  Verifikasi Modul 07: Log Forensics & Bash Automation"
echo "=========================================================="

# Misi 1 (sum bytes = 1200+350+800+450+600+2100 = 5500)
if [[ -f "$JAWABAN_DIR/01-error500.txt" && -f "$JAWABAN_DIR/01-total-bytes.txt" ]] && \
   grep -q "/api/pay" "$JAWABAN_DIR/01-error500.txt" && grep -q "/api/crash" "$JAWABAN_DIR/01-error500.txt" && \
   grep -qw "5500" "$JAWABAN_DIR/01-total-bytes.txt"; then
  report_pass 1 "Ekstraksi error 500 dan total bytes (5500) dengan awk berhasil!"
else
  report_fail 1 "Cek jawaban/01-error500.txt dan jawaban/01-total-bytes.txt (harus 5500)."
fi

# Misi 2
if [[ -f "$JAWABAN_DIR/02-top-ip.txt" && -f "$JAWABAN_DIR/02-juara-ip.txt" ]] && grep -q "10.0.0.5" "$JAWABAN_DIR/02-juara-ip.txt"; then
  report_pass 2 "Agregasi Top IP (10.0.0.5) berhasil!"
else
  report_fail 2 "Cek jawaban/02-top-ip.txt dan jawaban/02-juara-ip.txt (10.0.0.5)."
fi

# Misi 3
if grep -q "production" "$LAB_DIR/configs/app.conf" && ! grep -q "staging" "$LAB_DIR/configs/app.conf" && \
   [[ -f "$JAWABAN_DIR/03-clean.conf" ]] && ! grep -q '^#' "$JAWABAN_DIR/03-clean.conf" && grep -q "production" "$JAWABAN_DIR/03-clean.conf"; then
  report_pass 3 "sed in-place & penghapusan komentar berhasil!"
else
  report_fail 3 "Pastikan app.conf sudah diubah ke production dan jawaban/03-clean.conf bebas komentar #."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-404.txt" ]] && grep -q "/hilang" "$JAWABAN_DIR/04-404.txt" && ! grep -q "\[ACCESS\]" "$JAWABAN_DIR/04-404.txt"; then
  report_pass 4 "Filter log 404 dengan awk + sed berhasil!"
else
  report_fail 4 "jawaban/04-404.txt harus berisi baris 404 tanpa prefix [ACCESS]."
fi

# Misi 5
if [[ -x "$LAB_DIR/scripts/cek-container.sh" && -f "$JAWABAN_DIR/05-cek.txt" ]] && grep -q "UP: sim-proxy" "$JAWABAN_DIR/05-cek.txt"; then
  report_pass 5 "Script cek-container.sh executable dan menghasilkan UP: sim-proxy!"
else
  report_fail 5 "Pastikan cek-container.sh (+x) dan jawaban/05-cek.txt berisi 'UP: sim-proxy'."
fi

# Misi 6
if [[ -x "$LAB_DIR/scripts/cek-semua.sh" && -f "$JAWABAN_DIR/06-semua.txt" ]] && \
   grep -q "UP: sim-proxy" "$JAWABAN_DIR/06-semua.txt" && grep -q "DOWN: tidak-ada" "$JAWABAN_DIR/06-semua.txt"; then
  report_pass 6 "Script loop cek-semua.sh berhasil!"
else
  report_fail 6 "Pastikan cek-semua.sh (+x) dan jawaban/06-semua.txt memuat UP & DOWN."
fi

# Misi 7
if [[ -x "$LAB_DIR/scripts/backup-vol.sh" && -f "$JAWABAN_DIR/vol-penting.tar.gz" ]]; then
  report_pass 7 "Script backup-vol.sh berhasil membackup vol-penting!"
else
  report_fail 7 "Pastikan backup-vol.sh (+x) dan jawaban/vol-penting.tar.gz tersedia."
fi

# Misi 8
if [[ -x "$LAB_DIR/scripts/bersihkan-exited.sh" ]] && ! docker inspect sim-dead-1 >/dev/null 2>&1 && ! docker inspect sim-dead-2 >/dev/null 2>&1; then
  report_pass 8 "Script bersihkan-exited.sh berhasil menghapus container mati!"
else
  report_fail 8 "Pastikan bersihkan-exited.sh (+x) sudah dijalankan dan sim-dead-1/2 terhapus."
fi

# Misi 9
if [[ -f "$JAWABAN_DIR/09-image-list.txt" && -f "$JAWABAN_DIR/09-image-count.txt" ]] && grep -q "alpine" "$JAWABAN_DIR/09-image-list.txt"; then
  report_pass 9 "Format daftar image & hitungan baris berhasil!"
else
  report_fail 9 "Cek jawaban/09-image-list.txt dan jawaban/09-image-count.txt."
fi

# Misi 10
if [[ -x "$LAB_DIR/scripts/laporan.sh" && -f "$JAWABAN_DIR/10-laporan.txt" ]] && grep -q "10.0.0.5" "$JAWABAN_DIR/10-laporan.txt"; then
  report_pass 10 "Script laporan.sh menghasilkan laporan otomatis!"
else
  report_fail 10 "Pastikan laporan.sh (+x) dan jawaban/10-laporan.txt ada."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 07 LULUS 100%!" && exit 0
exit 1
