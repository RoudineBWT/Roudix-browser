#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
REPO="imputnet/helium-linux"
API="https://api.github.com/repos/${REPO}/releases"
VERSIONS="browsers/helium/versions.nix"

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }
command -v nix >/dev/null || { echo "Nix is required" >&2; exit 1; }

if [[ -n "${GH_TOKEN:-}" ]]; then
  RELEASES="$(curl --fail --silent --show-error --location -H "Authorization: Bearer ${GH_TOKEN}" "$API")"
else
  RELEASES="$(curl --fail --silent --show-error --location "$API")"
fi
REMOTE_VERSION="$(jq -er '[.[] | select(.draft == false)][0].tag_name // empty' <<<"$RELEASES")"
[[ -n "$REMOTE_VERSION" ]] || { echo "Could not determine latest Helium release tag" >&2; exit 1; }
LOCAL_VERSION="$(sed -nE 's/^[[:space:]]*version = "([^"]+)";.*/\1/p' "$VERSIONS" | head -n1)"
echo "Helium: local=${LOCAL_VERSION:-unknown}, remote=${REMOTE_VERSION}"

if [[ "$LOCAL_VERSION" == "$REMOTE_VERSION" ]]; then
  echo "Helium is already up to date."
  exit 0
fi

BASE="https://github.com/${REPO}/releases/download/${REMOTE_VERSION}/helium-${REMOTE_VERSION}"
asset_hash() {
  local url="$1"
  curl --fail --silent --show-error --location --output /dev/null "$url"
  nix store prefetch-file --hash-type sha256 --json "$url" | jq -er '.hash'
}

# Compute all hashes before touching the tracked version file.
AARCH64_APPIMAGE="$(asset_hash "${BASE}-arm64.AppImage")"
AARCH64_TARBALL="$(asset_hash "${BASE}-arm64_linux.tar.xz")"
X86_64_APPIMAGE="$(asset_hash "${BASE}-x86_64.AppImage")"
X86_64_TARBALL="$(asset_hash "${BASE}-x86_64_linux.tar.xz")"

cat > "$VERSIONS" <<EOF2
{
  version = "${REMOTE_VERSION}";
  systems = {
    aarch64-linux = {
      appimage = "${AARCH64_APPIMAGE}";
      tarball  = "${AARCH64_TARBALL}";
    };
    x86_64-linux = {
      appimage = "${X86_64_APPIMAGE}";
      tarball  = "${X86_64_TARBALL}";
    };
  };
}
EOF2

echo "Updated Helium ${LOCAL_VERSION} -> ${REMOTE_VERSION}"
