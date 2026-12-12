FROM caddy:2-builder@sha256:8e55b867a920d1aa86d7889e73a4e06740443d6d8d7c85580f648af860c6169c as builder
RUN xcaddy build  --with github.com/caddy-dns/cloudflare

FROM caddy:2@sha256:05d7be1eb161002c57802c6e55758fb833decec4de0ad085a91306d42c7dba41
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
CMD [ "caddy" ]
