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
echo "  Verifikasi Modul 03: Olah Teks, Find & Docker Volume"
echo "=========================================================="

# Misi 1
if [[ -f "$JAWABAN_DIR/01-freq.txt" && -f "$JAWABAN_DIR/01-unik.txt" ]] && \
   grep -q "3 /api/login" "$JAWABAN_DIR/01-freq.txt" && \
   [[ "$(wc -l < "$JAWABAN_DIR/01-unik.txt")" -eq 4 ]]; then
  report_pass 1 "Frekuensi dan daftar unik endpoint berhasil dibuat!"
else
  report_fail 1 "Cek jawaban/01-freq.txt (3 /api/login) dan jawaban/01-unik.txt (4 baris unik)."
fi

# Misi 2
if [[ -f "$JAWABAN_DIR/02-kolom.txt" && -f "$JAWABAN_DIR/02-kapital.txt" ]] && \
   grep -q "andi,admin" "$JAWABAN_DIR/02-kolom.txt" && \
   grep -q "ANDI,ADMIN" "$JAWABAN_DIR/02-kapital.txt"; then
  report_pass 2 "Pemotongan kolom (cut) & konversi kapital (tr) berhasil!"
else
  report_fail 2 "Cek jawaban/02-kolom.txt dan jawaban/02-kapital.txt."
fi

# Misi 3
if [[ -f "$JAWABAN_DIR/03-conf.txt" && -f "$JAWABAN_DIR/03-besar.txt" ]] && \
   grep -q "app.conf" "$JAWABAN_DIR/03-conf.txt" && grep -q "db.conf" "$JAWABAN_DIR/03-conf.txt" && \
   grep -q "file-gemuk.dat" "$JAWABAN_DIR/03-besar.txt"; then
  report_pass 3 "Pencarian file .conf dan file >10KB dengan find berhasil!"
else
  report_fail 3 "Cek jawaban/03-conf.txt dan jawaban/03-besar.txt."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-err.txt" && -f "$JAWABAN_DIR/04-all.txt" ]] && \
   grep -qi "jalur-palsu" "$JAWABAN_DIR/04-err.txt" && \
   grep -q "users.csv" "$JAWABAN_DIR/04-all.txt" && grep -qi "jalur-palsu" "$JAWABAN_DIR/04-all.txt"; then
  report_pass 4 "Redirection stderr (2>) dan gabungan (2>&1) berhasil!"
else
  report_fail 4 "Cek jawaban/04-err.txt dan jawaban/04-all.txt."
fi

# Misi 5
if docker volume inspect vol-data-app >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/05-volumes.txt" ]] && grep -q "vol-data-app" "$JAWABAN_DIR/05-volumes.txt" && grep -q "vol-log-app" "$JAWABAN_DIR/05-volumes.txt"; then
  report_pass 5 "Named volumes dibuat dan tercatat!"
else
  report_fail 5 "Pastikan vol-data-app ada dan kedua volume tercatat di jawaban/05-volumes.txt."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-persisten.txt" ]] && grep -q "DATA-PERSISTEN-OK" "$JAWABAN_DIR/06-persisten.txt"; then
  report_pass 6 "Persistensi data antar-container di named volume terbukti!"
else
  report_fail 6 "jawaban/06-persisten.txt belum berisi DATA-PERSISTEN-OK dari vol-data-app."
fi

# Misi 7
WB_RUN="$(docker inspect -f '{{.State.Running}}' web-bind 2>/dev/null || echo 'missing')"
WB_PORT="$(docker port web-bind 80/tcp 2>/dev/null || echo '')"
WB_HTML="$(docker exec web-bind cat /usr/share/nginx/html/index.html 2>/dev/null || echo '')"
if [[ "$WB_RUN" == "true" && "$WB_PORT" == *":8092"* && "$WB_HTML" == *"Live Bind Mount OK"* ]]; then
  report_pass 7 "Bind mount web-bind di port 8092 menampilkan Live Bind Mount OK!"
else
  report_fail 7 "Pastikan web-bind running di 8092:80 dengan bind mount lab/web-konten berisi 'Live Bind Mount OK'."
fi

# Misi 8
CR_RUN="$(docker inspect -f '{{.State.Running}}' config-reader 2>/dev/null || echo 'missing')"
if [[ "$CR_RUN" == "true" && -f "$JAWABAN_DIR/08-ro-error.txt" ]] && grep -qiE "read-only|permission" "$JAWABAN_DIR/08-ro-error.txt"; then
  report_pass 8 "Bind mount read-only (:ro) berhasil diverifikasi!"
else
  report_fail 8 "Pastikan config-reader running dengan :ro dan error tulis tersimpan di jawaban/08-ro-error.txt."
fi

# Misi 9
TMP_LEFT="$(find "$LAB_DIR/sistem" -name '*.tmp' 2>/dev/null | wc -l)"
if [[ -f "$JAWABAN_DIR/09-total-baris.txt" ]] && grep -q "total" "$JAWABAN_DIR/09-total-baris.txt" && [[ "$TMP_LEFT" -eq 0 ]]; then
  report_pass 9 "find + xargs wc -l dan pembersihan *.tmp berhasil!"
else
  report_fail 9 "Cek jawaban/09-total-baris.txt dan pastikan semua *.tmp di lab/sistem sudah terhapus."
fi

# Misi 10
if [[ -f "$JAWABAN_DIR/10-backup-vol.tar.gz" ]] && ! docker volume inspect vol-log-app >/dev/null 2>&1; then
  report_pass 10 "Backup volume ke .tar.gz dan penghapusan vol-log-app berhasil!"
else
  report_fail 10 "Pastikan jawaban/10-backup-vol.tar.gz ada dan vol-log-app sudah dihapus."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 03 LULUS 100%!" && exit 0
exit 1
