FROM caddy:2-builder AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/acmeproxy@v1.1.1

FROM caddy:2

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
