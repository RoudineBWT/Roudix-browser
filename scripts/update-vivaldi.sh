#!/usr/bin/env bash
# Usage: scripts/update-vivaldi.sh [stable|snapshot]   (default: stable)
set -euo pipefail

CHANNEL="${1:-stable}"
case "$CHANNEL" in
  stable|snapshot) ;;
  *) echo "Usage: $0 [stable|snapshot]" >&2; exit 2 ;;
esac

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
TARGET="pkgs/vivaldi-${CHANNEL}.nix"

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }
command -v nix >/dev/null || { echo "Nix is required" >&2; exit 1; }

latest_stable() {
  # Same source as the nixpkgs updater: the .deb link of the download page.
  local page
  page="$(curl --fail --silent --show-error --location https://vivaldi.com/download/)"
  grep -oE 'vivaldi-stable_[0-9]+(\.[0-9]+){3}-1_amd64\.deb' <<<"$page" \
    | sed -E 's/^vivaldi-stable_(.*)-1_amd64\.deb$/\1/' | sort -V | tail -n1 || true
}

latest_snapshot() {
  # The download page only lists stable: read the snapshot version from the
  # official apt repository index instead ("Version: 7.5.3725.3-1").
  curl --fail --silent --show-error --location \
    https://repo.vivaldi.com/archive/deb/dists/stable/main/binary-amd64/Packages.gz \
    | gzip -dc \
    | awk '/^Package: vivaldi-snapshot$/ { f = 1; next }
           /^$/ { f = 0 }
           f && /^Version:/ { print $2 }' \
    | sed -E 's/-[0-9]+$//' | sort -V | tail -n1 || true
}

LATEST="$("latest_${CHANNEL}")"
[[ -n "$LATEST" ]] || { echo "Could not determine the latest Vivaldi ${CHANNEL} version" >&2; exit 1; }

LOCAL="$(sed -nE 's/^[[:space:]]*version = "([^"]+)";.*/\1/p' "$TARGET" | head -n1)"
echo "Vivaldi ${CHANNEL}: local=${LOCAL:-unknown}, remote=${LATEST}"
if [[ "$LOCAL" == "$LATEST" ]]; then
  echo "Vivaldi ${CHANNEL} is already up to date."
  exit 0
fi

asset_hash() {
  nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --json \
    "https://downloads.vivaldi.com/${CHANNEL}/vivaldi-${CHANNEL}_${LATEST}-1_$1.deb" | jq -er '.hash'
}

# Compute both hashes before touching the package file.
X86_64="$(asset_hash amd64)"
AARCH64="$(asset_hash arm64)"

sed -i -E \
  -e "s|^([[:space:]]*version = )\"[^\"]+\";|\1\"${LATEST}\";|" \
  -e "s|^([[:space:]]*x86_64-linux = )\"sha256-[^\"]+\";|\1\"${X86_64}\";|" \
  -e "s|^([[:space:]]*aarch64-linux = )\"sha256-[^\"]+\";|\1\"${AARCH64}\";|" \
  "$TARGET"

echo "Updated Vivaldi ${CHANNEL} ${LOCAL} -> ${LATEST}"
