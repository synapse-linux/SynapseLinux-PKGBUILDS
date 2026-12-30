# Pending Recipes & Consolidated `develop` Pins (Awaiting Public GitHub Push)

Per [`AGENTS.md`](../../AGENTS.md), every active recipe listed in `packages.order`
must pin an immutable public GitHub commit URL with an exact verified
`codeload.github.com` SHA-256 digest (`SKIP` and unpushed digests are forbidden).

The recipes and consolidated `develop` commit pins below are **verified locally**
(MIT `LICENSE` + `SPDX-License-Identifier: MIT`, `arc42` structural audit `PASS`,
and native build/unit test gates `PASS`) and are ready to be promoted into
top-level `<pkgname>/` directories and `packages.order` as soon as the consolidated
`develop` branches (and `semantic-icons` `main`) are pushed to
`https://github.com/synapse-linux/`:

## Staged Recipes in `docs/pending-recipes/`

| Package Recipe | Source Repo | Consolidated Branch & Commit | Highlights |
|---|---|---|---|
| `synapse-os-tools` | `synapse-os` | `develop@47b2749bd6cfa381a59711a58a11d3cedbfff141` | `K0/K1` scheduler, `B3/B4/B6` isolation, `B0` OCI interop, Dual-WLAN, Z13 USB/UAS stability, Polkit overlay elevation, `arc42` |
| `synapse-installer` | `synapse-installer` | `develop@c52d300b828df680ea37b806af70fded1531ae1c` | Ed25519 `release/v1`+`v2` (`B2`), USB4/removable disk detection, `--payload-installer`, Qt6/QML GUI + A5 `plugin.json`, `arc42` |
| `synapse-files-phase2` (`synapse-files` + `synapse-files-gui`) | `synapse-files` + `semantic-icons` | `develop@42a5f12a71bad290943463ba6345b47925328b4f` + `main@1f7a6a7fc1a427580d464bb8f4fbc59bb60e2c6e` | Phase 2 split CLI+TUI + Qt6/QML GUI (`BUILD_GUI=1`) with scoped MIT Semantic Icons v2 (`43/43 public-mit`) + A5 `plugin.json` |
| `synapse-surface` | `synapse-surface` | `develop@232cdaab4176ace3e8d0b689945a5acfa63d4362` | `0.1.0-alpha.7`: native Wayland `window` provider, `herdr-app` double-slide overlay pinning, Polkit prompt elevation, `arc42` |
| `synapse-settings` | `synapse-settings` | `develop@8d7eef70838f290742b1899ddf39e4619bc0df41` | `1.1.0-alpha.1-4`: Dual-WLAN + per-session WLAN policy routing (`S1–S4`, `K2`, Audio, 64 locales, A5 `plugin.json`, `arc42`) |
| `synapse-ai-manager` | `synapse-ai-manager` | `develop@cfb275670ecaebfc5af04d683fe6bb203b7562bd` | `B7` local AI model/runtime manager (`arc42` + MIT) |
| `synapse-download-manager` | `synapse-download-manager` | `develop@7df4ad73345c2b849610f37a6887362b8b09c694` | `B8` bounded download manager (`arc42` + MIT) |

## Full Consolidated `develop` Pin Matrix (2026-12-30)

| Repository | Consolidated `develop` Commit | Docs & License Gate |
|---|---|---|
| `herdr-monitor` | `bd8aa98beeb58b98cdcf078fd34b425b430f16f8` | MIT + `arc42` PASS |
| `libsynapse-core` | `2889523ed6142f0b15e5df20d8ca76a03055bca5` | MIT + `arc42` PASS |
| `libsynapse-mdns` | `7c76d119cbbd29de52e2c388c50f58dac4918991` | MIT + API 1.1 continuous-watch + `arc42` PASS |
| `synapse-ai-manager` | `cfb275670ecaebfc5af04d683fe6bb203b7562bd` | MIT + `arc42` PASS |
| `synapse-apps` | `fbd567422bb7b3164d703083e3a59ae0560d3bad` | MIT + `arc42` PASS |
| `synapse-background` | `38d2e3b8066d6f0ac5bf65c1f32a5c757d9a95a8` | MIT + `arc42` PASS |
| `synapse-chart` | `71fb1a0cb9b927524f7d6a2437b7e35e20f9db8f` | MIT + `arc42` PASS |
| `synapse-continuity` | `3bb423940e83dee4346b4e8cfd05789786068dd2` | MIT + `arc42` PASS (already pushed) |
| `synapse-doc` | `ddecd7afcd35a46fbd094cc768ad7e994e404d50` | MIT + `arc42` PASS |
| `synapse-download-manager` | `7df4ad73345c2b849610f37a6887362b8b09c694` | MIT + `arc42` PASS |
| `synapse-editor` | `21c11dfc731a09a6e47d2fd1eebc982c134bc4a9` | MIT + `arc42` PASS |
| `synapse-files` | `42a5f12a71bad290943463ba6345b47925328b4f` | MIT + Semantic Icons v2 (`1f7a6a7`) + `arc42` PASS |
| `synapse-files-index` | `89d8301d7550bacf0be0415cd3dc56d9740f2b92` | MIT + `arc42` PASS |
| `synapse-goxlr` | `e36601c8da8b6a1bb62402d7504a74d7647de78d` | MIT + Alpha 8 + A5 `plugin.json` + `arc42` PASS |
| `synapse-greeter` | `25076cf4120c7f98d56fbd76ede2ac33680b8015` | MIT + `arc42` PASS |
| `synapse-input` | `9d59d56ed62584e4f337382c80b99a0fe6399a88` | MIT + `arc42` PASS |
| `synapse-installer` | `c52d300b828df680ea37b806af70fded1531ae1c` | MIT + B2 `release/v2` + Qt6 GUI + `arc42` PASS |
| `synapse-knowledge` | `c596c88198cb0dd7a2512e93171a74182ee102bc` | MIT + SQLite 3.55+ FTS5 fix + `arc42` PASS |
| `synapse-knowledge-gui` | `a37f8b878dc9c850e1090668f7ff34456cb66b97` | MIT + A5 `plugin.json` + `arc42` PASS |
| `synapse-memory` | `82836b8bf768838b3f15f268dd4d6d38f518276d` | MIT + `arc42` PASS |
| `synapse-monitor` | `7901db68acd297a9a5ac1ba15089db98683ed444` | MIT + A5 `plugin.json` + `arc42` PASS |
| `synapse-os` | `47b2749bd6cfa381a59711a58a11d3cedbfff141` | Mixed/MIT (`license-check=PASS`) + `arc42` PASS |
| `synapse-settings` | `8d7eef70838f290742b1899ddf39e4619bc0df41` | MIT + Dual-WLAN + `S1–S4` + A5 `plugin.json` + `arc42` PASS |
| `synapse-shortcuts` | `9942cf7f97d5c7aae1dc5c932dd90f3c531109cd` | MIT + 69 shortcuts + `arc42` PASS |
| `synapse-surface` | `232cdaab4176ace3e8d0b689945a5acfa63d4362` | MIT + window provider / overlay fix + `arc42` PASS |
| `synapse-theme` | `55e7821ad66df04e015a9003a503d94bc7b9e480` | MIT + global typography + `arc42` PASS |
| `synapse-video` | `8c55d24d7e5b07844ef15ba222ea73d2da6057ba` | MIT + `arc42` PASS |
| `synapse-video-gui` | `8bcce97ea64a92c9e5d21ba7125bf2119f16aacf` | MIT + A5 `plugin.json` + `arc42` PASS |
| `synapse-workspaces` | `26574df46a51401e38e5f7e82bcc822fd3524176` | MIT + native Lua dispatch + `arc42` PASS |

## Promotion Procedure (Once GitHub Push Is Authorized)

1. Push each repository's consolidated `develop` branch (and `semantic-icons` `main`) to `git@github.com:synapse-linux/<repo>.git`.
2. Fetch the exact `codeload.github.com` tarball for each `_commit` and compute `sha256sum`.
3. Update/promote the recipes into top-level `<pkgname>/PKGBUILD`, regenerate `.SRCINFO` (`makepkg --printsrcinfo > .SRCINFO`), and add newly promoted packages to `packages.order`.
4. Run `tools/check-metadata.sh`, `makepkg --verifysource`, and `containers/baseline-x86_64` rootless Podman reproducibility qualification.
