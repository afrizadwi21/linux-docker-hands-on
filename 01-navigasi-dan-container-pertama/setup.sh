#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LAB_DIR="$SCRIPT_DIR/lab"
JAWABAN_DIR="$SCRIPT_DIR/jawaban"

if ! command -v docker >/dev/null 2>&1 || ! docker info >/dev/null 2>&1; then
  echo "[ERROR] Docker tidak tersedia atau daemon tidak berjalan."
  exit 1
fi

echo "[INFO] Membangun markas lokal di lab/..."
rm -rf "$LAB_DIR" "$JAWABAN_DIR"
mkdir -p "$JAWABAN_DIR"
mkdir -p "$LAB_DIR/markas/sektor-alpha/gudang"
mkdir -p "$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia"
mkdir -p "$LAB_DIR/markas/sektor-gamma/observatorium"
mkdir -p "$LAB_DIR/markas/log-arsip"

# Hidden files untuk Misi 1
echo "SPACEDOCK-ALPHA-9942" > "$LAB_DIR/markas/.kode-akses"
echo "KOORDINAT-BASE: 104.55N-22.10E" > "$LAB_DIR/markas/.koordinat"

# File gudang & catatan teknis untuk Misi 2 & Misi 10
cat <<'EOF' > "$LAB_DIR/markas/sektor-alpha/gudang/daftar-barang.txt"
- BateraiCadangan: 8 unit
- KabelFiber: 20 gulung
- ModulPendingin: 4 unit
EOF

cat <<'EOF' > "$LAB_DIR/markas/sektor-alpha/gudang/catatan-teknis.txt"
[HOST-NOTE] Jadwal inspeksi reaktor: Jumat pukul 09:00 UTC.
EOF

echo "Catatan: Teleskop sedang kalibrasi." > "$LAB_DIR/markas/sektor-gamma/observatorium/log.txt"
echo "KUNCI-HYPERDRIVE-XYZ" > "$LAB_DIR/markas/sektor-beta/ruang-mesin/.kompartemen-rahasia/kunci-kapal.txt"

# File arsip untuk Misi 1b & Misi 3
echo "ringkas" > "$LAB_DIR/markas/log-arsip/catatan-kecil.log"
dd if=/dev/zero bs=1024 count=20 2>/dev/null | tr '\0' 'A' > "$LAB_DIR/markas/log-arsip/dump-besar.log"
: > "$LAB_DIR/markas/log-arsip/telemetri.log"
for i in $(seq 1 50); do
  echo "2026-12-11T13:$(printf '%02d' "$i"):00Z SENSOR_OK nilai=$((i * 3)) status=NORMAL" >> "$LAB_DIR/markas/log-arsip/telemetri.log"
done

echo "[INFO] Membersihkan container simulasi lama..."
for cname in spacedock-web spacedock-docs radar-utara radar-selatan kapal-kargo kotak-hitam debris-1 debris-2 mesin-cadangan; do
  docker rm -f "$cname" >/dev/null 2>&1 || true
done

echo "[INFO] Memastikan image alpine:latest dan nginx:alpine tersedia..."
docker pull alpine:latest >/dev/null
docker pull nginx:alpine >/dev/null

echo "[INFO] Meluncurkan container 'kapal-kargo'..."
docker run -d --name kapal-kargo alpine:latest sh -c '
  mkdir -p /opt/kargo
  echo "MANIFEST-KARGO-SEKTOR-77" > /opt/kargo/.manifest-rahasia
  printf "Kapten Budi\nPilot Sari\nTeknisi Andi\nNavigator Rina\nMedis Dina\nKoki Tono\nRadar Fajar\nKomunikasi Lia\nMesin Eko\nLogistik Maya\nKeamanan Reza\nKadet Nanda\n" > /opt/kargo/kru.txt
  sleep 3600
' >/dev/null

echo "[INFO] Meluncurkan container 'kotak-hitam'..."
docker run -d --name kotak-hitam alpine:latest sh -c '
  for i in 1 2 3 4; do echo "[INFO] Telemetri normal siklus $i"; done
  echo "[WARN] Tekanan kabin sedikit turun"
  echo "[ALERT] SINYAL_DARURAT: KOORDINAT-X44-Y89"
  for i in 5 6 7; do echo "[INFO] Telemetri normal siklus $i"; done
  echo "[WARN] Suhu mesin kanan meningkat"
  echo "[ALERT] SINYAL_DARURAT: BUTUH-BAHAN-BAKAR"
  echo "[WARN] Cadangan oksigen di bawah 75%"
  for i in 8 9 10; do echo "[INFO] Sistem standby $i"; done
  sleep 3600
' >/dev/null

echo "[INFO] Menyiapkan container debris & mesin-cadangan..."
docker run -d --name debris-1 alpine:latest sleep 3600 >/dev/null
docker run --name debris-2 alpine:latest echo "Puing satelit lama" >/dev/null
docker create --name mesin-cadangan alpine:latest sleep 3600 >/dev/null

echo "=========================================================="
echo "  Setup Modul 01 (12 Misi Operasi SpaceDock) selesai!"
echo "  Baca misi di SOAL.md, lalu verifikasi dengan:"
echo "    bash check.sh"
echo "=========================================================="
