# Module 06 — Multi-Container Stacks with Docker Compose

**Linux Topics:** `.env` management, HTTP endpoint testing, service lifecycle  
**Docker Topics:** `compose.yaml`, multi-service (`web` + `cache`), `depends_on`, `healthcheck`, `volumes`, `networks`, `compose up -d`, `ps`, `logs`, `exec`, `--scale`, `down -v`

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

### Mission 1 — `.env` Setup & Config Validation
1. **Task 1a:** Create `lab/stack/.env` containing:
   ```env
   WEB_PORT=8095
   APP_GREETING=Halo-Compose
   ```
2. **Task 1b:** After writing `compose.yaml` in Missions 2–3, validate and render the resolved Compose config inside `lab/stack/` and save the output to `answers/01-config.txt`.

### Mission 2 — Defining `web` and `cache` Services
In `lab/stack/compose.yaml`, define:
1. **Task 2a:** Service **`web`** (`nginx:alpine`), exposing `${WEB_PORT}:80`, attached to network `stack-net`.
2. **Task 2b:** Service **`cache`** (`redis:alpine`), attached to network `stack-net`.

### Mission 3 — Adding Volume & Healthcheck
Update `lab/stack/compose.yaml`:
1. **Task 3a:** Mount a named volume **`cache-data`** to `/data` on the `cache` service (declare `cache-data` under top-level `volumes:`).
2. **Task 3b:** Add a `healthcheck` on `cache` (`test: ["CMD", "redis-cli", "ping"]`, `interval: 5s`, `retries: 5`) and configure `depends_on` on `web` so it waits until `cache` is `service_healthy`.

### Mission 4 — Launching the Stack
1. **Task 4a:** From `lab/stack/`, start the entire stack in the background.
2. **Task 4b:** Save the running service status list to `answers/04-compose-ps.txt`.

### Mission 5 — Testing Both Services
1. **Task 5a:** Execute `redis-cli ping` inside the `cache` service from `lab/stack/` and save the output (`PONG`) to `answers/05-redis.txt`.
2. **Task 5b:** Test the `web` service from the host on port `8095` and save the HTML response to `answers/05-web.txt`.

### Mission 6 — Collecting Multi-Service Logs
1. **Task 6a:** Save the logs of the `cache` service to `answers/06-logs.txt`.
2. **Task 6b:** Append the logs of the `web` service to the bottom of `answers/06-logs.txt`.

### Mission 7 — Writing & Reading Data in Redis
1. **Task 7a:** Store key `status_misi` with value `BERHASIL` in the `cache` service.
2. **Task 7b:** Read back the value of `status_misi` and save it to `answers/07-redis-data.txt`.

### Mission 8 — Verifying Persistence Across Restarts
1. **Task 8a:** Restart the `cache` service in the stack.
2. **Task 8b:** Read `status_misi` from Redis again and save it to `answers/08-after-restart.txt` to prove the data survived!

### Mission 9 — Scaling Services
Inside `lab/worker-stack/`, a simple `compose.yaml` with a `worker` service is provided.
1. **Task 9a:** Enter `lab/worker-stack/` and start the `worker` service scaled to **3 replicas** in the background.
2. **Task 9b:** Save the service status list from `lab/worker-stack/` to `answers/09-scale.txt`.

### Mission 10 — Clean Teardown
1. **Task 10a:** Tear down `lab/worker-stack` along with its containers, networks, and volumes.
2. **Task 10b:** *(Optional after verification)* Tear down `lab/stack` once you finish practicing.
