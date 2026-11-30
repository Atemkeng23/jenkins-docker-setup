# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-12-01

### Added
- Jenkins LTS (2.580.3, JDK 21) started with Docker Compose on port 8081.
- Persistent `jenkins_home` volume for configuration, plugins and build history.
- Docker CLI in the image (`docker-cli`), so pipelines build images through the host's Docker daemon.
- README with the security warning about the Docker socket and the `root` user.

### Changed
- The base image is pinned to `jenkins/jenkins:2.580.3-lts-jdk21` instead of the moving `lts-jdk21` tag.
