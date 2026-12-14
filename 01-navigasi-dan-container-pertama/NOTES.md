# Module 01 — Learning Notes (Operation SpaceDock)

## Progress Log
- **2026-12-14:** Started Module 01, resolved Docker credential helper issue on Ubuntu Server, and completed Mission 1.

---

## Key Commands & Concepts Learned
| Command / Flag | What It Does | Example / Notes |
| :--- | :--- | :--- |
| `ls -la` | List all files including hidden files (`.` prefix) | Used to discover `.kode-akses` & `.koordinat` |
| `ls -lhS` | List files sorted by size (largest first), human-readable | Used to inspect `log-arsip/` |
| `>` vs `>>` | Redirect output (overwrite vs append) | Used to merge two files into one |
| | | |

---

## Troubleshooting & Real-World Fixes
- **Issue:** `error getting credentials - err: exec: "docker-credential-desktop": executable file not found in $PATH` when running `docker pull`.
  - **Root Cause:** Leftover `"credsStore": "desktop"` entry from Docker Desktop in `~/.docker/config.json` on an Ubuntu Server running native Docker Engine.
  - **Fix:** Backed up `~/.docker/config.json` and removed the `"credsStore": "desktop"` line.

---

## Reflection / Next Session
- Continue from **Mission 2** (`cd` relative/absolute paths) onward until **12/12 PASS**.
