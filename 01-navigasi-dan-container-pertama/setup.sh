#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
ANSWERS_DIR="$SCRIPT_DIR/answers"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker is not available or the daemon is not running."
  exit 1
fi

echo "[INFO] Provisioning local lab in lab/..."
rm -rf "$LAB_DIR" "$ANSWERS_DIR" "$SCRIPT_DIR/jawaban"
mkdir -p "$ANSWERS_DIR"
mkdir -p "$LAB_DIR/markas/sektor-alpha/gudang"
mkdir -p "$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia"
mkdir -p "$LAB_DIR/markas/sektor-gamma/observatorium"
mkdir -p "$LAB_DIR/markas/log-arsip"

echo "SPACEDOCK-ALPHA-9942" > "$LAB_DIR/markas/.kode-akses"
echo "KOORDINAT-BASE: 104.55N-22.10E" > "$LAB_DIR/markas/.koordinat"

cat <<'EOF' > "$LAB_DIR/markas/sektor-alpha/gudang/daftar-barang.txt"
- BateraiCadangan: 8 unit
- KabelFiber: 20 gulung
- ModulPendingin: 4 unit
EOF

cat <<'EOF' > "$LAB_DIR/markas/sektor-alpha/gudang/catatan-teknis.txt"
[HOST-NOTE] Reactor inspection schedule: Friday 09:00 UTC.
EOF

echo "Note: Telescope calibrating." > "$LAB_DIR/markas/sektor-gamma/observatorium/log.txt"
echo "KUNCI-HYPERDRIVE-XYZ" > "$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia/kunci-kapal.txt"

echo "brief" > "$LAB_DIR/markas/log-arsip/catatan-kecil.log"
dd if=/dev/zero bs=1024 count=20 2>/dev/null | tr '\0' 'A' > "$LAB_DIR/markas/log-arsip/dump-besar.log"
: > "$LAB_DIR/markas/log-arsip/telemetri.log"
for i in $(seq 1 50); do
  echo "2026-12-11T13:$(printf '%02d' "$i"):00Z SENSOR_OK value=$((i * 3)) status=NORMAL" >> "$LAB_DIR/markas/log-arsip/telemetri.log"
done

echo "[INFO] Cleaning up previous simulation containers..."
for cname in spacedock-web spacedock-docs radar-utara radar-selatan kapal-kargo kotak-hitam debris-1 debris-2 mesin-cadangan; do
  docker rm -f "$cname" >/dev/null 2>&1 || true
done

echo "[INFO] Pulling base images (alpine:latest & nginx:alpine)..."
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "[INFO] Launching 'kapal-kargo'..."
docker run -d --name kapal-kargo alpine:latest sh -c '
  mkdir -p /opt/kargo
  echo "MANIFEST-KARGO-SEKTOR-77" > /opt/kargo/.manifest-rahasia
  printf "Kapten Budi\nPilot Sari\nTeknisi Andi\nNavigator Rina\nMedis Dina\nKoki Tono\nRadar Fajar\nKomunikasi Lia\nMesin Eko\nLogistik Maya\nKeamanan Reza\nKadet Nanda\n" > /opt/kargo/kru.txt
  sleep 3600
' >/dev/null

echo "[INFO] Launching 'kotak-hitam'..."
docker run -d --name kotak-hitam alpine:latest sh -c '
  for i in 1 2 3 4; do echo "[INFO] Normal telemetry cycle $i"; done
  echo "[WARN] Cabin pressure slightly low"
  echo "[ALERT] SINYAL_DARURAT: KOORDINAT-X44-Y89"
  for i in 5 6 7; do echo "[INFO] Normal telemetry cycle $i"; done
  echo "[WARN] Right engine temperature rising"
  echo "[ALERT] SINYAL_DARURAT: BUTUH-BAHAN-BAKAR"
  echo "[WARN] Oxygen reserve below 75%"
  for i in 8 9 10; do echo "[INFO] System standby $i"; done
  sleep 3600
' >/dev/null

echo "[INFO] Creating debris & backup engine containers..."
docker run -d --name debris-1 alpine:latest sleep 3600 >/dev/null
docker run --name debris-2 alpine:latest echo "Old satellite debris" >/dev/null
docker create --name mesin-cadangan alpine:latest sleep 3600 >/dev/null

echo "=========================================================="
echo "  Module 01 Setup (Operation SpaceDock) complete!"
echo "  Read SOAL.md and verify your progress with:"
echo "    bash check.sh"
echo "=========================================================="
