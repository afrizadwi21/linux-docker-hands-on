# Module 10 — Docker Registry, Image Lifecycle & Pro Patterns

**Docker Topics:** `ARG` vs `ENV`, `ENTRYPOINT` vs `CMD`, `history`, `diff`, `commit`, `save`/`load`, `export`/`import`, Local Registry (`registry:2`), `push`/`pull`, `system df`  
**Linux Topics:** Tarball management, REST API checks, disk audits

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

### Mission 1 — `ARG` vs `ENV` at Build Time
1. **Task 1a:** In `lab/arg-app/Dockerfile`, build an image based on `alpine:latest` that defines build argument `APP_VER=1.0`, passes it into `ENV VERSION=$APP_VER`, and prints `Versi: $VERSION` when run.
2. **Task 1b:** Build the image as **`arg-demo:2.5`** overriding `APP_VER` to **`2.5`** at build time, run it once (ephemeral), and save the output to `answers/01-arg.txt`.

### Mission 2 — `ENTRYPOINT` + `CMD`
1. **Task 2a:** In `lab/entry-app/Dockerfile`, create an `alpine:latest` image with `ENTRYPOINT ["echo", "Halo"]` and `CMD ["Guest"]`. Build it as **`greeter:1.0`**.
2. **Task 2b:** Run `greeter:1.0` with no extra arguments (`> answers/02-default.txt`), then run it again passing `DevOps` as an argument (`> answers/02-custom.txt`) to observe how `ENTRYPOINT` and `CMD` interact.

### Mission 3 — Image Layer & Filesystem Diff Audits
1. **Task 3a:** Inspect the layer history of `greeter:1.0` and save it to `answers/03-history.txt`.
2. **Task 3b:** `setup.sh` started a container named **`dirty-box`**. Inspect which files were added/changed inside **`dirty-box`** and save that diff to `answers/03-diff.txt`.

### Mission 4 — Snapshotting a Running Container
1. **Task 4a:** Commit the changes inside **`dirty-box`** into a new image named **`snapshot-app:v1`**.
2. **Task 4b:** Run an ephemeral container from `snapshot-app:v1` to read `/opt/perubahan.txt`, and save the output to `answers/04-snapshot.txt`.

### Mission 5 — Offline Image Transfer (`save` & `load`)
1. **Task 5a:** Save the **`greeter:1.0`** image into a tar archive at `answers/05-greeter.tar`.
2. **Task 5b:** Remove `greeter:1.0` from your local image cache, then load it back from `answers/05-greeter.tar` to verify it is restored!

### Mission 6 — Container Filesystem Export & Import
1. **Task 6a:** Export the filesystem of **`dirty-box`** into a tar archive at `answers/06-dirty-fs.tar`.
2. **Task 6b:** Import `answers/06-dirty-fs.tar` as a new image named **`imported-fs:v1`**.

### Mission 7 — Running a Local Docker Registry
1. **Task 7a:** Run a local Docker Registry container from `registry:2` in the background named **`local-registry`** mapping port **`5000:5000`**.
2. **Task 7b:** Query the registry catalog API (`http://localhost:5000/v2/_catalog`) and save the response to `answers/07-catalog-empty.txt`.

### Mission 8 — Tagging & Pushing to the Local Registry
1. **Task 8a:** Tag `arg-demo:2.5` as **`localhost:5000/arg-demo:2.5`**, then push it to your local registry!
2. **Task 8b:** Query `http://localhost:5000/v2/_catalog` again and save to `answers/08-catalog-filled.txt` to confirm `arg-demo` is stored in your local registry.

### Mission 9 — Pulling from the Local Registry
1. **Task 9a:** Delete `localhost:5000/arg-demo:2.5` from your local machine.
2. **Task 9b:** Pull `localhost:5000/arg-demo:2.5` back from the local registry, run it once (ephemeral), and save the output to `answers/09-pulled.txt`.

### Mission 10 — Docker Disk Usage Audit & Cleanup
1. **Task 10a:** Save the Docker disk usage summary to `answers/10-system-df.txt`.
2. **Task 10b:** Stop and remove **`dirty-box`** and **`local-registry`**.
