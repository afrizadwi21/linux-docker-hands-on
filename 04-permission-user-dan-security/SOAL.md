# Modul 04 — Permission, Links & Container Security

**Materi Linux:** `chmod` (oktal & simbolik), `id`, `whoami`, `ln -s` (symbolic link), `ln` (hard link), `stat`  
**Materi Docker:** `--user`, `Dockerfile` non-root `USER`, `COPY --chown`, memperbaiki *Permission Denied* pada bind mount, `--read-only` + `--tmpfs`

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

### Misi 1 — `chmod` Mode Oktal
1. **Aksi 1a:** Ubah permission `lab/scripts/deploy.sh` menjadi **`755`** (`rwxr-xr-x`).
2. **Aksi 1b:** Ubah permission `lab/secrets/api.key` menjadi **`600`** (`rw-------`) agar hanya pemilik yang bisa membaca/menulis.

### Misi 2 — Hak Akses Mode Simbolik
1. **Aksi 2a:** Tambahkan izin eksekusi pada `lab/scripts/backup.sh` menggunakan mode simbolik.
2. **Aksi 2b:** Cabut semua akses untuk *others* pada `lab/secrets/db.pass` menggunakan mode simbolik.

### Misi 3 — Symbolic Link vs Hard Link
1. **Aksi 3a:** Di dalam `lab/links/`, buat **symbolic link** bernama `app-aktif.conf` yang mengarah ke `../configs/prod.conf`.
2. **Aksi 3b:** Buat **hard link** bernama `lab/links/prod-hard.conf` yang terhubung ke `lab/configs/prod.conf`.

### Misi 4 — Identitas User & Metadata File
1. **Aksi 4a:** Simpan informasi UID/GID user kamu saat ini (`id`) ke `jawaban/04-id.txt`.
2. **Aksi 4b:** Tampilkan permission dalam format oktal dan nama file dari `lab/secrets/api.key`, simpan ke `jawaban/04-stat.txt`.

### Misi 5 — Menjalankan Container sebagai Non-Root
1. **Aksi 5a:** Jalankan container sementara `alpine:latest` secara default (tanpa mengubah user) untuk mengecek `whoami`, simpan ke `jawaban/05-root.txt`.
2. **Aksi 5b:** Jalankan container sementara `alpine:latest` sebagai UID/GID `1000:1000` untuk mengecek `id -u`, simpan ke `jawaban/05-nonroot.txt`.

### Misi 6 — Membangun Image dengan Non-Root `USER`
Di `lab/secure-app/` sudah ada `app.sh`.
1. **Aksi 6a:** Buat `lab/secure-app/Dockerfile` berbasis `alpine:latest` yang membuat user `appuser`, menyalin `app.sh` ke `/home/appuser/app.sh` dengan kepemilikan `appuser:appuser`, memberi izin eksekusi, menetapkan user aktif container ke `appuser`, serta menjalankan `/home/appuser/app.sh` sebagai perintah utama.
2. **Aksi 6b:** Build image tersebut sebagai **`spacedock-secure:1.0`**.

### Misi 7 — Menguji Batasan Container Non-Root
1. **Aksi 7a:** Jalankan `spacedock-secure:1.0` (sekali jalan) dan simpan output-nya ke `jawaban/07-whoami.txt`.
2. **Aksi 7b:** Jalankan `spacedock-secure:1.0` (sekali jalan) untuk mencoba membuat file `/root/hack.txt`, lalu simpan pesan error *Permission denied*-nya ke `jawaban/07-denied.txt`.

### Misi 8 — Mengatasi *Permission Denied* pada Bind Mount
`setup.sh` membuat folder `lab/shared-out` dengan permission `555` (tidak bisa ditulisi).
1. **Aksi 8a:** Ubah permission `lab/shared-out` agar bisa ditulisi (`755` atau `775`).
2. **Aksi 8b:** Jalankan container sementara `alpine:latest` menggunakan UID/GID user kamu saat ini dengan *bind mount* `lab/shared-out` ke `/out` untuk membuat `/out/hasil.txt` berisi `Write OK`.

### Misi 9 — Container Filesystem Read-Only + `tmpfs`
1. **Aksi 9a:** Jalankan container `alpine:latest` bernama **`ro-box`** (`sleep 3600`) dengan root filesystem bersifat *read-only*, tetapi mount `/tmp` sebagai *tmpfs* agar bisa ditulisi sementara.
2. **Aksi 9b:** Uji di dalam `ro-box` dengan menulis `TMPFS_OK` ke `/tmp/ok.txt`, lalu simpan isinya ke `jawaban/09-tmpfs.txt`.

### Misi 10 — Audit User Default Image
1. **Aksi 10a:** Periksa konfigurasi user default dari image `nginx:alpine` dan `spacedock-secure:1.0`, lalu simpan hasil keduanya ke `jawaban/10-audit-user.txt`.
