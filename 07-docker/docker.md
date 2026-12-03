# Requirement 7: Docker Deployment

```bash
sudo apt install -y docker.io
sudo systemctl enable --now docker
sudo docker run -d --name nginx -p 8080:80 --restart unless-stopped nginx
curl http://localhost:8080
sudo docker images
sudo docker ps
sudo docker logs nginx
sudo docker inspect nginx | grep -A3 RestartPolicy
```
Screenshots in `screenshots/`.

## Concepts
- **Image:** read-only layered template (here `nginx` from Docker Hub). `docker images` lists them.
- **Container:** a running instance of an image with its own filesystem, network and process space. `docker ps` / `docker ps -a`.
- **Port mapping:** `-p 8080:80` forwards host port 8080 to container port 80. Format is `host:container`.
- **Logs:** `docker logs nginx` shows the container's stdout/stderr (nginx access and error logs are linked to these). `-f` follows, `--tail 20` limits.
- **Restart policies:** `no` (default), `on-failure[:max]`, `always`, `unless-stopped`. Change on a running container with `docker update --restart unless-stopped nginx`.

## Security note
Docker writes its own iptables rules, so `-p 8080:80` is reachable from outside even if UFW does not allow 8080. To keep it private use `-p 127.0.0.1:8080:80`.

## Cleanup
```bash
sudo docker stop nginx && sudo docker rm nginx
```
