# Module 07 — Log Forensics (`awk`, `sed`) & Bash Automation

**Linux Topics:** `awk`, `sed`, Bash scripting (`$1`, `if`, `for`, `chmod +x`)  
**Docker Topics:** Automated container health checks, volume backups, dead-container cleanup, formatted image listings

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

### Mission 1 — Log Analysis (Columns & Aggregation)
Format of `lab/logs/access.log`: `IP METHOD PATH STATUS BYTES`.
1. **Task 1a:** Extract only **IP and PATH** from lines with status **`500`**, and save to `answers/01-error500.txt`.
2. **Task 1b:** Sum the entire **`BYTES`** column in `access.log`, and save the total to `answers/01-total-bytes.txt`.

### Mission 2 — Top IP Addresses
1. **Task 2a:** Extract all IP addresses from `lab/logs/access.log`, count occurrences per IP sorted from highest to lowest, and save to `answers/02-top-ip.txt`.
2. **Task 2b:** Extract only the #1 top IP line and save to `answers/02-juara-ip.txt`.

### Mission 3 — Bulk Config Editing
1. **Task 3a:** Replace all occurrences of `staging` with `production` *in-place* in `lab/configs/app.conf`.
2. **Task 3b:** Remove all comment lines starting with `#` from `lab/configs/app.conf` and save the clean config to `answers/03-clean.conf`.

### Mission 4 — Container Log Filtering
Container **`sim-proxy`** outputs logs in the format `[ACCESS] IP STATUS PATH`.
1. **Task 4a:** Filter **`sim-proxy`** logs for status `404`, strip the `[ACCESS] ` prefix from each line, and save to `answers/04-404.txt`.

### Mission 5 — Bash Container Health Check Script
1. **Task 5a:** Write an executable script `lab/scripts/cek-container.sh` that accepts 1 argument (container name `$1`). If the container is *running*, print `UP: <name>`; otherwise print `DOWN: <name>`.
2. **Task 5b:** Run the script against `sim-proxy` and save the output to `answers/05-cek.txt`.

### Mission 6 — Bash Loop Across Multiple Containers
1. **Task 6a:** Write an executable script `lab/scripts/cek-semua.sh` that loops over `sim-proxy`, `sim-worker`, and `tidak-ada`, checking each container's status.
2. **Task 6b:** Run the script and save the output to `answers/06-semua.txt`.

### Mission 7 — Automated Docker Volume Backup Script
`setup.sh` populated volume **`vol-penting`** with `/data/rahasia.db`.
1. **Task 7a:** Write an executable script `lab/scripts/backup-vol.sh` accepting `$1` (volume name) and `$2` (destination directory) that uses an ephemeral container to archive the volume into `$2/$1.tar.gz`.
2. **Task 7b:** Run the script to back up `vol-penting` into `answers/` so `answers/vol-penting.tar.gz` is created.

### Mission 8 — Automated Exited Container Cleanup Script
1. **Task 8a:** Write an executable script `lab/scripts/bersihkan-exited.sh` that finds all *exited* containers and removes them automatically (safely handling the case when none exist).
2. **Task 8b:** Run the script so `sim-dead-1` and `sim-dead-2` are automatically removed!

### Mission 9 — Custom Image Listing & Line Count
1. **Task 9a:** Save the local image list formatted as `<Repository>:<Tag> <Size>` to `answers/09-image-list.txt`.
2. **Task 9b:** Count the number of lines in `answers/09-image-list.txt` and save to `answers/09-image-count.txt`.

### Mission 10 — Automated Summary Report Script
1. **Task 10a:** Write an executable script `lab/scripts/laporan.sh` that prints the current date, the count of currently active containers, and the contents of `answers/02-juara-ip.txt`.
2. **Task 10b:** Run `lab/scripts/laporan.sh` and save the output to `answers/10-laporan.txt`.
