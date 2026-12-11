# Module 08 — Production-Grade Docker & Troubleshooting

**Linux Topics:** Root-cause analysis, exit codes, port conflicts, env & permission audits  
**Docker Topics:** `.dockerignore`, multi-stage `Dockerfile`, `HEALTHCHECK`, `inspect` Go templates, `--restart unless-stopped`, crash debugging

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

### Mission 1 — Optimizing Build Context with `.dockerignore`
Inside `lab/app-besar/`, there are large `node_modules/`, `.git/`, `secrets/`, and `debug.log` entries.
1. **Task 1a:** Create `lab/app-besar/.dockerignore` excluding `node_modules`, `.git`, `secrets`, and all `.log` files.
2. **Task 1b:** Build `lab/app-besar/` as **`app-bersih:1.0`**, then run an ephemeral container from it (it prints `/app` contents) and save the output to `answers/01-ls-app.txt` to prove `node_modules` was excluded.

### Mission 2 — Multi-Stage `Dockerfile` (Minimal Image)
Check `lab/multi-stage/README.txt` for the build artifact specification.
1. **Task 2a:** Create `lab/multi-stage/Dockerfile` with 2 stages:
   - Stage 1 aliased as `builder` (based on `alpine:latest`), creating `/build/app.bin` per `README.txt`.
   - Stage 2 (based on `alpine:latest`), copying only `/build/app.bin` from `builder` to `/usr/local/bin/app.bin` and setting it as the default command.
2. **Task 2b:** Build as **`app-multi:1.0`**, and save its image size to `answers/02-size.txt`.

### Mission 3 — `HEALTHCHECK` in Dockerfile
1. **Task 3a:** Create `lab/health-app/Dockerfile` based on `nginx:alpine` with a `HEALTHCHECK` instruction polling `http://localhost/` every 5 seconds (timeout 3s, 3 retries). Build as **`health-web:1.0`**.
2. **Task 3b:** Run `health-web:1.0` in the background as **`web-sehat`**, wait a few seconds until its health status becomes `healthy`, and save that health status to `answers/03-health.txt`.

### Mission 4 — Container Inspection Details
1. **Task 4a:** Retrieve the **ExitCode** of **`broken-exit`**, and save it to `answers/04-exitcode.txt`.
2. **Task 4b:** Retrieve the **RestartCount** of **`web-sehat`**, and save it to `answers/04-restarts.txt`.

### Mission 5 — Debug Case 1: Immediate Container Crash
`setup.sh` started **`broken-cmd`**, which exited immediately.
1. **Task 5a:** Inspect the logs of **`broken-cmd`** and save the error message to `answers/05-rootcause.txt`.
2. **Task 5b:** Run a fixed container named **`fixed-cmd`** from `alpine:latest` executing `sleep 3600`.

### Mission 6 — Debug Case 2: Missing Environment Variable
`setup.sh` started **`broken-env`**, which crashed due to a missing required environment variable.
1. **Task 6a:** Inspect the logs of **`broken-env`** to identify the missing variable name, and save it to `answers/06-missing-env.txt`.
2. **Task 6b:** Run a fixed container named **`fixed-env`** from `alpine:latest` (`sleep 3600`) with that missing environment variable set to `localhost`.

### Mission 7 — Debug Case 3: Port Conflict (`8099`)
Container **`port-blocker`** is currently occupying port `8099`.
1. **Task 7a:** Stop and remove **`port-blocker`**.
2. **Task 7b:** Run an `nginx:alpine` container named **`port-winner`** on port **`8099:80`**.

### Mission 8 — Debug Case 4: Non-Executable Script in Image
`lab/broken-perm/Dockerfile` fails at runtime because `/app/start.sh` lacks execute permission.
1. **Task 8a:** Fix `lab/broken-perm/Dockerfile` so `/app/start.sh` is executable inside the image.
2. **Task 8b:** Build as **`fixed-perm:1.0`**, run it once (ephemeral), and save the output to `answers/08-perm-ok.txt`.

### Mission 9 — Restart Policy (`unless-stopped`)
1. **Task 9a:** Run an `nginx:alpine` container named **`web-resilient`** with the `unless-stopped` restart policy.
2. **Task 9b:** Inspect and save the restart policy name of **`web-resilient`** to `answers/09-policy.txt`.

### Mission 10 — Final Production Audit
1. **Task 10a:** Save a list of all running containers formatted as `<Name> -> <Status>` to `answers/10-final-audit.txt`.
2. **Task 10b:** Verify that `web-sehat`, `fixed-cmd`, `fixed-env`, `port-winner`, and `web-resilient` all appear as `Up` in that audit!
