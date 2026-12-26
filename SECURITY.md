# Security policy

Maintainer: Daniel G. Cosenza from FNX Labs.

## Supported versions

Only the `latest` and newest `<version>` tags are supported. The image is rebuilt daily from `debian:trixie-slim` with a full `apt-get upgrade` and the latest verified official Go toolchain and upstream `fatedier/frp` release.

## Reporting a vulnerability

Open a private security advisory at
<https://github.com/dgcosenza/frp-docker/security/advisories/new>. Please do not open a public issue for an undisclosed vulnerability.

## What this repository covers

This repository owns the packaging layer: the Dockerfile, healthcheck, smoke tests, CI workflow, and published tags. Vulnerabilities in `frp` itself should also be reported upstream via <https://github.com/fatedier/frp/security>.

## Scanning and gates

* **Trivy:** the build fails on any fixable vulnerability of **any severity** across OS packages and libraries. Full reports are attached as 90-day artifacts and SARIF results are uploaded to GitHub code scanning.
* **Grype:** runs as a blocking gate (`--only-fixed --fail-on negligible`, all severities) against the Syft SPDX SBOM, with reports archived for 90 days.
* **SBOM & Provenance:** SPDX and CycloneDX SBOMs are generated with Syft, attested with keyless Cosign OIDC, and backed by SLSA Build Level 3 provenance.
* **Least-privilege runtime:** runs as `frp` (`10001:10001`), verified with `--read-only`, `--network none` (for loopback tunnel smoke testing), and `--cap-drop ALL`.

## Hardening recommendations

* Pin CI/CD and production builds by `@sha256:<digest>`.
* Always configure strong authentication (`auth.method = "token"` or OIDC) and TLS (`transport.tls.force = true`) between `frpc` and `frps`.
* Bind the `frps` web dashboard (`webServer.addr` / port `7500`) to `127.0.0.1` or place it behind an authenticated reverse proxy, and configure `webServer.user` and `webServer.password`.
* Run containers with `--read-only`, `--cap-drop ALL`, `--security-opt no-new-privileges:true`, and mount `/etc/frp/frps.toml` or `/etc/frp/frpc.toml` read-only (`:ro`).
