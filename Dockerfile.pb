FROM ghcr.io/muchobien/pocketbase:0.43.3@sha256:d40091ad05225033f8004ae578298675c10ef657391617df5d2b1f96d84589dc

# Pull patched Alpine packages (openssl, zlib, musl, busybox) into the base image.
RUN apk upgrade --no-cache

COPY ./pb_migrations /pb_migrations
COPY ./pb_hooks /pb_hooks
