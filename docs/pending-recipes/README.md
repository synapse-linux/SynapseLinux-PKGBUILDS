# Pending Recipes (Awaiting Public GitHub Repository Creation)

Per [`AGENTS.md`](../../AGENTS.md), every active recipe listed in `packages.order`
must pin an immutable public GitHub commit URL with an exact verified
`codeload.github.com` SHA-256 digest (`SKIP` and unpushed digests are forbidden).

All **17** existing public GitHub source repositories under
`https://github.com/synapse-linux/` have had their consolidated `develop` branches
pushed and their exact `codeload.github.com` SHA-256 pins promoted directly into
top-level `<pkgname>/PKGBUILD` + `.SRCINFO` in `packages.order`.

The **11** staged recipes below are build- and ELF-`x86-64-baseline`-verified
locally against their consolidated `develop` commits and await only creation of
their canonical public GitHub repositories under `https://github.com/synapse-linux/`:

| Package Recipe | Source Repository | Consolidated Branch & Commit | Status |
|---|---|---|---|
| `synapse-os-tools` | `synapse-os` | `develop@7e2000c60ed37d7d142de4cadc651bd99230a478` | Verified locally; awaiting `synapse-linux/synapse-os` |
| `synapse-installer` | `synapse-installer` | `develop@c52d300b828df680ea37b806af70fded1531ae1c` | Verified locally; awaiting `synapse-linux/synapse-installer` |
| `synapse-files-phase2` (`synapse-files` + `synapse-files-gui`) | `synapse-files` + `synapse-semantic-icons-v2` | `develop@42a5f12a71bad290943463ba6345b47925328b4f` (pushed) + `main@94d63032d247aca6737ad1a2296b24c0677d6ca2` | `BUILD_GUI=1` verified; awaiting `synapse-linux/synapse-semantic-icons-v2` |
| `synapse-greeter` | `synapse-greeter` | `develop@1ce032c391b045825c077b1f4868608968f09ddb` | `0.1.0.alpha2-1` MIT + 64 locales verified; awaiting `synapse-linux/synapse-greeter` |
| `synapse-apps` | `synapse-apps` | `develop@14219ca40bb003935daffd08ebd9411240d9d77d` | `0.1.0.alpha1-2` MIT verified; awaiting `synapse-linux/synapse-apps` |
| `synapse-input` | `synapse-input` | `develop@7636d1760d8b7541e24c1c076db37ab118fa2489` | `0.1.0.alpha1-2` MIT verified; awaiting `synapse-linux/synapse-input` |
| `synapse-theme` | `synapse-theme` | `develop@d2c4e615f11d0c283f2686a09f38a45e9b301c47` | `0.1.0.alpha2-1` MIT verified; awaiting `synapse-linux/synapse-theme` |
| `synapse-memory` | `synapse-memory` | `develop@ee178ecb9d3fd2df23e0069c2e47742e59fda52e` | `0.1.0.alpha3-2` MIT verified; awaiting `synapse-linux/synapse-memory` |
| `synapse-files-index` | `synapse-files-index` | `develop@89d8301d7550bacf0be0415cd3dc56d9740f2b92` | `0.1.0.alpha1-1` MIT verified; awaiting `synapse-linux/synapse-files-index` |
| `synapse-ai-manager` | `synapse-ai-manager` | `develop@cfb275670ecaebfc5af04d683fe6bb203b7562bd` | `0.1.0.alpha1-1` MIT verified; awaiting `synapse-linux/synapse-ai-manager` |
| `synapse-download-manager` | `synapse-download-manager` | `develop@ab18ea18212df9ec55cc85ceeee7b2b56f0258a2` | `0.4.0.alpha1-1` MIT verified; awaiting `synapse-linux/synapse-download-manager` |
