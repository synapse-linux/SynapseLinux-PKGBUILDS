<!-- SPDX-License-Identifier: MIT -->
# Target A ISO Overlay Elimination — Post-Push Promotion Guide (2026-12-26)

This repository enforces exact immutable public GitHub URLs and SHA-256 sums
(`AGENTS.md`: `SKIP`, mutable branches, and unverified digests are forbidden).

## Already Packaged on This Branch (`tools/check-metadata.sh` PASS)

- **`synapse-layers`** (`0.1.0.alpha1-1`, MIT, `en_US` CLI) — replaces the
  overlay-only `/usr/bin/synapse-layers` script.
- **`synapse-background`**, **`synapse-shortcuts`**, **`synapse-surface`**,
  **`synapse-workspaces`** (MIT, imported from `synapse-pkgbuilds-iso-admission`
  with verified public commit SHA-256 sums).
- **`synapse-settings`** (`1.1.0.alpha1-1`, MIT) — already present on `main`;
  replaces `synapse-os/src/tools/synapse_settings.c`.

## Remaining 4 Recipes Awaiting Authorized GitHub Push

The four first-party MIT commits below are validated locally (GCC strict flags,
`x86-64-baseline`, `make test` PASS) on isolated feature/develop branches, but
have not yet been pushed to `github.com/synapse-linux/*`:

| Package | Local Branch & Commit | License | Notes |
| --- | --- | --- | --- |
| `synapse-apps` | `feature/mit-license` @ `45b9d52` | MIT | C11 + `libsynapse-core`, `make test` PASS |
| `synapse-input` | `feature/mit-license` @ `4ebc946` | MIT | C11 + `libsynapse-core`, `make test` PASS |
| `synapse-theme` | `feature/mit-license` @ `8e428b5` | MIT | C11 + `libsynapse-core`, `make test` PASS |
| `synapse-files` (CLI+TUI) | `develop` @ `0139a4aae0419b8cac2d1acbcf68296d0099c147` (`0.2.0.alpha20`) | MIT | `BUILD_GUI=0` (no `SEMANTIC_ICONS_ROOT` dependency); GUI stays gated until Semantic Icons v2 MIT unblock |

### Promotion Steps (once the owner authorizes pushing the commits above)

For each repository `<pkg>` with pushed commit `<commit>`:

```bash
curl -fsSL "https://codeload.github.com/synapse-linux/<pkg>/tar.gz/<commit>" | sha256sum
```

Then:
1. Create `<pkg>/PKGBUILD` (for `synapse-apps`, `synapse-input`, `synapse-theme`)
   using the standard `libsynapse-core` C11 baseline recipe pattern (`CPPFLAGS='-D_FORTIFY_SOURCE=3'`,
   `CFLAGS='-O2 -g -std=c11 -Wall -Wextra -Wpedantic -Werror -fstack-protector-strong -fPIE -march=x86-64 -mtune=generic'`,
   `LDFLAGS='-Wl,-z,relro,-z,now -pie'`, `license=('MIT')`, exact `sha256sums`), and
   insert `<pkg>` into `packages.order` right after `libsynapse-core`.
2. Update `synapse-files/PKGBUILD` to `pkgver=0.2.0.alpha20`, `pkgrel=1`,
   `license=('MIT')`, `_commit=0139a4aae0419b8cac2d1acbcf68296d0099c147`,
   `depends=('glibc' 'libsynapse-core' 'ncurses' 'libarchive')`,
   `makedepends=('gcc' 'make' 'pkgconf')`, building and testing with `BUILD_GUI=0`
   (zero Qt6/Semantic Icons dependency).
3. Regenerate `.SRCINFO` for every touched recipe with `makepkg --printsrcinfo > .SRCINFO`
   and run `./tools/check-metadata.sh`.
4. Qualify clean reproducible x86-64-baseline builds in `containers/baseline-x86_64`,
   then remove the legacy in-tree `src/tools/` build from `synapse-os/build-dev-image.sh`.
