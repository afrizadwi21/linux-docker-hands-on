# Module 01 — Learning Notes (Operation SpaceDock)

## Progress Log
- **2026-12-14:** Started Module 01, resolved Docker credential helper issue on Ubuntu Server, and completed Mission 1 (`1/12 PASS`).
- **2026-12-15:** Completed Mission 2 — navigated nested hidden directories with `cd` (absolute & relative paths) and `pwd`, and copied warehouse inventory (`2/12 PASS`).

---

## Key Commands & Concepts Learned
| Command / Flag | What It Does | Example / Notes |
| :--- | :--- | :--- |
| `ls -la` | List all files including hidden files (`.` prefix) | Used to discover `.kode-akses` & `.koordinat` |
| `ls -lhS` | List files sorted by size (largest first), human-readable | Used to inspect `log-arsip/` |
| `>` vs `>>` | Redirect output (overwrite vs append) | Used to merge two files into one |
| `pwd` | Print current working directory (absolute path) | Recorded location of `kunci-kapal.txt` |
| `cd` (`../..`) | Navigate directories using relative & absolute paths | Moved from `.kompartemen-rahasia` to `sektor-alpha/gudang/` |

---

## Troubleshooting & Real-World Fixes
- **Issue:** `error getting credentials - err: exec: "docker-credential-desktop": executable file not found in $PATH` when running `docker pull`.
  - **Root Cause:** Leftover `"credsStore": "desktop"` entry from Docker Desktop in `~/.docker/config.json` on an Ubuntu Server running native Docker Engine.
  - **Fix:** Backed up `~/.docker/config.json` and removed the `"credsStore": "desktop"` line.

---

## Reflection / Next Session
- Continue from **Mission 3** (`head`, `tail`, `wc`) onward until **12/12 PASS**.
