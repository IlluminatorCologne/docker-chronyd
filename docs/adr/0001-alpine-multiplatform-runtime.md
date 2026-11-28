# 0001 - Alpine Multi-platform Chronyd Runtime

## Status

Accepted

## Context

The project needs a lightweight NTP server image for amd64, arm64, and arm/v7 that can run on standalone Docker with a LAN-facing macvlan address.

## Decision

Use Alpine 3.23 and the Alpine repository package for chrony. Build a multi-platform image with Docker Buildx. Run chronyd in the foreground without kernel clock control, use NET_ADMIN rather than privileged mode, and keep a host-independent clock model.

Use fixed PTB upstream hosts and make the allowed LAN ranges explicit in configuration.

## Consequences

The package version may float within Alpine 3.23, so immutable image digests and SBOMs are required for reproducible operations. The container synchronizes its own clock and does not control the Docker host clock. macvlan networking requires host-network and parent-interface setup outside the container.
