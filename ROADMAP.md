# Bootcamp Terpadu: Linux + Docker (Beginner → Professional)

Kurikulum ini menggabungkan **Linux CLI** dan **Docker** secara menyeluruh dari tingkat pemula (*Beginner*) hingga siap produksi (*Professional*).  
Setiap modul dirancang saling berkaitan, dengan **10–12 misi per modul** dan **minimal 2 aksi/variasi per misi** agar kamu cepat paham lewat praktik intensif.

---

## Peta Kurikulum Lengkap (8 Modul — Semua Siap Dikerjakan!)

### Tingkat 1: Beginner (Fondasi Linux & Container)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 01 | `01-navigasi-dan-container-pertama` | `pwd`, `cd` (relative/absolute), `ls -la/-lhS`, hidden files, `cat`, `head`, `tail`, `wc`, `grep`, `>`, `>>`, `\|` | `run` (`--rm`, `-d`, `--name`, `-p`, `-e`), `ps -a`, `logs`, `exec`, `inspect`, `start`, `stop`, `rm` | 12 Misi | 🟢 Siap Dikerjakan |
| 02 | `02-manajemen-file-dan-dockerfile` | `mkdir -p`, `touch`, `cp`/`cp -r`, `mv` (pindah & rename), `rm`/`rm -r`, wildcards (`*`, `?`) | `Dockerfile` (`FROM`, `WORKDIR`, `COPY`, `RUN`, `ENV`, `CMD`), `build`, `images`, `tag`, `rmi` | 10 Misi | 🟢 Siap Dikerjakan |

### Tingkat 2: Intermediate (Olah Data, Storage & Keamanan Dasar)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 03 | `03-teks-pipe-find-dan-volume` | `sort`, `uniq -c`, `cut`, `tr`, `find` (nama, tipe, ukuran), `xargs`, `2>`, `2>&1` | `docker volume` (named volume), bind mount (`-v`), read-only (`:ro`), backup volume | 10 Misi | 🟢 Siap Dikerjakan |
| 04 | `04-permission-user-dan-security` | `chmod` (oktal & simbolik), `id`, `ln -s` vs hard link `ln`, `stat` | Non-root `USER` di Dockerfile, `COPY --chown`, `--user`, `--read-only`, debug *Permission Denied* | 10 Misi | 🟢 Siap Dikerjakan |

### Tingkat 3: Advanced (Sistem, Jaringan & Multi-Container)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 05 | `05-proses-arsip-dan-network` | `ps`, `pgrep`, `kill`, `tar -czf/-xzf`, `zip`/`unzip`, `df -h`, `du -sh` | `docker network create`, DNS internal antar-container, `docker stats`, `docker top`, `--memory`/`--cpus` | 10 Misi | 🟢 Siap Dikerjakan |
| 06 | `06-docker-compose-stack` | Env file `.env`, manajemen port & service, healthcheck endpoint | `compose.yaml`, multi-container (Web + Redis), `depends_on`, `healthcheck`, `up -d`, `down -v`, `--scale` | 10 Misi | 🟢 Siap Dikerjakan |

### Tingkat 4: Professional (Otomatisasi, Optimasi & Production Troubleshooting)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 07 | `07-log-forensics-dan-scripting` | `awk` (agregasi IP/status), `sed` (stream & `-i`), Bash script (argumen, loop, fungsi, `if`) | Otomatisasi cek container, backup volume otomatis, cleanup container mati via script | 10 Misi | 🟢 Siap Dikerjakan |
| 08 | `08-production-dan-troubleshooting` | Analisis root-cause, inspeksi exit code, port bentrok, env & permission audit | Multi-stage `Dockerfile`, `.dockerignore`, `HEALTHCHECK`, `inspect` Go template, `--restart`, debug crash | 10 Misi | 🟢 Siap Dikerjakan |

---

## Cara Mengerjakan
1. Masuk ke folder modul:
   ```bash
   cd /home/afriza/belajar/belajarlinux/bootcamp/01-navigasi-dan-container-pertama
   ```
2. Jalankan `bash setup.sh` untuk membangun lab dan container simulasi.
3. Kerjakan **semua aksi** di setiap misi pada `SOAL.md`.
4. Verifikasi progresmu dengan `bash check.sh`.
5. Lanjutkan berurutan dari Modul 01 sampai Modul 08!
