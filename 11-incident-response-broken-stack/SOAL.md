# Module 11 — Incident Response: Broken Production Stack (Boss Lab 1)

**Difficulty:** 10/10 (Real-World On-Call SRE / DevOps Simulation)  
**Skills Tested:** Multi-layer debugging, `docker compose`, Docker networking, Nginx reverse proxy, `.env` troubleshooting, Linux permissions, healthchecks, volume persistence

---

## Incident Briefing (02:00 AM Pager Alert)
A new deployment of the **SpaceDock Production Stack** (`lab/prod-stack/`) just went live and **production is completely down**.

No hints are given on where the bugs are. You must investigate the host, container logs, Compose definitions, Nginx config, environment files, and filesystem permissions to restore full service.

## Setup
```bash
bash setup.sh
```
Verify all production SLAs anytime with:
```bash
bash check.sh
```

---

## Production Incident Tickets (Acceptance Criteria)

### Ticket 1 — Restore Production Gateway (`http://localhost:8080/`)
- Something is interfering with port `8080`, and the static portal is returning errors.
- **Target:** `http://localhost:8080/` must return HTTP **`200`** containing `SpaceDock Production Portal` (served by the `lab/prod-stack/` Compose stack, not a rogue container!).

### Ticket 2 — Restore Backend API (`http://localhost:8080/api/health`)
- Users report `502 Bad Gateway` and `500 Internal Server Error` on the `/api/` route.
- **Target:** `http://localhost:8080/api/health` must return HTTP **`200`** with JSON containing `"status":"ok"` and `"auth":"verified"`.

### Ticket 3 — Fix Cache Healthcheck & Startup Ordering
- The `cache` (Redis) service is reporting `unhealthy`, blocking dependent services.
- **Target:** `cache` must report **`healthy`** in Docker Compose, and `backend` must depend on `cache` being healthy.

### Ticket 4 — Guarantee Redis Data Persistence
- Ops noticed that restarting `cache` wipes all stored keys.
- **Target:** Attach a named volume to `cache` (`/data`) so keys survive `docker compose restart cache`. Store key `incident_fixed` with value `YES` in Redis so `check.sh` can verify it across a restart.

### Ticket 5 — Fix Backend Upload Write Permissions
- The backend fails with *Permission denied* when writing uploaded artifacts to `/app/uploads`.
- **Target:** Fix the permission issue so calling `http://localhost:8080/api/write` returns HTTP **`200`** and writes `UPLOAD_OK` to `lab/prod-stack/uploads/proof.txt`.

### Ticket 6 — Incident Post-Mortem Report
- Write a brief post-mortem in `answers/postmortem.md` documenting at least **5 distinct root causes** you identified and fixed during this incident.
