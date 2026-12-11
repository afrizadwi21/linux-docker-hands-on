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
echo "  Verifikasi Modul 06: Docker Compose Stack"
echo "=========================================================="

# Misi 1
if [[ -f "$LAB_DIR/stack/.env" && -f "$JAWABAN_DIR/01-config.txt" ]] && grep -q "WEB_PORT=8095" "$LAB_DIR/stack/.env" && grep -q "8095" "$JAWABAN_DIR/01-config.txt"; then
  report_pass 1 "File .env dan validasi docker compose config berhasil!"
else
  report_fail 1 "Pastikan lab/stack/.env (WEB_PORT=8095) dan jawaban/01-config.txt valid."
fi

# Misi 2
CY="$LAB_DIR/stack/compose.yaml"
if [[ -f "$CY" ]] && grep -q "nginx:alpine" "$CY" && grep -q "redis:alpine" "$CY" && grep -q "stack-net" "$CY"; then
  report_pass 2 "Definisi service web, cache, dan network stack-net ada di compose.yaml!"
else
  report_fail 2 "Cek compose.yaml untuk service nginx:alpine, redis:alpine, dan network stack-net."
fi

# Misi 3
if [[ -f "$CY" ]] && grep -q "cache-data" "$CY" && grep -q "healthcheck" "$CY" && grep -q "service_healthy" "$CY"; then
  report_pass 3 "Named volume cache-data, healthcheck, dan depends_on terkonfigurasi!"
else
  report_fail 3 "Pastikan compose.yaml memiliki cache-data, healthcheck, dan depends_on condition: service_healthy."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-compose-ps.txt" ]] && grep -q "web" "$JAWABAN_DIR/04-compose-ps.txt" && grep -q "cache" "$JAWABAN_DIR/04-compose-ps.txt"; then
  report_pass 4 "Stack berjalan dan status tercatat di 04-compose-ps.txt!"
else
  report_fail 4 "jawaban/04-compose-ps.txt belum memuat output docker compose ps."
fi

# Misi 5
if [[ -f "$JAWABAN_DIR/05-redis.txt" && -f "$JAWABAN_DIR/05-web.txt" ]] && grep -q "PONG" "$JAWABAN_DIR/05-redis.txt" && grep -qi "Welcome to nginx" "$JAWABAN_DIR/05-web.txt"; then
  report_pass 5 "Koneksi ke Redis (PONG) dan Nginx (8095) berhasil diuji!"
else
  report_fail 5 "Cek jawaban/05-redis.txt (PONG) dan jawaban/05-web.txt (Welcome to nginx)."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-logs.txt" ]] && grep -qi "Ready to accept connections" "$JAWABAN_DIR/06-logs.txt" && grep -qi "nginx" "$JAWABAN_DIR/06-logs.txt"; then
  report_pass 6 "Log service cache dan web berhasil dikumpulkan!"
else
  report_fail 6 "jawaban/06-logs.txt harus memuat log dari service cache dan web."
fi

# Misi 7
if [[ -f "$JAWABAN_DIR/07-redis-data.txt" ]] && grep -q "BERHASIL" "$JAWABAN_DIR/07-redis-data.txt"; then
  report_pass 7 "Key status_misi=BERHASIL berhasil ditulis & dibaca dari Redis!"
else
  report_fail 7 "jawaban/07-redis-data.txt belum berisi BERHASIL."
fi

# Misi 8
if [[ -f "$JAWABAN_DIR/08-after-restart.txt" ]] && grep -q "BERHASIL" "$JAWABAN_DIR/08-after-restart.txt"; then
  report_pass 8 "Data Redis tetap persisten setelah restart!"
else
  report_fail 8 "jawaban/08-after-restart.txt belum berisi BERHASIL setelah restart."
fi

# Misi 9
if [[ -f "$JAWABAN_DIR/09-scale.txt" ]] && [[ "$(grep -c "worker" "$JAWABAN_DIR/09-scale.txt")" -ge 3 ]]; then
  report_pass 9 "Scaling worker=3 tercatat di 09-scale.txt!"
else
  report_fail 9 "jawaban/09-scale.txt harus menunjukkan minimal 3 instance worker."
fi

# Misi 10
WS_LEFT="$(cd "$LAB_DIR/worker-stack" && docker compose ps -q 2>/dev/null | wc -l)"
if [[ "$WS_LEFT" -eq 0 ]]; then
  report_pass 10 "worker-stack berhasil di-teardown bersih!"
else
  report_fail 10 "worker-stack masih memiliki container aktif. Jalankan 'docker compose down -v' di lab/worker-stack."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 06 LULUS 100%!" && exit 0
exit 1
