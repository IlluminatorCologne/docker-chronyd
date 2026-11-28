FROM alpine:3.23

RUN apk add --no-cache chrony

COPY docker/chronyd.conf.template /opt/chrony/chrony.conf.template
COPY docker/entrypoint.sh /usr/local/bin/docker-entrypoint
COPY docker/healthcheck.sh /usr/local/bin/healthcheck

RUN chmod 0555 /usr/local/bin/docker-entrypoint /usr/local/bin/healthcheck \
    && mkdir -p /var/lib/chrony /run/chrony

EXPOSE 123/udp 123/tcp

HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD ["/usr/local/bin/healthcheck"]

ENTRYPOINT ["/usr/local/bin/docker-entrypoint"]
