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

### Misi 2 — `chmod` Mode Simbolik
1. **Aksi 2a:** Tambahkan izin eksekusi (`chmod +x`) pada `lab/scripts/backup.sh`.
2. **Aksi 2b:** Cabut semua akses untuk *others* (`chmod o-rwx`) pada `lab/secrets/db.pass`.

### Misi 3 — Symbolic Link vs Hard Link (`ln -s`, `ln`)
1. **Aksi 3a:** Di dalam `lab/links/`, buat **symbolic link** bernama `app-aktif.conf` yang mengarah ke `../configs/prod.conf`.
2. **Aksi 3b:** Buat **hard link** bernama `lab/links/prod-hard.conf` yang terhubung ke `lab/configs/prod.conf`.

### Misi 4 — Identitas User & Metadata File (`id`, `stat`)
1. **Aksi 4a:** Simpan output perintah `id` user kamu saat ini ke `jawaban/04-id.txt`.
2. **Aksi 4b:** Gunakan `stat -c '%a %n'` pada `lab/secrets/api.key` untuk melihat permission oktalnya, simpan ke `jawaban/04-stat.txt`.

### Misi 5 — Menjalankan Container sebagai Non-Root (`--user`)
1. **Aksi 5a:** Jalankan `alpine:latest` `--rm` tanpa `--user` untuk mengecek `whoami`, simpan ke `jawaban/05-root.txt`.
2. **Aksi 5b:** Jalankan `alpine:latest` `--rm` dengan `--user 1000:1000` untuk mengecek `id -u`, simpan ke `jawaban/05-nonroot.txt`.

### Misi 6 — Membangun Image dengan Non-Root `USER`
Di `lab/secure-app/` sudah ada `app.sh`.
1. **Aksi 6a:** Buat `lab/secure-app/Dockerfile` berbasis `alpine:latest` yang membuat user `appuser` (`RUN adduser -D appuser`), menyalin `app.sh` ke `/home/appuser/app.sh` dengan `--chown=appuser:appuser`, memberi izin eksekusi (`chmod +x`), dan menetapkan `USER appuser` serta `CMD ["/home/appuser/app.sh"]`.
2. **Aksi 6b:** Build image tersebut sebagai **`spacedock-secure:1.0`**.

### Misi 7 — Menguji Batasan Container Non-Root
1. **Aksi 7a:** Jalankan `spacedock-secure:1.0` (`--rm`) dan simpan output-nya (`whoami`) ke `jawaban/07-whoami.txt`.
2. **Aksi 7b:** Jalankan `spacedock-secure:1.0` (`--rm`) untuk mencoba membuat file `/root/hack.txt` (`touch /root/hack.txt 2> ...`), simpan pesan error `Permission denied` ke `jawaban/07-denied.txt`.

### Misi 8 — Mengatasi *Permission Denied* pada Bind Mount
`setup.sh` membuat folder `lab/shared-out` dengan permission `555` (tidak bisa ditulisi).
1. **Aksi 8a:** Ubah permission `lab/shared-out` menjadi `755` (atau `775`).
2. **Aksi 8b:** Jalankan container `--rm` `alpine:latest` dengan `--user $(id -u):$(id -g)` dan `-v $(pwd)/lab/shared-out:/out` untuk membuat `/out/hasil.txt` berisi `Write OK`.

### Misi 9 — Container Filesystem Read-Only + `--tmpfs`
1. **Aksi 9a:** Jalankan container `alpine:latest` bernama **`ro-box`** dengan `--read-only` dan `--tmpfs /tmp` (`sleep 3600`).
2. **Aksi 9b:** Uji di dalam `ro-box` bahwa menulis ke `/tmp/ok.txt` berhasil (`echo "TMPFS_OK" > /tmp/ok.txt`) dan simpan isinya ke `jawaban/09-tmpfs.txt`.

### Misi 10 — Audit User Default Image
1. **Aksi 10a:** Periksa user default dari `nginx:alpine` dan `spacedock-secure:1.0` menggunakan `docker inspect -f '{{.Config.User}}'`, lalu simpan hasil keduanya ke `jawaban/10-audit-user.txt` (pakai `>` dan `>>`).
