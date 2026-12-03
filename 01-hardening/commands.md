# Requirement 1: Linux Server Setup & Hardening

## 1. Users
```bash
sudo adduser adminuser
sudo usermod -aG sudo adminuser
sudo adduser appuser
id adminuser appuser
```
Screenshot: `screenshots/01-users.png`

## 2. SSH key authentication
On Windows (PowerShell):
```powershell
ssh-keygen -t ed25519
type $env:USERPROFILE\.ssh\id_ed25519.pub | ssh adminuser@VM_IP "mkdir -p ~/.ssh && chmod 700 ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"
ssh adminuser@VM_IP
```

## 3. Harden SSH
File: [`configs/01-hardening.conf`](configs/01-hardening.conf) -> `/etc/ssh/sshd_config.d/01-hardening.conf`
```bash
sudo nano /etc/ssh/sshd_config.d/01-hardening.conf
sudo sshd -t && sudo systemctl restart ssh
```

## 4. Password policy
```bash
sudo apt update && sudo apt install -y libpam-pwquality
sudo nano /etc/security/pwquality.conf
sudo nano /etc/login.defs
sudo chage -M 90 -m 1 -W 7 adminuser
```
Settings: [`configs/pwquality.conf`](configs/pwquality.conf)

## 5. Firewall
```bash
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow 22/tcp
sudo ufw allow 80/tcp
sudo ufw allow 443/tcp
sudo ufw enable
```

## Validation
```bash
sudo ufw status verbose
sudo sshd -T | grep -Ei "permitrootlogin|passwordauthentication|pubkeyauthentication"
sudo -l -U adminuser
chage -l adminuser
```
From Windows: `ssh root@VM_IP` -> expect `Permission denied`.

| Check | Expected | Result | Screenshot |
|---|---|---|---|
| Users exist | adminuser, appuser | | |
| adminuser sudo | ALL | | |
| Root SSH | denied | | |
| Password auth | disabled | | |
| UFW | 22/80/443 only | | |
