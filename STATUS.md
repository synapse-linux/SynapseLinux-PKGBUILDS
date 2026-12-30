# Packaging status

Status: source and clean x86-64-baseline package qualification passed; promotion not performed.

## Passing

- Six canonical GitHub repositories expose exact immutable source refs.
- Every recipe pins one public commit and SHA-256.
- Every committed `.SRCINFO` regenerates byte-identically.
- All source archives pass `makepkg --verifysource`.
- All six upstream test suites pass from the downloaded archives.
- The pinned Arch snapshot image uses baseline-only CRT/start files.
- Two isolated rootless Podman builds produce byte-identical packages.
- All five executables report GNU `x86 ISA needed` and `used` as
  `x86-64-baseline` only; the core shared library reports baseline-only `used`.
- PIE/shared-DYN, NX stack, GNU RELRO and BIND_NOW gates pass for all six ELF
  files.
- Package metadata declares MIT, all runtime dependencies resolve, 64 GUI
  catalogs are installed and a fresh six-package Pacman transaction passes.
- An ephemeral Distrobox with a private home passes the image/toolchain smoke
  gate.

The current CachyOS host remains unsuitable for authoritative builds because its
CRT advertises x86-64-v2/v3/v4. Host-built diagnostic packages remain rejected;
the isolated container results supersede that failed environment, not the
portability policy.

## Consolidated Target A / B inventory (`feature/consolidate-pkgbuilds-target-a-b`)

- **23 active packages in `packages.order`:** all pass `tools/check-metadata.sh`
  (byte-identical `.SRCINFO` regeneration) with immutable public GitHub commit
  URLs and exact verified `codeload.github.com` SHA-256 digests, including all
  **17** pushed consolidated `develop` source repositories:
  - `libsynapse-core` `0.1.0.alpha1-3`, `libsynapse-mdns` `0.2.0.dev.20261027-1` (API 1.1 continuous-watch),
    `synapse-background` `0.1.0.alpha2-4`, `synapse-shortcuts` `0.2.0.alpha4-5`,
    `synapse-workspaces` `0.1.0.alpha7-4`, `synapse-surface` `0.1.0.alpha7-1`
    (native Wayland `window` provider + `herdr-app` double-slide overlay + Polkit prompt elevation).
  - `synapse-doc` `0.1.0.alpha3-2`, `synapse-chart` `0.1.0.alpha1-5`,
    `synapse-editor` `0.1.0.alpha5-2`, `synapse-knowledge` `0.1.0.alpha5-2`
    (SQLite 3.55+ FTS5 `contentless_delete` compatibility),
    `synapse-knowledge-gui` `0.1.0.alpha6-3`.
  - `synapse-monitor` `0.5.0.alpha13-7` (split `synapse-monitor` + `synapse-monitor-gui` + `A5`),
    `synapse-settings` `1.1.0.alpha1-4` (Dual-WLAN + per-session WLAN isolation + `S1–S4` + `K2` + `A5`),
    `synapse-continuity` `0.1.0.alpha1-1`, `synapse-files` `0.2.0.alpha20-2` (MIT CLI+TUI),
    `synapse-video` `0.1.0.dev7-2`, `synapse-video-gui` `0.1.0.dev6-3`.
  - Offline vendored `bootupd` / `bootc` (`B0`), `synapse-layers`, `synapse-hyprland`,
    `synapse-quickshell`, and `ec-su_axb35-dkms` `0.0.f62c2c2-1`.
- **5 staged recipes under `docs/pending-recipes/` (outside `packages.order`, awaiting GitHub repository creation):**
  `synapse-os-tools` (`develop@e93956d`), `synapse-installer` (`develop@c52d300`),
  `synapse-files-phase2` (`synapse-files` + `synapse-files-gui` consuming scoped MIT `semantic-icons` `main@1f7a6a7`),
  `synapse-ai-manager` (`develop@cfb2756`), and `synapse-download-manager` (`develop@7df4ad7`).

## Still separate

- The Sony VAIO has not been physically tested. The ELF result is a static
  package portability qualification, not evidence from that device.
- Packages are not signed and have not been copied to
  `SynapseLinux-Pacman-Repository`.
- Source release/tag acceptance, package signing, promotion receipt, physical
  hardware validation and OS composition remain distinct authorization gates.
