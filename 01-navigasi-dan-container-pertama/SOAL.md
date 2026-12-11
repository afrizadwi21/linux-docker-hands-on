# Module 01 — Operation SpaceDock: Linux Navigation & First Containers

**Linux Topics:** `pwd`, `cd` (relative & absolute paths), `ls`, hidden files, `cat`, `head`, `tail`, `wc`, `grep`, redirection, pipes  
**Docker Topics:** `run` (`--rm`, `-d`, `--name`, `-p`, `-e`), `ps`, `logs`, `exec`, `inspect`, `start`, `stop`, `rm`

---

## Mission Briefing
Welcome to **SpaceDock Station**! Today is your first shift as a *Junior DevOps Engineer*. Every mission below is interconnected and contains **2–3 required tasks** so your Linux and Docker skills stick through real repetition.

## Setup
```bash
bash setup.sh
```
Check your score anytime with:
```bash
bash check.sh
```
*(Save all requested output files inside `answers/` with the exact filenames specified).*

---

## 12 Interconnected Missions (26+ Tasks)

### Mission 1 — Station Orientation, Hidden Files & Archive Sizes
1. **Task 1a:** Enter `lab/markas/`, locate the **2 hidden files** (`.kode-akses` and `.koordinat`). Combine their contents into `answers/01-identitas.txt`.
2. **Task 1b:** List the contents of `lab/markas/log-arsip/` sorted by file size from largest to smallest in *human-readable* format, and save that listing to `answers/01-arsip-terbesar.txt`.

---

### Mission 2 — Directory Labyrinth: Absolute vs Relative Paths
1. **Task 2a:** From `lab/markas/`, explore the sectors until you find `kunci-kapal.txt` (hidden inside one of the subdirectories). While inside that directory, save its **absolute path** to `answers/02-lokasi-kunci.txt`.
2. **Task 2b:** From the `kunci-kapal.txt` directory, navigate using a **relative path** to `lab/markas/sektor-alpha/gudang/`, then copy the contents of `daftar-barang.txt` into `answers/02-gudang.txt`.

---

### Mission 3 — Partial File Inspection & Text Statistics
`lab/markas/log-arsip/telemetri.log` contains many lines of engine logs.
1. **Task 3a:** Extract the **first 5 lines** and save them to `answers/03-awal.txt`.
2. **Task 3b:** Extract the **last 5 lines** and save them to `answers/03-akhir.txt`.
3. **Task 3c:** Count the **total lines** and **total words** in `telemetri.log`, and save both results to `answers/03-statistik.txt`.

---

### Mission 4 — Ephemeral Containers
1. **Task 4a:** Run a temporary container (auto-removed on exit) from `alpine:latest` that outputs the kernel name and machine architecture (`uname -s -m`), and save the output to `answers/04-kernel.txt`.
2. **Task 4b:** Run a second temporary container from `alpine:latest` to read `/etc/os-release`, and save the output to `answers/04-os.txt`.

---

### Mission 5 — Launching Two Background Web Servers
1. **Task 5a:** Run an `nginx:alpine` container in the background named **`spacedock-web`** mapping host port **`8088`** to container port **`80`**.
2. **Task 5b:** Run a second `nginx:alpine` container in the background named **`spacedock-docs`** mapping host port **`8089`** to container port **`80`**.

---

### Mission 6 — Infiltrating `kapal-kargo`
`setup.sh` has already started a container named **`kapal-kargo`**.
1. **Task 6a:** Inspect `/opt/kargo` inside **`kapal-kargo`** to find the hidden file there, and save its contents to `answers/06-manifest.txt`.
2. **Task 6b:** Count the number of lines (crew members) in `/opt/kargo/kru.txt` inside **`kapal-kargo`** and save the count to `answers/06-jumlah-kru.txt`.

---

### Mission 7 — Deploying Content to Both Web Servers
Connect Mission 1 with Mission 5!
1. **Task 7a:** Inside **`spacedock-web`**, create `/usr/share/nginx/html/status.html` containing:
   `SpaceDock Online - Siap Meluncur!`
2. **Task 7b:** Inside **`spacedock-docs`**, create `/usr/share/nginx/html/info.html` containing the access code from Mission 1:
   `SPACEDOCK-ALPHA-9942`

---

### Mission 8 — Passing Coordinates via Environment Variables
Run **2 satellite containers** in the background from `alpine:latest` keeping them alive for 3600 seconds (`sleep 3600`):
1. **Task 8a:** Container named **`radar-utara`** with environment variables `SEKTOR=ORION-7` and `FREKUENSI=4320`.
2. **Task 8b:** Container named **`radar-selatan`** with environment variables `SEKTOR=VEGA-3` and `FREKUENSI=8810`.

---

### Mission 9 — Filtering Container Logs
Container **`kotak-hitam`** prints mixed logs containing `[INFO]`, `[WARN]`, and `[ALERT] SINYAL_DARURAT`.
1. **Task 9a:** Filter only the lines containing **`SINYAL_DARURAT`** from **`kotak-hitam`** logs and save them to `answers/09-sinyal.txt`.
2. **Task 9b:** Count how many lines contain the word **`warn`** (*case-insensitive*) in **`kotak-hitam`** logs, and save the number to `answers/09-jumlah-warn.txt`.

---

### Mission 10 — Merging Container Data & Host Data
1. **Task 10a:** From `/opt/kargo/kru.txt` inside **`kapal-kargo`**, filter only crew members matching **`Teknisi`** or **`Mesin`**, and save them to `answers/10-tim-teknis.txt`.
2. **Task 10b:** Append the contents of host file `lab/markas/sektor-alpha/gudang/catatan-teknis.txt` to the bottom of `answers/10-tim-teknis.txt` without overwriting existing lines!

---

### Mission 11 — Inspecting Running Containers
1. **Task 11a:** Save the list of all currently running containers to `answers/11-ps-aktif.txt`.
2. **Task 11b:** Retrieve the internal **IP Address** of **`spacedock-web`**, and save it to `answers/11-ip-web.txt`.

---

### Mission 12 — Container Lifecycle: Stop, Remove & Start
`setup.sh` created 3 simulation containers: `debris-1` (running), `debris-2` (exited), and `mesin-cadangan` (exited).
1. **Task 12a:** Stop `debris-1`, then remove **both** debris containers (`debris-1` and `debris-2`) so neither appears in the container list.
2. **Task 12b:** Start the stopped **`mesin-cadangan`** container so its status becomes *running*!
