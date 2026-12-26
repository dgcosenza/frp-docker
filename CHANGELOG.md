# Changelog

All notable changes to `dgcosenza/frp` are documented in this file.

Maintained by **Daniel G. Cosenza from FNX Labs**.

## [0.72.1] - 2026-12-26

### Initial Hardened Multi-Arch Release
- Added hardened, rootless multi-arch (`linux/amd64`, `linux/arm64`) `frp` (`0.72.1`) container image on Debian 13 (`trixie-slim`) shipping both `frps` server and `frpc` client compiled from official Go source (`CGO_ENABLED=0`) with embedded web dashboards.
- Configured minimal runtime (`ca-certificates` + `tzdata` only) flattened via `FROM scratch` for zero Dive layer waste and native rootless execution (`USER 10001:10001`).
- Added live end-to-end `frps` + `frpc` tunnel smoke testing under `--network none --read-only --cap-drop ALL --security-opt no-new-privileges:true` plus Docker `HEALTHCHECK` verification.
- Enabled daily automated builds with Trivy + Grype 0-CVE hard gates, Dive efficiency gate (`>= 95%`), Cosign OIDC signatures, SPDX + CycloneDX SBOM attestations, SLSA Build L3 provenance, and 3-registry parity (Docker Hub, GHCR, GitLab).
