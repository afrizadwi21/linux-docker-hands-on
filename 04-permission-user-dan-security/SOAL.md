# Module 04 — Permissions, Links & Container Security

**Linux Topics:** `chmod` (octal & symbolic), `id`, `whoami`, `ln -s`, `ln`, `stat`  
**Docker Topics:** `--user`, non-root `USER` in Dockerfile, `COPY --chown`, debugging *Permission Denied* on bind mounts, `--read-only` + `--tmpfs`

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

### Mission 1 — Octal Permissions
1. **Task 1a:** Change permissions of `lab/scripts/deploy.sh` to **`755`** (`rwxr-xr-x`).
2. **Task 1b:** Change permissions of `lab/secrets/api.key` to **`600`** (`rw-------`) so only the owner can read/write.

### Mission 2 — Symbolic Permissions
1. **Task 2a:** Add execute permission to `lab/scripts/backup.sh` using symbolic mode.
2. **Task 2b:** Revoke all permissions for *others* on `lab/secrets/db.pass` using symbolic mode.

### Mission 3 — Symbolic Links vs Hard Links
1. **Task 3a:** Inside `lab/links/`, create a **symbolic link** named `app-aktif.conf` pointing to `../configs/prod.conf`.
2. **Task 3b:** Create a **hard link** named `lab/links/prod-hard.conf` linked to `lab/configs/prod.conf`.

### Mission 4 — User Identity & File Metadata
1. **Task 4a:** Save your current user's UID/GID info (`id`) to `answers/04-id.txt`.
2. **Task 4b:** Output the octal permissions and filename of `lab/secrets/api.key` and save to `answers/04-stat.txt`.

### Mission 5 — Running Containers as Non-Root
1. **Task 5a:** Run an ephemeral `alpine:latest` container with default user settings to check `whoami`, and save to `answers/05-root.txt`.
2. **Task 5b:** Run an ephemeral `alpine:latest` container as UID/GID `1000:1000` to check `id -u`, and save to `answers/05-nonroot.txt`.

### Mission 6 — Building an Image with Non-Root `USER`
Inside `lab/secure-app/`, `app.sh` is already provided.
1. **Task 6a:** Create `lab/secure-app/Dockerfile` based on `alpine:latest` that creates user `appuser`, copies `app.sh` to `/home/appuser/app.sh` owned by `appuser:appuser`, makes it executable, switches the active container user to `appuser`, and runs `/home/appuser/app.sh` as the default command.
2. **Task 6b:** Build the image as **`spacedock-secure:1.0`**.

### Mission 7 — Testing Non-Root Container Restrictions
1. **Task 7a:** Run `spacedock-secure:1.0` (ephemeral) and save its output to `answers/07-whoami.txt`.
2. **Task 7b:** Run `spacedock-secure:1.0` (ephemeral) attempting to create `/root/hack.txt`, and save the *Permission denied* error to `answers/07-denied.txt`.

### Mission 8 — Fixing *Permission Denied* on Bind Mounts
`setup.sh` created `lab/shared-out` with `555` permissions (not writable).
1. **Task 8a:** Update `lab/shared-out` permissions so it is writable (`755` or `775`).
2. **Task 8b:** Run an ephemeral `alpine:latest` container using your current host UID/GID with a bind mount from `lab/shared-out` to `/out`, and create `/out/hasil.txt` containing `Write OK`.

### Mission 9 — Read-Only Container Filesystem + `tmpfs`
1. **Task 9a:** Run an `alpine:latest` container named **`ro-box`** (`sleep 3600`) with a read-only root filesystem, while mounting `/tmp` as a writable *tmpfs*.
2. **Task 9b:** Test writing `TMPFS_OK` to `/tmp/ok.txt` inside `ro-box`, and save its contents to `answers/09-tmpfs.txt`.

### Mission 10 — Image Default User Audit
1. **Task 10a:** Inspect the default configured user for `nginx:alpine` and `spacedock-secure:1.0`, and save both results to `answers/10-audit-user.txt`.
