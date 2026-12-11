# Linux + Docker Hands-On Bootcamp (Beginner → Professional)

Repositori dokumentasi pembelajaran **Linux CLI** dan **Docker** berbasis praktik langsung (*hands-on*).  
Setiap modul dilengkapi dengan:
- `SOAL.md` — Skenario misi & daftar soal bertingkat (minimal 2 aksi per misi, saling berkaitan).
- `setup.sh` — Script otomatis untuk membangun direktori lab dan container simulasi.
- `check.sh` — Validator otomatis untuk menguji hasil pekerjaanmu (`PASS` / `FAIL`).

## Prasyarat
- OS Linux (atau WSL2)
- Bash
- Docker Engine & Docker Compose (`docker compose version`)

## Daftar Kurikulum
Lihat peta lengkap **10 modul** (102 misi, 210+ aksi) dari **Beginner → Intermediate → Advanced → Professional** di [ROADMAP.md](./ROADMAP.md).

## Cek Progres Semua Modul
Untuk melihat modul mana saja yang sudah lulus dan mana yang belum dikerjakan:
```bash
bash cek-progres.sh
```

## Cara Menjalankan Modul
```bash
cd 01-navigasi-dan-container-pertama
bash setup.sh
# Baca SOAL.md dan kerjakan di terminal
bash check.sh
```

> **Catatan GitHub:** Folder `lab/` dan `jawaban/` otomatis diabaikan oleh `.gitignore` agar repositori tetap bersih berisi kurikulum, soal, dan script lab saja.
