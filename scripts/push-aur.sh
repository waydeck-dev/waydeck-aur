#!/usr/bin/env bash
set -euo pipefail

PKG="${1:-waydeck-git}"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PKG_DIR="$REPO_ROOT/$PKG"

if [[ ! -f "$PKG_DIR/PKGBUILD" ]]; then
  echo "Error: $PKG_DIR/PKGBUILD not found" >&2
  exit 1
fi

echo "==> Generating .SRCINFO for $PKG"
(cd "$PKG_DIR" && makepkg --printsrcinfo > .SRCINFO)

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

echo "==> Cloning ssh://aur@aur.archlinux.org/${PKG}.git"
git clone "ssh://aur@aur.archlinux.org/${PKG}.git" "$WORK/aur"

cp "$PKG_DIR/PKGBUILD" "$PKG_DIR/.SRCINFO" "$WORK/aur/"

cd "$WORK/aur"
if git diff --quiet && [[ -z "$(git ls-files --others --exclude-standard)" ]]; then
  echo "No changes to publish for $PKG."
  exit 0
fi

git add PKGBUILD .SRCINFO
PKGVER="$(awk -F' = ' '/^\tpkgver = /{print $2; exit}' .SRCINFO)"
PKGREL="$(awk -F' = ' '/^\tpkgrel = /{print $2; exit}' .SRCINFO)"
git commit -m "chore: update ${PKG} to ${PKGVER}-${PKGREL}"
git push origin HEAD:master
echo "==> Published ${PKG} ${PKGVER}-${PKGREL} to AUR."
