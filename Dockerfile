FROM caddy:2-builder@sha256:cda07fe9d82728c7ac44d844306d435e98131423dc7b114f05a8a8ecfff94707 AS builder

RUN xcaddy build \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/mholt/caddy-dynamicdns

FROM caddy:2@sha256:05d7be1eb161002c57802c6e55758fb833decec4de0ad085a91306d42c7dba41

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
