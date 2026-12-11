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
echo "  Verifikasi Modul 09: Linux Sysadmin & Networking"
echo "=========================================================="

# Misi 1
if [[ -f "$JAWABAN_DIR/01-salinan.conf" && -f "$JAWABAN_DIR/01-diff.txt" ]] && \
   grep -q "MODE=staging" "$JAWABAN_DIR/01-salinan.conf" && grep -q "production" "$JAWABAN_DIR/01-diff.txt"; then
  report_pass 1 "tee dan diff v1.conf vs v2.conf berhasil!"
else
  report_fail 1 "Cek jawaban/01-salinan.conf dan jawaban/01-diff.txt."
fi

# Misi 2
if [[ -f "$JAWABAN_DIR/02-token.txt" ]] && grep -q "TOKEN-PRO-99" "$JAWABAN_DIR/02-token.txt"; then
  report_pass 2 "Export environment variable ke sub-shell berhasil!"
else
  report_fail 2 "jawaban/02-token.txt belum berisi TOKEN-PRO-99."
fi

# Misi 3
if [[ -f "$JAWABAN_DIR/03-chown.txt" ]] && grep -q "operator" "$JAWABAN_DIR/03-chown.txt" && grep -q "devops" "$JAWABAN_DIR/03-chown.txt"; then
  report_pass 3 "Pembuatan user/group dan chown /opt/deploy di sysadmin-box berhasil!"
else
  report_fail 3 "jawaban/03-chown.txt belum menunjukkan kepemilikan operator:devops pada /opt/deploy."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-ram.txt" && -f "$JAWABAN_DIR/04-uptime.txt" ]] && \
   grep -qi "Mem:" "$JAWABAN_DIR/04-ram.txt" && grep -qi "load average" "$JAWABAN_DIR/04-uptime.txt"; then
  report_pass 4 "Monitoring RAM (free -h) dan uptime berhasil!"
else
  report_fail 4 "Cek jawaban/04-ram.txt dan jawaban/04-uptime.txt."
fi

# Misi 5
if [[ -f "$JAWABAN_DIR/05-port.txt" && -f "$JAWABAN_DIR/05-ip.txt" ]] && \
   grep -q "8097" "$JAWABAN_DIR/05-port.txt" && grep -q "127.0.0.1" "$JAWABAN_DIR/05-ip.txt"; then
  report_pass 5 "Inspeksi port 8097 dan interface jaringan berhasil!"
else
  report_fail 5 "Cek jawaban/05-port.txt (8097) dan jawaban/05-ip.txt."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-header.txt" && -f "$JAWABAN_DIR/06-status.txt" ]] && \
   grep -qi "HTTP/" "$JAWABAN_DIR/06-header.txt" && grep -qw "200" "$JAWABAN_DIR/06-status.txt"; then
  report_pass 6 "Inspeksi HTTP header dan status code 200 berhasil!"
else
  report_fail 6 "Cek jawaban/06-header.txt (HTTP/) dan jawaban/06-status.txt (200)."
fi

# Misi 7
if [[ -f "$JAWABAN_DIR/07-nginx.conf" ]] && grep -q "worker_processes" "$JAWABAN_DIR/07-nginx.conf"; then
  report_pass 7 "Penyalinan file container <-> host (docker cp) berhasil!"
else
  report_fail 7 "jawaban/07-nginx.conf belum berisi konfigurasi nginx.conf dari net-target."
fi

# Misi 8
if [[ -f "$JAWABAN_DIR/08-ping.txt" && -f "$JAWABAN_DIR/08-dns.txt" ]] && \
   grep -q "2 packets transmitted" "$JAWABAN_DIR/08-ping.txt" && grep -q "127.0.0.1" "$JAWABAN_DIR/08-dns.txt"; then
  report_pass 8 "Uji ping (2 paket) dan resolusi localhost berhasil!"
else
  report_fail 8 "Cek jawaban/08-ping.txt dan jawaban/08-dns.txt."
fi

# Misi 9
if [[ -f "$JAWABAN_DIR/09-jq.txt" ]] && grep -qi "jq-" "$JAWABAN_DIR/09-jq.txt"; then
  report_pass 9 "Instalasi dan pengujian paket jq di sysadmin-box berhasil!"
else
  report_fail 9 "jawaban/09-jq.txt belum berisi versi jq."
fi

# Misi 10
if [[ -f "$JAWABAN_DIR/10-passwd.txt" ]] && grep -q "operator:" "$JAWABAN_DIR/10-passwd.txt" && ! docker inspect net-target >/dev/null 2>&1; then
  report_pass 10 "Audit /etc/passwd dan cleanup net-target selesai!"
else
  report_fail 10 "Cek jawaban/10-passwd.txt (operator) dan pastikan net-target sudah dihapus."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 09 LULUS 100%!" && exit 0
exit 1
