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
  URLs and exact SHA-256 digests, including:
  - Target A overlay promotion recipes (`synapse-layers`, `synapse-background`,
    `synapse-shortcuts`, `synapse-workspaces`, `synapse-surface`) and offline
    vendored `bootupd` / `bootc` (`B0`).
  - `synapse-settings` `1.1.0.alpha1-3` (`B5` + `A5`), `synapse-continuity`
    `0.1.0.alpha1-1`, `synapse-files` `0.2.0.alpha20-1` (MIT CLI+TUI + `A5`).
  - `synapse-monitor` `0.4.0.alpha4-2`, `synapse-knowledge-gui` `0.1.0.alpha6-2`,
    and `synapse-video-gui` `0.1.0.dev6-2` updated to their pushed `A5` graphical
    plugin manifest commits.
  - `ec-su_axb35-dkms` `0.0.f62c2c2-1` (upstream `cmetz/ec-su_axb35-linux`,
    `GPL-2.0-only`, compile-verified against `6.18.60-2-cachyos-lts` and
    `7.3.5-1-cachyos` headers with LLVM/Clang BTF).
- **8 staged recipes under `docs/pending-recipes/` (outside `packages.order`, awaiting GitHub push for `codeload.github.com` SHA-256 pinning):**
  `synapse-os-tools` (`develop@47b2749`), `synapse-installer` (`develop@c52d300`, `release/v2` + Qt6 GUI + A5 `plugin.json`), `synapse-files-phase2` (`synapse-files` + `synapse-files-gui`, `develop@42a5f12` + `semantic-icons` `main@1f7a6a7` scoped MIT v2), `synapse-surface` (`develop@232cdaab`, `0.1.0.alpha7`), `synapse-settings` (`develop@8d7eef7`, Dual-WLAN + `S1–S4`), `libsynapse-mdns` (`develop@7c76d11`, API 1.1 continuous-watch), `synapse-ai-manager` (`develop@cfb2756`), and `synapse-download-manager` (`develop@7df4ad7`), plus the full 29-repository consolidated `develop` pin matrix in [`docs/pending-recipes/README.md`](docs/pending-recipes/README.md).

## Still separate

- The Sony VAIO has not been physically tested. The ELF result is a static
  package portability qualification, not evidence from that device.
- Packages are not signed and have not been copied to
  `SynapseLinux-Pacman-Repository`.
- Source release/tag acceptance, package signing, promotion receipt, physical
  hardware validation and OS composition remain distinct authorization gates.
