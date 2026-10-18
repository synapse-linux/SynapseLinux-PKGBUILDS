# SynapseLinux PKGBUILDS

Canonical Arch package recipes for independently versioned Synapse Linux source
projects.

Application and library code lives in the corresponding public project
repository. This repository stores only `PKGBUILD`, generated `.SRCINFO` and
bounded packaging documentation; downloaded archives and built packages are not
committed.

## Initial packages and mDNS alpha

| Build order | Package | Canonical source |
|---:|---|---|
| 1 | `libsynapse-core` | <https://github.com/synapse-linux/libsynapse-core> |
| 2 | `libsynapse-mdns` | <https://github.com/synapse-linux/libsynapse-mdns> |
| 3 | `synapse-doc` | <https://github.com/synapse-linux/synapse-doc> |
| 4 | `synapse-chart` | <https://github.com/synapse-linux/synapse-chart> |
| 5 | `synapse-editor` | <https://github.com/synapse-linux/synapse-editor> |
| 6 | `synapse-knowledge` | <https://github.com/synapse-linux/synapse-knowledge> |
| 7 | `synapse-knowledge-gui` | <https://github.com/synapse-linux/synapse-knowledge-gui> |

`packages.order` is the deterministic build order. Each recipe also declares
its actual package-manager dependencies.

All initial sources are pinned to public immutable commits. The project source
repositories use Git Flow: `main` remains the accepted release line and
`develop` contains the latest qualified integration. Packaging a `develop`
commit does not claim that it is a released or signed source tag.

The six existing first-party sources above are licensed under MIT on their
current `develop` commits. The new `libsynapse-mdns` recipe pins immutable public source
commit `40b26675136eaea382c990edda7616b7bea33a63` and packages its MIT API/ABI 1
SDK. It is an alpha **candidate**: source signature, signed package, target
installation and promotion remain separate gates. Future recipes for external
projects must retain their actual upstream licenses rather than inheriting the
Synapse default.

## Third-party packages

`herdr-bin` is the adopted terminal workspace manager replacing the deprecated
`synapse-harness`. It is a prebuilt binary release (tag `v0.8.2`, Apache-2.0,
`herdrdev/herdr`), SHA-256 pinned, statically linked and x86-64-baseline only.
Its PKGBUILD is authoritative even though there is no source build; the
`pkgbuilds_commit` binds the recipe that declares the upstream source URL,
archive SHA-256, license and install layout.

`herdr/` is the source-build alternative of the same project; it requires a
custom `zig` 0.15.2 toolchain (absent from the standard repos) and is not the
adopted package.

## Validation

```sh
make verify-sources
make check-metadata
```

`verify-sources` downloads each exact archive and verifies its SHA-256.
`check-metadata` regenerates `.SRCINFO` into a temporary file and compares it
with the committed metadata.

## Clean x86-64 baseline build

The host CachyOS toolchain is not a valid baseline build environment because its
CRT advertises higher x86-64 ISA levels. Build twice in the pinned Arch snapshot
container instead:

```sh
make build-baseline OUTPUT=/absolute/path/to/empty-output
```

The rootless Podman runner mounts this repository read-only, builds all six
packages twice in separate ephemeral filesystems and requires byte-identical
archives. It also gates MIT metadata, dependency closure, PIE/NX/RELRO/BIND_NOW,
64 GUI catalogs, safe modes/links and final GNU ISA properties. Every executable
must report baseline only; any v2, v3 or v4 `needed` or `used` property fails.

The image can also be checked through an ephemeral Distrobox with an isolated
home:

```sh
make distrobox-smoke OUTPUT=/tmp/synapse-distrobox-smoke.txt
```

Distrobox is for interactive diagnosis and image compatibility. The two
isolated Podman runs remain authoritative because Distrobox deliberately
integrates more host state.

Package builds and release publication are separate gates. Built packages
belong in `SynapseLinux-Pacman-Repository`, never in this repository. See
[`STATUS.md`](STATUS.md) for current promotion blockers.
