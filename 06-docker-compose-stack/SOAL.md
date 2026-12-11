# Modul 06 — Multi-Container Stack dengan Docker Compose

**Materi Linux:** Manajemen `.env`, pengujian endpoint (`curl`), inspeksi proses & port  
**Materi Docker:** `compose.yaml`, multi-service (`web` + `cache`), `depends_on`, `healthcheck`, `volumes`, `networks`, `docker compose up -d`, `ps`, `logs`, `exec`, `--scale`, `down -v`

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

### Misi 1 — Menyiapkan `.env` & Validasi Konfigurasi
1. **Aksi 1a:** Buat file `lab/stack/.env` berisi:
   ```env
   WEB_PORT=8095
   APP_GREETING=Halo-Compose
   ```
2. **Aksi 1b:** Setelah menulis `compose.yaml` di Misi 2–3, jalankan `docker compose config` di `lab/stack/` dan simpan output-nya ke `jawaban/01-config.txt`.

### Misi 2 — Mendefinisikan Service `web` dan `cache` di `compose.yaml`
Di `lab/stack/compose.yaml`, definisikan:
1. **Aksi 2a:** Service **`web`** (`nginx:alpine`), port `${WEB_PORT}:80`, terhubung ke network `stack-net`.
2. **Aksi 2b:** Service **`cache`** (`redis:alpine`), terhubung ke network `stack-net`.

### Misi 3 — Menambahkan Volume & Healthcheck
Perbarui `lab/stack/compose.yaml`:
1. **Aksi 3a:** Pasang named volume **`cache-data`** ke `/data` di service `cache` (deklarasikan `volumes: cache-data:` di level root).
2. **Aksi 3b:** Tambahkan `healthcheck` pada `cache` (`test: ["CMD", "redis-cli", "ping"]`, `interval: 5s`, `retries: 5`) dan `depends_on` pada `web` agar menunggu `cache` berstatus `service_healthy`.

### Misi 4 — Menjalankan Stack
1. **Aksi 4a:** Masuk ke `lab/stack/` lalu jalankan seluruh stack di *background*.
2. **Aksi 4b:** Simpan daftar status service yang berjalan di stack tersebut ke `jawaban/04-compose-ps.txt`.

### Misi 5 — Menguji Kedua Service
1. **Aksi 5a:** Jalankan perintah `redis-cli ping` di dalam service `cache` dari `lab/stack/` dan simpan output-nya ke `jawaban/05-redis.txt`.
2. **Aksi 5b:** Uji web service dari host pada port `8095` dan simpan respons HTML-nya ke `jawaban/05-web.txt`.

### Misi 6 — Membaca Log Multi-Service
1. **Aksi 6a:** Simpan log service `cache` ke `jawaban/06-logs.txt`.
2. **Aksi 6b:** Tambahkan log service `web` ke bagian bawah `jawaban/06-logs.txt`.

### Misi 7 — Menulis & Membaca Data di Redis
1. **Aksi 7a:** Simpan key `status_misi` dengan nilai `BERHASIL` ke dalam service `cache`.
2. **Aksi 7b:** Baca kembali nilai key `status_misi` tersebut dan simpan ke `jawaban/07-redis-data.txt`.

### Misi 8 — Menguji Persistensi Data Setelah Restart
1. **Aksi 8a:** Restart service `cache` pada stack.
2. **Aksi 8b:** Baca kembali key `status_misi` dari Redis dan simpan ke `jawaban/08-after-restart.txt` untuk membuktikan data tidak hilang!

### Misi 9 — Scaling Service
Di folder `lab/worker-stack/` sudah ada `compose.yaml` sederhana dengan service `worker`.
1. **Aksi 9a:** Masuk ke `lab/worker-stack/` dan jalankan service `worker` sebanyak **3 replika/instance** di *background*.
2. **Aksi 9b:** Simpan daftar status service dari `lab/worker-stack/` ke `jawaban/09-scale.txt`.

### Misi 10 — Teardown Bersih
1. **Aksi 10a:** Matikan `lab/worker-stack` beserta seluruh container, network, dan volume-nya.
2. **Aksi 10b:** *(Opsional setelah cek)* Kamu juga bisa mematikan `lab/stack` setelah selesai praktik.
