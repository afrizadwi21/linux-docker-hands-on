# Bootcamp Terpadu: Linux + Docker (Beginner → Professional)

Kurikulum ini menggabungkan **Linux CLI** dan **Docker** secara menyeluruh dari tingkat pemula (*Beginner*) hingga siap produksi (*Professional*).  
Setiap modul dirancang saling berkaitan, dengan **10–12 misi per modul**, **minimal 2 aksi per misi**, dan **tanpa bocoran perintah** di dalam soal agar kamu terbiasa berpikir dan mencari solusi layaknya engineer sungguhan.

---

## Peta Kurikulum Lengkap (10 Modul — 102 Misi / 210+ Aksi)

### Tingkat 1: Beginner (Fondasi Linux & Container)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 01 | `01-navigasi-dan-container-pertama` | `pwd`, `cd`, `ls -la/-lhS`, hidden files, `cat`, `head`, `tail`, `wc`, `grep`, `>`, `>>`, `\|` | `run` (`--rm`, `-d`, `--name`, `-p`, `-e`), `ps -a`, `logs`, `exec`, `inspect`, `start`, `stop`, `rm` | 12 Misi | 🟢 Siap |
| 02 | `02-manajemen-file-dan-dockerfile` | `mkdir -p`, `touch`, `cp`/`cp -r`, `mv` (pindah & rename), `rm`/`rm -r`, wildcards (`*`, `?`) | `Dockerfile` (`FROM`, `WORKDIR`, `COPY`, `RUN`, `ENV`, `CMD`), `build`, `images`, `tag`, `rmi` | 10 Misi | 🟢 Siap |

### Tingkat 2: Intermediate (Olah Data, Storage & Keamanan Dasar)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 03 | `03-teks-pipe-find-dan-volume` | `sort`, `uniq -c`, `cut`, `tr`, `find`, `xargs`, `2>`, `2>&1` | `docker volume` (named volume), bind mount (`-v`), read-only (`:ro`), backup volume | 10 Misi | 🟢 Siap |
| 04 | `04-permission-user-dan-security` | `chmod` (oktal & simbolik), `id`, `whoami`, `ln -s`, `ln`, `stat` | Non-root `USER` di Dockerfile, `COPY --chown`, `--user`, `--read-only`, `--tmpfs`, debug *Permission Denied* | 10 Misi | 🟢 Siap |

### Tingkat 3: Advanced (Sistem, Jaringan & Multi-Container)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 05 | `05-proses-arsip-dan-network` | `tar`, `zip`/`unzip`, `df -h`, `du -sh`, `ps`, `pgrep`, `kill` | `docker network create`, DNS internal antar-container, `network connect`, `--memory`/`--cpus`, `top`, `stats` | 10 Misi | 🟢 Siap |
| 06 | `06-docker-compose-stack` | Env file `.env`, pengujian endpoint `curl`, manajemen service | `compose.yaml`, multi-container (Web + Redis), `depends_on`, `healthcheck`, `up -d`, `down -v`, `--scale` | 10 Misi | 🟢 Siap |

### Tingkat 4: Professional (Automation, Sysadmin, Registry & Production)
| No | Folder Modul | Materi Linux | Materi Docker | Target | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 07 | `07-log-forensics-dan-scripting` | `awk`, `sed`, Bash script (`$1`, `if`, `for`, `chmod +x`) | Otomatisasi cek container, auto-backup volume, auto-cleanup container mati | 10 Misi | 🟢 Siap |
| 08 | `08-production-dan-troubleshooting` | Analisis root-cause, exit code, port bentrok, env & permission audit | `.dockerignore`, Multi-stage `Dockerfile`, `HEALTHCHECK`, `inspect` Go template, `--restart`, debug crash | 10 Misi | 🟢 Siap |
| 09 | `09-linux-sysadmin-networking` | `tee`, `diff`, `export`, `useradd`, `groupadd`, `chown`, `free -h`, `uptime`, `ss`, `ip`, `curl -I`, `ping`, `getent` | `docker cp`, manajemen paket & user di dalam container Linux | 10 Misi | 🟢 Siap |
| 10 | `10-docker-registry-dan-lifecycle-pro` | Manajemen arsip tarball, verifikasi REST API, audit disk | `ARG` vs `ENV`, `ENTRYPOINT` vs `CMD`, `history`, `diff`, `commit`, `save`/`load`, `export`/`import`, Local Registry `registry:2`, `push`/`pull`, `system df` | 10 Misi | 🟢 Siap |

---

## Cek Modul Mana Saja yang Belum Dikerjakan
Dari folder `bootcamp/`, jalankan:
```bash
bash cek-progres.sh
```
Script ini akan otomatis mengecek **semua 10 modul** dan menampilkan status masing-masing (`BELUM MULAI`, `PROGRES`, atau `LULUS (PASS)`).
