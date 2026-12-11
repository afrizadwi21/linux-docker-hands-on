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
echo "  Verifikasi Modul 04: Permission, Links & Security"
echo "=========================================================="

# Misi 1
P_DEPLOY="$(stat -c '%a' "$LAB_DIR/scripts/deploy.sh" 2>/dev/null || echo '')"
P_KEY="$(stat -c '%a' "$LAB_DIR/secrets/api.key" 2>/dev/null || echo '')"
if [[ "$P_DEPLOY" == "755" && "$P_KEY" == "600" ]]; then
  report_pass 1 "chmod oktal deploy.sh (755) & api.key (600) tepat!"
else
  report_fail 1 "Pastikan deploy.sh=755 (sekarang: $P_DEPLOY) dan api.key=600 (sekarang: $P_KEY)."
fi

# Misi 2
P_DB="$(stat -c '%a' "$LAB_DIR/secrets/db.pass" 2>/dev/null || echo '')"
if [[ -x "$LAB_DIR/scripts/backup.sh" && "${P_DB: -1}" == "0" ]]; then
  report_pass 2 "chmod simbolik backup.sh (+x) & db.pass (o-rwx) tepat!"
else
  report_fail 2 "Pastikan backup.sh executable dan others pada db.pass bernilai 0 (sekarang: $P_DB)."
fi

# Misi 3
if [[ -L "$LAB_DIR/links/app-aktif.conf" && -f "$LAB_DIR/links/prod-hard.conf" ]]; then
  INODE_ORIG="$(stat -c '%i' "$LAB_DIR/configs/prod.conf")"
  INODE_HARD="$(stat -c '%i' "$LAB_DIR/links/prod-hard.conf")"
  if [[ "$INODE_ORIG" == "$INODE_HARD" ]]; then
    report_pass 3 "Symbolic link & hard link (inode sama) berhasil dibuat!"
  else
    report_fail 3 "prod-hard.conf bukan hard link ke configs/prod.conf."
  fi
else
  report_fail 3 "Pastikan symlink app-aktif.conf dan hard link prod-hard.conf ada di lab/links/."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-id.txt" && -f "$JAWABAN_DIR/04-stat.txt" ]] && grep -q "uid=" "$JAWABAN_DIR/04-id.txt" && grep -q "600" "$JAWABAN_DIR/04-stat.txt"; then
  report_pass 4 "Output id dan stat api.key (600) berhasil disimpan!"
else
  report_fail 4 "Cek jawaban/04-id.txt dan jawaban/04-stat.txt."
fi

# Misi 5
if [[ -f "$JAWABAN_DIR/05-root.txt" && -f "$JAWABAN_DIR/05-nonroot.txt" ]] && grep -q "root" "$JAWABAN_DIR/05-root.txt" && grep -qw "1000" "$JAWABAN_DIR/05-nonroot.txt"; then
  report_pass 5 "Perbandingan container root vs --user 1000:1000 berhasil!"
else
  report_fail 5 "Cek jawaban/05-root.txt (root) dan jawaban/05-nonroot.txt (1000)."
fi

# Misi 6
if docker image inspect spacedock-secure:1.0 >/dev/null 2>&1; then
  IMG_USER="$(docker inspect -f '{{.Config.User}}' spacedock-secure:1.0 2>/dev/null || echo '')"
  if [[ "$IMG_USER" == "appuser" ]]; then
    report_pass 6 "Image spacedock-secure:1.0 terbuild dengan USER appuser!"
  else
    report_fail 6 "USER pada spacedock-secure:1.0 harus 'appuser' (sekarang: '$IMG_USER')."
  fi
else
  report_fail 6 "Image spacedock-secure:1.0 belum dibuild."
fi

# Misi 7
if [[ -f "$JAWABAN_DIR/07-whoami.txt" && -f "$JAWABAN_DIR/07-denied.txt" ]] && grep -q "appuser" "$JAWABAN_DIR/07-whoami.txt" && grep -qi "denied" "$JAWABAN_DIR/07-denied.txt"; then
  report_pass 7 "Container non-root terbukti berjalan sebagai appuser dan ditolak menulis /root!"
else
  report_fail 7 "Cek jawaban/07-whoami.txt (appuser) dan jawaban/07-denied.txt (Permission denied)."
fi

# Misi 8
if [[ -f "$LAB_DIR/shared-out/hasil.txt" ]] && grep -q "Write OK" "$LAB_DIR/shared-out/hasil.txt"; then
  report_pass 8 "Permission bind mount lab/shared-out berhasil diperbaiki dan ditulisi!"
else
  report_fail 8 "File lab/shared-out/hasil.txt belum berisi 'Write OK'."
fi

# Misi 9
RO_RUN="$(docker inspect -f '{{.State.Running}}' ro-box 2>/dev/null || echo 'missing')"
RO_FLAG="$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' ro-box 2>/dev/null || echo 'false')"
if [[ "$RO_RUN" == "true" && "$RO_FLAG" == "true" && -f "$JAWABAN_DIR/09-tmpfs.txt" ]] && grep -q "TMPFS_OK" "$JAWABAN_DIR/09-tmpfs.txt"; then
  report_pass 9 "Container ro-box aktif dengan --read-only dan --tmpfs /tmp!"
else
  report_fail 9 "Pastikan ro-box running dengan --read-only --tmpfs /tmp dan jawaban/09-tmpfs.txt berisi TMPFS_OK."
fi

# Misi 10
if [[ -f "$JAWABAN_DIR/10-audit-user.txt" ]] && grep -q "appuser" "$JAWABAN_DIR/10-audit-user.txt"; then
  report_pass 10 "Audit user default image selesai!"
else
  report_fail 10 "jawaban/10-audit-user.txt belum berisi hasil docker inspect user image."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Modul 04 LULUS 100%!" && exit 0
exit 1
