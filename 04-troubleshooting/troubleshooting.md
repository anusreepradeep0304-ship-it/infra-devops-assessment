# Requirement 4: Network & Service Troubleshooting

## Problem Statement
The business reports that the hosted website (`http://myserver.local`, `http://VM_IP`) is not accessible.

## Investigation Performed
Work from the network layer upward. Screenshot each step.

| Step | Command | What it tells us | Observed |
|---|---|---|---|
| 1 | `ping VM_IP` | Host reachable? | |
| 2 | `curl -I http://VM_IP` | Connection refused vs timeout vs HTTP error | |
| 3 | `sudo ss -tulpn \| grep :80` | Is anything listening on 80? | |
| 4 | `sudo systemctl status nginx` | Service state | |
| 5 | `sudo journalctl -u nginx -n 20 --no-pager` | Why it failed | |
| 6 | `sudo nginx -t` | Exact config error and line | |
| 7 | `sudo ufw status` | Rule out firewall | |

Interpretation guide:
- Ping OK + `connection refused` -> host up, nothing listening (service problem)
- Ping OK + curl timeout -> firewall dropping traffic
- Ping fails -> network, VM adapter or IP problem
- HTTP 403/404/502 -> application or permissions problem (check `error.log`)

## Scenario A: Nginx config syntax error

Reproduce:
```bash
sudo sed -i 's/listen 80;/listen 80/' /etc/nginx/sites-available/mysite
sudo systemctl restart nginx
```
**Root cause:** missing `;` in `/etc/nginx/sites-available/mysite`, so nginx refused to start.

**Resolution:**
```bash
sudo sed -i 's/listen 80$/listen 80;/' /etc/nginx/sites-available/mysite
sudo nginx -t
sudo systemctl restart nginx
curl -I http://VM_IP        # expect HTTP/1.1 200 OK
```

## Scenario B (extra): Firewall blocks HTTP

Reproduce: `sudo ufw delete allow 80/tcp`  
Symptoms: nginx active, `ss` shows port 80 listening, but `curl` from Windows times out.  
**Root cause:** UFW no longer allows 80/tcp.  
**Resolution:** `sudo ufw allow 80/tcp && sudo ufw status` then re-test.

## Prevention
- Run `nginx -t` before every reload
- Alert on `ServiceDown` (see 03-monitoring)
- Keep configs in Git
