# Requirement 2: Web Application Hosting (Nginx)

```bash
sudo hostnamectl set-hostname server01
echo "127.0.1.1 server01" | sudo tee -a /etc/hosts
sudo apt install -y nginx
sudo mkdir -p /var/www/mysite
sudo cp index.html /var/www/mysite/index.html     # see configs/index.html
sudo nano /etc/nginx/sites-available/mysite       # see configs/mysite
sudo ln -s /etc/nginx/sites-available/mysite /etc/nginx/sites-enabled/
sudo rm /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl reload nginx
```

## Custom hostname (Windows)
Edit `C:\Windows\System32\drivers\etc\hosts` as Administrator and add:
```
VM_IP  myserver.local
```

## Validation
```bash
curl http://localhost
curl http://VM_IP
curl -H "Host: myserver.local" http://VM_IP
tail -n 5 /var/log/nginx/mysite.access.log
tail -n 5 /var/log/nginx/mysite.error.log
```
Screenshots: curl outputs, browser at `http://myserver.local`, log tails.
