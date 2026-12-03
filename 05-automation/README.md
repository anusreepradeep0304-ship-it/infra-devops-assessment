# Requirement 5: Automation

```bash
chmod +x healthcheck.sh
./healthcheck.sh
sudo systemctl stop nginx && ./healthcheck.sh    # shows Stopped
sudo systemctl start nginx && ./healthcheck.sh   # shows Running
```
Screenshots: both outputs in `screenshots/`.

Notes:
- CPU is sampled over 1 second from `/proc/stat`
- Memory % = used / total from `free`
- Disk % is for `/`
- Optional cron: `*/30 * * * * /home/adminuser/healthcheck.sh >> /var/log/healthcheck.log 2>&1`
