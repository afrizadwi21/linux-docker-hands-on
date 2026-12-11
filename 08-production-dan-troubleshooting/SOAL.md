# Modul 08 — Production-Grade Docker & Troubleshooting

**Materi Linux:** Analisis root-cause, inspeksi exit code, port bentrok, env & permission audit  
**Materi Docker:** `.dockerignore`, Multi-stage `Dockerfile`, `HEALTHCHECK`, `docker inspect` Go template, `--restart unless-stopped`, debugging container crash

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

### Misi 1 — Optimasi Build Context dengan `.dockerignore`
Di `lab/app-besar/` ada folder raksasa `node_modules/`, `.git/`, `secrets/`, dan `debug.log`.
1. **Aksi 1a:** Buat `lab/app-besar/.dockerignore` yang mengecualikan `node_modules`, `.git`, `secrets`, dan semua file `.log`.
2. **Aksi 1b:** Build `lab/app-besar/` sebagai **`app-bersih:1.0`**, lalu jalankan container sementara dari image tersebut (otomatis menampilkan isi `/app`) dan simpan output-nya ke `jawaban/01-ls-app.txt` untuk memastikan `node_modules` tidak ikut tersalin.

### Misi 2 — Multi-Stage `Dockerfile` (Image Minimal)
Di `lab/multi-stage/README.txt` terdapat spesifikasi artefak yang harus dibuat.
1. **Aksi 2a:** Buat `lab/multi-stage/Dockerfile` dengan 2 stage:
   - Stage 1 diberi nama alias `builder` (berbasis `alpine:latest`), menyiapkan `/build/app.bin` sesuai `README.txt`.
   - Stage 2 (berbasis `alpine:latest`), hanya menyalin `/build/app.bin` dari stage `builder` ke `/usr/local/bin/app.bin`, lalu menjadikannya perintah utama container.
2. **Aksi 2b:** Build sebagai **`app-multi:1.0`**, lalu simpan ukuran image-nya ke `jawaban/02-size.txt`.

### Misi 3 — `HEALTHCHECK` di Dockerfile
1. **Aksi 3a:** Buat `lab/health-app/Dockerfile` berbasis `nginx:alpine` dengan instruksi `HEALTHCHECK` yang mengecek endpoint `http://localhost/` setiap 5 detik (timeout 3 detik, 3 kali retries). Build sebagai **`health-web:1.0`**.
2. **Aksi 3b:** Jalankan `health-web:1.0` sebagai container **`web-sehat`** di *background*, tunggu beberapa detik hingga status kesehatannya `healthy`, lalu simpan status kesehatan tersebut ke `jawaban/03-health.txt`.

### Misi 4 — Inspeksi Detail Container
1. **Aksi 4a:** Ambil nilai **ExitCode** dari container **`broken-exit`**, simpan ke `jawaban/04-exitcode.txt`.
2. **Aksi 4b:** Ambil nilai **RestartCount** dari **`web-sehat`**, simpan ke `jawaban/04-restarts.txt`.

### Misi 5 — Debug Case 1: Container Crash Langsung Mati
`setup.sh` menjalankan **`broken-cmd`** yang langsung mati.
1. **Aksi 5a:** Periksa log **`broken-cmd`** dan simpan pesan error-nya ke `jawaban/05-rootcause.txt`.
2. **Aksi 5b:** Jalankan container perbaikannya bernama **`fixed-cmd`** dari `alpine:latest` dengan perintah `sleep 3600`.

### Misi 6 — Debug Case 2: Missing Environment Variable
`setup.sh` menjalankan **`broken-env`** yang crash karena environment variable wajib hilang.
1. **Aksi 6a:** Cek log **`broken-env`** untuk menemukan nama variable yang hilang, simpan ke `jawaban/06-missing-env.txt`.
2. **Aksi 6b:** Jalankan container perbaikannya bernama **`fixed-env`** dari `alpine:latest` (`sleep 3600`) dengan menyertakan environment variable yang hilang tersebut bernilai `localhost`.

### Misi 7 — Debug Case 3: Port Conflict (`8099`)
Container **`port-blocker`** sudah memonopoli port `8099`.
1. **Aksi 7a:** Hentikan dan hapus **`port-blocker`**.
2. **Aksi 7b:** Jalankan `nginx:alpine` bernama **`port-winner`** di port **`8099:80`**.

### Misi 8 — Debug Case 4: Script Tidak Executable di Image
Di `lab/broken-perm/` ada `Dockerfile` yang gagal saat dijalankan karena `/app/start.sh` tidak punya izin eksekusi.
1. **Aksi 8a:** Perbaiki `lab/broken-perm/Dockerfile` agar `/app/start.sh` bisa dieksekusi di dalam image.
2. **Aksi 8b:** Build sebagai **`fixed-perm:1.0`**, lalu jalankan sekali jalan dan simpan output-nya ke `jawaban/08-perm-ok.txt`.

### Misi 9 — Restart Policy (`unless-stopped`)
1. **Aksi 9a:** Jalankan `nginx:alpine` bernama **`web-resilient`** dengan *restart policy* `unless-stopped`.
2. **Aksi 9b:** Inspeksi dan simpan nama *restart policy* container **`web-resilient`** ke `jawaban/09-policy.txt`.

### Misi 10 — Final Production Audit
1. **Aksi 10a:** Simpan daftar seluruh container yang sedang berjalan dengan format `<Nama> -> <Status>` ke `jawaban/10-final-audit.txt`.
2. **Aksi 10b:** Pastikan `web-sehat`, `fixed-cmd`, `fixed-env`, `port-winner`, dan `web-resilient` semuanya muncul dan berstatus `Up` di audit tersebut!
