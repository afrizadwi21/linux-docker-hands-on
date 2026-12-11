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
echo "  Verifikasi Modul 08: Production & Troubleshooting"
echo "=========================================================="

# Misi 1
if docker image inspect app-bersih:1.0 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/01-ls-app.txt" ]] && \
   grep -q "app.js" "$JAWABAN_DIR/01-ls-app.txt" && ! grep -q "node_modules" "$JAWABAN_DIR/01-ls-app.txt" && ! grep -q "secrets" "$JAWABAN_DIR/01-ls-app.txt"; then
  report_pass 1 ".dockerignore berhasil menyaring node_modules, .git, secrets, dan *.log!"
else
  report_fail 1 "Pastikan .dockerignore bekerja dan jawaban/01-ls-app.txt tidak mengandung node_modules/secrets."
fi

# Misi 2
if docker image inspect app-multi:1.0 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/02-size.txt" ]] && \
   grep -qi "AS builder" "$LAB_DIR/multi-stage/Dockerfile" && grep -q "COPY --from=builder" "$LAB_DIR/multi-stage/Dockerfile"; then
  report_pass 2 "Multi-stage Dockerfile app-multi:1.0 berhasil dibuat!"
else
  report_fail 2 "Pastikan lab/multi-stage/Dockerfile memakai 'AS builder' & 'COPY --from=builder' dan jawaban/02-size.txt ada."
fi

# Misi 3
if docker image inspect health-web:1.0 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/03-health.txt" ]] && grep -q "healthy" "$JAWABAN_DIR/03-health.txt"; then
  report_pass 3 "HEALTHCHECK aktif dan web-sehat berstatus healthy!"
else
  report_fail 3 "Pastikan health-web:1.0 dibuild dan jawaban/03-health.txt berisi 'healthy'."
fi

# Misi 4
if [[ -f "$JAWABAN_DIR/04-exitcode.txt" && -f "$JAWABAN_DIR/04-restarts.txt" ]] && \
   grep -qw "42" "$JAWABAN_DIR/04-exitcode.txt" && grep -qw "0" "$JAWABAN_DIR/04-restarts.txt"; then
  report_pass 4 "Go template docker inspect ExitCode (42) dan RestartCount (0) tepat!"
else
  report_fail 4 "Cek jawaban/04-exitcode.txt (42) dan jawaban/04-restarts.txt (0)."
fi

# Misi 5
FC_RUN="$(docker inspect -f '{{.State.Running}}' fixed-cmd 2>/dev/null || echo 'missing')"
if [[ -f "$JAWABAN_DIR/05-rootcause.txt" ]] && grep -q "salah_perintah" "$JAWABAN_DIR/05-rootcause.txt" && [[ "$FC_RUN" == "true" ]]; then
  report_pass 5 "Debug broken-cmd dan perbaikan fixed-cmd berhasil!"
else
  report_fail 5 "Cek jawaban/05-rootcause.txt dan pastikan fixed-cmd running."
fi

# Misi 6
FE_RUN="$(docker inspect -f '{{.State.Running}}' fixed-env 2>/dev/null || echo 'missing')"
FE_ENV="$(docker inspect -f '{{range .Config.Env}}{{println .}}{{end}}' fixed-env 2>/dev/null || echo '')"
if [[ -f "$JAWABAN_DIR/06-missing-env.txt" ]] && grep -q "DB_HOST" "$JAWABAN_DIR/06-missing-env.txt" && [[ "$FE_RUN" == "true" ]] && grep -q '^DB_HOST=localhost$' <<< "$FE_ENV"; then
  report_pass 6 "Debug broken-env dan perbaikan fixed-env (DB_HOST=localhost) berhasil!"
else
  report_fail 6 "Cek jawaban/06-missing-env.txt (DB_HOST) dan pastikan fixed-env running dengan DB_HOST=localhost."
fi

# Misi 7
PW_RUN="$(docker inspect -f '{{.State.Running}}' port-winner 2>/dev/null || echo 'missing')"
PW_PORT="$(docker port port-winner 80/tcp 2>/dev/null || echo '')"
if ! docker inspect port-blocker >/dev/null 2>&1 && [[ "$PW_RUN" == "true" && "$PW_PORT" == *":8099"* ]]; then
  report_pass 7 "Port conflict 8099 diselesaikan dan port-winner aktif!"
else
  report_fail 7 "Hapus port-blocker dan jalankan port-winner di 8099:80."
fi

# Misi 8
if docker image inspect fixed-perm:1.0 >/dev/null 2>&1 && [[ -f "$JAWABAN_DIR/08-perm-ok.txt" ]] && grep -q "PERM_FIXED_OK" "$JAWABAN_DIR/08-perm-ok.txt"; then
  report_pass 8 "Permission Dockerfile diperbaiki dan fixed-perm:1.0 berjalan!"
else
  report_fail 8 "Pastikan fixed-perm:1.0 dibuild dan outputnya disimpan ke jawaban/08-perm-ok.txt."
fi

# Misi 9
if [[ -f "$JAWABAN_DIR/09-policy.txt" ]] && grep -q "unless-stopped" "$JAWABAN_DIR/09-policy.txt"; then
  report_pass 9 "Restart policy unless-stopped pada web-resilient terverifikasi!"
else
  report_fail 9 "jawaban/09-policy.txt belum berisi 'unless-stopped'."
fi

# Misi 10
if [[ -f "$JAWABAN_DIR/10-final-audit.txt" ]] && \
   grep -q "web-sehat" "$JAWABAN_DIR/10-final-audit.txt" && \
   grep -q "fixed-cmd" "$JAWABAN_DIR/10-final-audit.txt" && \
   grep -q "fixed-env" "$JAWABAN_DIR/10-final-audit.txt" && \
   grep -q "port-winner" "$JAWABAN_DIR/10-final-audit.txt" && \
   grep -q "web-resilient" "$JAWABAN_DIR/10-final-audit.txt"; then
  report_pass 10 "Final Production Audit lengkap dan semua service Up!"
else
  report_fail 10 "jawaban/10-final-audit.txt belum memuat semua container (web-sehat, fixed-cmd, fixed-env, port-winner, web-resilient)."
fi

echo "----------------------------------------------------------"
echo "Skor Misi: $PASS_COUNT / $TOTAL PASS"
[[ "$PASS_COUNT" -eq "$TOTAL" ]] && echo "🏆 SELAMAT! Kamu telah menamatkan seluruh Bootcamp Linux + Docker (Beginner → Professional)!" && exit 0
exit 1
