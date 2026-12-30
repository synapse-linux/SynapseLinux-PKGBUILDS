# Pending Recipes (Awaiting Public GitHub Repository Creation)

Per [`AGENTS.md`](../../AGENTS.md), every active recipe listed in `packages.order`
must pin an immutable public GitHub commit URL with an exact verified
`codeload.github.com` SHA-256 digest (`SKIP` and unpushed digests are forbidden).

All **17** existing public GitHub source repositories under
`https://github.com/synapse-linux/` have had their consolidated `develop` branches
pushed and their exact `codeload.github.com` SHA-256 pins promoted directly into
top-level `<pkgname>/PKGBUILD` + `.SRCINFO` in `packages.order`.

The **5** staged recipes below are build-verified locally and await only creation
of their canonical public GitHub repositories (or a clean MIT-only export repo
for `semantic-icons` `v2 files`, excluding historical `catalog/vendor/`):

## Staged Recipes in `docs/pending-recipes/`

| Package Recipe | Source Repo | Consolidated Branch & Commit | Status |
|---|---|---|---|
| `synapse-os-tools` | `synapse-os` | `develop@e93956dcb68acd5467d8bd7780a169cdf7bbdf00` | Locally `git archive` verified; awaiting `synapse-linux/synapse-os` GitHub repo |
| `synapse-installer` | `synapse-installer` | `develop@c52d300b828df680ea37b806af70fded1531ae1c` | Locally `makepkg` verified; awaiting `synapse-linux/synapse-installer` GitHub repo |
| `synapse-files-phase2` (`synapse-files` + `synapse-files-gui`) | `synapse-files` + `semantic-icons` | `develop@42a5f12a71bad290943463ba6345b47925328b4f` (pushed) + `main@1f7a6a7fc1a427580d464bb8f4fbc59bb60e2c6e` | `BUILD_GUI=1` verified; awaiting MIT-only `synapse-semantic-icons-v2` GitHub repo |
| `synapse-ai-manager` | `synapse-ai-manager` | `develop@cfb275670ecaebfc5af04d683fe6bb203b7562bd` | Locally `git archive` verified; awaiting `synapse-linux/synapse-ai-manager` GitHub repo |
| `synapse-download-manager` | `synapse-download-manager` | `develop@7df4ad73345c2b849610f37a6887362b8b09c694` | Locally `git archive` verified; awaiting `synapse-linux/synapse-download-manager` GitHub repo |

## Local Repositories Without Public GitHub Remotes Yet (12 source repos + `semantic-icons`)

| Repository | Consolidated Branch & Commit | Notes |
|---|---|---|
| `synapse-os` | `develop@e93956dcb68acd5467d8bd7780a169cdf7bbdf00` | Dual-WLAN, Z13 USB/AMDGPU stability, OCI/scheduler/isolation, `arc42` |
| `synapse-installer` | `develop@c52d300b828df680ea37b806af70fded1531ae1c` | Ed25519 `release/v1`+`v2`, USB4/removable disk, Qt6 GUI, `arc42` |
| `synapse-greeter` | `develop@25076cf4120c7f98d56fbd76ede2ac33680b8015` | MIT C core + Qt6/QML animated greeter, `arc42` |
| `synapse-goxlr` | `develop@e36601c8da8b6a1bb62402d7504a74d7647de78d` | MIT Alpha 8 libusb provider + Qt6/QML GUI + A5 `plugin.json`, `arc42` |
| `synapse-apps` | `develop@fbd567422bb7b3164d703083e3a59ae0560d3bad` | MIT + `arc42` |
| `synapse-input` | `develop@9d59d56ed62584e4f337382c80b99a0fe6399a88` | MIT + `arc42` |
| `synapse-memory` | `develop@82836b8bf768838b3f15f268dd4d6d38f518276d` | MIT + `arc42` |
| `synapse-theme` | `develop@55e7821ad66df04e015a9003a503d94bc7b9e480` | MIT + global typography + `arc42` |
| `synapse-files-index` | `develop@89d8301d7550bacf0be0415cd3dc56d9740f2b92` | MIT + `arc42` |
| `herdr-monitor` | `develop@bd8aa98beeb58b98cdcf078fd34b425b430f16f8` | MIT + `arc42` |
| `synapse-ai-manager` | `develop@cfb275670ecaebfc5af04d683fe6bb203b7562bd` | MIT + `arc42` |
| `synapse-download-manager` | `develop@7df4ad73345c2b849610f37a6887362b8b09c694` | MIT + `arc42` |
| `semantic-icons` (`/home/paperboy/workspace/projects/tools/semantic-icons`) | `main@1f7a6a7fc1a427580d464bb8f4fbc59bb60e2c6e` | Scoped MIT `v2 files` (`22/22` invariants PASS); export clean MIT-only tree before public hosting so `catalog/vendor/` history stays private |
