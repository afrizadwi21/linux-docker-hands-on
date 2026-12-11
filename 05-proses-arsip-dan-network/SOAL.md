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

### Misi 1 — Kompresi & Ekstraksi `tar.gz` (`tar -czf`, `tar -xzf`)
1. **Aksi 1a:** Arsipkan seluruh isi folder `lab/project/` menjadi `jawaban/01-project.tar.gz`.
2. **Aksi 1b:** Ekstrak `jawaban/01-project.tar.gz` ke dalam folder `lab/extracted-tar/`.

### Misi 2 — Kompresi & Ekstraksi `zip` (`zip -r`, `unzip`)
1. **Aksi 2a:** Kompres folder `lab/assets/` menjadi `jawaban/02-assets.zip`.
2. **Aksi 2b:** Ekstrak `jawaban/02-assets.zip` ke dalam folder `lab/extracted-zip/`.

### Misi 3 — Monitoring Ruang Disk (`df -h`, `du -sh`)
1. **Aksi 3a:** Simpan laporan penggunaan disk sistem (`df -h`) ke `jawaban/03-df.txt`.
2. **Aksi 3b:** Hitung total ukuran direktori `lab/project/` (`du -sh lab/project`) dan simpan ke `jawaban/03-du.txt`.

### Misi 4 — Manajemen Proses Linux (`pgrep`, `kill`)
1. **Aksi 4a:** Jalankan proses background pengganggu di terminal: `sleep 9876 &`, lalu temukan PID-nya dengan `pgrep -f "sleep 9876"` dan simpan PID tersebut ke `jawaban/04-pid.txt`.
2. **Aksi 4b:** Hentikan proses `sleep 9876` tersebut menggunakan `kill`.

### Misi 5 — Membuat Custom Docker Network (`docker network create`, `ls`)
1. **Aksi 5a:** Buat 2 bridge network Docker: **`net-backend`** dan **`net-frontend`**.
2. **Aksi 5b:** Simpan daftar network (`docker network ls`) ke `jawaban/05-networks.txt`.

### Misi 6 — Komunikasi DNS Antar-Container
1. **Aksi 6a:** Jalankan `nginx:alpine` bernama **`api-server`** di network **`net-backend`**.
2. **Aksi 6b:** Jalankan container `--rm` `alpine:latest` di network **`net-backend`** untuk mengakses `http://api-server` (misal: `wget -qO- http://api-server`), simpan hasilnya ke `jawaban/06-dns-ok.txt`.

### Misi 7 — Isolasi Network (`net-frontend` vs `net-backend`)
1. **Aksi 7a:** Jalankan container `--rm` `alpine:latest` di network **`net-frontend`** untuk mencoba `wget -T 2 -qO- http://api-server 2> jawaban/07-isolasi.txt` (buktikan gagal karena beda network!).
2. **Aksi 7b:** Jalankan container `alpine:latest` bernama **`proxy-bridge`** (`sleep 3600`) di `net-frontend`, lalu hubungkan juga ke `net-backend` dengan `docker network connect net-backend proxy-bridge`.

### Misi 8 — Membatasi Resource Container (`--memory`, `--cpus`)
1. **Aksi 8a:** Jalankan container `alpine:latest` bernama **`worker-terbatas`** (`sleep 3600`) dengan batas RAM **`128m`** (`--memory=128m`) dan CPU **`0.5`** (`--cpus=0.5`).
2. **Aksi 8b:** Periksa batas memory-nya dengan `docker inspect -f '{{.HostConfig.Memory}}' worker-terbatas` dan simpan ke `jawaban/08-limits.txt`.

### Misi 9 — Memantau Proses & Resource Container (`docker top`, `docker stats`)
1. **Aksi 9a:** Simpan daftar proses di dalam `api-server` (`docker top api-server`) ke `jawaban/09-top.txt`.
2. **Aksi 9b:** Simpan snapshot penggunaan resource container (`docker stats --no-stream`) ke `jawaban/09-stats.txt`.

### Misi 10 — Pembersihan Network & Container
1. **Aksi 10a:** Hentikan dan hapus container **`proxy-bridge`** dan **`worker-terbatas`**.
2. **Aksi 10b:** Hapus network **`net-frontend`** dengan `docker network rm net-frontend`. *(Biarkan `api-server` & `net-backend` atau bersihkan jika mau? Untuk cek Misi 9 & 10, biarkan `api-server` tetap hidup atau sudah dicek — di `check.sh`, Misi 10 hanya cek `proxy-bridge`, `worker-terbatas`, dan `net-frontend` terhapus).*
