#!/usr/bin/env bash
# SPDX-License-Identifier: MIT
# Deterministically stage codeload-identical source tarballs from local Git
# commits and verify every Git-pinned PKGBUILD with `makepkg --verifysource`.
set -euo pipefail

export LC_ALL=C
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
WORKSPACE_ROOT=${SYNAPSE_WORKSPACE_ROOT:-$(realpath -m "$ROOT/../..")}
STAGE_DIR=$(mktemp -d /tmp/synapse-local-sources.XXXXXX)
trap 'rm -rf "$STAGE_DIR"' EXIT

python3 - "$ROOT" "$WORKSPACE_ROOT" "$STAGE_DIR" <<'PY'
import pathlib, re, subprocess, sys

pkg_root = pathlib.Path(sys.argv[1])
ws_root = pathlib.Path(sys.argv[2])
stage_dir = pathlib.Path(sys.argv[3])

def find_repo(repo_name: str, commit: str) -> pathlib.Path | None:
    candidates = [
        ws_root / f".worktrees/{repo_name}-develop",
        ws_root / f".worktrees/{repo_name}-graphical-plugin",
        ws_root / repo_name,
        ws_root / f"synapse-{repo_name.replace('_', '-')}",
    ]
    for cand in candidates:
        if cand.is_dir():
            rc = subprocess.run(
                ["git", "-C", str(cand), "cat-file", "-e", f"{commit}^{{commit}}"],
                capture_output=True,
            ).returncode
            if rc == 0:
                return cand
    return None

def emit_archive(repo_dir: pathlib.Path, prefix_repo: str, commit: str, out_file: pathlib.Path) -> None:
    if out_file.is_file():
        return
    raw = subprocess.check_output(
        ["git", "-C", str(repo_dir), "archive", "--format=tar", f"--prefix={prefix_repo}-{commit}/", commit]
    )
    gz = bytearray(subprocess.check_output(["gzip", "-cn", "-6"], input=raw))
    gz[4:8] = (0).to_bytes(4, "little")
    gz[9] = 3
    out_file.write_bytes(bytes(gz))

recipe_dirs = [
    *(pkg_root / line.strip() for line in (pkg_root / "packages.order").read_text().splitlines() if line.strip() and not line.startswith("#")),
    *sorted(p for p in (pkg_root / "docs/pending-recipes").iterdir() if p.is_dir() and (p / "PKGBUILD").is_file()),
]

verified = 0
for rdir in recipe_dirs:
    txt = (rdir / "PKGBUILD").read_text(encoding="utf-8")
    m_repo = re.search(r'^_repo=([^\s"\']+)', txt, re.M)
    m_commit = re.search(r'^_commit=([^\s"\']+)', txt, re.M)
    if not (m_repo and m_commit):
        continue
    repo_name = m_repo.group(1)
    commit = m_commit.group(1)
    m_pkgbase = re.search(r'^pkgbase=([^\s"\']+)', txt, re.M)
    m_pkgname = re.search(r'^pkgname=([^\s"\'(]+)', txt, re.M)
    archive_prefix = (m_pkgbase or m_pkgname).group(1)
    rpath = find_repo(repo_name, commit)
    if rpath is None:
        if "github.com/synapse-linux/" not in txt:
            continue
        raise SystemExit(f"missing local git commit {commit} for {repo_name} ({rdir})")
    emit_archive(rpath, repo_name, commit, stage_dir / f"{archive_prefix}-{commit}.tar.gz")

    m_irepo = re.search(r'^_icons_repo=([^\s"\']+)', txt, re.M)
    m_icommit = re.search(r'^_icons_commit=([^\s"\']+)', txt, re.M)
    if m_irepo and m_icommit:
        irepo, icommit = m_irepo.group(1), m_icommit.group(1)
        ipath = find_repo(irepo, icommit)
        if ipath is None:
            raise SystemExit(f"missing local git commit {icommit} for {irepo}")
        emit_archive(ipath, irepo, icommit, stage_dir / f"{irepo}-{icommit}.tar.gz")

    subprocess.run(
        ["makepkg", "--verifysource", "--noconfirm"],
        cwd=rdir,
        env={"PATH": "/usr/bin:/bin", "LC_ALL": "C", "SRCDEST": str(stage_dir), "HOME": str(stage_dir)},
        check=True,
        capture_output=True,
        text=True,
    )
    verified += 1

print(f"Verified exact SHA-256 source archives via makepkg --verifysource for {verified} Git-pinned recipe(s).")
PY
