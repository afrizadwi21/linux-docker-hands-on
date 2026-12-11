# Module 03 — Text Processing, Find, Redirection & Docker Volumes

**Linux Topics:** `sort`, `uniq`, `cut`, `tr`, `find`, `xargs`, stderr redirection  
**Docker Topics:** `volume` (named volumes), bind mounts, read-only mounts, volume backup

---

## Setup
```bash
bash setup.sh
```
Check your score anytime with:
```bash
bash check.sh
```

---

## 10 Interconnected Missions

### Mission 1 — Sorting & Counting Frequency
1. **Task 1a:** From `lab/data/akses.txt`, sort and count occurrences of each endpoint, ordered from most frequent to least frequent, and save to `answers/01-freq.txt`.
2. **Task 1b:** Save only the unique endpoints (no duplicates) to `answers/01-unik.txt`.

### Mission 2 — Column Extraction & Character Transformation
1. **Task 2a:** From `lab/data/users.csv` (comma-separated), extract column 1 (name) and column 3 (role), and save to `answers/02-kolom.txt`.
2. **Task 2b:** Convert the entire contents of `answers/02-kolom.txt` to UPPERCASE and save to `answers/02-kapital.txt`.

### Mission 3 — File Search
1. **Task 3a:** Find all `.conf` files inside `lab/sistem/` and save the paths to `answers/03-conf.txt`.
2. **Task 3b:** Find all files inside `lab/sistem/` larger than **10KB** and save the paths to `answers/03-besar.txt`.

### Mission 4 — Error Redirection
1. **Task 4a:** Run `ls /jalur-palsu-1 /jalur-palsu-2` and redirect **only stderr** to `answers/04-err.txt`.
2. **Task 4b:** Run `ls lab/data/users.csv /jalur-palsu-1` and redirect **both stdout and stderr** to `answers/04-all.txt`.

### Mission 5 — Creating Named Volumes
1. **Task 5a:** Create 2 Docker named volumes: **`vol-data-app`** and **`vol-log-app`**.
2. **Task 5b:** Save the list of existing volumes to `answers/05-volumes.txt`.

### Mission 6 — Testing Named Volume Persistence
1. **Task 6a:** Run an ephemeral `alpine:latest` container mounting `vol-data-app` at `/data` and write `DATA-PERSISTEN-OK` to `/data/catatan.txt`.
2. **Task 6b:** Run a **second** ephemeral `alpine:latest` container mounting `vol-data-app` at `/data`, read `/data/catatan.txt`, and save it to `answers/06-persisten.txt`.

### Mission 7 — Bind Mount Web Server
1. **Task 7a:** Run an `nginx:alpine` container named **`web-bind`** on port **`8092:80`** bind-mounting host directory `lab/web-konten` (use its absolute path) to `/usr/share/nginx/html`.
2. **Task 7b:** Edit `lab/web-konten/index.html` on the host to contain `Live Bind Mount OK`, then verify the change from inside `web-bind`.

### Mission 8 — Read-Only Bind Mount
1. **Task 8a:** Run an `alpine:latest` container named **`config-reader`** (`sleep 3600`) bind-mounting `lab/sistem/rahasia` to `/etc/appconf` in **read-only** mode.
2. **Task 8b:** Attempt to create `/etc/appconf/hack.txt` from inside `config-reader` and redirect the error message to `answers/08-ro-error.txt` to prove the mount is read-only!

### Mission 9 — Search & Bulk Operations
1. **Task 9a:** Find all `*.txt` files inside `lab/data/` and count lines per file plus the total, saving to `answers/09-total-baris.txt`.
2. **Task 9b:** Find all `*.tmp` files inside `lab/sistem/` and delete them automatically.

### Mission 10 — Volume Backup & Cleanup
1. **Task 10a:** Back up the contents of `vol-data-app` into `answers/10-backup-vol.tar.gz` using an ephemeral container.
2. **Task 10b:** Remove the unused `vol-log-app` volume.
