# Module 02 — Learning Notes (File Management, Wildcards & Basic Dockerfiles)

## Progress Log
- **2026-12-23:** Started Module 02, provisioned lab environment (`setup.sh`), and completed Mission 1 — created nested project directories (`src/assets`, `config`, `logs`, `arsip`) and initialized `.env` configuration files (`app.env`, `db.env`) (`1/10 PASS`).

---

## Key Commands & Concepts Learned
| Command / Flag | What It Does | Example / Notes |
| :--- | :--- | :--- |
| `mkdir -p` | Create nested directories and multiple paths in one command | Built `lab/proyek-web/{src/assets,config,logs,arsip}` |
| `touch` | Create empty files (or update file timestamps) | Created `app.env` and `db.env` inside `config/` |

---

## Reflection / Next Session
- Continue with **Mission 2** (`cp` & `cp -r` template duplication), **Mission 3** (`mv` move & rename), **Mission 4** (wildcards `*` and `?`), and **Mission 5** (`rm` & `rm -r` safe cleanup), then move into Docker image & `Dockerfile` missions!
