# Modul 05 — Proses, Arsip, Disk & Docker Networking

**Materi Linux:** `tar`, `zip`, `unzip`, `df -h`, `du -sh`, `ps`, `pgrep`, `kill`  
**Materi Docker:** `docker network create`, DNS internal antar-container, `docker network connect`, `--memory`, `--cpus`, `docker top`, `docker stats`

---

## Persiapan
```bash
bash setup.sh
```
Cek progres kapan saja dengan:
```bash
bash check.sh
```

---

## 10 Misi Saling Berkaitan

### Misi 1 — Kompresi & Ekstraksi `tar.gz`
1. **Aksi 1a:** Arsipkan seluruh isi folder `lab/project/` menjadi `jawaban/01-project.tar.gz`.
2. **Aksi 1b:** Ekstrak `jawaban/01-project.tar.gz` ke dalam folder `lab/extracted-tar/`.

### Misi 2 — Kompresi & Ekstraksi `zip`
1. **Aksi 2a:** Kompres folder `lab/assets/` menjadi `jawaban/02-assets.zip`.
2. **Aksi 2b:** Ekstrak `jawaban/02-assets.zip` ke dalam folder `lab/extracted-zip/`.

### Misi 3 — Monitoring Ruang Disk
1. **Aksi 3a:** Simpan laporan penggunaan disk sistem (dalam format *human-readable*) ke `jawaban/03-df.txt`.
2. **Aksi 3b:** Hitung total ukuran direktori `lab/project/` (ringkasan *human-readable*) dan simpan ke `jawaban/03-du.txt`.

### Misi 4 — Manajemen Proses Linux
1. **Aksi 4a:** Jalankan proses background `sleep 9876 &` di terminal, temukan PID-nya, dan simpan PID tersebut ke `jawaban/04-pid.txt`.
2. **Aksi 4b:** Hentikan proses `sleep 9876` tersebut sampai tidak berjalan lagi.

### Misi 5 — Membuat Custom Docker Network
1. **Aksi 5a:** Buat 2 bridge network Docker: **`net-backend`** dan **`net-frontend`**.
2. **Aksi 5b:** Simpan daftar network yang tersedia ke `jawaban/05-networks.txt`.

### Misi 6 — Komunikasi DNS Antar-Container
1. **Aksi 6a:** Jalankan `nginx:alpine` bernama **`api-server`** di dalam network **`net-backend`**.
2. **Aksi 6b:** Jalankan container sementara `alpine:latest` di dalam network **`net-backend`** untuk mengambil halaman utama `http://api-server`, simpan hasilnya ke `jawaban/06-dns-ok.txt`.

### Misi 7 — Isolasi Network (`net-frontend` vs `net-backend`)
1. **Aksi 7a:** Jalankan container sementara `alpine:latest` di network **`net-frontend`** untuk mencoba mengakses `http://api-server` (dengan timeout singkat), lalu simpan pesan error-nya ke `jawaban/07-isolasi.txt` untuk membuktikan isolasi antar-network!
2. **Aksi 7b:** Jalankan container `alpine:latest` bernama **`proxy-bridge`** (`sleep 3600`) di `net-frontend`, lalu hubungkan container tersebut ke `net-backend` juga.

### Misi 8 — Membatasi Resource Container
1. **Aksi 8a:** Jalankan container `alpine:latest` bernama **`worker-terbatas`** (`sleep 3600`) dengan batas RAM **`128m`** dan batas CPU **`0.5`**.
2. **Aksi 8b:** Inspeksi konfigurasi batas memory-nya (dalam bytes) dan simpan ke `jawaban/08-limits.txt`.

### Misi 9 — Memantau Proses & Resource Container
1. **Aksi 9a:** Simpan daftar proses yang berjalan di dalam **`api-server`** ke `jawaban/09-top.txt`.
2. **Aksi 9b:** Simpan snapshot penggunaan resource container (sekali ambil, bukan *streaming*) ke `jawaban/09-stats.txt`.

### Misi 10 — Pembersihan Network & Container
1. **Aksi 10a:** Hentikan dan hapus container **`proxy-bridge`** dan **`worker-terbatas`**.
2. **Aksi 10b:** Hapus network **`net-frontend`**.
