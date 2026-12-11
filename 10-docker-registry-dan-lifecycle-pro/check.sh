#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Misi $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Misi $1 - $2"; }

echo "=========================================================="
echo "  Verifikasi Modul 10: Docker Registry & Lifecycle Pro"
echo "=========================================================="

# Misi 1
if docker image inspect arg-demo:2.5 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/01-arg.txt" ]] && grep -q "2.5" "$JAWABAN_DIR/01-arg.txt"; then
  report_pass 1 "Build dengan --build-arg APP_VER=2.5 berhasil!"
else
  report_fail 1 "Pastikan arg-demo:2.5 terbuild dan jawaban/01-arg.txt berisi 2.5."
fi

# Misi 2
if [[ -f "$JAWABAN_DIR/02-default.txt" && -f "$JAWABAN_DIR/02-custom.txt" ]] && \
   grep -q "Halo Guest" "$JAWABAN_DIR/02-default.txt" && grep -q "Halo DevOps" "$JAWABAN_DIR/02-custom.txt"; then
  report_pass 2 "Kombinasi ENTRYPOINT + CMD (default & override) berhasil!"
else
  report_fail 2 "Cek jawaban/02-default.txt (Halo Guest) dan jawaban/02-custom.txt (Halo DevOps)."
fi

# Misi 3
if [[ -f "$JAWABAN_DIR/03-history.txt" && -f "$JAWABAN_DIR/03-diff.txt" ]] && grep -q "perubahan.txt" "$JAWABAN_DIR/03-diff.txt"; then
  report_pass 3 "Audit docker history dan docker diff berhasil!"
else
  report_fail 3 "Cek jawaban/03-history.txt dan jawaban/03-diff.txt (perubahan.txt)."
fi

# Misi 4
if docker image inspect snapshot-app:v1 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/04-snapshot.txt" ]] && grep -q "PERUBAHAN_DARI_CONTAINER" "$JAWABAN_DIR/04-snapshot.txt"; then
  report_pass 4 "Snapshot container via docker commit berhasil!"
else
  report_fail 4 "Pastikan snapshot-app:v1 ada dan jawaban/04-snapshot.txt berisi PERUBAHAN_DARI_CONTAINER."
fi

# Misi 5
if [[ -f "$JAWABAN_DIR/05-greeter.tar" ]] && docker image inspect greeter:1.0 >/dev/null 2>&1; then
  report_pass 5 "docker save dan docker load greeter:1.0 berhasil!"
else
  report_fail 5 "Pastikan jawaban/05-greeter.tar ada dan greeter:1.0 sudah di-load kembali."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-dirty-fs.tar" ]] && docker image inspect imported-fs:v1 >/dev/null 2>&1; then
  report_pass 6 "docker export dan docker import menjadi imported-fs:v1 berhasil!"
else
  report_fail 6 "Pastikan jawaban/06-dirty-fs.tar dan image imported-fs:v1 tersedia."
fi

# Misi 7
if [[ -f "$JAWABAN_DIR/07-catalog-empty.txt" ]] && grep -q "repositories" "$JAWABAN_DIR/07-catalog-empty.txt"; then
  report_pass 7 "Local registry (registry:2) berhasil dijalankan dan dicek!"
else
  report_fail 7 "jawaban/07-catalog-empty.txt belum berisi JSON repositories dari localhost:5000."
fi

# Misi 8
if [[ -f "$JAWABAN_DIR/08-catalog-filled.txt" ]] && grep -q "arg-demo" "$JAWABAN_DIR/08-catalog-filled.txt"; then
  report_pass 8 "Push image ke local registry berhasil!"
else
  report_fail 8 "jawaban/08-catalog-filled.txt belum berisi 'arg-demo'."
fi

# Misi 9
if docker image inspect localhost:5000/arg-demo:2.5 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/09-pulled.txt" ]] && grep -q "2.5" "$JAWABAN_DIR/09-pulled.txt"; then
  report_pass 9 "Pull ulang dan eksekusi dari local registry berhasil!"
else
  report_fail 9 "Pastikan localhost:5000/arg-demo:2.5 di-pull dan output-nya ada di jawaban/09-pulled.txt."
fi

# Misi 10
if [[ -f "$JAWABAN_DIR/10-system-df.txt" ]] && grep -qi "Images" "$JAWABAN_DIR/10-system-df.txt" && \
   ! docker inspect dirty-box >/dev/null 2>&1 && ! docker inspect local-registry >/dev/null 2>&1; then
  report_pass 10 "Audit docker system df dan cleanup selesai!"
else
  report_fail 10 "Cek jawaban/10-system-df.txt dan pastikan dirty-box serta local-registry sudah dihapus."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🏆 SELAMAT! Kamu telah menamatkan SELURUH 10 Modul Bootcamp Linux + Docker!" && exit 0
exit 1
