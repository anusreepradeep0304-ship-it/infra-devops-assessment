# Infrastructure Documentation

**Author:** Anusree P B | **Date:** 2026-12-03  
**Server:** server01, Ubuntu 26.04 LTS (VirtualBox, bridged), IP 192.168.29.169, site `myserver.local`

## 1. Architecture Diagram

```mermaid
flowchart TD
    U[Users] --> I[Internet / LAN]
    I --> F["UFW firewall: 22, 80, 443"]
    F --> N["Nginx :80"]
    N --> L["Linux Server (Ubuntu)"]
    L --> NE["Node Exporter 127.0.0.1:9100"]
    NE --> P["Prometheus 127.0.0.1:9090"]
    P --> G["Grafana 127.0.0.1:3000"]
    L --> D["Docker Nginx 127.0.0.1:8080"]
```

| Component | Purpose | Listens on |
|---|---|---|
| OpenSSH | Admin access, key-only | 0.0.0.0:22 |
| Nginx | Website (myserver.local) | 0.0.0.0:80 |
| Node Exporter | Host and service metrics | 127.0.0.1:9100 |
| Prometheus | Metrics storage and alerts | 127.0.0.1:9090 |
| Grafana | Dashboards | 127.0.0.1:3000 |
| Docker Nginx | Container demo | 127.0.0.1:8080 |

## 2. Installation Steps

| Component | Commands | Details |
|---|---|---|
| Server and users | `adduser`, `usermod -aG sudo` | [01-hardening](../01-hardening/commands.md) |
| Nginx | `apt install nginx`, site config | [02-nginx](../02-nginx/commands.md) |
| Node Exporter | binary from GitHub releases + systemd unit | [03-monitoring](../03-monitoring/commands.md) |
| Prometheus | `apt install prometheus` | [03-monitoring](../03-monitoring/commands.md) |
| Grafana | official apt repo | [03-monitoring](../03-monitoring/commands.md) |
| Docker | `apt install docker.io` | [07-docker](../07-docker/docker.md) |

## 3. Configuration Details

| File | Purpose |
|---|---|
| `/etc/ssh/sshd_config.d/01-hardening.conf` | Root login off, password auth off, keys on |
| `/etc/security/pwquality.conf` | minlen 12, minclass 3 |
| `/etc/login.defs` | Password aging 90/1/7 days |
| `/etc/nginx/sites-available/mysite` | Virtual host, access and error logs |
| `/etc/systemd/system/node_exporter.service` | Node Exporter service, localhost only, systemd collector for nginx/ssh/rsyslog |
| `/etc/prometheus/prometheus.yml` | Scrape jobs (15s interval) and rule file |
| `/etc/prometheus/alerts.yml` | ServiceDown alert |
| `/etc/grafana/grafana.ini` | `http_addr = 127.0.0.1` |

Copies of these are in each folder's `configs/`.

## 4. Security Controls

- **SSH:** key-based login only, root login disabled, password authentication disabled.
- **Access:** `adminuser` has sudo; `appuser` is unprivileged.
- **Passwords:** minimum length 12, 3 character classes, 90-day maximum age.
- **Firewall:** UFW default-deny incoming; only 22, 80 and 443 allowed.
- **Monitoring stack:** Node Exporter, Prometheus and Grafana listen on localhost only and are reached through an SSH tunnel.
- **Least privilege:** Node Exporter runs as `node_exporter`, with no shell and no home directory.
- **Docker:** published port bound to 127.0.0.1, since Docker bypasses UFW otherwise.

![ufw](../01-hardening/screenshots/05-ufw-status.png)
![sshd](../01-hardening/screenshots/06-sshd-config.png)

## 5. Monitoring Setup

Data flow: Node Exporter exposes metrics, Prometheus scrapes them every 15 seconds, and Grafana reads from Prometheus.

- **Metrics covered:** CPU, memory, disk usage, disk free, network, uptime, and systemd state of nginx, ssh and rsyslog.
- **Alert:** `ServiceDown` fires if nginx, ssh or rsyslog is inactive for 1 minute. Tested by stopping nginx.
- **Dashboards:** imported Node Exporter Full (ID 1860) and built a custom dashboard (queries in [dashboard-queries.md](../03-monitoring/dashboard-queries.md)).
- **Access:** `ssh -L 3000:localhost:3000 -L 9090:localhost:9090 adminuser@192.168.29.169`

![targets](../03-monitoring/screenshots/03-prometheus-targets.png)
![alert](../03-monitoring/screenshots/04-prometheus-alert.png)
![dashboard](../03-monitoring/screenshots/05-grafana-dashboard.png)

## 6. Troubleshooting Notes

Full write-up: [04-troubleshooting](../04-troubleshooting/troubleshooting.md).

| Symptom | Likely cause | Check |
|---|---|---|
| Connection refused | Service not running | `ss -tulpn`, `systemctl status` |
| Timeout | Firewall or network | `ufw status`, `ping` |
| Nginx won't start | Config syntax error | `nginx -t`, `journalctl -u nginx` |
| Prometheus target DOWN | Node Exporter stopped or wrong port | `systemctl status node_exporter`, `curl localhost:9100/metrics` |
| SSH lockout | Firewall or SSH config error | Use the VM console, run `sshd -t` |

SSH "connection refused" was fixed by installing and starting openssh-server.

## 7. Possible Improvements

HTTPS with Let's Encrypt, fail2ban, Alertmanager notifications, automatic security updates.