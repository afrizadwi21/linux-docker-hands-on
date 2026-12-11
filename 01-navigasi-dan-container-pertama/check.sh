#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Tidak bisa terhubung ke Docker daemon."
  exit 1
fi

if [[ ! -d "$LAB_DIR" ]]; then
  echo "[ERROR] Folder lab/ belum ada. Jalankan 'bash setup.sh' terlebih dahulu."
  exit 1
fi

PASS_COUNT=0
TOTAL=12

report_pass() {
  echo "[PASS] Misi $1 - $2"
  PASS_COUNT=$((PASS_COUNT + 1))
}

report_fail() {
  echo "[FAIL] Misi $1 - $2"
}

echo "=========================================================="
echo "  Verifikasi Modul 01: 12 Misi Operasi SpaceDock"
echo "=========================================================="

# Misi 1: 01-identitas.txt (.kode-akses + .koordinat) & 01-arsip-terbesar.txt (ls -lhS)
if [[ ! -f "$JAWABAN_DIR/01-identitas.txt" ]] || \
   ! grep -q "SPACEDOCK-ALPHA-9942" "$JAWABAN_DIR/01-identitas.txt" || \
   ! grep -q "104.55N-22.10E" "$JAWABAN_DIR/01-identitas.txt"; then
  report_fail 1 "Aksi 1a: jawaban/01-identitas.txt harus berisi gabungan .kode-akses dan .koordinat."
elif [[ ! -f "$JAWABAN_DIR/01-arsip-terbesar.txt" ]] || \
     ! grep -q "dump-besar.log" "$JAWABAN_DIR/01-arsip-terbesar.txt" || \
     ! grep -q "20K" "$JAWABAN_DIR/01-arsip-terbesar.txt"; then
  report_fail 1 "Aksi 1b: jawaban/01-arsip-terbesar.txt harus berisi output 'ls -lhS' dari lab/markas/log-arsip/."
else
  report_pass 1 "Hidden files & ukuran arsip terbesar berhasil diperiksa!"
fi

# Misi 2: 02-lokasi-kunci.txt & 02-gudang.txt
EXPECTED_DIR="$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia"
if [[ ! -f "$JAWABAN_DIR/02-lokasi-kunci.txt" ]]; then
  report_fail 2 "Aksi 2a: File jawaban/02-lokasi-kunci.txt belum ditemukan."
elif [[ "$(tr -d '[:space:]' < "$JAWABAN_DIR/02-lokasi-kunci.txt")" != "$EXPECTED_DIR" ]]; then
  report_fail 2 "Aksi 2a: Absolute path di jawaban/02-lokasi-kunci.txt belum tepat."
elif [[ ! -f "$JAWABAN_DIR/02-gudang.txt" ]] || ! grep -q "BateraiCadangan" "$JAWABAN_DIR/02-gudang.txt"; then
  report_fail 2 "Aksi 2b: jawaban/02-gudang.txt belum berisi isi daftar-barang.txt."
else
  report_pass 2 "Navigasi absolute & relative path ke kompartemen dan gudang berhasil!"
fi

# Misi 3: head, tail, wc
if [[ ! -f "$JAWABAN_DIR/03-awal.txt" ]] || ! grep -q "13:01:00Z" "$JAWABAN_DIR/03-awal.txt" || [[ "$(wc -l < "$JAWABAN_DIR/03-awal.txt")" -ne 5 ]]; then
  report_fail 3 "Aksi 3a: jawaban/03-awal.txt harus berisi tepat 5 baris pertama telemetri.log."
elif [[ ! -f "$JAWABAN_DIR/03-akhir.txt" ]] || ! grep -q "13:50:00Z" "$JAWABAN_DIR/03-akhir.txt" || [[ "$(wc -l < "$JAWABAN_DIR/03-akhir.txt")" -ne 5 ]]; then
  report_fail 3 "Aksi 3b: jawaban/03-akhir.txt harus berisi tepat 5 baris terakhir telemetri.log."
elif [[ ! -f "$JAWABAN_DIR/03-statistik.txt" ]] || ! grep -qw "50" "$JAWABAN_DIR/03-statistik.txt" || ! grep -qw "200" "$JAWABAN_DIR/03-statistik.txt"; then
  report_fail 3 "Aksi 3c: jawaban/03-statistik.txt harus berisi jumlah baris (50) dan jumlah kata (200)."
else
  report_pass 3 "Inspeksi awal, akhir, dan statistik telemetri.log berhasil!"
fi

# Misi 4: docker run --rm (kernel & os-release)
if [[ ! -f "$JAWABAN_DIR/04-kernel.txt" ]] || ! grep -q "Linux" "$JAWABAN_DIR/04-kernel.txt"; then
  report_fail 4 "Aksi 4a: jawaban/04-kernel.txt belum berisi output 'uname -s -m' dari Alpine."
elif [[ ! -f "$JAWABAN_DIR/04-os.txt" ]] || ! grep -q "Alpine Linux" "$JAWABAN_DIR/04-os.txt"; then
  report_fail 4 "Aksi 4b: jawaban/04-os.txt belum berisi output '/etc/os-release' dari Alpine."
else
  report_pass 4 "Kedua container uji sekali jalan (--rm) berhasil dijalankan!"
fi

# Misi 5: spacedock-web (8088) & spacedock-docs (8089)
W1_RUN="$(docker inspect -f '{{.State.Running}}' spacedock-web 2>/dev/null || echo 'missing')"
W1_PORT="$(docker port spacedock-web 80/tcp 2>/dev/null || echo '')"
W2_RUN="$(docker inspect -f '{{.State.Running}}' spacedock-docs 2>/dev/null || echo 'missing')"
W2_PORT="$(docker port spacedock-docs 80/tcp 2>/dev/null || echo '')"

if [[ "$W1_RUN" != "true" || "$W1_PORT" != *":8088"* ]]; then
  report_fail 5 "Aksi 5a: Container 'spacedock-web' harus running (nginx:alpine) dengan port 8088:80."
elif [[ "$W2_RUN" != "true" || "$W2_PORT" != *":8089"* ]]; then
  report_fail 5 "Aksi 5b: Container 'spacedock-docs' harus running (nginx:alpine) dengan port 8089:80."
else
  report_pass 5 "Kedua web server ('spacedock-web' & 'spacedock-docs') aktif!"
fi

# Misi 6: kapal-kargo (.manifest-rahasia & jumlah kru 12)
if [[ ! -f "$JAWABAN_DIR/06-manifest.txt" ]] || ! grep -q "MANIFEST-KARGO-SEKTOR-77" "$JAWABAN_DIR/06-manifest.txt"; then
  report_fail 6 "Aksi 6a: jawaban/06-manifest.txt belum berisi isi .manifest-rahasia di /opt/kargo."
elif [[ ! -f "$JAWABAN_DIR/06-jumlah-kru.txt" ]] || ! grep -qw "12" "$JAWABAN_DIR/06-jumlah-kru.txt"; then
  report_fail 6 "Aksi 6b: jawaban/06-jumlah-kru.txt belum berisi jumlah kru yang benar (12)."
else
  report_pass 6 "Manifest dan jumlah kru kapal-kargo berhasil diambil!"
fi

# Misi 7: status.html di spacedock-web & info.html di spacedock-docs
if [[ "$W1_RUN" != "true" || "$W2_RUN" != "true" ]]; then
  report_fail 7 "Pastikan 'spacedock-web' dan 'spacedock-docs' berjalan terlebih dahulu."
else
  S_HTML="$(docker exec spacedock-web cat /usr/share/nginx/html/status.html 2>/dev/null || echo '')"
  I_HTML="$(docker exec spacedock-docs cat /usr/share/nginx/html/info.html 2>/dev/null || echo '')"
  if [[ "$S_HTML" != *"SpaceDock Online - Siap Meluncur!"* ]]; then
    report_fail 7 "Aksi 7a: /usr/share/nginx/html/status.html di 'spacedock-web' belum sesuai."
  elif [[ "$I_HTML" != *"SPACEDOCK-ALPHA-9942"* ]]; then
    report_fail 7 "Aksi 7b: /usr/share/nginx/html/info.html di 'spacedock-docs' harus berisi 'SPACEDOCK-ALPHA-9942'."
  else
    report_pass 7 "Konten HTML berhasil ditanam di kedua web server!"
  fi
fi

# Misi 8: radar-utara & radar-selatan env vars
R1_RUN="$(docker inspect -f '{{.State.Running}}' radar-utara 2>/dev/null || echo 'missing')"
R1_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' radar-utara 2>/dev/null || echo '')"
R2_RUN="$(docker inspect -f '{{.State.Running}}' radar-selatan 2>/dev/null || echo 'missing')"
R2_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' radar-selatan 2>/dev/null || echo '')"

if [[ "$R1_RUN" != "true" ]] || ! grep -q '^SEKTOR=ORION-7$' <<< "$R1_ENV" || ! grep -q '^FREKUENSI=4320$' <<< "$R1_ENV"; then
  report_fail 8 "Aksi 8a: Container 'radar-utara' harus running dengan SEKTOR=ORION-7 dan FREKUENSI=4320."
elif [[ "$R2_RUN" != "true" ]] || ! grep -q '^SEKTOR=VEGA-3$' <<< "$R2_ENV" || ! grep -q '^FREKUENSI=8810$' <<< "$R2_ENV"; then
  report_fail 8 "Aksi 8b: Container 'radar-selatan' harus running dengan SEKTOR=VEGA-3 dan FREKUENSI=8810."
else
  report_pass 8 "Kedua satelit radar aktif dengan environment variable yang tepat!"
fi

# Misi 9: grep SINYAL_DARURAT & jumlah WARN (3)
if [[ ! -f "$JAWABAN_DIR/09-sinyal.txt" ]] || \
   ! grep -q "KOORDINAT-X44-Y89" "$JAWABAN_DIR/09-sinyal.txt" || \
   ! grep -q "BUTUH-BAHAN-BAKAR" "$JAWABAN_DIR/09-sinyal.txt" || \
   grep -q "Telemetri normal" "$JAWABAN_DIR/09-sinyal.txt"; then
  report_fail 9 "Aksi 9a: jawaban/09-sinyal.txt harus berisi tepat 2 baris SINYAL_DARURAT tanpa log INFO."
elif [[ ! -f "$JAWABAN_DIR/09-jumlah-warn.txt" ]] || ! grep -qw "3" "$JAWABAN_DIR/09-jumlah-warn.txt"; then
  report_fail 9 "Aksi 9b: jawaban/09-jumlah-warn.txt harus berisi jumlah baris WARN (3)."
else
  report_pass 9 "Log darurat & jumlah peringatan berhasil disaring dengan grep!"
fi

# Misi 10: gabungan kru teknis + catatan-teknis.txt
if [[ ! -f "$JAWABAN_DIR/10-tim-teknis.txt" ]] || \
   ! grep -q "Teknisi Andi" "$JAWABAN_DIR/10-tim-teknis.txt" || \
   ! grep -q "Mesin Eko" "$JAWABAN_DIR/10-tim-teknis.txt" || \
   ! grep -q "HOST-NOTE" "$JAWABAN_DIR/10-tim-teknis.txt"; then
  report_fail 10 "jawaban/10-tim-teknis.txt harus menggabungkan kru Teknisi/Mesin dari container dan catatan-teknis.txt dari host."
else
  report_pass 10 "Data container dan data host berhasil digabungkan!"
fi

# Misi 11: 11-ps-aktif.txt & 11-ip-web.txt
EXPECTED_IP="$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' spacedock-web 2>/dev/null || echo '')"
if [[ ! -f "$JAWABAN_DIR/11-ps-aktif.txt" ]] || ! grep -q "spacedock-web" "$JAWABAN_DIR/11-ps-aktif.txt"; then
  report_fail 11 "Aksi 11a: jawaban/11-ps-aktif.txt harus berisi output 'docker ps'."
elif [[ ! -f "$JAWABAN_DIR/11-ip-web.txt" ]] || [[ -z "$EXPECTED_IP" ]] || ! grep -q "$EXPECTED_IP" "$JAWABAN_DIR/11-ip-web.txt"; then
  report_fail 11 "Aksi 11b: jawaban/11-ip-web.txt harus berisi IP Address container 'spacedock-web' ($EXPECTED_IP)."
else
  report_pass 11 "Inspeksi daftar container dan IP internal berhasil!"
fi

# Misi 12: debris-1 & debris-2 terhapus, mesin-cadangan running
M_RUN="$(docker inspect -f '{{.State.Running}}' mesin-cadangan 2>/dev/null || echo 'missing')"
if docker inspect debris-1 >/dev/null 2>&1 || docker inspect debris-2 >/dev/null 2>&1; then
  report_fail 12 "Aksi 12a: Container 'debris-1' dan 'debris-2' harus dihapus sampai hilang dari 'docker ps -a'."
elif [[ "$M_RUN" != "true" ]]; then
  report_fail 12 "Aksi 12b: Container 'mesin-cadangan' harus dinyalakan kembali dengan 'docker start mesin-cadangan'."
else
  report_pass 12 "Debris dibersihkan dan mesin-cadangan berhasil dinyalakan!"
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
if [[ "$PASS_COUNT" -eq "$TOTAL" ]]; then
  echo "🚀 SEMPURNA! Semua 12 Misi (26+ aksi) Modul 01 LULUS!"
  exit 0
else
  echo "Masih ada misi yang belum PASS. Cek detail di atas dan lanjutkan!"
  exit 1
fi
