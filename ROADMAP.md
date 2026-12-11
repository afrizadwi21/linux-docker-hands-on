# Integrated Bootcamp: Linux + Docker (Beginner → Professional)

This curriculum combines **Linux CLI** and **Docker** into a single progressive track from **Beginner** to **Professional**.  
Every module is interconnected, featuring **10–12 missions per module**, **at least 2 tasks per mission**, and **zero command spoilers** so you build real engineering problem-solving skills.

---

## Full Curriculum Map (12 Modules — Beginner → On-Call SRE)

### Level 1: Beginner (Linux & Container Foundations)
| No | Module Directory | Linux Topics | Docker Topics | Scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 01 | `01-navigasi-dan-container-pertama` | `pwd`, `cd` (relative/absolute), `ls -la/-lhS`, hidden files, `cat`, `head`, `tail`, `wc`, `grep`, `>`, `>>`, `\|` | `run` (`--rm`, `-d`, `--name`, `-p`, `-e`), `ps -a`, `logs`, `exec`, `inspect`, `start`, `stop`, `rm` | 12 Missions | 🟢 Ready |
| 02 | `02-manajemen-file-dan-dockerfile` | `mkdir -p`, `touch`, `cp`/`cp -r`, `mv` (move & rename), `rm`/`rm -r`, wildcards (`*`, `?`) | `Dockerfile` (`FROM`, `WORKDIR`, `COPY`, `RUN`, `ENV`, `CMD`), `build`, `images`, `tag`, `rmi` | 10 Missions | 🟢 Ready |

### Level 2: Intermediate (Data Processing, Storage & Security)
| No | Module Directory | Linux Topics | Docker Topics | Scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 03 | `03-teks-pipe-find-dan-volume` | `sort`, `uniq -c`, `cut`, `tr`, `find`, `xargs`, `2>`, `2>&1` | `docker volume` (named volumes), bind mounts (`-v`), read-only (`:ro`), volume backups | 10 Missions | 🟢 Ready |
| 04 | `04-permission-user-dan-security` | `chmod` (octal & symbolic), `id`, `whoami`, `ln -s`, `ln`, `stat` | Non-root `USER` in Dockerfile, `COPY --chown`, `--user`, `--read-only`, `--tmpfs`, debugging *Permission Denied* | 10 Missions | 🟢 Ready |

### Level 3: Advanced (Systems, Networking & Multi-Container)
| No | Module Directory | Linux Topics | Docker Topics | Scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 05 | `05-proses-arsip-dan-network` | `tar`, `zip`/`unzip`, `df -h`, `du -sh`, `ps`, `pgrep`, `kill` | `docker network create`, container DNS, `network connect`, `--memory`/`--cpus`, `top`, `stats` | 10 Missions | 🟢 Ready |
| 06 | `06-docker-compose-stack` | `.env` management, endpoint testing (`curl`), service lifecycle | `compose.yaml`, multi-container (Web + Redis), `depends_on`, `healthcheck`, `up -d`, `down -v`, `--scale` | 10 Missions | 🟢 Ready |

### Level 4: Professional (Automation, Sysadmin, Registry & Production)
| No | Module Directory | Linux Topics | Docker Topics | Scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 07 | `07-log-forensics-dan-scripting` | `awk`, `sed`, Bash scripting (`$1`, `if`, `for`, `chmod +x`) | Automated container health checks, volume backups, and dead-container cleanup | 10 Missions | 🟢 Ready |
| 08 | `08-production-dan-troubleshooting` | Root-cause analysis, exit codes, port conflicts, env & permission audits | `.dockerignore`, multi-stage `Dockerfile`, `HEALTHCHECK`, `inspect` Go templates, `--restart`, crash debugging | 10 Missions | 🟢 Ready |
| 09 | `09-linux-sysadmin-networking` | `tee`, `diff`, `export`, `useradd`, `groupadd`, `chown`, `free -h`, `uptime`, `ss`, `ip`, `curl -I`, `ping`, `getent` | `docker cp`, package & user management inside Linux containers | 10 Missions | 🟢 Ready |
| 10 | `10-docker-registry-dan-lifecycle-pro` | Tarball management, REST API checks, disk audits | `ARG` vs `ENV`, `ENTRYPOINT` vs `CMD`, `history`, `diff`, `commit`, `save`/`load`, `export`/`import`, Local Registry `registry:2`, `push`/`pull`, `system df` | 10 Missions | 🟢 Ready |

### Level 5: Industry Boss Labs (10/10 Real-World Problem Solving)
| No | Module Directory | Focus | Challenge Type | Scope | Status |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 11 | `11-incident-response-broken-stack` | 02:00 AM On-Call Incident: Broken multi-container production stack (8 hidden interlocking bugs) | Zero-hint root-cause debugging & post-mortem | 6 Incident Tickets | 🔥 Boss Lab |
| 12 | `12-sre-forensics-optimization-and-automation` | Brute-force & latency `awk` forensics, Dockerfile hardening (<65MB, non-root, `HEALTHCHECK`), idempotent backup retention & auto-remediation watchdog | Production gates & edge-case testing | 6 SRE Gates | 🔥 Boss Lab |

---

## Check Pending Modules
From the `bootcamp/` root directory, run:
```bash
bash cek-progres.sh
```
This script checks all **12 modules** and displays their status (`NOT STARTED`, `IN PROGRESS`, or `PASSED`).
