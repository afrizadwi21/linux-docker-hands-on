#!/usr/bin/env bash
set -u

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

PASS_COUNT=0
TOTAL=10

report_pass() { echo "[PASS] Mission $1 - $2"; PASS_COUNT=$((PASS_COUNT + 1)); }
report_fail() { echo "[FAIL] Mission $1 - $2"; }

echo "=========================================================="
echo "  Module 04 Verification: Permissions, Links & Security"
echo "=========================================================="

# Mission 1
P_DEPLOY="$(stat -c '%a' "$LAB_DIR/scripts/deploy.sh" 2>/dev/null || echo '')"
P_KEY="$(stat -c '%a' "$LAB_DIR/secrets/api.key" 2>/dev/null || echo '')"
if [[ "$P_DEPLOY" == "755" && "$P_KEY" == "600" ]]; then
  report_pass 1 "Octal chmod on deploy.sh (755) & api.key (600) verified!"
else
  report_fail 1 "Ensure deploy.sh=755 (now: $P_DEPLOY) and api.key=600 (now: $P_KEY)."
fi

# Mission 2
P_DB="$(stat -c '%a' "$LAB_DIR/secrets/db.pass" 2>/dev/null || echo '')"
if [[ -x "$LAB_DIR/scripts/backup.sh" && "${P_DB: -1}" == "0" ]]; then
  report_pass 2 "Symbolic chmod on backup.sh (+x) & db.pass (o-rwx) verified!"
else
  report_fail 2 "Ensure backup.sh is executable and others permission on db.pass is 0 (now: $P_DB)."
fi

# Mission 3
if [[ -L "$LAB_DIR/links/app-aktif.conf" && -f "$LAB_DIR/links/prod-hard.conf" ]]; then
  INODE_ORIG="$(stat -c '%i' "$LAB_DIR/configs/prod.conf")"
  INODE_HARD="$(stat -c '%i' "$LAB_DIR/links/prod-hard.conf")"
  if [[ "$INODE_ORIG" == "$INODE_HARD" ]]; then
    report_pass 3 "Symbolic link & hard link (matching inode) created!"
  else
    report_fail 3 "prod-hard.conf is not a hard link to configs/prod.conf."
  fi
else
  report_fail 3 "Ensure symlink app-aktif.conf and hard link prod-hard.conf exist under lab/links/."
fi

# Mission 4
if [[ -f "$ANSWERS_DIR/04-id.txt" && -f "$ANSWERS_DIR/04-stat.txt" ]] && grep -q "uid=" "$ANSWERS_DIR/04-id.txt" && grep -q "600" "$ANSWERS_DIR/04-stat.txt"; then
  report_pass 4 "id output and stat api.key (600) saved!"
else
  report_fail 4 "Check answers/04-id.txt and answers/04-stat.txt."
fi

# Mission 5
if [[ -f "$ANSWERS_DIR/05-root.txt" && -f "$ANSWERS_DIR/05-nonroot.txt" ]] && grep -q "root" "$ANSWERS_DIR/05-root.txt" && grep -qw "1000" "$ANSWERS_DIR/05-nonroot.txt"; then
  report_pass 5 "Root vs --user 1000:1000 comparison verified!"
else
  report_fail 5 "Check answers/05-root.txt (root) and answers/05-nonroot.txt (1000)."
fi

# Mission 6
if docker image inspect spacedock-secure:1.0 >/dev/null 2>&1; then
  IMG_USER="$(docker inspect -f '{{.Config.User}}' spacedock-secure:1.0 2>/dev/null || echo '')"
  if [[ "$IMG_USER" == "appuser" ]]; then
    report_pass 6 "spacedock-secure:1.0 built with USER appuser!"
  else
    report_fail 6 "USER in spacedock-secure:1.0 must be 'appuser' (now: '$IMG_USER')."
  fi
else
  report_fail 6 "Image spacedock-secure:1.0 has not been built."
fi

# Mission 7
if [[ -f "$ANSWERS_DIR/07-whoami.txt" && -f "$ANSWERS_DIR/07-denied.txt" ]] && grep -q "appuser" "$ANSWERS_DIR/07-whoami.txt" && grep -qi "denied" "$ANSWERS_DIR/07-denied.txt"; then
  report_pass 7 "Non-root container runs as appuser and is denied writing /root!"
else
  report_fail 7 "Check answers/07-whoami.txt (appuser) and answers/07-denied.txt (Permission denied)."
fi

# Mission 8
if [[ -f "$LAB_DIR/shared-out/hasil.txt" ]] && grep -q "Write OK" "$LAB_DIR/shared-out/hasil.txt"; then
  report_pass 8 "Bind mount permissions fixed and Write OK written!"
else
  report_fail 8 "lab/shared-out/hasil.txt does not contain 'Write OK'."
fi

# Mission 9
RO_RUN="$(docker inspect -f '{{.State.Running}}' ro-box 2>/dev/null || echo 'missing')"
RO_FLAG="$(docker inspect -f '{{.HostConfig.ReadonlyRootfs}}' ro-box 2>/dev/null || echo 'false')"
if [[ "$RO_RUN" == "true" && "$RO_FLAG" == "true" && -f "$ANSWERS_DIR/09-tmpfs.txt" ]] && grep -q "TMPFS_OK" "$ANSWERS_DIR/09-tmpfs.txt"; then
  report_pass 9 "ro-box running with --read-only and --tmpfs /tmp!"
else
  report_fail 9 "Run ro-box with --read-only --tmpfs /tmp and save TMPFS_OK to answers/09-tmpfs.txt."
fi

# Mission 10
if [[ -f "$ANSWERS_DIR/10-audit-user.txt" ]] && grep -q "appuser" "$ANSWERS_DIR/10-audit-user.txt"; then
  report_pass 10 "Image default user audit complete!"
else
  report_fail 10 "answers/10-audit-user.txt missing inspected image user output."
fi

echo "----------------------------------------------------------"
echo "Mission Score: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🚀 Module 04 PASSED 100%!" && exit 0
exit 1
