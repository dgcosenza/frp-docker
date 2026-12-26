# syntax=docker/dockerfile:1.7

ARG DEBIAN_BASE=debian:trixie-slim@sha256:faa19aad47c2bab02ff384beff2e98af8a452d6a089015a639b502e123d48979
ARG NODE_BASE=node:22-trixie-slim@sha256:45721e27b64d8e502e2f73c1662ecc4ec1e21da6c750402cbff7b508b4e42298
ARG GO_VERSION=1.27.5
ARG GO_SHA256_AMD64=174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91
ARG GO_SHA256_ARM64=6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb
ARG FRP_VERSION=0.72.1

ARG IMAGE_CREATED=""
ARG IMAGE_REVISION=""
ARG IMAGE_SOURCE="https://github.com/dgcosenza/frp-docker"

# ---- Stage 1: fetch official frp source and build embedded web dashboards --
FROM --platform=$BUILDPLATFORM ${NODE_BASE} AS web-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG FRP_VERSION

WORKDIR /src

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        git; \
    rm -rf /var/lib/apt/lists/*; \
    git clone --depth 1 --branch "v${FRP_VERSION}" https://github.com/fatedier/frp.git /src; \
    npm --prefix /src/web ci; \
    npm --prefix /src/web run build --workspace frps; \
    npm --prefix /src/web run build --workspace frpc; \
    rm -rf /src/web/node_modules /src/.git

# ---- Stage 2: compile frps and frpc from official Go source on Debian 13 ---
FROM ${DEBIAN_BASE} AS golang-builder

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive
ARG GO_VERSION
ARG GO_SHA256_AMD64
ARG GO_SHA256_ARM64
ARG TARGETOS=linux
ARG TARGETARCH

WORKDIR /src

COPY --from=web-builder /src /src

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        curl; \
    rm -rf /var/lib/apt/lists/*; \
    case "${TARGETARCH}" in \
        amd64) GO_SHA="${GO_SHA256_AMD64}" ;; \
        arm64) GO_SHA="${GO_SHA256_ARM64}" ;; \
        *) echo "Unsupported TARGETARCH: ${TARGETARCH}" >&2; exit 1 ;; \
    esac; \
    curl -fsSL --retry 3 \
        "https://go.dev/dl/go${GO_VERSION}.linux-${TARGETARCH}.tar.gz" \
        -o /tmp/go.tar.gz; \
    printf '%s  /tmp/go.tar.gz\n' "${GO_SHA}" | sha256sum -c -; \
    tar -C /usr/local -xzf /tmp/go.tar.gz; \
    rm -f /tmp/go.tar.gz; \
    export PATH="/usr/local/go/bin:${PATH}"; \
    install -d /out /opt/notices; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -ldflags="-s -w" -tags frps -o /out/frps ./cmd/frps; \
    GOTOOLCHAIN=local CGO_ENABLED=0 GOOS="${TARGETOS}" GOARCH="${TARGETARCH}" \
        go build -trimpath -ldflags="-s -w" -tags frpc -o /out/frpc ./cmd/frpc; \
    install -m 0644 /src/LICENSE /opt/notices/FRP-LICENSE; \
    install -m 0644 /src/conf/frps.toml /out/frps.toml

# ---- Stage 3: hardened, rootless Debian 13 runtime -------------------------
FROM ${DEBIAN_BASE} AS os-base

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

ARG DEBIAN_FRONTEND=noninteractive

RUN set -eux; \
    apt-get update; \
    apt-get -y --no-install-recommends upgrade; \
    apt-get install -y --no-install-recommends \
        ca-certificates \
        tzdata; \
    apt-get clean; \
    rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/* /var/cache/apt/archives/*; \
    groupadd --gid 10001 frp; \
    useradd --uid 10001 --gid 10001 --home-dir /etc/frp --no-create-home --shell /usr/sbin/nologin frp; \
    install -d -o 10001 -g 10001 -m 0755 /etc/frp

COPY --from=golang-builder /out/frps /usr/local/bin/frps
COPY --from=golang-builder /out/frpc /usr/local/bin/frpc
COPY --from=golang-builder /opt/notices/ /usr/share/doc/frp-notices/
COPY --from=golang-builder --chown=10001:10001 /out/frps.toml /etc/frp/frps.toml

RUN set -eux; \
    ln -sf /usr/local/bin/frps /usr/bin/frps; \
    ln -sf /usr/local/bin/frpc /usr/bin/frpc; \
    /usr/local/bin/frps --version; \
    /usr/local/bin/frpc --version

# ---- Stage 4: flattened runtime image (zero Dive waste) --------------------
FROM scratch

ARG FRP_VERSION
ARG GO_VERSION
ARG IMAGE_CREATED
ARG IMAGE_REVISION
ARG IMAGE_SOURCE

# hadolint ignore=DL3067
COPY --from=os-base / /

ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin \
    TZ=Etc/UTC

WORKDIR /etc/frp
VOLUME /etc/frp
EXPOSE 7000/tcp 7500/tcp

USER 10001:10001

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/frps", "--version"]

ENTRYPOINT ["frps"]
CMD ["-c", "/etc/frp/frps.toml"]

LABEL org.opencontainers.image.title="frp - Fast Reverse Proxy (Debian 13)" \
      org.opencontainers.image.description="Hardened, rootless multi-arch frp (frps + frpc) Fast Reverse Proxy compiled from official Go source on Debian 13 (trixie-slim), maintained by Daniel G. Cosenza from FNX Labs." \
      org.opencontainers.image.url="https://hub.docker.com/r/dgcosenza/frp" \
      org.opencontainers.image.source="${IMAGE_SOURCE}" \
      org.opencontainers.image.documentation="${IMAGE_SOURCE}#readme" \
      org.opencontainers.image.version="${FRP_VERSION}" \
      org.opencontainers.image.revision="${IMAGE_REVISION}" \
      org.opencontainers.image.created="${IMAGE_CREATED}" \
      org.opencontainers.image.licenses="MIT" \
      org.opencontainers.image.vendor="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.authors="Daniel G. Cosenza from FNX Labs" \
      org.opencontainers.image.base.name="debian:trixie-slim" \
      io.github.dgcosenza.frp.upstream_version="${FRP_VERSION}" \
      io.github.dgcosenza.frp.go_version="${GO_VERSION}"
