# Module 02 — File Management, Wildcards & Basic Dockerfiles

**Linux Topics:** `mkdir -p`, `touch`, `cp`, `cp -r`, `mv` (move & rename), `rm`, `rm -r`, wildcards (`*`, `?`)  
**Docker Topics:** `images`, `pull`, `Dockerfile` (`FROM`, `WORKDIR`, `COPY`, `RUN`, `ENV`, `CMD`), `build`, `tag`, `rmi`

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

### Mission 1 — Build Project Structure & Initial Files
1. **Task 1a:** Create `lab/proyek-web/src/assets`, `lab/proyek-web/config`, `lab/proyek-web/logs`, and `lab/proyek-web/arsip` in one step.
2. **Task 1b:** Create 2 empty files inside `lab/proyek-web/config/`: `app.env` and `db.env`.

### Mission 2 — Duplicate Templates
1. **Task 2a:** Copy `lab/template/index.html` to `lab/proyek-web/src/index.html`.
2. **Task 2b:** Copy the entire `lab/template/aset-bawaan/` directory into `lab/proyek-web/src/assets/aset-bawaan/`.
   *(Ensure the original files in `lab/template/` remain intact!)*

### Mission 3 — Move & Rename
1. **Task 3a:** Move `lab/inbox/draft-readme.txt` to `lab/proyek-web/README.md` (move and rename at once).
2. **Task 3b:** Rename `lab/proyek-web/config/app.env` to `lab/proyek-web/config/prod.env`.

### Mission 4 — Bulk Operations with Wildcards
1. **Task 4a:** Move all `.log` files from `lab/inbox/` into `lab/proyek-web/logs/`.
2. **Task 4b:** Move **only** the single-digit image files (`img_1.png`, `img_2.png`, `img_3.png`) from `lab/inbox/` into `lab/proyek-web/src/assets/`. *(Leave `img_10.png` in `lab/inbox/`!)*

### Mission 5 — Safe Cleanup
1. **Task 5a:** Delete all `temp_*.tmp` files inside `lab/inbox/`.
2. **Task 5b:** Delete the entire `lab/folder-rusak/` directory and all of its contents.

### Mission 6 — Managing Local Docker Images
1. **Task 6a:** Pull the `busybox:latest` image to your local machine.
2. **Task 6b:** Save the list of all local images to `answers/06-images.txt`.

### Mission 7 — Writing Your First Web `Dockerfile`
In `lab/proyek-web/Dockerfile`, write a `Dockerfile` that:
1. **Task 7a:** Uses `nginx:alpine` as the base image and sets the environment variable `APP_ENV=staging`.
2. **Task 7b:** Copies the contents of `src/` (from `lab/proyek-web/src/`) into `/usr/share/nginx/html/`.

### Mission 8 — Build & Run Custom Image
1. **Task 8a:** Build `lab/proyek-web/Dockerfile` and tag it as **`spacedock-app:v1`**.
2. **Task 8b:** Run `spacedock-app:v1` in the background as container **`app-v1`** on port **`8091:80`**.

### Mission 9 — Dockerfile with `WORKDIR`, `RUN`, and `CMD`
Inside `lab/cli-tool/`, `info.sh` is already provided.
1. **Task 9a:** Create `lab/cli-tool/Dockerfile` based on `alpine:latest` that sets `/app` as the working directory, installs `curl` using Alpine's package manager, copies `info.sh` to `/app/info.sh`, makes it executable, and sets it as the container's default command.
2. **Task 9b:** Build it as **`spacedock-cli:1.0`**, run it once (ephemeral), and save the output to `answers/09-cli.txt`.

### Mission 10 — Image Tagging & Removal
1. **Task 10a:** Create a new tag `spacedock-app:latest` pointing to `spacedock-app:v1`.
2. **Task 10b:** Remove the `busybox:latest` image from your local system.
