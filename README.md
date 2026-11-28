# docker-chronyd

Lightweight Docker image that runs chronyd as an NTP server on amd64, arm64, and arm/v7.

## Run with Docker Compose

Create the external macvlan network and copy `.env.example` to `.env`:

```sh
cp .env.example .env
docker network create \
  -d macvlan \
  --subnet=192.168.50.0/24 \
  --gateway=192.168.50.1 \
  -o parent=eth0 \
  chronyd-macvlan

docker compose up -d
```

Set `MACVLAN_EXTERNAL=false` to let Compose create the macvlan network:

```sh
MACVLAN_EXTERNAL=false docker compose up -d
```

`MACVLAN_PARENT`, `MACVLAN_SUBNET`, `MACVLAN_GATEWAY`, and `MACVLAN_IP` must match the LAN configuration in either mode.

The Compose container gets only `NET_ADMIN`, runs with a read-only root filesystem, and uses `/var/lib/chrony` for persistent chrony state.

## Upstream and client configuration

Chronyd uses `ptbtime1.ptb.de` and `ptbtime2.ptb.de`. `CHRONY_ALLOW` controls which LAN networks may query the server. The default allows:

- `10.0.0.0/8`
- `172.16.0.0/12`
- `192.168.0.0/16`

The container does not control the Docker host clock. Synchronize the host independently.

## Health check

The container is healthy after chronyd reports a normal synchronized leap state and at least one configured source is active and no source is unreachable.

## Build

```sh
docker buildx build \
  --platform linux/amd64,linux/arm64,linux/arm/v7 \
  --tag docker-chronyd:local \
  --load \
  .
```

Publishing requires pushing a multi-platform manifest rather than `--load`:

```sh
docker buildx build \
  --platform linux/amd64,linux/arm64,linux/arm/v7 \
  --tag ghcr.io/OWNER/docker-chronyd:VERSION \
  --push \
  .
```
