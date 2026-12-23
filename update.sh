#!/usr/bin/env bash
# Points the cask at the latest release of the app. Changes nothing when it is
# already up to date, and fails without touching the cask when the release
# isn't what it expects. Needs gh and jq.
set -euo pipefail
cd "$(dirname "$0")"

repo=vdnp/proje-yoneticisi
cask=Casks/proje-yoneticisi.rb

release="$(gh api "repos/$repo/releases/latest")"
version="$(jq -r '.tag_name | ltrimstr("v")' <<<"$release")"
[[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "unexpected version: $version" >&2; exit 1; }

# GitHub computes the checksum of every release file.
checksum() {
  local sum
  sum="$(jq -r --arg name "proje-yoneticisi-$version-$1.dmg" \
    '.assets[] | select(.name == $name) | .digest // "" | ltrimstr("sha256:")' <<<"$release")"
  [[ $sum =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for the $1 disk image of $version" >&2; return 1; }
  echo "$sum"
}
arm="$(checksum arm64)"
intel="$(checksum x64)"

updated="$(sed -E \
  -e "s/^(  version )\"[^\"]*\"/\1\"$version\"/" \
  -e "s/^(  sha256 arm: +)\"[^\"]*\"/\1\"$arm\"/" \
  -e "s/^( +intel: +)\"[0-9a-f]{64}\"/\1\"$intel\"/" "$cask")"
for value in "$version" "$arm" "$intel"; do
  grep -qF "\"$value\"" <<<"$updated" || { echo "could not write $value to $cask" >&2; exit 1; }
done
printf '%s\n' "$updated" > "$cask"
echo "$version"
