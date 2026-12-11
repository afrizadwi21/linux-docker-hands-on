# Modul 09 — Linux Sysadmin, Networking & Sistem Lanjutan

**Materi Linux:** `tee`, `diff`, `env`, `export`, `useradd`, `groupadd`, `usermod`, `chown`, `free -h`, `uptime`, `ss`, `ip`, `curl -I`  
**Materi Docker:** `docker cp`, praktik root/user/ownership aman di dalam container Linux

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

## 10 Misi Saling Berkaitan (Tanpa Bocoran Perintah!)

### Misi 1 — `tee` & `diff`
1. **Aksi 1a:** Tampilkan isi `lab/configs/v1.conf` ke layar sekaligus simpan ke `jawaban/01-salinan.conf` dalam satu perintah (`tee`).
2. **Aksi 1b:** Bandingkan perbedaan antara `lab/configs/v1.conf` dan `lab/configs/v2.conf`, lalu simpan hasil perbedaannya ke `jawaban/01-diff.txt`.

### Misi 2 — Environment Variable & Export (`env`, `export`)
1. **Aksi 2a:** Buat environment variable baru di sesi shell kamu bernama `SPACEDOCK_TOKEN` dengan nilai `TOKEN-PRO-99` (pastikan di-*export* agar terbaca oleh sub-proses).
2. **Aksi 2b:** Jalankan `bash -c 'echo $SPACEDOCK_TOKEN'` untuk membuktikan variable tersebut diwariskan ke sub-shell, dan simpan output-nya ke `jawaban/02-token.txt`.

### Misi 3 — User, Group & Ownership (`useradd`, `groupadd`, `chown`) di Container
Agar aman tanpa mengubah user sistem host, praktikkan di dalam container **`sysadmin-box`** (`alpine:latest` atau `ubuntu:24.04` yang disiapkan `setup.sh` / kamu jalankan sendiri):
1. **Aksi 3a:** Di dalam container **`sysadmin-box`** (jalankan `alpine:latest` di background), buat group bernama `devops` dan user bernama `operator` yang tergabung ke group `devops`.
2. **Aksi 3b:** Buat folder `/opt/deploy` di dalam `sysadmin-box`, lalu ubah pemiliknya menjadi `operator:devops` dan simpan output `ls -ld /opt/deploy` ke `jawaban/03-chown.txt`.

### Misi 4 — Monitoring Memori & Beban Sistem (`free -h`, `uptime`)
1. **Aksi 4a:** Simpan informasi penggunaan RAM & swap sistem (dalam format *human-readable*) ke `jawaban/04-ram.txt`.
2. **Aksi 4b:** Simpan informasi *uptime* dan *load average* sistem ke `jawaban/04-uptime.txt`.

### Misi 5 — Inspeksi Port & Interface Jaringan (`ss`, `ip`)
`setup.sh` menjalankan web container **`net-target`** di port **`8097`**.
1. **Aksi 5a:** Cek seluruh port TCP yang sedang *listening* di mesin ini dan saring yang mengandung port `8097`, simpan ke `jawaban/05-port.txt`.
2. **Aksi 5b:** Simpan daftar alamat IP / interface jaringan host ke `jawaban/05-ip.txt`.

### Misi 6 — HTTP Header & API Test (`curl -I`, `curl -s`)
1. **Aksi 6a:** Ambil **HTTP response header saja** dari `http://localhost:8097` dan simpan ke `jawaban/06-header.txt`.
2. **Aksi 6b:** Ambil **HTTP status code** saja (misal `200`) dari `http://localhost:8097` dan simpan ke `jawaban/06-status.txt`.

### Misi 7 — Menyalin File Host ↔ Container Tanpa Volume (`docker cp`)
1. **Aksi 7a:** Salin file `lab/configs/v2.conf` dari host ke dalam container **`net-target`** pada path `/usr/share/nginx/html/v2.conf`.
2. **Aksi 7b:** Salin file `/etc/nginx/nginx.conf` dari dalam container **`net-target`** ke host pada `jawaban/07-nginx.conf`.

### Misi 8 — Menguji Konektivitas & DNS dari Container (`ping`, `getent`)
1. **Aksi 8a:** Jalankan container sementara `alpine:latest` untuk melakukan `ping` sebanyak 2 kali ke `127.0.0.1`, simpan hasilnya ke `jawaban/08-ping.txt`.
2. **Aksi 8b:** Di container sementara `alpine:latest`, cek resolusi host `localhost` menggunakan `getent hosts localhost` (atau `nslookup`), simpan ke `jawaban/08-dns.txt`.

### Misi 9 — Manajemen Paket di Container (`apk` / `apt`)
1. **Aksi 9a:** Di dalam container **`sysadmin-box`**, install paket `jq` menggunakan package manager Alpine.
2. **Aksi 9b:** Uji `jq --version` dari dalam **`sysadmin-box`** dan simpan hasilnya ke `jawaban/09-jq.txt`.

### Misi 10 — Audit User & Proses Container
1. **Aksi 10a:** Cek isi `/etc/passwd` di dalam **`sysadmin-box`** untuk memastikan user `operator` terdaftar, simpan baris `operator` ke `jawaban/10-passwd.txt`.
2. **Aksi 10b:** Hentikan dan hapus container **`net-target`** setelah selesai pengujian.
