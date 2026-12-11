# Module 12 — SRE Forensics, Image Hardening & Automation (Boss Lab 2)

**Difficulty:** 10/10 (Senior DevOps / SRE Engineering Standards)  
**Skills Tested:** Complex `awk` analytics, security log forensics, Dockerfile hardening & size optimization, idempotent Bash scripting, retention policies, auto-remediation watchdogs

---

## Scenario
Following the production incident, your SRE team has 4 engineering deliverables before the next release window. Every deliverable is tested against real edge cases and production gates.

## Setup
```bash
bash setup.sh
```
Verify all SRE gates anytime with:
```bash
bash check.sh
```

---

## 4 Hardcore Engineering Challenges (6 Graded Gates)

### Challenge 1 — Security & Performance Log Forensics
Inspect `lab/forensics/prod-access.log`. Each line follows:  
`TIMESTAMP IP METHOD ENDPOINT STATUS LATENCY_MS`

1. **Gate 1 — Brute-Force Detection (`answers/01-attackers.txt`):**
   - Identify every unique IP that triggered **strictly more than 15** authentication failures (HTTP `401` or `403`).
   - Output sorted by failure count descending (include IP and count).
2. **Gate 2 — 5xx Error Rate (`answers/02-error-rate.txt`):**
   - Compute the exact percentage of requests returning any `5xx` status code (`500`–`599`) across the entire log, rounded to **2 decimal places** (e.g. `12.50%`).
3. **Gate 3 — Top 3 Slowest Endpoints (`answers/03-slowest-endpoints.txt`):**
   - Calculate the **average latency** (`LATENCY_MS`) per endpoint and list the **top 3 slowest endpoints** in descending order of average latency.

---

### Challenge 2 — Production Dockerfile Hardening & Optimization
Inside `lab/hardening/`, review `Dockerfile.bad` and `server.py`.
- **Gate 4 — Build `prod-hardened:1.0`:**
  Write `lab/hardening/Dockerfile` (and `.dockerignore`) and build **`prod-hardened:1.0`** passing **ALL** production gates:
  1. Final image size strictly **under 65 MB**.
  2. Runs as a **non-root user** (must NOT be empty, `root`, or `0`).
  3. Includes a working **`HEALTHCHECK`**.
  4. Contains **no leaked files** (`.git`, `secrets/`, `*.log` must NOT exist inside the container).
  5. When started on port `8080`, `GET http://localhost:8080/` returns HTTP `200` with `HARDENED_OK`.

---

### Challenge 3 — Idempotent Backup & Retention Rotation Script
- **Gate 5 — `lab/scripts/smart-backup.sh` (executable):**
  Write a production-grade Bash script accepting 3 arguments:  
  `<volume_name> <backup_dir> <keep_count>`
  - Must validate arguments and check that `<volume_name>` actually exists in Docker; if invalid, print an error to **stderr** and exit with a **non-zero** code.
  - Must create `<backup_dir>` if missing, and archive `<volume_name>` into `<backup_dir>/<volume_name>_<timestamp>.tar.gz` (using unique timestamps/names per run so rapid consecutive runs never overwrite each other).
  - Must enforce retention: keep **only the newest `<keep_count>`** `.tar.gz` archives for that volume in `<backup_dir>`, deleting all older ones automatically.

---

### Challenge 4 — Live Watchdog & Auto-Remediation Script
- **Gate 6 — `lab/scripts/watchdog.sh` (executable):**
  Write a monitoring script accepting 1 argument: `<container_name>`.
  - If `<container_name>` is stopped/exited, automatically start it back up and append `[RECOVERED] <container_name>` (with optional timestamp) to `answers/04-watchdog.log`.
  - If `<container_name>` is already running, do not restart it; append `[OK] <container_name>` to `answers/04-watchdog.log`.
  - *Note:* `check.sh` will actively stop `watchdog-target`, invoke your script twice, and verify recovery + logging!
