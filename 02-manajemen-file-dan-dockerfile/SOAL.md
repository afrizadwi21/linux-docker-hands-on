# Modul 02 — Manajemen File, Wildcards & Dockerfile Dasar

**Materi Linux:** `mkdir -p`, `touch`, `cp`, `cp -r`, `mv` (pindah & rename), `rm`, `rm -r`, *wildcards* (`*`, `?`)  
**Materi Docker:** `docker images`, `docker pull`, `Dockerfile` (`FROM`, `WORKDIR`, `COPY`, `RUN`, `ENV`, `CMD`), `docker build`, `docker tag`, `docker rmi`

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

### Misi 1 — Bangun Struktur Proyek & File Awal (`mkdir -p`, `touch`)
1. **Aksi 1a:** Buat struktur folder `lab/proyek-web/src/assets`, `lab/proyek-web/config`, `lab/proyek-web/logs`, dan `lab/proyek-web/arsip` sekaligus.
2. **Aksi 1b:** Buat 2 file kosong di `lab/proyek-web/config/`: `app.env` dan `db.env`.

### Misi 2 — Duplikasi Template (`cp`, `cp -r`)
1. **Aksi 2a:** Salin file `lab/template/index.html` ke `lab/proyek-web/src/index.html`.
2. **Aksi 2b:** Salin seluruh folder `lab/template/aset-bawaan/` ke `lab/proyek-web/src/assets/aset-bawaan/`.
   *(Pastikan file asli di `lab/template/` tetap utuh!)*

### Misi 3 — Pindah & Ganti Nama Sekaligus (`mv` × 2)
1. **Aksi 3a:** Pindahkan `lab/inbox/draft-readme.txt` ke `lab/proyek-web/README.md` (pindah sekaligus ubah nama).
2. **Aksi 3b:** Ganti nama `lab/proyek-web/config/app.env` menjadi `lab/proyek-web/config/prod.env`.

### Misi 4 — Pemindahan Massal dengan Wildcards (`*` dan `?`)
1. **Aksi 4a:** Pindahkan semua file berakhiran `.log` dari `lab/inbox/` ke `lab/proyek-web/logs/`.
2. **Aksi 4b:** Pindahkan **hanya** file gambar dengan 1 digit angka (`img_1.png`, `img_2.png`, `img_3.png`) dari `lab/inbox/` ke `lab/proyek-web/src/assets/`. *(Biarkan `img_10.png` tetap di `lab/inbox/`!)*

### Misi 5 — Pembersihan File & Direktori (`rm`, `rm -r`)
1. **Aksi 5a:** Hapus semua file `temp_*.tmp` di dalam `lab/inbox/`.
2. **Aksi 5b:** Hapus seluruh folder `lab/folder-rusak/` beserta isinya.

### Misi 6 — Mengelola Image Docker
1. **Aksi 6a:** Tarik (*pull*) image `busybox:latest` ke lokal.
2. **Aksi 6b:** Simpan daftar seluruh image lokal ke `jawaban/06-images.txt`.

### Misi 7 — Menulis `Dockerfile` Web Pertama
Di `lab/proyek-web/Dockerfile`, tulis `Dockerfile` dengan ketentuan:
1. **Aksi 7a:** Menggunakan base image `nginx:alpine` dan menetapkan environment variable `APP_ENV=staging`.
2. **Aksi 7b:** Menyalin seluruh isi `src/` (dari `lab/proyek-web/src/`) ke `/usr/share/nginx/html/`.

### Misi 8 — Build & Jalankan Custom Image
1. **Aksi 8a:** Build `lab/proyek-web/Dockerfile` menjadi image **`spacedock-app:v1`**.
2. **Aksi 8b:** Jalankan image `spacedock-app:v1` di *background* sebagai container **`app-v1`** pada port **`8091:80`**.

### Misi 9 — Dockerfile dengan `WORKDIR`, `RUN`, dan `CMD`
Di folder `lab/cli-tool/` sudah ada script `info.sh`.
1. **Aksi 9a:** Buat `lab/cli-tool/Dockerfile` berbasis `alpine:latest` dengan direktori kerja `/app`, menginstall paket `curl` (pakai `apk`), menyalin `info.sh` ke `/app/info.sh`, membuatnya *executable*, dan menjalankannya sebagai perintah utama container (`CMD`).
2. **Aksi 9b:** Build sebagai **`spacedock-cli:1.0`**, lalu jalankan sekali jalan (otomatis terhapus) dan simpan output-nya ke `jawaban/09-cli.txt`.

### Misi 10 — Tagging & Hapus Image
1. **Aksi 10a:** Beri tag baru `spacedock-app:latest` dari image `spacedock-app:v1`.
2. **Aksi 10b:** Hapus image `busybox:latest` dari sistem lokal.
