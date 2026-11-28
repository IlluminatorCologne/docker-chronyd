# Glossary

## Chronyd server

A containerized network time server that synchronizes from upstream NTP servers and serves NTP clients on the local network.

## Macvlan address

The IPv4 address assigned directly to the container interface by Docker on the LAN.

## Upstream source

An external NTP server from which this server obtains time. The configured upstream sources are PTB time hosts.

## LAN client

A network host that is permitted to query the chronyd server through an RFC1918 network range.
