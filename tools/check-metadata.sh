#!/usr/bin/env bash
set -euo pipefail

export LC_ALL=C
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
WORK=$(mktemp -d /tmp/synapse-pkgbuild-metadata.XXXXXX)
trap 'rm -rf "$WORK"' EXIT

validate_recipe_dir() {
  local label=$1 directory=$2 generated
  if [[ ! -f $directory/PKGBUILD || ! -f $directory/.SRCINFO ]]; then
    echo "error: missing PKGBUILD or .SRCINFO for $label" >&2
    exit 1
  fi
  generated=$WORK/${label//\//__}.SRCINFO
  (cd "$directory" && makepkg --printsrcinfo) >"$generated"
  if ! cmp -s "$generated" "$directory/.SRCINFO"; then
    echo "error: stale .SRCINFO for $label" >&2
    diff -u "$directory/.SRCINFO" "$generated" >&2 || true
    exit 1
  fi
}

count=0
while IFS= read -r package || [[ -n $package ]]; do
  [[ -z $package || $package == \#* ]] && continue
  validate_recipe_dir "$package" "$ROOT/$package"
  ((count++)) || true
done <"$ROOT/packages.order"

pending_count=0
if [[ -d $ROOT/docs/pending-recipes ]]; then
  for directory in "$ROOT"/docs/pending-recipes/*; do
    [[ -d $directory && -f $directory/PKGBUILD ]] || continue
    validate_recipe_dir "pending/$(basename -- "$directory")" "$directory"
    ((pending_count++)) || true
  done
fi

printf 'Validated metadata for %d active package(s) and %d staged pending recipe(s).\n' \
  "$count" "$pending_count"
