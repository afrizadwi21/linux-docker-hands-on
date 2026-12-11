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
1. **Aksi 1a:** Masuk ke `lab/markas/`, temukan **2 hidden file** (`.kode-akses` dan `.koordinat`) menggunakan `ls -la`. Gabungkan isi keduanya ke `jawaban/01-identitas.txt` (pakai `>` lalu `>>`).
2. **Aksi 1b:** Periksa isi folder `lab/markas/log-arsip/` dengan mengurutkan ukuran file dari yang terbesar dalam format mudah dibaca (`ls -lhS`). Simpan output `ls -lhS` tersebut ke `jawaban/01-arsip-terbesar.txt`.

---

### Misi 2 — Navigasi Labirin: Absolute Path vs Relative Path
1. **Aksi 2a:** Dari `lab/markas/`, telusuri sektor-sektor hingga menemukan file `kunci-kapal.txt` (tersembunyi di dalam salah satu subdirektori). Saat berada di direktori file tersebut, simpan **absolute path** direktori itu (`pwd`) ke `jawaban/02-lokasi-kunci.txt`.
2. **Aksi 2b:** Dari direktori `kunci-kapal.txt` tadi, berpindahlah menggunakan **relative path** (`../...`) menuju `lab/markas/sektor-alpha/gudang/`, lalu salin isi `daftar-barang.txt` ke `jawaban/02-gudang.txt`.

---

### Misi 3 — Membaca Sebagian Log & Statistik Teks (`head`, `tail`, `wc`)
Di `lab/markas/log-arsip/telemetri.log` terdapat banyak baris log mesin.
1. **Aksi 3a:** Ambil **5 baris pertama** menggunakan `head` dan simpan ke `jawaban/03-awal.txt`.
2. **Aksi 3b:** Ambil **5 baris terakhir** menggunakan `tail` dan simpan ke `jawaban/03-akhir.txt`.
3. **Aksi 3c:** Hitung **jumlah baris** (`wc -l`) dan **jumlah kata** (`wc -w`) dari `telemetri.log`, lalu simpan keduanya ke `jawaban/03-statistik.txt` (pakai `>` dan `>>`).

---

### Misi 4 — Menjalankan Container Sekali Jalan (`docker run --rm`)
1. **Aksi 4a:** Jalankan container sementara (`--rm`) dari image `alpine:latest` dengan perintah `uname -s -m`, lalu simpan output-nya ke `jawaban/04-kernel.txt`.
2. **Aksi 4b:** Jalankan container sementara (`--rm`) kedua dari image `alpine:latest` untuk membaca `/etc/os-release`, lalu simpan output-nya ke `jawaban/04-os.txt`.

---

### Misi 5 — Menyalakan 2 Web Server Background (`docker run -d --name -p`)
1. **Aksi 5a:** Jalankan container web server utama dari image `nginx:alpine` di background (`-d`) dengan nama **`spacedock-web`** dan port mapping **`8088:80`**.
2. **Aksi 5b:** Jalankan container web server kedua dari image `nginx:alpine` di background (`-d`) dengan nama **`spacedock-docs`** dan port mapping **`8089:80`**.

---

### Misi 6 — Menyusup ke Container `kapal-kargo` (`docker exec`)
`setup.sh` sudah menjalankan container **`kapal-kargo`**.
1. **Aksi 6a:** Gunakan `docker exec` untuk mencari hidden file di `/opt/kargo` (`ls -la /opt/kargo`), lalu simpan isi hidden file tersebut ke `jawaban/06-manifest.txt`.
2. **Aksi 6b:** Gunakan `docker exec` + `wc -l` untuk menghitung jumlah kru di `/opt/kargo/kru.txt` dan simpan hasilnya ke `jawaban/06-jumlah-kru.txt`.

---

### Misi 7 — Mengisi Konten ke Kedua Web Server (`docker exec`)
Hubungkan hasil Misi 1 dengan Misi 5!
1. **Aksi 7a:** Di dalam container **`spacedock-web`**, buat file `/usr/share/nginx/html/status.html` yang berisi:
   `SpaceDock Online - Siap Meluncur!`
2. **Aksi 7b:** Di dalam container **`spacedock-docs`**, buat file `/usr/share/nginx/html/info.html` yang berisi kode akses dari Misi 1:
   `SPACEDOCK-ALPHA-9942`

*(Opsional: uji keduanya dengan `curl http://localhost:8088/status.html` dan `curl http://localhost:8089/info.html`!)*

---

### Misi 8 — Mengirim Koordinat via Environment Variable (`docker run -d -e`)
Jalankan **2 container satelit** di background dari image `alpine:latest` dengan perintah `sleep 3600`:
1. **Aksi 8a:** Container bernama **`radar-utara`** dengan env `SEKTOR=ORION-7` dan `FREKUENSI=4320`.
2. **Aksi 8b:** Container bernama **`radar-selatan`** dengan env `SEKTOR=VEGA-3` dan `FREKUENSI=8810`.

---

### Misi 9 — Menyaring Log Container dengan `grep` (`docker logs` + `|`)
Container **`kotak-hitam`** mencetak log campuran `[INFO]`, `[WARN]`, dan `[ALERT] SINYAL_DARURAT`.
1. **Aksi 9a:** Saring hanya baris yang mengandung **`SINYAL_DARURAT`** dari `docker logs kotak-hitam` dan simpan ke `jawaban/09-sinyal.txt`.
2. **Aksi 9b:** Hitung berapa banyak baris yang mengandung kata **`warn`** (tidak peduli huruf besar/kecil, pakai `grep -ic` atau `grep -i ... | wc -l`) dari `docker logs kotak-hitam`, lalu simpan angkanya ke `jawaban/09-jumlah-warn.txt`.

---

### Misi 10 — Menggabungkan Data Container + Data Host (`docker exec` + `grep` + `>>`)
1. **Aksi 10a:** Dari `/opt/kargo/kru.txt` di dalam container **`kapal-kargo`**, saring hanya kru yang memiliki kata **`Teknisi`** atau **`Mesin`** (misal dengan `grep -E "Teknisi|Mesin"`), simpan ke `jawaban/10-tim-teknis.txt`.
2. **Aksi 10b:** Tambahkan (`>>`) isi file host `lab/markas/sektor-alpha/gudang/catatan-teknis.txt` ke bagian bawah `jawaban/10-tim-teknis.txt` sehingga menjadi satu laporan gabungan!

---

### Misi 11 — Inspeksi Container Berjalan (`docker ps` & `docker inspect`)
1. **Aksi 11a:** Simpan daftar seluruh container yang sedang berjalan (`docker ps`) ke `jawaban/11-ps-aktif.txt`.
2. **Aksi 11b:** Gunakan `docker inspect` untuk mendapatkan **IP Address** internal container **`spacedock-web`**, lalu simpan ke `jawaban/11-ip-web.txt`.
   > *Petunjuk:* `docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' spacedock-web`

---

### Misi 12 — Siklus Hidup Container: Stop, Remove & Start (`docker stop`, `docker rm`, `docker start`)
`setup.sh` menyiapkan 3 container simulasi: `debris-1` (running), `debris-2` (exited), dan `mesin-cadangan` (exited).
1. **Aksi 12a:** Hentikan `debris-1` (`docker stop`), lalu hapus **kedua** container debris (`debris-1` dan `debris-2` dengan `docker rm`) sampai tidak ada lagi di `docker ps -a`.
2. **Aksi 12b:** Nyalakan kembali container **`mesin-cadangan`** yang sedang mati menggunakan `docker start mesin-cadangan` agar statusnya menjadi `running`!
