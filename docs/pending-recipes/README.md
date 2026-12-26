# Pending Recipes (Awaiting Public GitHub Repositories)

Per [`AGENTS.md`](../../AGENTS.md), every active recipe listed in `packages.order`
must pin an immutable public GitHub commit URL with an exact verified SHA-256 digest
(`SKIP` and unverified digests are forbidden).

The recipes in this directory are **build-verified locally from `git archive` tarballs**
and are ready to be promoted into top-level `<pkgname>/` directories and `packages.order`
as soon as the corresponding repositories are created and pushed under
`https://github.com/synapse-linux/`:

| Package | Source Repo (Local `develop`) | Pinned Commit | Status |
|---|---|---|---|
| `synapse-os-tools` | `synapse-os` | `7b85872d5c1a7f2dbff49f39ef41d7ab2f4d80b5` | Locally `git archive` build+check+package verified; awaiting GitHub repo creation |
| `synapse-ai-manager` | `synapse-ai-manager` | `cfb275670ecaebfc5af04d683fe6bb203b7562bd` | Locally `git archive` build+check+package verified; awaiting GitHub repo creation |
| `synapse-download-manager` | `synapse-download-manager` | `7df4ad73345c2b849610f37a6887362b8b09c694` | Locally `git archive` build+check+package verified; awaiting GitHub repo creation |

## Promotion Procedure (Once GitHub Remotes Exist)

1. Push each repository's `develop` branch to `git@github.com:synapse-linux/<repo>.git`.
2. Download the exact `codeload.github.com` tarball for `_commit` and compute its `sha256sum`.
3. Move `docs/pending-recipes/<pkgname>/PKGBUILD` to `<pkgname>/PKGBUILD`, replace `sha256sums` with the verified digest, generate `.SRCINFO` (`makepkg --printsrcinfo > .SRCINFO`), and add `<pkgname>` to `packages.order`.
4. Run `tools/check-metadata.sh`, `makepkg --verifysource`, and baseline-x86_64 Podman reproducibility qualification.
