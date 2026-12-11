# Module 05 — Processes, Archives, Disk & Docker Networking

**Linux Topics:** `tar`, `zip`, `unzip`, `df -h`, `du -sh`, `ps`, `pgrep`, `kill`  
**Docker Topics:** `network create`, internal container DNS, `network connect`, `--memory`, `--cpus`, `top`, `stats`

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

### Mission 1 — `tar.gz` Compression & Extraction
1. **Task 1a:** Archive the entire contents of `lab/project/` into `answers/01-project.tar.gz`.
2. **Task 1b:** Extract `answers/01-project.tar.gz` into `lab/extracted-tar/`.

### Mission 2 — `zip` Compression & Extraction
1. **Task 2a:** Compress `lab/assets/` into `answers/02-assets.zip`.
2. **Task 2b:** Extract `answers/02-assets.zip` into `lab/extracted-zip/`.

### Mission 3 — Disk Space Monitoring
1. **Task 3a:** Save the system disk usage report (in *human-readable* format) to `answers/03-df.txt`.
2. **Task 3b:** Calculate the total size summary of `lab/project/` (*human-readable*) and save it to `answers/03-du.txt`.

### Mission 4 — Linux Process Management
1. **Task 4a:** Start a background process `sleep 9876 &` in your terminal, find its PID, and save the PID to `answers/04-pid.txt`.
2. **Task 4b:** Terminate that `sleep 9876` process so it is no longer running.

### Mission 5 — Creating Custom Docker Networks
1. **Task 5a:** Create 2 Docker bridge networks: **`net-backend`** and **`net-frontend`**.
2. **Task 5b:** Save the list of available networks to `answers/05-networks.txt`.

### Mission 6 — Inter-Container DNS Communication
1. **Task 6a:** Run an `nginx:alpine` container named **`api-server`** attached to **`net-backend`**.
2. **Task 6b:** Run an ephemeral `alpine:latest` container on **`net-backend`** to fetch the homepage of `http://api-server`, and save the output to `answers/06-dns-ok.txt`.

### Mission 7 — Network Isolation (`net-frontend` vs `net-backend`)
1. **Task 7a:** Run an ephemeral `alpine:latest` container on **`net-frontend`** attempting to reach `http://api-server` (with a short timeout), and save the error output to `answers/07-isolasi.txt` to prove network isolation!
2. **Task 7b:** Run an `alpine:latest` container named **`proxy-bridge`** (`sleep 3600`) on `net-frontend`, then connect it to `net-backend` as well.

### Mission 8 — Limiting Container Resources
1. **Task 8a:** Run an `alpine:latest` container named **`worker-terbatas`** (`sleep 3600`) with a **`128m`** RAM limit and **`0.5`** CPU limit.
2. **Task 8b:** Inspect its configured memory limit (in bytes) and save it to `answers/08-limits.txt`.

### Mission 9 — Monitoring Container Processes & Resources
1. **Task 9a:** Save the list of processes running inside **`api-server`** to `answers/09-top.txt`.
2. **Task 9b:** Save a one-shot resource usage snapshot of running containers (not streaming) to `answers/09-stats.txt`.

### Mission 10 — Network & Container Cleanup
1. **Task 10a:** Stop and remove **`proxy-bridge`** and **`worker-terbatas`**.
2. **Task 10b:** Remove the **`net-frontend`** network.
