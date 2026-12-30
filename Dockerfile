# Build stage: Alpine dropped the perl-berkeleydb and postgrey packages,
# but the C db library and perl itself are still shipped. Build the
# BerkeleyDB binding from CPAN against them, and fetch, patch and
# install postgrey from its upstream release tag, instead of pinning
# perl/Berkeley DB from an old Alpine release.
FROM alpine:3.25 AS builder

ARG BERKELEYDB_VERSION=0.67
ARG BERKELEYDB_SHA256=df5ee5dc71be1d941cb1931c7adf866ad38d2fc20826caecb797244102f0eeee
ARG POSTGREY_VERSION=1.37
ARG POSTGREY_SHA256=1e36f53ce6ed96f0d3519394e8a1bb7899c65a6e4d408914ecf446df6c307420

COPY src /tmp/

RUN apk add --no-cache perl perl-dev db db-dev gcc make musl-dev wget ca-certificates patch && \
    # Perl BerkeleyDB binding
    cd /tmp && \
    wget -q "https://cpan.metacpan.org/authors/id/P/PM/PMQS/BerkeleyDB-${BERKELEYDB_VERSION}.tar.gz" -O BerkeleyDB.tar.gz && \
    echo "${BERKELEYDB_SHA256}  BerkeleyDB.tar.gz" | sha256sum -c - && \
    tar xzf BerkeleyDB.tar.gz && \
    cd "BerkeleyDB-${BERKELEYDB_VERSION}" && \
    BERKELEYDB_INCLUDE=/usr/include BERKELEYDB_LIB=/usr/lib perl Makefile.PL && \
    make -j"$(nproc)" && \
    make test && \
    make install && \
    # postgrey, patched with taRgrey
    cd /tmp && \
    wget -q "https://github.com/schweikert/postgrey/archive/refs/tags/version-${POSTGREY_VERSION}.tar.gz" -O postgrey.tar.gz && \
    echo "${POSTGREY_SHA256}  postgrey.tar.gz" | sha256sum -c - && \
    tar xzf postgrey.tar.gz && \
    patch "postgrey-version-${POSTGREY_VERSION}/postgrey" targrey-0.31-postgrey-1.37.patch && \
    mkdir -p /usr/local/bin /etc/postfix && \
    install -m755 "postgrey-version-${POSTGREY_VERSION}/postgrey" /usr/local/bin/postgrey && \
    install -m644 "postgrey-version-${POSTGREY_VERSION}/postgrey_whitelist_recipients" /etc/postfix/postgrey_whitelist_recipients && \
    # update the whitelist, may change every few months
    wget -q https://postgrey.schweikert.ch/pub/postgrey_whitelist_clients -O /etc/postfix/postgrey_whitelist_clients

FROM alpine:3.25

LABEL org.opencontainers.image.authors="Simon Rupf <simon@rupf.net>" \
      org.opencontainers.image.source=https://github.com/simonrupf/docker-targrey \
      org.opencontainers.image.version="${VERSION}"

# Perl BerkeleyDB binding, patched postgrey and whitelists from the builder stage
COPY --from=builder /usr/local /usr/local
COPY --from=builder /etc/postfix /etc/postfix

RUN apk add --no-cache perl db perl-net-server perl-io-multiplex perl-netaddr-ip tzdata && \
    adduser -D -H -u 100 -G nogroup postgrey && \
    mkdir -p /var/spool/postfix/postgrey && \
    chown postgrey:nogroup /var/spool/postfix/postgrey && \
    chmod 0770 /var/spool/postfix/postgrey

USER postgrey:nogroup

EXPOSE 10023/tcp
VOLUME /var/run /var/spool/postfix/postgrey

CMD ["/usr/local/bin/postgrey", "-i", "0:10023", "--tarpit=125", "--targrey", "--retry-count=2", "--delay=1800", "--auto-whitelist-delay=3600"]
