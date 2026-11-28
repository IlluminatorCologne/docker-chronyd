#!/bin/sh
set -eu

image="${1:-docker-chronyd:test}"

docker build -t "$image" .
container_id=$(docker run -d \
  --platform linux/amd64 \
  --name docker-chronyd-smoke \
  --cap-add NET_ADMIN \
  --read-only \
  --tmpfs /run:mode=0755 \
  --tmpfs /tmp:mode=1777 \
  --tmpfs /var/log/chrony:mode=0755 \
  -e CHRONY_ALLOW=192.168.0.0/16 \
  "$image")

trap 'docker rm -f "$container_id" >/dev/null 2>&1 || true' EXIT INT TERM

for _ in $(seq 1 12); do
  status=$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{else}}starting{{end}}' "$container_id")
  [ "$status" = healthy ] && break
  sleep 5
done

docker exec "$container_id" chronyc -n tracking
docker exec "$container_id" chronyc -n sources -n

status=$(docker inspect --format '{{if .State.Health}}{{.State.Health.Status}}{{else}}starting{{end}}' "$container_id")
[ "$status" = healthy ]
