# Modul 01 — Operasi SpaceDock: Navigasi Linux & Container Pertama

**Materi Linux:** `pwd`, `cd` (relative & absolute path), `ls -la`, `ls -lhS`, *hidden files*, `cat`, `head`, `tail`, `wc`, `grep`, redirection (`>`, `>>`), pipe (`|`)  
**Materi Docker:** `docker run` (`--rm`, `-d`, `--name`, `-p`, `-e`), `docker ps -a`, `docker logs`, `docker exec`, `docker inspect`, `docker start`, `docker stop`, `docker rm`

---

## Alur Cerita Misi
Hari pertamamu di **Stasiun SpaceDock** dimulai! Setiap misi saling terhubung dan masing-masing memiliki **2–3 aksi wajib** supaya skill Linux & Docker kamu langsung nempel lewat pengulangan yang nyata.

## Persiapan
```bash
bash setup.sh
```
Cek progres kapan saja dengan:
```bash
bash check.sh
```
*(Semua file jawaban disimpan di folder `jawaban/` sesuai nama yang diminta).*

---

## 12 Misi Saling Berkaitan (26+ Aksi Praktik)

### Misi 1 — Orientasi Markas, Hidden Files & Ukuran Arsip
1. **Aksi 1a:** Masuk ke `lab/markas/`, temukan **2 hidden file** (`.kode-akses` dan `.koordinat`). Gabungkan isi keduanya ke `jawaban/01-identitas.txt`.
2. **Aksi 1b:** Periksa isi folder `lab/markas/log-arsip/` dengan mengurutkan ukuran file dari yang terbesar dalam format *human-readable*, lalu simpan output daftar tersebut ke `jawaban/01-arsip-terbesar.txt`.

---

### Misi 2 — Navigasi Labirin: Absolute Path vs Relative Path
1. **Aksi 2a:** Dari `lab/markas/`, telusuri sektor-sektor hingga menemukan file `kunci-kapal.txt` (tersembunyi di dalam salah satu subdirektori). Saat berada di direktori file tersebut, simpan **absolute path** direktori itu ke `jawaban/02-lokasi-kunci.txt`.
2. **Aksi 2b:** Dari direktori `kunci-kapal.txt` tadi, berpindahlah menggunakan **relative path** menuju `lab/markas/sektor-alpha/gudang/`, lalu salin isi `daftar-barang.txt` ke `jawaban/02-gudang.txt`.

---

### Misi 3 — Membaca Sebagian Log & Statistik Teks
Di `lab/markas/log-arsip/telemetri.log` terdapat banyak baris log mesin.
1. **Aksi 3a:** Ambil **5 baris pertama** dan simpan ke `jawaban/03-awal.txt`.
2. **Aksi 3b:** Ambil **5 baris terakhir** dan simpan ke `jawaban/03-akhir.txt`.
3. **Aksi 3c:** Hitung **jumlah baris** dan **jumlah kata** dari `telemetri.log`, lalu simpan keduanya ke `jawaban/03-statistik.txt`.

---

### Misi 4 — Menjalankan Container Sekali Jalan
1. **Aksi 4a:** Jalankan container sementara (otomatis terhapus setelah selesai) dari image `alpine:latest` untuk menampilkan nama kernel dan arsitektur mesin (`uname -s -m`), lalu simpan output-nya ke `jawaban/04-kernel.txt`.
2. **Aksi 4b:** Jalankan container sementara kedua dari image `alpine:latest` untuk membaca `/etc/os-release`, lalu simpan output-nya ke `jawaban/04-os.txt`.

---

### Misi 5 — Menyalakan 2 Web Server Background
1. **Aksi 5a:** Jalankan container web server utama dari image `nginx:alpine` di *background* dengan nama **`spacedock-web`** dan port mapping host **`8088`** ke container **`80`**.
2. **Aksi 5b:** Jalankan container web server kedua dari image `nginx:alpine` di *background* dengan nama **`spacedock-docs`** dan port mapping host **`8089`** ke container **`80`**.

---

### Misi 6 — Menyusup ke Container `kapal-kargo`
`setup.sh` sudah menjalankan container **`kapal-kargo`**.
1. **Aksi 6a:** Periksa isi direktori `/opt/kargo` di dalam container **`kapal-kargo`** untuk menemukan *hidden file* di sana, lalu simpan isi *hidden file* tersebut ke `jawaban/06-manifest.txt`.
2. **Aksi 6b:** Hitung jumlah baris (jumlah kru) di `/opt/kargo/kru.txt` di dalam **`kapal-kargo`** dan simpan hasilnya ke `jawaban/06-jumlah-kru.txt`.

---

### Misi 7 — Mengisi Konten ke Kedua Web Server
Hubungkan hasil Misi 1 dengan Misi 5!
1. **Aksi 7a:** Di dalam container **`spacedock-web`**, buat file `/usr/share/nginx/html/status.html` yang berisi teks:
   `SpaceDock Online - Siap Meluncur!`
2. **Aksi 7b:** Di dalam container **`spacedock-docs`**, buat file `/usr/share/nginx/html/info.html` yang berisi kode akses dari Misi 1:
   `SPACEDOCK-ALPHA-9942`

---

### Misi 8 — Mengirim Koordinat via Environment Variable
Jalankan **2 container satelit** di *background* dari image `alpine:latest` agar tetap hidup selama 3600 detik (`sleep 3600`):
1. **Aksi 8a:** Container bernama **`radar-utara`** dengan environment variable `SEKTOR=ORION-7` dan `FREKUENSI=4320`.
2. **Aksi 8b:** Container bernama **`radar-selatan`** dengan environment variable `SEKTOR=VEGA-3` dan `FREKUENSI=8810`.

---

### Misi 9 — Menyaring Log Container
Container **`kotak-hitam`** mencetak log campuran `[INFO]`, `[WARN]`, dan `[ALERT] SINYAL_DARURAT`.
1. **Aksi 9a:** Saring hanya baris yang mengandung **`SINYAL_DARURAT`** dari log **`kotak-hitam`** dan simpan ke `jawaban/09-sinyal.txt`.
2. **Aksi 9b:** Hitung berapa banyak baris yang mengandung kata **`warn`** (*case-insensitive*) dari log **`kotak-hitam`**, lalu simpan angkanya ke `jawaban/09-jumlah-warn.txt`.

---

### Misi 10 — Menggabungkan Data Container + Data Host
1. **Aksi 10a:** Dari `/opt/kargo/kru.txt` di dalam container **`kapal-kargo`**, saring hanya kru yang memiliki kata **`Teknisi`** atau **`Mesin`**, simpan ke `jawaban/10-tim-teknis.txt`.
2. **Aksi 10b:** Tambahkan isi file host `lab/markas/sektor-alpha/gudang/catatan-teknis.txt` ke bagian bawah `jawaban/10-tim-teknis.txt` (tanpa menimpa baris sebelumnya) sehingga menjadi satu laporan gabungan!

---

### Misi 11 — Inspeksi Container Berjalan
1. **Aksi 11a:** Simpan daftar seluruh container yang sedang berjalan ke `jawaban/11-ps-aktif.txt`.
2. **Aksi 11b:** Cari **IP Address** internal milik container **`spacedock-web`**, lalu simpan ke `jawaban/11-ip-web.txt`.

---

### Misi 12 — Siklus Hidup Container: Stop, Remove & Start
`setup.sh` menyiapkan 3 container simulasi: `debris-1` (running), `debris-2` (exited), dan `mesin-cadangan` (exited).
1. **Aksi 12a:** Hentikan `debris-1`, lalu hapus **kedua** container debris (`debris-1` dan `debris-2`) sampai tidak tersisa di daftar container.
2. **Aksi 12b:** Nyalakan kembali container **`mesin-cadangan`** yang sedang mati agar statusnya menjadi *running*!
