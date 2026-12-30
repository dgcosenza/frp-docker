# frp (Fast Reverse Proxy) for Debian 13 (trixie-slim)

[![Daily CI](https://github.com/dgcosenza/frp-docker/actions/workflows/daily.yml/badge.svg)](https://github.com/dgcosenza/frp-docker/actions/workflows/daily.yml)
[![OpenSSF Scorecard Workflow](https://github.com/dgcosenza/frp-docker/actions/workflows/scorecard.yml/badge.svg)](https://github.com/dgcosenza/frp-docker/actions/workflows/scorecard.yml)
[![Gitleaks Secret Scan](https://github.com/dgcosenza/frp-docker/actions/workflows/gitleaks.yml/badge.svg)](https://github.com/dgcosenza/frp-docker/actions/workflows/gitleaks.yml)
[![Public Content Check](https://github.com/dgcosenza/frp-docker/actions/workflows/public-check.yml/badge.svg)](https://github.com/dgcosenza/frp-docker/actions/workflows/public-check.yml)
[![Static Security](https://github.com/dgcosenza/frp-docker/actions/workflows/static-security.yml/badge.svg)](https://github.com/dgcosenza/frp-docker/actions/workflows/static-security.yml)
[![OpenSSF Scorecard](https://api.scorecard.dev/projects/github.com/dgcosenza/frp-docker/badge)](https://scorecard.dev/viewer/?uri=github.com/dgcosenza/frp-docker)
[![OpenSSF Best Practices](https://www.bestpractices.dev/projects/18813/badge)](https://www.bestpractices.dev/projects/18813)

[![Trivy + Grype CVEs](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffrp%2Fcves.json&logo=trivy&logoColor=white)](https://github.com/dgcosenza/frp-docker/security/code-scanning)
[![Supply Chain: Cosign + SLSA L3 + SBOM](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffrp%2Fsupply-chain.json)](https://github.com/dgcosenza/frp-docker/attestations)
[![Rootless Runtime](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Ffrp%2Frootless.json&logo=linux&logoColor=white)](https://github.com/dgcosenza/frp-docker/blob/main/Dockerfile)
[![SBOM: SPDX + CycloneDX](https://img.shields.io/badge/SBOM-SPDX%20%2B%20CycloneDX-0A7BBB?logo=spdx&logoColor=white)](https://github.com/dgcosenza/frp-docker/releases/latest)
[![Base OS](https://img.shields.io/badge/base-Debian%2013%20(trixie--slim)-A81D33?logo=debian&logoColor=white)](https://github.com/dgcosenza/frp-docker/blob/main/Dockerfile)
[![Architectures](https://img.shields.io/badge/arch-amd64%20%7C%20arm64-007ec6?logo=linux&logoColor=white)](https://github.com/dgcosenza/frp-docker#supported-architectures)
[![Healthcheck: CI Verified](https://img.shields.io/badge/healthcheck-CI%20verified-brightgreen?logo=docker&logoColor=white)](https://github.com/dgcosenza/frp-docker#healthcheck)
[![Renovate Enabled](https://img.shields.io/badge/renovate-enabled-1A1F6C?logo=renovate&logoColor=white)](https://github.com/dgcosenza/frp-docker/blob/main/renovate.json)
[![Dependabot Enabled](https://img.shields.io/badge/dependabot-enabled-025E8C?logo=dependabot&logoColor=white)](https://github.com/dgcosenza/frp-docker/blob/main/.github/dependabot.yml)
[![Daily Rebuilds](https://img.shields.io/badge/rebuilds-daily-2088FF?logo=githubactions&logoColor=white)](https://github.com/dgcosenza/frp-docker/actions/workflows/daily.yml)

[![Latest Release](https://img.shields.io/github/v/release/dgcosenza/frp-docker?label=version&logo=github)](https://github.com/dgcosenza/frp-docker/releases/latest)
[![Release Date](https://img.shields.io/github/release-date/dgcosenza/frp-docker?label=released&logo=github)](https://github.com/dgcosenza/frp-docker/releases/latest)
[![Last Commit](https://img.shields.io/github/last-commit/dgcosenza/frp-docker?logo=github)](https://github.com/dgcosenza/frp-docker/commits/main)
[![Docker Pulls](https://img.shields.io/docker/pulls/dgcosenza/frp?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/frp)
[![Docker Image Size](https://img.shields.io/docker/image-size/dgcosenza/frp/latest?logo=docker&logoColor=white)](https://hub.docker.com/r/dgcosenza/frp)
[![Registries: Docker Hub + GHCR + GitLab](https://img.shields.io/badge/registries-Docker%20Hub%20%2B%20GHCR%20%2B%20GitLab-2496ED?logo=docker&logoColor=white)](https://github.com/dgcosenza/frp-docker/pkgs/container/frp)
[![Packaging License: MIT](https://img.shields.io/badge/packaging-MIT-blue?logo=opensourceinitiative&logoColor=white)](https://github.com/dgcosenza/frp-docker/blob/main/LICENSE)
[![Upstream License: Apache-2.0](https://img.shields.io/badge/upstream-Apache--2.0-green?logo=opensourceinitiative&logoColor=white)](https://github.com/fatedier/frp/blob/dev/LICENSE)
[![GitHub Issues](https://img.shields.io/github/issues/dgcosenza/frp-docker?logo=github)](https://github.com/dgcosenza/frp-docker/issues)
[![FNX Labs Catalog](https://img.shields.io/badge/catalog-FNX%20Labs-0b1020?logo=githubpages&logoColor=white)](https://dgcosenza.github.io/)
[![Retention Policy](https://img.shields.io/endpoint?url=https%3A%2F%2Fdgcosenza.github.io%2Fbadges%2Fcatalog%2Fretention.json)](https://dgcosenza.github.io/#retention-policy)

A source-built, multi-arch, rootless **Debian 13 (`trixie-slim`)** container image of [frp](https://github.com/fatedier/frp) (Fast Reverse Proxy, an open-source self-hosted ngrok alternative) shipping **both `frps` (server) and `frpc` (client)** with their embedded web dashboards in a single hardened OCI image. Built from official Go source with a SHA-256-verified Go toolchain (`CGO_ENABLED=0`) and minimal Debian runtime (`ca-certificates` and `tzdata` only). Maintained by **Daniel G. Cosenza from FNX Labs**.

- **Docker Hub:** [`dgcosenza/frp`](https://hub.docker.com/r/dgcosenza/frp)
- **GitHub Container Registry (GHCR):** [`ghcr.io/dgcosenza/frp`](https://github.com/dgcosenza/frp-docker/pkgs/container/frp) (identical signed multi-arch digest)
- **GitLab Container Registry:** [`registry.gitlab.com/dgcosenza/containers/frp`](https://gitlab.com/dgcosenza/containers/container_registry) (identical signed digest)
- **Source Repository:** [`dgcosenza/frp-docker`](https://github.com/dgcosenza/frp-docker)
- **Upstream Application:** [`fatedier/frp`](https://github.com/fatedier/frp) (`Apache-2.0`)

---

## Overview

`dgcosenza/frp` compiles official tagged releases of `fatedier/frp` from source for `linux/amd64` and `linux/arm64` using a SHA-256-verified official Go toolchain (`CGO_ENABLED=0`, `-trimpath`, `-ldflags="-s -w"`), embedding the official `frps` and `frpc` web dashboards built in an isolated build stage:

- **Unified `frps` server + `frpc` client image:** Defaults to `ENTRYPOINT ["frps"]` with `CMD ["-c", "/etc/frp/frps.toml"]`, and runs the client from the exact same image via `--entrypoint frpc` (or `entrypoint: ["frpc"]` in Docker Compose).
- **Rootless & read-only rootfs ready:** Runs strictly as `USER 10001:10001` (`frp`) with `/etc/frp` owned by `10001:10001`, verified under `--read-only --cap-drop ALL --security-opt no-new-privileges:true`.
- **Minimal runtime surface:** Final stage is flattened via `FROM scratch` (`100%` Dive efficiency, zero wasted bytes) containing only `ca-certificates`, `tzdata`, `/usr/local/bin/frps`, `/usr/local/bin/frpc`, and upstream license notices.
- **Hardened supply chain:** Zero fixable CVEs (Trivy + Grype on SPDX SBOM), Dive `>= 95%`, Cosign OIDC signatures, SPDX + CycloneDX SBOMs, and SLSA Build L3 provenance.

---

## Current Versions

<!-- versions:start -->
| Component | Resolved Version |
| --- | --- |
| frp (frps + frpc) | `0.73.0` |
| Go Toolchain | `1.27.5` |
| Base OS | `Debian 13.8 (trixie-slim)` |
| Architectures | `linux/amd64, linux/arm64` |
| Compressed size (per arch) | `amd64: 47.2 MB, arm64: 46.2 MB` |
| Last verified build (UTC) | `2026-12-30` |
| Published multi-arch digest | `dgcosenza/frp@sha256:ee82e1a5ce2f61451e157e80ca22ca9c8e56309454c6f46e26ba268dcdee24d3` |
| GHCR mirror | `ghcr.io/dgcosenza/frp@sha256:ee82e1a5ce2f61451e157e80ca22ca9c8e56309454c6f46e26ba268dcdee24d3` |
| GitLab mirror | `registry.gitlab.com/dgcosenza/containers/frp@sha256:ee82e1a5ce2f61451e157e80ca22ca9c8e56309454c6f46e26ba268dcdee24d3` |
| Supply chain | Cosign OIDC signed + SPDX & CycloneDX SBOM attestations + SLSA Build L3 provenance |
| Security gate (Trivy + Grype on SBOM) | **0 fixable findings of any severity** (16 upstream-unfixed) |

**Recent upstream changes:**
- **HTTP & short connections**: **~2x HTTP proxy QPS** (keep-alive p99 latency **-90%+**) and **+35%–50% TCP short-connection rate** via HTTP/vhost routing, TLS config caching, heart
- **Memory & multiplexing (`yamux` v0.4.2, `golib` v0.8.5)**: **~89% lower `frpc` peak heap** (**~47%** on `frps`) under concurrent slow streams and **+10%–20% higher encrypted multi
- **UDP & SUDP forwarding**: **20%–48% lower CPU usage** with up to **+35% higher default `v1` throughput**, and **~2x throughput with `transport.wireProtocol = "v2"`**, via pooled p
- *Measured in loopback L2 benchmarks comparing v0.72.1 and v0.73.0; real-world gains depend on network conditions and configuration.*
- Added `timeoutSeconds` (default `30`) to frps HTTP server plugins, along with connection pooling defaults, response body limits, and lifecycle context cancellation.

Currently tracked upstream-unfixed findings (no fix released): `CVE-2025-69720`, `CVE-2026-119373`, `CVE-2026-119374`, `CVE-2026-119379`, `CVE-2026-119586`, `CVE-2026-146838`, `CVE-2026-154739`, `CVE-2026-154740`, `CVE-2026-16742`, `CVE-2026-54369` (+6 more in CI artifacts).
<!-- versions:end -->

---

## Supported Tags & Tag Policy

Identical OCI digests are published to **Docker Hub** (`dgcosenza/frp`), **GHCR** (`ghcr.io/dgcosenza/frp`), and **GitLab Container Registry** (`registry.gitlab.com/dgcosenza/containers/frp`), accompanied by an automated signed [GitHub Release](https://github.com/dgcosenza/frp-docker/releases):

| Tag | Policy | Description |
| --- | --- | --- |
| `<version>-<YYYYMMDD>` (e.g. `0.72.1-20261226`) | **Immutable** | Date-stamped daily rebuild. |
| `sha-<short>` | **Immutable** | Packaging Git commit tag. |
| `<version>` (e.g. `0.72.1`) | Moving | Latest Debian 13 rebuild of that `frp` release. |
| `latest` | Moving | Latest verified `frp` build. |

**Retention policy:** Floating tags (`latest`) and GitHub Releases are kept indefinitely; current + 2 prior upstream versions are protected; daily `*-YYYYMMDD` snapshots are retained for **30 days** (min 14) and `sha-*` tags for **14 days** (min 7), pruned weekly on Sundays - see the [FNX Labs Retention & Cleanup Policy](https://dgcosenza.github.io/#retention-policy).

**Production pinning:** Pin by immutable digest:

```yaml
image: dgcosenza/frp:0.72.1@sha256:<digest>
# or via GitHub Container Registry (identical digest):
image: ghcr.io/dgcosenza/frp:0.72.1@sha256:<digest>
# or via GitLab Container Registry (identical digest):
image: registry.gitlab.com/dgcosenza/containers/frp:0.72.1@sha256:<digest>
```

---

## Supported Architectures

| Architecture | Status | Verification |
| --- | --- | --- |
| `linux/amd64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `frps --version`, `frpc --version`, `verify`, live local `frps` + `frpc` TCP tunnel to embedded dashboard, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on x86_64 runners. |
| `linux/arm64` | **Published & natively tested** | Smoke-tested (UID/GID `10001`, `frps --version`, `frpc --version`, `verify`, live local `frps` + `frpc` TCP tunnel to embedded dashboard, and `HEALTHCHECK` under `--network none --read-only --cap-drop ALL`), Dive-gated, and scanned on ARM64 runners. |

---

## Quick Start

### Run `frps` Server (Default Entrypoint)

Create a minimal `frps.toml`:

```toml
bindPort = 7000
auth.method = "token"
auth.token = "replace-with-strong-random-token"
webServer.addr = "0.0.0.0"
webServer.port = 7500
webServer.user = "admin"
webServer.password = "replace-with-strong-password"
```

Start `frps` hardened and rootless:

```bash
docker run -d --name frps \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD/frps.toml:/etc/frp/frps.toml:ro" \
  -p 7000:7000/tcp \
  -p 127.0.0.1:7500:7500/tcp \
  dgcosenza/frp:latest
```

### Run `frpc` Client (Same Image via `--entrypoint frpc`)

Create a minimal `frpc.toml`:

```toml
serverAddr = "frps.example.invalid"
serverPort = 7000
auth.method = "token"
auth.token = "replace-with-strong-random-token"

[[proxies]]
name = "web"
type = "tcp"
localIP = "127.0.0.1"
localPort = 8080
remotePort = 8080
```

Start `frpc` from the exact same image:

```bash
docker run -d --name frpc \
  --read-only \
  --cap-drop ALL \
  --security-opt no-new-privileges:true \
  --tmpfs /tmp:noexec,nosuid,size=32m \
  -v "$PWD/frpc.toml:/etc/frp/frpc.toml:ro" \
  --entrypoint frpc \
  dgcosenza/frp:latest -c /etc/frp/frpc.toml
```

### Validate Configuration Syntax Before Deploying

```bash
docker run --rm --network none --read-only --cap-drop ALL \
  -v "$PWD/frps.toml:/etc/frp/frps.toml:ro" \
  dgcosenza/frp:latest verify -c /etc/frp/frps.toml

docker run --rm --network none --read-only --cap-drop ALL \
  -v "$PWD/frpc.toml:/etc/frp/frpc.toml:ro" \
  --entrypoint frpc \
  dgcosenza/frp:latest verify -c /etc/frp/frpc.toml
```

### Hardened Docker Compose

See [`docker-compose.example.yml`](https://github.com/dgcosenza/frp-docker/blob/main/docker-compose.example.yml) for hardened `server` (`frps`) and `client` (`frpc`) Compose profiles:

```bash
docker compose -f docker-compose.example.yml --profile server up -d
docker compose -f docker-compose.example.yml --profile client up -d
```

---

## Configuration

### Ports, Paths & Binaries

| Resource | Details | Purpose |
| --- | --- | --- |
| `7000/tcp` | Default `bindPort` | `frps` control channel for `frpc` clients |
| `7500/tcp` | Optional `webServer.port` | `frps` embedded web dashboard and HTTP API |
| `/etc/frp` | `WORKDIR` & `VOLUME`, owner `frp:frp` (`10001:10001`) | Configuration directory containing default `frps.toml` |
| `/usr/local/bin/frps` | Symlinked at `/usr/bin/frps` | `frp` server binary (default `ENTRYPOINT ["frps"]`) |
| `/usr/local/bin/frpc` | Symlinked at `/usr/bin/frpc` | `frp` client binary (invoke via `--entrypoint frpc`) |
| `TZ` | Default `Etc/UTC` | Container timezone (`tzdata` included) |

---

## Healthcheck

```dockerfile
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["/usr/local/bin/frps", "--version"]
```

Zero-dependency binary healthcheck that works cleanly for both `frps` server containers and `--entrypoint frpc` client containers under `--read-only` and `--cap-drop ALL`.

---

## Supply-Chain Verification

Every published digest across Docker Hub, GHCR, and GitLab Container Registry is keyless-signed with **Sigstore Cosign** (GitHub OIDC), attested with **SPDX** and **CycloneDX** SBOMs, and backed by **SLSA Build L3** provenance (`actions/attest-build-provenance`).

```bash
cosign verify \
  --certificate-identity-regexp="^https://github\.com/dgcosenza/frp-docker/\.github/workflows/daily\.yml@refs/heads/main$" \
  --certificate-oidc-issuer="https://token.actions.githubusercontent.com" \
  ghcr.io/dgcosenza/frp:latest

gh attestation verify oci://ghcr.io/dgcosenza/frp:latest --owner dgcosenza
```

---

## Security

- **Preflight gates:** Every push and PR runs **Hadolint** (warning+), **ShellCheck**, **Zizmor**, **Gitleaks**, and **public-content/attribution/license** checks.
- **Zero fixable CVEs:** Every architecture must pass **Trivy** (`--ignore-unfixed`, all severities) and **Grype** on the Syft SPDX SBOM (`--only-fixed --fail-on negligible`) with **0 fixable findings**, plus a strict **Dive** efficiency gate (`>= 95%`, `<= 5%` wasted).
- **Cryptographic parity:** Pushed GHCR manifest `rootfs.diff_ids` are verified against the exact locally scanned image before signing and tag promotion.
- See [`SECURITY.md`](https://github.com/dgcosenza/frp-docker/blob/main/SECURITY.md) for vulnerability reporting.

---

## Build Locally

```bash
git clone https://github.com/dgcosenza/frp-docker.git
cd frp-docker

docker buildx build \
  --platform linux/amd64 \
  --load \
  --build-arg IMAGE_CREATED="$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  --build-arg IMAGE_REVISION="$(git rev-parse HEAD)" \
  -t dgcosenza/frp:local \
  .

./tests/smoke.sh dgcosenza/frp:local
```

---

## License

- **Packaging, Dockerfile, scripts, and CI workflows:** [MIT License](https://github.com/dgcosenza/frp-docker/blob/main/LICENSE) - copyright **Daniel G. Cosenza from FNX Labs**.
- **Upstream application:** `fatedier/frp` (`Apache-2.0`) - see [`THIRD-PARTY-NOTICES.md`](https://github.com/dgcosenza/frp-docker/blob/main/THIRD-PARTY-NOTICES.md) and [frp upstream license](https://github.com/fatedier/frp/blob/dev/LICENSE).
