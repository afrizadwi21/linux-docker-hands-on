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
echo "  Verifikasi Modul 05: Proses, Arsip & Docker Network"
echo "=========================================================="

# Misi 1
if [[ -f "$JAWABAN_DIR/01-project.tar.gz" ]] && [[ -n "$(find "$LAB_DIR/extracted-tar" -name 'main.py' 2>/dev/null)" ]]; then
  report_pass 1 "Arsip tar.gz dibuat dan diekstrak ke extracted-tar/!"
else
  report_fail 1 "Pastikan jawaban/01-project.tar.gz ada dan sudah diekstrak ke lab/extracted-tar/."
fi

# Misi 2
if [[ -f "$JAWABAN_DIR/02-assets.zip" ]] && [[ -n "$(find "$LAB_DIR/extracted-zip" -name 'icon.svg' 2>/dev/null)" ]]; then
  report_pass 2 "Arsip zip dibuat dan diekstrak ke extracted-zip/!"
else
  report_fail 2 "Pastikan jawaban/02-assets.zip ada dan sudah diekstrak ke lab/extracted-zip/."
fi

# Misi 3
if [[ -f "$JAWABAN_DIR/03-df.txt" && -f "$JAWABAN_DIR/03-du.txt" ]] && grep -qi "Filesystem" "$JAWABAN_DIR/03-df.txt" && grep -q "project" "$JAWABAN_DIR/03-du.txt"; then
  report_pass 3 "Monitoring disk df -h dan du -sh tercatat!"
else
  report_fail 3 "Cek jawaban/03-df.txt dan jawaban/03-du.txt."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-pid.txt" ]] && [[ -n "$(tr -d '[:space:]' < "$JAWABAN_DIR/04-pid.txt")" ]] && ! pgrep -f "sleep 9876" >/dev/null 2>&1; then
  report_pass 4 "PID sleep 9876 tercatat dan proses berhasil dihentikan dengan kill!"
else
  report_fail 4 "Pastikan PID tercatat di jawaban/04-pid.txt dan proses 'sleep 9876' sudah di-kill."
fi

# Misi 5
if docker network inspect net-backend >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/05-networks.txt" ]] && grep -q "net-backend" "$JAWABAN_DIR/05-networks.txt" && grep -q "net-frontend" "$JAWABAN_DIR/05-networks.txt"; then
  report_pass 5 "Custom networks dibuat dan tercatat!"
else
  report_fail 5 "Pastikan net-backend ada dan kedua network tercatat di jawaban/05-networks.txt."
fi

# Misi 6
if [[ -f "$JAWABAN_DIR/06-dns-ok.txt" ]] && grep -qi "Welcome to nginx" "$JAWABAN_DIR/06-dns-ok.txt"; then
  report_pass 6 "Resolusi DNS antar-container di net-backend berhasil!"
else
  report_fail 6 "jawaban/06-dns-ok.txt belum berisi halaman Nginx dari http://api-server."
fi

# Misi 7
if [[ -f "$JAWABAN_DIR/07-isolasi.txt" ]] && [[ -s "$JAWABAN_DIR/07-isolasi.txt" ]]; then
  report_pass 7 "Isolasi antar-network terbukti dan tercatat!"
else
  report_fail 7 "jawaban/07-isolasi.txt belum berisi error kegagalan akses antar-network."
fi

# Misi 8
if [[ -f "$JAWABAN_DIR/08-limits.txt" ]] && grep -q "134217728" "$JAWABAN_DIR/08-limits.txt"; then
  report_pass 8 "Resource limit --memory=128m (134217728 bytes) terverifikasi!"
else
  report_fail 8 "jawaban/08-limits.txt belum berisi 134217728 dari docker inspect worker-terbatas."
fi

# Misi 9
if [[ -f "$JAWABAN_DIR/09-top.txt" && -f "$JAWABAN_DIR/09-stats.txt" ]] && grep -qi "nginx" "$JAWABAN_DIR/09-top.txt" && grep -q "api-server" "$JAWABAN_DIR/09-stats.txt"; then
  report_pass 9 "Output docker top dan docker stats berhasil disimpan!"
else
  report_fail 9 "Cek jawaban/09-top.txt dan jawaban/09-stats.txt."
fi

# Misi 10
if ! docker inspect proxy-bridge >/dev/null 2>&1 && ! docker inspect worker-terbatas >/dev/null 2>&1 && ! docker network inspect net-frontend >/dev/null 2>&1; then
  report_pass 10 "Cleanup proxy-bridge, worker-terbatas, dan net-frontend selesai!"
else
  report_fail 10 "Pastikan proxy-bridge, worker-terbatas, dan net-frontend sudah dihapus."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 05 LULUS 100%!" && exit 0
exit 1
