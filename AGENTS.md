# Repository Guidelines

Maintained by **Daniel G. Cosenza from FNX Labs**.

## Scope & Architecture
- Hardened OCI container image (`dgcosenza/frp`) shipping both `frps` (server) and `frpc` (client) compiled from official Go source with embedded web dashboards, published with identical signed digests (`linux/amd64`, `linux/arm64`) to Docker Hub, GHCR, and GitLab Container Registry.
- Runtime prioritizes minimal base packages (`ca-certificates` and `tzdata` only), least-privilege rootless execution (`frp`, UID/GID `10001`), reproducible builds from official Go source on Debian 13 (`trixie-slim`), and CI-verified end-to-end tunnel smoke tests and healthchecks.

## Non-Negotiable Security & Supply-Chain Rules
- **Zero fixable CVEs:** Both Trivy and Grype (on SPDX SBOM) must report `0` fixable findings of any severity before release. Never weaken or bypass security gates.
- **Image efficiency:** Dive efficiency must remain `>= 95%` (keep rootfs layers lean and waste-free via the `FROM scratch` flattened copy stage).
- **Cryptographic provenance:** Verify pushed GHCR rootfs layers match the scanned local image; stage by commit tag, Cosign OIDC sign, attach SPDX/CycloneDX SBOMs + SLSA Build L3 provenance, and run `cosign verify` before promoting `:latest` or version tags.
- **Pinned tooling:** Pin all GitHub Actions to full 40-char commit SHAs and verify downloaded release binaries/archives with SHA-256 checksums.
- **Least privilege:** Never weaken container hardening defaults (`USER 10001:10001`, `--read-only`, `--cap-drop ALL`, `no-new-privileges`).

## Local Validation
Run before opening a PR or pushing changes:
```bash
.github/scripts/public-check.sh
hadolint --config .hadolint.yaml Dockerfile
shellcheck -S warning $(git ls-files '*.sh')
zizmor --offline .github/workflows
```

## Public Content & Attribution
- Preserve maintainer attribution (`Daniel G. Cosenza from FNX Labs`), dual MIT packaging / upstream Apache-2.0 license badges, and the `<!-- versions:start -->` / `<!-- versions:end -->` README markers.
- Never commit secrets, personal emails, private hostnames, or deployment-specific details; `.github/scripts/public-check.sh` is mandatory and blocking.
