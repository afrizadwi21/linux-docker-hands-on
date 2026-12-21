#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Cannot connect to Docker daemon."
  exit 1
fi

if [[ ! -d "$LAB_DIR" ]]; then
  echo "[ERROR] lab/ directory not found. Run 'bash setup.sh' first."
  exit 1
fi

PASS_COUNT=0
TOTAL=12

report_pass() {
  echo "[PASS] Mission $1 - $2"
  PASS_COUNT=$((PASS_COUNT + 1))
}

report_fail() {
  echo "[FAIL] Mission $1 - $2"
}

echo "=========================================================="
echo "  Module 01 Verification: Operation SpaceDock"
echo "=========================================================="

# Mission 1
if [[ ! -f "$ANSWERS_DIR/01-identitas.txt" ]] || \
   ! grep -q "SPACEDOCK-ALPHA-9942" "$ANSWERS_DIR/01-identitas.txt" || \
   ! grep -q "104.55N-22.10E" "$ANSWERS_DIR/01-identitas.txt"; then
  report_fail 1 "Task 1a: answers/01-identitas.txt must combine .kode-akses and .koordinat."
elif [[ ! -f "$ANSWERS_DIR/01-arsip-terbesar.txt" ]] || \
     ! grep -q "dump-besar.log" "$ANSWERS_DIR/01-arsip-terbesar.txt" || \
     ! grep -q "20K" "$ANSWERS_DIR/01-arsip-terbesar.txt"; then
  report_fail 1 "Task 1b: answers/01-arsip-terbesar.txt must contain human-readable size-sorted listing of lab/markas/log-arsip/."
else
  report_pass 1 "Hidden files & largest archive size verified!"
fi

# Mission 2
EXPECTED_DIR="$(realpath -m "$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia")"
ACTUAL_DIR=""
if [[ -f "$ANSWERS_DIR/02-lokasi-kunci.txt" ]]; then
  RAW_ANS="$(tr -d '[:space:]' < "$ANSWERS_DIR/02-lokasi-kunci.txt")"
  [[ -n "$RAW_ANS" ]] && ACTUAL_DIR="$(realpath -m "$RAW_ANS" 2>/dev/null || echo "$RAW_ANS")"
fi
if [[ ! -f "$ANSWERS_DIR/02-lokasi-kunci.txt" ]]; then
  report_fail 2 "Task 2a: answers/02-lokasi-kunci.txt not found."
elif [[ "$ACTUAL_DIR" != "$EXPECTED_DIR" ]]; then
  report_fail 2 "Task 2a: Absolute path in answers/02-lokasi-kunci.txt is incorrect."
elif [[ ! -f "$ANSWERS_DIR/02-gudang.txt" ]] || ! grep -q "BateraiCadangan" "$ANSWERS_DIR/02-gudang.txt"; then
  report_fail 2 "Task 2b: answers/02-gudang.txt does not contain daftar-barang.txt contents."
else
  report_pass 2 "Absolute & relative path navigation verified!"
fi

# Mission 3
if [[ ! -f "$ANSWERS_DIR/03-awal.txt" ]] || ! grep -q "13:01:00Z" "$ANSWERS_DIR/03-awal.txt" || [[ "$(wc -l < "$ANSWERS_DIR/03-awal.txt")" -ne 5 ]]; then
  report_fail 3 "Task 3a: answers/03-awal.txt must contain exactly the first 5 lines of telemetri.log."
elif [[ ! -f "$ANSWERS_DIR/03-akhir.txt" ]] || ! grep -q "13:50:00Z" "$ANSWERS_DIR/03-akhir.txt" || [[ "$(wc -l < "$ANSWERS_DIR/03-akhir.txt")" -ne 5 ]]; then
  report_fail 3 "Task 3b: answers/03-akhir.txt must contain exactly the last 5 lines of telemetri.log."
elif [[ ! -f "$ANSWERS_DIR/03-statistik.txt" ]] || ! grep -qw "50" "$ANSWERS_DIR/03-statistik.txt" || ! grep -qw "200" "$ANSWERS_DIR/03-statistik.txt"; then
  report_fail 3 "Task 3c: answers/03-statistik.txt must contain line count (50) and word count (200)."
else
  report_pass 3 "Log head, tail, and text statistics verified!"
fi

# Mission 4
if [[ ! -f "$ANSWERS_DIR/04-kernel.txt" ]] || ! grep -q "Linux" "$ANSWERS_DIR/04-kernel.txt"; then
  report_fail 4 "Task 4a: answers/04-kernel.txt missing 'uname -s -m' output from Alpine."
elif [[ ! -f "$ANSWERS_DIR/04-os.txt" ]] || ! grep -q "Alpine Linux" "$ANSWERS_DIR/04-os.txt"; then
  report_fail 4 "Task 4b: answers/04-os.txt missing '/etc/os-release' output from Alpine."
else
  report_pass 4 "Both ephemeral containers executed successfully!"
fi

# Mission 5
W1_RUN="$(docker inspect -f '{{.State.Running}}' spacedock-web 2>/dev/null || echo 'missing')"
W1_PORT="$(docker port spacedock-web 80/tcp 2>/dev/null || echo '')"
W2_RUN="$(docker inspect -f '{{.State.Running}}' spacedock-docs 2>/dev/null || echo 'missing')"
W2_PORT="$(docker port spacedock-docs 80/tcp 2>/dev/null || echo '')"

if [[ "$W1_RUN" != "true" || "$W1_PORT" != *":8088"* ]]; then
  report_fail 5 "Task 5a: 'spacedock-web' must be running (nginx:alpine) on port 8088:80."
elif [[ "$W2_RUN" != "true" || "$W2_PORT" != *":8089"* ]]; then
  report_fail 5 "Task 5b: 'spacedock-docs' must be running (nginx:alpine) on port 8089:80."
else
  report_pass 5 "Both web servers ('spacedock-web' & 'spacedock-docs') are active!"
fi

# Mission 6
if [[ ! -f "$ANSWERS_DIR/06-manifest.txt" ]] || ! grep -q "MANIFEST-KARGO-SEKTOR-77" "$ANSWERS_DIR/06-manifest.txt"; then
  report_fail 6 "Task 6a: answers/06-manifest.txt missing contents of hidden file in /opt/kargo."
elif [[ ! -f "$ANSWERS_DIR/06-jumlah-kru.txt" ]] || ! grep -qw "12" "$ANSWERS_DIR/06-jumlah-kru.txt"; then
  report_fail 6 "Task 6b: answers/06-jumlah-kru.txt must contain crew count (12)."
else
  report_pass 6 "Cargo manifest and crew count retrieved!"
fi

# Mission 7
if [[ "$W1_RUN" != "true" || "$W2_RUN" != "true" ]]; then
  report_fail 7 "Ensure 'spacedock-web' and 'spacedock-docs' are running first."
else
  S_HTML="$(docker exec spacedock-web cat /usr/share/nginx/html/status.html 2>/dev/null || echo '')"
  I_HTML="$(docker exec spacedock-docs cat /usr/share/nginx/html/info.html 2>/dev/null || echo '')"
  if [[ "$S_HTML" != *"SpaceDock Online - Siap Meluncur!"* ]]; then
    report_fail 7 "Task 7a: /usr/share/nginx/html/status.html in 'spacedock-web' is missing expected text."
  elif [[ "$I_HTML" != *"SPACEDOCK-ALPHA-9942"* ]]; then
    report_fail 7 "Task 7b: /usr/share/nginx/html/info.html in 'spacedock-docs' must contain 'SPACEDOCK-ALPHA-9942'."
  else
    report_pass 7 "HTML content deployed to both web servers!"
  fi
fi

# Mission 8
R1_RUN="$(docker inspect -f '{{.State.Running}}' radar-utara 2>/dev/null || echo 'missing')"
R1_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' radar-utara 2>/dev/null || echo '')"
R2_RUN="$(docker inspect -f '{{.State.Running}}' radar-selatan 2>/dev/null || echo 'missing')"
R2_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' radar-selatan 2>/dev/null || echo '')"

if [[ "$R1_RUN" != "true" ]] || ! grep -q '^SEKTOR=ORION-7$' <<< "$R1_ENV" || ! grep -q '^FREKUENSI=4320$' <<< "$R1_ENV"; then
  report_fail 8 "Task 8a: 'radar-utara' must be running with SEKTOR=ORION-7 and FREKUENSI=4320."
elif [[ "$R2_RUN" != "true" ]] || ! grep -q '^SEKTOR=VEGA-3$' <<< "$R2_ENV" || ! grep -q '^FREKUENSI=8810$' <<< "$R2_ENV"; then
  report_fail 8 "Task 8b: 'radar-selatan' must be running with SEKTOR=VEGA-3 and FREKUENSI=8810."
else
  report_pass 8 "Both radar satellites active with configured env vars!"
fi

# Mission 9
if [[ ! -f "$ANSWERS_DIR/09-sinyal.txt" ]] || \
   ! grep -q "KOORDINAT-X44-Y89" "$ANSWERS_DIR/09-sinyal.txt" || \
   ! grep -q "BUTUH-BAHAN-BAKAR" "$ANSWERS_DIR/09-sinyal.txt" || \
   grep -q "Normal telemetry" "$ANSWERS_DIR/09-sinyal.txt"; then
  report_fail 9 "Task 9a: answers/09-sinyal.txt must contain only the 2 SINYAL_DARURAT lines."
elif [[ ! -f "$ANSWERS_DIR/09-jumlah-warn.txt" ]] || ! grep -qw "3" "$ANSWERS_DIR/09-jumlah-warn.txt"; then
  report_fail 9 "Task 9b: answers/09-jumlah-warn.txt must contain the WARN line count (3)."
else
  report_pass 9 "Emergency signals and warning count filtered!"
fi

# Mission 10
if [[ ! -f "$ANSWERS_DIR/10-tim-teknis.txt" ]] || \
   ! grep -q "Teknisi Andi" "$ANSWERS_DIR/10-tim-teknis.txt" || \
   ! grep -q "Mesin Eko" "$ANSWERS_DIR/10-tim-teknis.txt" || \
   ! grep -q "HOST-NOTE" "$ANSWERS_DIR/10-tim-teknis.txt"; then
  report_fail 10 "answers/10-tim-teknis.txt must combine Teknisi/Mesin crew from container and catatan-teknis.txt from host."
else
  report_pass 10 "Container and host data merged successfully!"
fi

# Mission 11
EXPECTED_IP="$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' spacedock-web 2>/dev/null || echo '')"
if [[ ! -f "$ANSWERS_DIR/11-ps-aktif.txt" ]] || ! grep -q "spacedock-web" "$ANSWERS_DIR/11-ps-aktif.txt"; then
  report_fail 11 "Task 11a: answers/11-ps-aktif.txt missing running container list."
elif [[ ! -f "$ANSWERS_DIR/11-ip-web.txt" ]] || [[ -z "$EXPECTED_IP" ]] || ! grep -q "$EXPECTED_IP" "$ANSWERS_DIR/11-ip-web.txt"; then
  report_fail 11 "Task 11b: answers/11-ip-web.txt must contain spacedock-web IP ($EXPECTED_IP)."
else
  report_pass 11 "Running containers and internal IP inspected!"
fi

# Mission 12
M_RUN="$(docker inspect -f '{{.State.Running}}' mesin-cadangan 2>/dev/null || echo 'missing')"
if docker inspect debris-1 >/dev/null 2>&1 || docker inspect debris-2 >/dev/null 2>&1; then
  report_fail 12 "Task 12a: 'debris-1' and 'debris-2' must be stopped and removed."
elif [[ "$M_RUN" != "true" ]]; then
  report_fail 12 "Task 12b: 'mesin-cadangan' must be started and running."
else
  report_pass 12 "Debris cleaned up and backup engine started!"
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
if [[ "$PASS_COUNT" -eq "$TOTAL" ]]; then
  echo "🚀 PERFECT! Module 01 (12 Missions) PASSED 100%!"
  exit 0
else
  echo "Some missions are not yet PASS. Check details above and retry!"
  exit 1
fi
