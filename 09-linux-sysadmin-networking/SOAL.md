# Module 09 — Linux Sysadmin, Networking & Advanced System Tools

**Linux Topics:** `tee`, `diff`, `env`, `export`, `useradd`/`adduser`, `groupadd`/`addgroup`, `chown`, `free -h`, `uptime`, `ss`, `ip`, `curl -I`, `ping`, `getent`  
**Docker Topics:** `docker cp`, safe root/user/ownership & package management inside Linux containers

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

### Mission 1 — `tee` & `diff`
1. **Task 1a:** Display `lab/configs/v1.conf` on screen while simultaneously saving a copy to `answers/01-salinan.conf` in a single command.
2. **Task 1b:** Compare the differences between `lab/configs/v1.conf` and `lab/configs/v2.conf`, and save the diff output to `answers/01-diff.txt`.

### Mission 2 — Environment Variables & Sub-Shell Inheritance
1. **Task 2a:** Define an environment variable `SPACEDOCK_TOKEN` with value `TOKEN-PRO-99` in your current shell session and export it so child processes inherit it.
2. **Task 2b:** Run `bash -c 'echo $SPACEDOCK_TOKEN'` to prove inheritance into a sub-shell, and save the output to `answers/02-token.txt`.

### Mission 3 — Users, Groups & Ownership Inside a Container
To practice safely without modifying host users:
1. **Task 3a:** Run a background `alpine:latest` container named **`sysadmin-box`**, then create a group named `devops` and a user named `operator` belonging to group `devops` inside it.
2. **Task 3b:** Create `/opt/deploy` inside `sysadmin-box`, change its ownership to `operator:devops`, and save the `ls -ld /opt/deploy` output to `answers/03-chown.txt`.

### Mission 4 — Memory & System Load Monitoring
1. **Task 4a:** Save the system RAM and swap usage (*human-readable*) to `answers/04-ram.txt`.
2. **Task 4b:** Save the system uptime and load average information to `answers/04-uptime.txt`.

### Mission 5 — Port & Network Interface Inspection
`setup.sh` started a web container **`net-target`** on port **`8097`**.
1. **Task 5a:** List all listening TCP ports on the host, filter for port `8097`, and save to `answers/05-port.txt`.
2. **Task 5b:** Save the host network interface / IP address list to `answers/05-ip.txt`.

### Mission 6 — HTTP Headers & Status Codes
1. **Task 6a:** Fetch **only the HTTP response headers** from `http://localhost:8097` and save them to `answers/06-header.txt`.
2. **Task 6b:** Fetch **only the HTTP status code** (e.g. `200`) from `http://localhost:8097` and save it to `answers/06-status.txt`.

### Mission 7 — Host ↔ Container File Transfer Without Volumes
1. **Task 7a:** Copy `lab/configs/v2.conf` from the host into **`net-target`** at `/usr/share/nginx/html/v2.conf`.
2. **Task 7b:** Copy `/etc/nginx/nginx.conf` from **`net-target`** to the host at `answers/07-nginx.conf`.

### Mission 8 — Connectivity & DNS Testing from a Container
1. **Task 8a:** Run an ephemeral `alpine:latest` container to `ping` `127.0.0.1` exactly 2 times, and save the output to `answers/08-ping.txt`.
2. **Task 8b:** In an ephemeral `alpine:latest` container, resolve `localhost` using `getent hosts localhost` (or `nslookup`), and save to `answers/08-dns.txt`.

### Mission 9 — Package Management Inside a Container
1. **Task 9a:** Inside **`sysadmin-box`**, install the `jq` package using Alpine's package manager.
2. **Task 9b:** Run `jq --version` inside **`sysadmin-box`** and save the output to `answers/09-jq.txt`.

### Mission 10 — User Audit & Cleanup
1. **Task 10a:** Check `/etc/passwd` inside **`sysadmin-box`** to verify user `operator` exists, and save that line to `answers/10-passwd.txt`.
2. **Task 10b:** Stop and remove **`net-target`** once testing is complete.
