# jenkins-docker-setup

A local Jenkins lab started with Docker Compose. Jenkins runs in a container, keeps its configuration and build history in the `jenkins_home` volume, and builds images through the Docker daemon of the host.

## Run the lab

```powershell
docker compose up -d --build
docker compose logs -f jenkins     # wait for "Jenkins is fully up and running"
docker compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword
```

Open http://127.0.0.1:8081, paste the initial password, choose **Install suggested plugins** and create the admin user. Port 8081 avoids a clash with the port-forwards on 8080.

`docker compose down` stops Jenkins and keeps the volume. `docker compose down -v` also deletes the volume, and with it all the configuration.

## Security warning

The container mounts `/var/run/docker.sock` and runs as `root`. Whoever controls the Docker socket controls the host, so a pipeline or plugin running in this Jenkins could take over the machine. This is acceptable for a local lab only. In production, builds run on dedicated, isolated agents, and the controller never gets access to the host's Docker daemon.

The image installs only `docker-cli`: on Debian 13, the `docker.io` package is the daemon, and the client lives in `docker-cli`.
