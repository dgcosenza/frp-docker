# Changelog

All notable changes to `dgcosenza/frp` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.73.0] - 2027-01-02

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.73.0`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:a6335c549e7a08bc5719586f318aae5a1ebad15f3f52f42c7bf47b8f0141995d` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.73.0] - 2027-01-01

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.73.0`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:5b0b19f54191daeebc4634bf0f6e277294698a79ea053e07f5fa33b84fba1bcc` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.73.0] - 2026-12-31

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.73.0`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (17 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:eed0123a76d7b405a3f28d5d511a9bead3d7e4fd4f264dc265db6f69f8a25996` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.73.0] - 2026-12-30

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.73.0`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream changes:
  - **HTTP & short connections**: **~2x HTTP proxy QPS** (keep-alive p99 latency **-90%+**) and **+35%–50% TCP short-connection rate** via HTTP/vhost routing, TLS config caching, heart
  - **Memory & multiplexing (`yamux` v0.4.2, `golib` v0.8.5)**: **~89% lower `frpc` peak heap** (**~47%** on `frps`) under concurrent slow streams and **+10%–20% higher encrypted multi
  - **UDP & SUDP forwarding**: **20%–48% lower CPU usage** with up to **+35% higher default `v1` throughput**, and **~2x throughput with `transport.wireProtocol = "v2"`**, via pooled p
  - *Measured in loopback L2 benchmarks comparing v0.72.1 and v0.73.0; real-world gains depend on network conditions and configuration.*
  - Added `timeoutSeconds` (default `30`) to frps HTTP server plugins, along with connection pooling defaults, response body limits, and lifecycle context cancellation.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:ee82e1a5ce2f61451e157e80ca22ca9c8e56309454c6f46e26ba268dcdee24d3` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.72.1] - 2026-12-29

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.72.1`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:15474903bf2c7d45127764078e19898c27e575ff23f9db94ba9a5bdfad60f7d3` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.72.1] - 2026-12-28

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.72.1`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:0d619f6234aba6a6e7918796f5d615de49b5a60e41bfef999a6cbc6305cc1481` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.72.1] - 2026-12-27

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.72.1`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:24cb31ec295069bc30f3fd2a224b9cba2368868796e7df98049597a1468661bc` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.72.1] - 2026-12-26

### Automated Daily Build
- Verified components: frp (frps + frpc) `0.72.1`, Go Toolchain `1.27.5`, Base OS `Debian 13.8 (trixie-slim)`.
- Architectures verified: `linux/amd64, linux/arm64` (native smoke tests + Dive efficiency gate).
- Upstream status: refreshed base OS, dependencies, and supply-chain attestations.
- Vulnerability gate: **0 fixable findings of any severity** in Trivy and Grype (SBOM scan) (16 upstream-unfixed).
- Published multi-arch digest (Docker Hub + GHCR + GitLab): `dgcosenza/frp@sha256:2c8126edd5b9e88bbaeb35cf32973a692f06877bc2cdc6ada6c5180567de85f1` (Cosign OIDC signed + SPDX/CycloneDX SBOM + SLSA L3 provenance).

## [0.72.1] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, rootless multi-arch (`linux/amd64`, `linux/arm64`) `frp` (`0.72.1`) container image on Debian 13 (`trixie-slim`) shipping both `frps` server and `frpc` client compiled from official Go source (`CGO_ENABLED=0`) with embedded web dashboards.
- Configured minimal runtime (`ca-certificates` + `tzdata` only) flattened via `FROM scratch` for zero Dive layer waste and native rootless execution (`USER 10001:10001`).
- Added live end-to-end `frps` + `frpc` tunnel smoke testing under `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true` plus Docker `HEALTHCHECK` verification.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
