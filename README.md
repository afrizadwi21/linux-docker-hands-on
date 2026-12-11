# Linux + Docker Hands-On Bootcamp (Beginner → Professional)

A hands-on learning repository combining **Linux CLI** and **Docker** from Beginner to Production-Ready Professional.  
Each module includes:
- `SOAL.md` — Mission scenario and multi-step exercises (minimum 2 tasks per mission, interconnected, no command spoilers).
- `setup.sh` — Automated script to provision the local lab directories and simulation containers.
- `check.sh` — Automated grading script to verify your work (`PASS` / `FAIL`).

## Prerequisites
- Linux OS (or WSL2)
- Bash
- Docker Engine & Docker Compose v2 (`docker compose version`)

## Curriculum Overview
See the full **12-module** roadmap (including 2 industry-grade **Boss / Incident Labs**) from **Beginner → Intermediate → Advanced → Professional → On-Call SRE** in [ROADMAP.md](./ROADMAP.md).

## Check Overall Progress
Run the progress tracker from the root directory to see which modules are completed or pending:
```bash
bash cek-progres.sh
```

## How to Start a Module
```bash
cd 01-navigasi-dan-container-pertama
bash setup.sh
# Read SOAL.md and complete all missions in your terminal
bash check.sh
```

> **Note:** Auto-generated `lab/` and `answers/` directories are excluded via `.gitignore` so the repository stays clean.
