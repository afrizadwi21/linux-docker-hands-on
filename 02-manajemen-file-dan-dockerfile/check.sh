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
echo "  Verifikasi Modul 02: Manajemen File & Dockerfile"
echo "=========================================================="

# Misi 1
if [[ -d "$LAB_DIR/proyek-web/src/assets" && -d "$LAB_DIR/proyek-web/config" && -d "$LAB_DIR/proyek-web/logs" && -d "$LAB_DIR/proyek-web/arsip" && -f "$LAB_DIR/proyek-web/config/db.env" ]]; then
  if [[ -f "$LAB_DIR/proyek-web/config/app.env" || -f "$LAB_DIR/proyek-web/config/prod.env" ]]; then
    report_pass 1 "Struktur folder proyek-web dan file .env awal lengkap!"
  else
    report_fail 1 "File app.env (atau prod.env setelah Misi 3) tidak ditemukan di config/."
  fi
else
  report_fail 1 "Struktur folder proyek-web atau db.env belum lengkap."
fi

# Misi 2
if [[ -f "$LAB_DIR/template/index.html" && -f "$LAB_DIR/template/aset-bawaan/logo.txt" && -f "$LAB_DIR/proyek-web/src/index.html" && -f "$LAB_DIR/proyek-web/src/assets/aset-bawaan/logo.txt" ]]; then
  report_pass 2 "Template berhasil disalin (copy) dan sumber tetap utuh!"
else
  report_fail 2 "Pastikan index.html dan aset-bawaan/ disalin ke proyek-web/src/ tanpa menghapus template/."
fi

# Misi 3
if [[ ! -f "$LAB_DIR/inbox/draft-readme.txt" && -f "$LAB_DIR/proyek-web/README.md" && ! -f "$LAB_DIR/proyek-web/config/app.env" && -f "$LAB_DIR/proyek-web/config/prod.env" ]]; then
  report_pass 3 "Pindah & rename README.md serta prod.env berhasil!"
else
  report_fail 3 "Pastikan draft-readme.txt -> proyek-web/README.md dan app.env -> prod.env."
fi

# Misi 4
if [[ ! -f "$LAB_DIR/inbox/app.log" && ! -f "$LAB_DIR/inbox/error.log" && -f "$LAB_DIR/proyek-web/logs/app.log" && -f "$LAB_DIR/proyek-web/logs/error.log" && -f "$LAB_DIR/proyek-web/src/assets/img_1.png" && -f "$LAB_DIR/proyek-web/src/assets/img_3.png" && -f "$LAB_DIR/inbox/img_10.png" ]]; then
  report_pass 4 "Pemindahan massal dengan wildcards (* dan ?) tepat sasaran!"
else
  report_fail 4 "Cek pemindahan *.log ke logs/ dan img_?.png (tanpa img_10.png) ke src/assets/."
fi

# Misi 5
if [[ ! -f "$LAB_DIR/inbox/temp_a.tmp" && ! -f "$LAB_DIR/inbox/temp_b.tmp" && ! -d "$LAB_DIR/folder-rusak" ]]; then
  report_pass 5 "File temp_*.tmp dan folder-rusak berhasil dibersihkan!"
else
  report_fail 5 "Pastikan semua temp_*.tmp dan folder-rusak/ sudah terhapus."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-images.txt" ]] && grep -q "busybox" "$JAWABAN_DIR/06-images.txt"; then
  report_pass 6 "Daftar docker images dengan busybox berhasil dicatat!"
else
  report_fail 6 "jawaban/06-images.txt belum memuat output 'docker images' dengan busybox."
fi

# Misi 7
DF="$LAB_DIR/proyek-web/Dockerfile"
if [[ -f "$DF" ]] && grep -qi "FROM nginx:alpine" "$DF" && grep -qi "APP_ENV=staging" "$DF" && grep -qi "COPY" "$DF"; then
  report_pass 7 "Dockerfile proyek-web valid!"
else
  report_fail 7 "Cek isi lab/proyek-web/Dockerfile (FROM nginx:alpine, ENV APP_ENV=staging, COPY src/)."
fi

# Misi 8
APP_RUN="$(docker inspect -f '{{.State.Running}}' app-v1 2>/dev/null || echo 'missing')"
APP_PORT="$(docker port app-v1 80/tcp 2>/dev/null || echo '')"
if docker image inspect spacedock-app:v1 >/dev/null 2>&1 && [[ "$APP_RUN" == "true" && "$APP_PORT" == *":8091"* ]]; then
  report_pass 8 "Image spacedock-app:v1 terbuild dan container app-v1 aktif di port 8091!"
else
  report_fail 8 "Pastikan image spacedock-app:v1 terbuild dan container app-v1 berjalan di port 8091:80."
fi

# Misi 9
if docker image inspect spacedock-cli:1.0 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/09-cli.txt" ]] && grep -q "CLI_TOOL_READY" "$JAWABAN_DIR/09-cli.txt" && grep -qi "curl" "$JAWABAN_DIR/09-cli.txt"; then
  report_pass 9 "Image spacedock-cli:1.0 berhasil dibuat dan dijalankan!"
else
  report_fail 9 "Pastikan spacedock-cli:1.0 terbuild dan outputnya disimpan ke jawaban/09-cli.txt."
fi

# Misi 10
if docker image inspect spacedock-app:latest >/dev/null 2>&1 && ! docker image inspect busybox:latest >/dev/null 2>&1; then
  report_pass 10 "Tagging spacedock-app:latest dan penghapusan busybox:latest berhasil!"
else
  report_fail 10 "Pastikan spacedock-app:latest sudah ditag dan busybox:latest sudah dihapus."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 02 LULUS 100%!" && exit 0
exit 1
