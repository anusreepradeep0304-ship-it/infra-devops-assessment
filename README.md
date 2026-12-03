# Infra & DevOps Internship Assessment

**Author:** Anusree P B 
**Date:** 2026-12-03  
**Environment:** Ubuntu Server 24.04 LTS (VirtualBox VM, bridged network), hostname `server01`, VM IP `VM_IP`

A small production-style Linux deployment: hardened server, Nginx website, Prometheus/Grafana monitoring, troubleshooting write-up, health-check automation, and Dockerised Nginx.

## Architecture

```mermaid
flowchart TD
    U[Users] --> I[Internet / LAN]
    I --> F["UFW firewall: 22, 80, 443 only"]
    F --> N["Nginx :80 (myserver.local)"]
    N --> L["Linux Server - Ubuntu 24.04"]
    L --> NE["Node Exporter 127.0.0.1:9100"]
    NE --> P["Prometheus 127.0.0.1:9090"]
    P --> G["Grafana 127.0.0.1:3000"]
    L --> D["Docker Nginx 127.0.0.1:8080"]
    A["Admin (SSH key + tunnel)"] --> F
```

## Contents

| # | Requirement | Folder | Status |
|---|---|---|---|
| 1 | Server setup & hardening | [01-hardening](01-hardening/commands.md) | [ ] |
| 2 | Nginx web hosting | [02-nginx](02-nginx/commands.md) | [ ] |
| 3 | Monitoring & alerting | [03-monitoring](03-monitoring/commands.md) | [ ] |
| 4 | Troubleshooting | [04-troubleshooting](04-troubleshooting/troubleshooting.md) | [ ] |
| 5 | Automation | [05-automation](05-automation/healthcheck.sh) | [ ] |
| 6 | Documentation | [06-docs](06-docs/documentation.md) | [ ] |
| 7 | Docker deployment | [07-docker](07-docker/docker.md) | [ ] |

## Security summary

- SSH key-only login, root login disabled
- UFW default-deny; only 22/80/443 open
- Password policy via `pwquality` and `login.defs`
- Node Exporter, Prometheus and Grafana bound to localhost; accessed by SSH tunnel
- Node Exporter runs as an unprivileged no-login user
- Docker port bound to localhost to avoid UFW bypass

## Reproduce

Each folder has `commands.md` (commands run, in order), `configs/` (final config files) and `screenshots/` (evidence).
