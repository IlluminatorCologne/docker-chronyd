#!/bin/sh
set -eu

CHRONY_ALLOW="${CHRONY_ALLOW:-10.0.0.0/8 172.16.0.0/12 192.168.0.0/16}"

case " $CHRONY_ALLOW " in
    *" 0.0.0.0/0 "*) echo "Refusing unrestricted CHRONY_ALLOW=0.0.0.0/0" >&2; exit 1 ;;
esac

mkdir -p /run/chrony /var/lib/chrony /var/log/chrony

escaped_allow=$(printf '%s' "$CHRONY_ALLOW" | sed 's/[&|]/\\&/g')
sed "s|CHRONY_ALLOW|$escaped_allow|" /opt/chrony/chrony.conf.template \
    > /tmp/chrony.conf

exec chronyd -d -x -u chrony -f /tmp/chrony.conf
