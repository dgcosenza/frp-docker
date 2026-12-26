# Third-Party Notices

This repository's packaging, build scripts, and CI workflows are licensed under the **MIT License** by **Daniel G. Cosenza from FNX Labs** (see [`LICENSE`](LICENSE)).

The built OCI container image bundles and distributes the following third-party open-source software under their respective upstream licenses:

## Upstream Application

- **frp - Fast Reverse Proxy** (`fatedier/frp`, shipping both `frps` server and `frpc` client with embedded web dashboards)
  - Project URL: https://github.com/fatedier/frp
  - License: `Apache-2.0` (https://github.com/fatedier/frp/blob/dev/LICENSE)
  - A verbatim copy of the upstream license is installed inside the container at `/usr/share/doc/frp-notices/FRP-LICENSE`.

## Base Operating System & Runtime Dependencies

- **Debian 13 (`trixie-slim`)** base packages (`ca-certificates`, `tzdata`, and minimal Debian base runtime): Various open-source licenses (GPL, LGPL, MIT, BSD, Apache-2.0); full package inventory and license metadata are included in the published SPDX and CycloneDX SBOMs attached to every GitHub Release and OCI registry attestation.
