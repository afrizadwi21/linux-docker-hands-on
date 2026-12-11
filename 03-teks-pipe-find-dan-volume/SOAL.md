# Modul 03 — Olah Teks, Find, Redirection & Docker Volume

**Materi Linux:** `sort`, `uniq -c`, `cut`, `tr`, `find`, `xargs`, `2>`, `2>&1`  
**Materi Docker:** `docker volume` (*named volume*), *bind mount* (`-v`), *read-only* (`:ro`), backup & restore volume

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

### Misi 1 — Mengurutkan & Menghitung Frekuensi (`sort`, `uniq -c`)
1. **Aksi 1a:** Dari `lab/data/akses.txt`, urutkan lalu hitung jumlah kemunculan tiap endpoint, urutkan dari yang terbanyak (`sort | uniq -c | sort -rn`), simpan ke `jawaban/01-freq.txt`.
2. **Aksi 1b:** Simpan daftar endpoint uniknya saja (`sort -u`) ke `jawaban/01-unik.txt`.

### Misi 2 — Memotong Kolom & Transformasi Huruf (`cut`, `tr`)
1. **Aksi 2a:** Dari `lab/data/users.csv` (dipisahkan koma `,`), ambil kolom ke-1 (nama) dan ke-3 (role) menggunakan `cut`, simpan ke `jawaban/02-kolom.txt`.
2. **Aksi 2b:** Ubah seluruh isi `jawaban/02-kolom.txt` menjadi HURUF KAPITAL menggunakan `tr`, simpan ke `jawaban/02-kapital.txt`.

### Misi 3 — Pencarian File (`find` × 2)
1. **Aksi 3a:** Cari semua file berekstensi `.conf` di dalam `lab/sistem/` menggunakan `find`, simpan hasilnya ke `jawaban/03-conf.txt`.
2. **Aksi 3b:** Cari semua file di dalam `lab/sistem/` yang berukuran lebih dari 10KB (`-size +10k`), simpan ke `jawaban/03-besar.txt`.

### Misi 4 — Redirection Error (`2>`, `2>&1`)
1. **Aksi 4a:** Jalankan `ls /jalur-palsu-1 /jalur-palsu-2` dan arahkan **hanya stderr** (`2>`) ke `jawaban/04-err.txt`.
2. **Aksi 4b:** Jalankan `ls lab/data/users.csv /jalur-palsu-1` dan arahkan **stdout + stderr** (`> ... 2>&1`) ke `jawaban/04-all.txt`.

### Misi 5 — Membuat Named Volume (`docker volume create`, `ls`)
1. **Aksi 5a:** Buat 2 named volume: **`vol-data-app`** dan **`vol-log-app`**.
2. **Aksi 5b:** Simpan daftar volume (`docker volume ls`) ke `jawaban/05-volumes.txt`.

### Misi 6 — Menguji Persistensi Named Volume
1. **Aksi 6a:** Jalankan container `--rm` `alpine:latest` yang me-mount `vol-data-app:/data` lalu menulis teks `DATA-PERSISTEN-OK` ke `/data/catatan.txt`.
2. **Aksi 6b:** Jalankan container `--rm` **kedua** `alpine:latest` yang me-mount `vol-data-app:/data`, baca `/data/catatan.txt`, dan simpan ke `jawaban/06-persisten.txt`.

### Misi 7 — Bind Mount Web Server (`-v host:container`)
1. **Aksi 7a:** Jalankan container `nginx:alpine` bernama **`web-bind`** di port **`8092:80`** dengan bind mount folder host `$(pwd)/lab/web-konten` ke `/usr/share/nginx/html`.
2. **Aksi 7b:** Edit `lab/web-konten/index.html` di host agar berisi `Live Bind Mount OK`, lalu verifikasi langsung dari dalam container (`docker exec web-bind cat /usr/share/nginx/html/index.html`).

### Misi 8 — Bind Mount Read-Only (`:ro`)
1. **Aksi 8a:** Jalankan container `alpine:latest` bernama **`config-reader`** (`sleep 3600`) dengan bind mount `$(pwd)/lab/sistem/rahasia:/etc/appconf:ro`.
2. **Aksi 8b:** Coba buat file `/etc/appconf/hack.txt` dari dalam container `config-reader` dan arahkan pesan error-nya (`2>`) ke `jawaban/08-ro-error.txt` untuk membuktikan mount bersifat *read-only*!

### Misi 9 — `find` + `xargs` (`find ... | xargs`)
1. **Aksi 9a:** Cari semua file `*.txt` di dalam `lab/data/` lalu hitung baris tiap file dengan `xargs wc -l`, simpan ke `jawaban/09-total-baris.txt`.
2. **Aksi 9b:** Cari semua file `*.tmp` di dalam `lab/sistem/` dan hapus semuanya menggunakan `find` + `xargs rm` (atau `-delete`).

### Misi 10 — Backup Volume & Hapus Volume
1. **Aksi 10a:** Backup isi `vol-data-app` menjadi file arsip `jawaban/10-backup-vol.tar.gz` menggunakan container `--rm` (`tar -czf`).
2. **Aksi 10b:** Hapus volume `vol-log-app` yang tidak terpakai dengan `docker volume rm vol-log-app`.
