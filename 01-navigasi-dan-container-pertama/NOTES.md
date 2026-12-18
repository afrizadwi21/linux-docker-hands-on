# Module 01 — Learning Notes (Operation SpaceDock)

## Progress Log
- **2026-12-14:** Started Module 01, resolved Docker credential helper issue on Ubuntu Server, and completed Mission 1 (`1/12 PASS`).
- **2026-12-15:** Completed Mission 2 (`pwd`, `cd` absolute/relative paths) and Mission 3 (`head`, `tail`, `wc -l`, `wc -w` on `telemetri.log`) — `3/12 PASS`.
- **2026-12-16:** Completed Mission 4 — ran ephemeral `alpine:latest` containers (`docker run --rm`) to inspect kernel/arch and `/etc/os-release` (`4/12 PASS`).
- **2026-12-17:** Completed Mission 5 — launched two background `nginx:alpine` web containers (`spacedock-web` on port `8088:80`, `spacedock-docs` on port `8089:80`) (`5/12 PASS`).
- **2026-12-18:** Completed Mission 6 (`docker exec` inspection on `kapal-kargo`) and Mission 7 (deploying `status.html` & `info.html` inside `spacedock-web` and `spacedock-docs` using `docker exec ... sh -c`) — `7/12 PASS`.

---

## Key Commands & Concepts Learned
| Command / Flag | What It Does | Example / Notes |
| :--- | :--- | :--- |
| `ls -la` | List all files including hidden files (`.` prefix) | Used to discover `.kode-akses` & `.koordinat` |
| `ls -lhS` | List files sorted by size (largest first), human-readable | Used to inspect `log-arsip/` |
| `>` vs `>>` | Redirect output (overwrite vs append) | Used to merge two files into one |
| `pwd` | Print current working directory (absolute path) | Recorded location of `kunci-kapal.txt` |
| `cd` (`../..`) | Navigate directories using relative & absolute paths | Moved from `.kompartemen-rahasia` to `sektor-alpha/gudang/` |
| `head` / `tail` | Inspect first or last N lines of a file | Extracted first 5 and last 5 lines of `telemetri.log` |
| `wc -l` / `wc -w` | Count lines and words in a file | Calculated line (50) and word (200) stats of `telemetri.log` |
| `docker run --rm` | Run an ephemeral container and auto-remove on exit | Inspected kernel (`uname -s -m`) and `/etc/os-release` on `alpine:latest` |
| `docker run -d --name -p` | Run detached container with custom container name and port mapping | Launched `spacedock-web` (`8088:80`) & `spacedock-docs` (`8089:80`) |
| `docker exec` | Run a command inside an already-running container | Inspected `/opt/kargo/.manifest-rahasia` and counted `/opt/kargo/kru.txt` lines |
| `docker exec ... sh -c` | Execute shell redirection (`>`) inside a running container | Created `status.html` in `spacedock-web` and `info.html` in `spacedock-docs` |

---

## Troubleshooting & Real-World Fixes
- **Issue:** `error getting credentials - err: exec: "docker-credential-desktop": executable file not found in $PATH` when running `docker pull`.
  - **Root Cause:** Leftover `"credsStore": "desktop"` entry from Docker Desktop in `~/.docker/config.json` on an Ubuntu Server running native Docker Engine.
  - **Fix:** Backed up `~/.docker/config.json` and removed the `"credsStore": "desktop"` line.

- **Issue:** `Unable to find image 'op:latest' locally` during `docker run`.
  - **Root Cause:** Missing hyphen in `-p` (typed `op` instead of `-p`), causing Docker to parse `op` as the image name instead of a port mapping flag.
  - **Fix:** Corrected to `-p 8089:80` before the image name `nginx:alpine`.

---

## Reflection / Next Session
- Continue from **Mission 8** (passing environment variables `-e` to `radar-utara` & `radar-selatan`) onward until **12/12 PASS**.
