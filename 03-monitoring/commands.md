# Requirement 3: Monitoring & Alerting

## Node Exporter
```bash
VER=1.8.2     # check latest at github.com/prometheus/node_exporter/releases
cd /tmp
wget https://github.com/prometheus/node_exporter/releases/download/v$VER/node_exporter-$VER.linux-amd64.tar.gz
tar xzf node_exporter-$VER.linux-amd64.tar.gz
sudo mv node_exporter-$VER.linux-amd64/node_exporter /usr/local/bin/
sudo useradd --no-create-home --shell /usr/sbin/nologin node_exporter
sudo nano /etc/systemd/system/node_exporter.service   # configs/node_exporter.service
sudo systemctl daemon-reload && sudo systemctl enable --now node_exporter
curl -s localhost:9100/metrics | grep -E "node_systemd_unit_state.*(nginx|ssh|rsyslog)"
```

## Prometheus
```bash
sudo apt install -y --no-install-recommends prometheus
sudo cp configs/prometheus.yml /etc/prometheus/prometheus.yml
sudo cp configs/alerts.yml /etc/prometheus/alerts.yml
sudo systemctl restart prometheus
```

## Grafana
```bash
sudo apt install -y apt-transport-https software-properties-common wget
sudo mkdir -p /etc/apt/keyrings
wget -q -O - https://apt.grafana.com/gpg.key | gpg --dearmor | sudo tee /etc/apt/keyrings/grafana.gpg > /dev/null
echo "deb [signed-by=/etc/apt/keyrings/grafana.gpg] https://apt.grafana.com stable main" | sudo tee /etc/apt/sources.list.d/grafana.list
sudo apt update && sudo apt install -y grafana
sudo systemctl enable --now grafana-server
```
Access via SSH tunnel (PowerShell):
```powershell
ssh -L 3000:localhost:3000 -L 9090:localhost:9090 adminuser@VM_IP
```
Open `http://localhost:3000`, add Prometheus data source `http://localhost:9090`, import dashboard **1860**, then add custom panels from [`dashboard-queries.md`](dashboard-queries.md).

## Alert test
```bash
sudo systemctl stop nginx      # wait ~1-2 min, screenshot Prometheus Alerts page
sudo systemctl start nginx
```

## Screenshots to capture
1. `curl localhost:9100/metrics` output
2. Systemd service metrics (nginx, ssh, rsyslog)
3. Prometheus Targets page (UP)
4. Prometheus Alerts page (firing)
5. Grafana dashboard (CPU, memory, disk, disk free, network, uptime, services)
