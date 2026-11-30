FROM jenkins/jenkins:2.580.3-lts-jdk21

USER root
# Docker CLI only, so that pipelines can build images through the host daemon.
# On Debian 13 the "docker.io" package is the daemon; the "docker" command is in "docker-cli".
RUN apt-get update \
    && apt-get install -y --no-install-recommends docker-cli \
    && rm -rf /var/lib/apt/lists/*
