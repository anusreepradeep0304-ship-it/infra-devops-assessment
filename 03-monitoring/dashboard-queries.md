# PromQL queries for custom Grafana panels

| Metric | Query |
|---|---|
| CPU % | `100 - avg(rate(node_cpu_seconds_total{mode="idle"}[5m]))*100` |
| Memory % | `(1 - node_memory_MemAvailable_bytes/node_memory_MemTotal_bytes)*100` |
| Disk used % | `100 - node_filesystem_avail_bytes{mountpoint="/"}/node_filesystem_size_bytes{mountpoint="/"}*100` |
| Disk free | `node_filesystem_avail_bytes{mountpoint="/"}` |
| Network in | `rate(node_network_receive_bytes_total{device!="lo"}[5m])` |
| Network out | `rate(node_network_transmit_bytes_total{device!="lo"}[5m])` |
| Uptime | `time() - node_boot_time_seconds` |
| Services | `node_systemd_unit_state{name=~"nginx.service\|ssh.service\|rsyslog.service",state="active"}` |
