# Modul 10 — Docker Registry, Image Lifecycle & Pro Patterns

**Materi Docker:** `ARG` vs `ENV`, `ENTRYPOINT` vs `CMD`, `docker history`, `docker diff`, `docker commit`, `docker save`/`load`, `docker export`/`import`, Local Registry (`registry:2`), `docker push`/`pull`, `docker system df`  
**Materi Linux:** Manajemen arsip tarball, verifikasi endpoint HTTP, inspeksi layer & disk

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

### Misi 1 — `ARG` vs `ENV` saat Build (`--build-arg`)
1. **Aksi 1a:** Di `lab/arg-app/Dockerfile`, buat image berbasis `alpine:latest` yang memiliki build argument `APP_VER=1.0` lalu meneruskannya ke `ENV VERSION=$APP_VER`, dan mencetak `echo "Versi: $VERSION"` saat dijalankan.
2. **Aksi 1b:** Build image tersebut sebagai **`arg-demo:2.5`** dengan menimpa `APP_VER` menjadi **`2.5`** saat build, lalu jalankan sekali jalan dan simpan output-nya ke `jawaban/01-arg.txt`.

### Misi 2 — `ENTRYPOINT` + `CMD`
1. **Aksi 2a:** Di `lab/entry-app/Dockerfile`, buat image berbasis `alpine:latest` dengan `ENTRYPOINT ["echo", "Halo"]` dan `CMD ["Guest"]`. Build sebagai **`greeter:1.0`**.
2. **Aksi 2b:** Jalankan `greeter:1.0` tanpa argumen tambahan (`> jawaban/02-default.txt`), lalu jalankan lagi dengan argumen `DevOps` (`> jawaban/02-custom.txt`) untuk melihat perbedaan `ENTRYPOINT` dan `CMD`.

### Misi 3 — Audit Layer Image & Perubahan Filesystem (`history`, `diff`)
1. **Aksi 3a:** Periksa riwayat layer dari image `greeter:1.0` dan simpan ke `jawaban/03-history.txt`.
2. **Aksi 3b:** `setup.sh` menjalankan container **`dirty-box`**. Periksa file apa saja yang berubah/ditambahkan di dalam container tersebut (`docker diff`) dan simpan ke `jawaban/03-diff.txt`.

### Misi 4 — Membuat Snapshot Container menjadi Image (`docker commit`)
1. **Aksi 4a:** Simpan perubahan pada container **`dirty-box`** menjadi image baru bernama **`snapshot-app:v1`**.
2. **Aksi 4b:** Jalankan container sementara dari `snapshot-app:v1` untuk membaca file `/opt/perubahan.txt` dan simpan hasilnya ke `jawaban/04-snapshot.txt`.

### Misi 5 — `docker save` & `docker load` (Offline Image Transfer)
1. **Aksi 5a:** Ekspor image **`greeter:1.0`** menjadi file arsip `jawaban/05-greeter.tar`.
2. **Aksi 5b:** Hapus image `greeter:1.0` dari lokal, lalu muat (*load*) kembali dari `jawaban/05-greeter.tar` dan buktikan image tersebut kembali ada!

### Misi 6 — `docker export` & `docker import` (Container Filesystem)
1. **Aksi 6a:** Ekspor filesystem container **`dirty-box`** menjadi file tar `jawaban/06-dirty-fs.tar`.
2. **Aksi 6b:** Impor `jawaban/06-dirty-fs.tar` menjadi image baru bernama **`imported-fs:v1`**.

### Misi 7 — Menjalankan Local Docker Registry (`registry:2`)
1. **Aksi 7a:** Jalankan container Docker Registry lokal dari image `registry:2` di *background* dengan nama **`local-registry`** dan port mapping **`5000:5000`**.
2. **Aksi 7b:** Verifikasi API katalog registry (`http://localhost:5000/v2/_catalog`) dan simpan responsnya ke `jawaban/07-catalog-empty.txt`.

### Misi 8 — Tag & Push Image ke Local Registry
1. **Aksi 8a:** Beri tag pada `arg-demo:2.5` menjadi **`localhost:5000/arg-demo:2.5`**, lalu *push* ke local registry!
2. **Aksi 8b:** Cek kembali `http://localhost:5000/v2/_catalog` dan simpan ke `jawaban/08-catalog-filled.txt` untuk membuktikan `arg-demo` sudah tersimpan di registry lokal.

### Misi 9 — Pull Image dari Local Registry
1. **Aksi 9a:** Hapus image `localhost:5000/arg-demo:2.5` dari mesin lokal.
2. **Aksi 9b:** Tarik (*pull*) kembali `localhost:5000/arg-demo:2.5` dari local registry, lalu jalankan sekali jalan ke `jawaban/09-pulled.txt`.

### Misi 10 — Audit Ruang Disk Docker (`system df`) & Cleanup
1. **Aksi 10a:** Simpan laporan penggunaan disk Docker (`docker system df`) ke `jawaban/10-system-df.txt`.
2. **Aksi 10b:** Hentikan dan hapus container **`dirty-box`** dan **`local-registry`**.
