# Modul 07 — Log Forensics (`awk`, `sed`) & Bash Automation Docker

**Materi Linux:** `awk`, `sed`, Bash scripting (`$1`, `if`, `for`, fungsi, `chmod +x`)  
**Materi Docker:** Otomatisasi health check, auto-backup volume, auto-cleanup container mati, format output `docker images`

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

### Misi 1 — Analisis Log (Kolom & Agregasi)
Format `lab/logs/access.log`: `IP METHOD PATH STATUS BYTES`.
1. **Aksi 1a:** Cetak hanya **IP dan PATH** dari baris yang berstatus **`500`**, simpan ke `jawaban/01-error500.txt`.
2. **Aksi 1b:** Jumlahkan seluruh kolom **`BYTES`** di `access.log`, simpan totalnya ke `jawaban/01-total-bytes.txt`.

### Misi 2 — Top IP
1. **Aksi 2a:** Ambil seluruh kolom IP dari `lab/logs/access.log`, hitung frekuensi tiap IP dan urutkan dari yang terbanyak, simpan ke `jawaban/02-top-ip.txt`.
2. **Aksi 2b:** Ambil IP peringkat #1 saja dan simpan ke `jawaban/02-juara-ip.txt`.

### Misi 3 — Edit Konfigurasi Massal
1. **Aksi 3a:** Ubah semua kata `staging` menjadi `production` secara langsung (*in-place*) di file `lab/configs/app.conf`.
2. **Aksi 3b:** Hapus semua baris komentar yang diawali `#` dari `lab/configs/app.conf` dan simpan hasilnya ke `jawaban/03-clean.conf`.

### Misi 4 — Filter Log Container
Container **`sim-proxy`** mencetak log dengan format `[ACCESS] IP STATUS PATH`.
1. **Aksi 4a:** Saring log `sim-proxy` yang berstatus `404`, lalu bersihkan teks `[ACCESS] ` dari tiap barisnya, simpan ke `jawaban/04-404.txt`.

### Misi 5 — Script Bash Pengecek Status Container
1. **Aksi 5a:** Buat script `lab/scripts/cek-container.sh` (pastikan *executable*) yang menerima 1 argumen nama container (`$1`). Jika container berstatus *running*, cetak `UP: <nama>`, selain itu cetak `DOWN: <nama>`.
2. **Aksi 5b:** Jalankan script tersebut untuk mengecek `sim-proxy` dan simpan output-nya ke `jawaban/05-cek.txt`.

### Misi 6 — Script Bash Loop Banyak Container
1. **Aksi 6a:** Buat script `lab/scripts/cek-semua.sh` (pastikan *executable*) yang melakukan perulangan (*loop*) untuk mengecek `sim-proxy`, `sim-worker`, dan `tidak-ada`.
2. **Aksi 6b:** Jalankan script tersebut dan simpan hasilnya ke `jawaban/06-semua.txt`.

### Misi 7 — Script Auto-Backup Volume Docker
`setup.sh` sudah mengisi volume **`vol-penting`** dengan file `/data/rahasia.db`.
1. **Aksi 7a:** Buat script `lab/scripts/backup-vol.sh` (*executable*) yang menerima `$1` (nama volume) dan `$2` (path folder tujuan), lalu membackup isi volume tersebut ke dalam file `$2/$1.tar.gz` menggunakan container sementara.
2. **Aksi 7b:** Jalankan script tersebut untuk membackup `vol-penting` ke folder `jawaban/` sehingga tercipta `jawaban/vol-penting.tar.gz`.

### Misi 8 — Script Auto-Cleanup Container Exited
1. **Aksi 8a:** Buat script `lab/scripts/bersihkan-exited.sh` (*executable*) yang mencari seluruh container berstatus *exited* dan menghapusnya otomatis (aman jika tidak ada container exited).
2. **Aksi 8b:** Jalankan script tersebut agar container `sim-dead-1` dan `sim-dead-2` otomatis terhapus!

### Misi 9 — Format Output Image & Hitung Baris
1. **Aksi 9a:** Simpan daftar image dengan format kustom `<Repository>:<Tag> <Size>` ke `jawaban/09-image-list.txt`.
2. **Aksi 9b:** Hitung jumlah baris di `jawaban/09-image-list.txt` dan simpan ke `jawaban/09-image-count.txt`.

### Misi 10 — Script Laporan Akhir Otomatis
1. **Aksi 10a:** Buat script `lab/scripts/laporan.sh` (*executable*) yang mencetak tanggal saat ini, jumlah container yang sedang aktif, dan isi `jawaban/02-juara-ip.txt`.
2. **Aksi 10b:** Jalankan `lab/scripts/laporan.sh` dan simpan hasilnya ke `jawaban/10-laporan.txt`.
