# Copilot instructions

## Repository state

This repository is an implementation skeleton for a lightweight multi-platform chronyd NTP server container.

## Project purpose

The project described by `README.md` is a lightweight Docker image for running an NTP network time server with the chrony daemon.

## Build, test, and lint commands

Build the image for all supported architectures:

```sh
docker buildx build --platform linux/amd64,linux/arm64,linux/arm/v7 -t docker-chronyd:local .
```

Validate Compose configuration:

```sh
docker compose --env-file .env.example config
```

Run the amd64 startup and synchronization smoke test:

```sh
./test/smoke.sh docker-chronyd:test
```

There is no separate unit-test or lint suite yet.

## Architecture

The Dockerfile builds from Alpine 3.23 and installs chrony. `docker/entrypoint.sh` generates the chrony configuration from environment variables and starts chronyd as PID 1. `docker/healthcheck.sh` verifies synchronization and source health.

`compose.yaml` supports either an external macvlan network or a Compose-created macvlan network. It assigns a configurable static IPv4 address and limits the container to `NET_ADMIN`.

## Repository conventions

- Keep the project identity and purpose aligned with `README.md`: a lightweight Docker image for an NTP server backed by chrony.
- Preserve the repository's minimal documentation style unless a larger implementation is introduced.
