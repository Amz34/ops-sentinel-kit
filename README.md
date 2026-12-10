# ops-sentinel-kit

> **Zero-trust loopback hardening, headless Chromium UI smoke testing, and bounded-timeout automation for single-node AI & SaaS infrastructure.**

Running dozens of microservices, vector databases, workflow engines, and browser-backed agents on a single Linux host creates three silent failure modes:
1. **Accidental `0.0.0.0` exposure** on internal databases and AI gateways.
2. **HTTP 200 lies** — SPAs and dashboards returning `200 OK` while rendering blank screens or broken JS bundles.
3. **Shared browser CDP deadlocks** — one wedged tab stalling downstream automation for minutes.

`ops-sentinel-kit` packages the production patterns we use to keep a **100+ day uptime** multi-service stack observable, locked down, and self-verifying.

## Architecture

```mermaid
flowchart LR
  Edge["Tailscale Serve / Tunnel"] -->|TLS| Loopback["127.0.0.1 Services"]
  Loopback --> Gateway["AI Gateway :8000"]
  Loopback --> Vector["pgvector :5435"]
  Loopback --> UIs["Dashboards & SaaS UIs"]
  Smoke["nightly_ui_smoke.sh"] -->|Headless Chromium| UIs
```

## What's Included

- [`scripts/nightly_ui_smoke.sh`](scripts/nightly_ui_smoke.sh) — Fast headless Chromium smoke suite that verifies both HTTP status and actual DOM render across all local web UIs.
- [`templates/docker-compose.loopback.yml`](templates/docker-compose.loopback.yml) — Zero-trust `127.0.0.1`-only port binding template for AI gateways and vector databases.
- [`templates/systemd-watchdog.service`](templates/systemd-watchdog.service) — Bounded-timeout systemd unit pattern to prevent hung browser/CDP jobs from piling up.

## Quick Start

```bash
chmod +x scripts/nightly_ui_smoke.sh
./scripts/nightly_ui_smoke.sh
```

## License

MIT
