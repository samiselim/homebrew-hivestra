#!/bin/bash
# Points the cask to one published Hivestra release: scripts/update-cask.sh <version>
# The version has to be named. Nothing is guessed, and no other release is taken instead.
# Changes Casks/hivestra.rb only. Commit, pull request and merge stay with you.
set -euo pipefail

REPO="samiselim/hivestra-releases"
CASK="$(cd "$(dirname "$0")/.." && pwd)/Casks/hivestra.rb"

stop() { echo "Stopped, the cask is unchanged: $*" >&2; exit 1; }

[ $# -eq 1 ] || stop "name one version, for example: scripts/update-cask.sh 4.0.0-rc.6"
VERSION="${1#v}"
[[ "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+(-(rc|beta)\.[0-9]+)?$ ]] || stop "'$1' is not a version of Hivestra"
command -v gh >/dev/null || stop "the GitHub command line (gh) is missing"

TAG="v$VERSION"
DMG="Hivestra-$VERSION-arm64.dmg"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

DRAFT="$(gh release view "$TAG" --repo "$REPO" --json isDraft --jq .isDraft)" || stop "there is no release $TAG"
[ "$DRAFT" = "false" ] || stop "the release $TAG is only a draft"

gh release download "$TAG" --repo "$REPO" --pattern "$DMG" --pattern SHA256SUMS --dir "$WORK" || stop "the download failed"
[ -f "$WORK/$DMG" ] || stop "$TAG has no file $DMG"
[ -f "$WORK/SHA256SUMS" ] || stop "$TAG has no file SHA256SUMS"

# Three sources have to agree: the file itself, the list made by the build, and what GitHub holds
ACTUAL="$(shasum -a 256 "$WORK/$DMG" | awk '{print $1}')"
LISTED="$(awk -v name="$DMG" '$2 == name {print $1}' "$WORK/SHA256SUMS")"
HELD="$(gh api "repos/$REPO/releases/tags/$TAG" --jq ".assets[] | select(.name == \"$DMG\") | .digest")"
[[ "$ACTUAL" =~ ^[0-9a-f]{64}$ ]] || stop "no checksum could be made"
[ "$ACTUAL" = "$LISTED" ] || stop "the checksum differs from SHA256SUMS"
[ "sha256:$ACTUAL" = "$HELD" ] || stop "the checksum differs from the one GitHub shows"

sed -E -e "s/^  version \".*\"$/  version \"$VERSION\"/" -e "s/^  sha256 \".*\"$/  sha256 \"$ACTUAL\"/" "$CASK" > "$WORK/cask"
grep -qx "  version \"$VERSION\"" "$WORK/cask" || stop "the version line was not found"
grep -qx "  sha256 \"$ACTUAL\"" "$WORK/cask" || stop "the sha256 line was not found"
cat "$WORK/cask" > "$CASK"

echo "Casks/hivestra.rb: $VERSION, $ACTUAL"
if [ "$(gh repo view "$REPO" --json isPrivate --jq .isPrivate)" = "true" ]; then
  echo "Note: $REPO is private. Homebrew downloads without signing in, so installing will fail until the disk image is public." >&2
fi
