#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
TARGET="pkgs/vivaldi-stable.nix"

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }
command -v nix >/dev/null || { echo "Nix is required" >&2; exit 1; }

# Same source as the nixpkgs updater: the .deb link of the download page.
PAGE="$(curl --fail --silent --show-error --location https://vivaldi.com/download/)"
LATEST="$(grep -oE 'vivaldi-stable_[0-9]+(\.[0-9]+){3}-1_amd64\.deb' <<<"$PAGE" \
  | sed -E 's/^vivaldi-stable_(.*)-1_amd64\.deb$/\1/' | sort -V | tail -n1 || true)"
[[ -n "$LATEST" ]] || { echo "Could not determine the latest Vivaldi version" >&2; exit 1; }

LOCAL="$(sed -nE 's/^[[:space:]]*version = "([^"]+)";.*/\1/p' "$TARGET" | head -n1)"
echo "Vivaldi: local=${LOCAL:-unknown}, remote=${LATEST}"
if [[ "$LOCAL" == "$LATEST" ]]; then
  echo "Vivaldi is already up to date."
  exit 0
fi

asset_hash() {
  nix --extra-experimental-features nix-command store prefetch-file --hash-type sha256 --json \
    "https://downloads.vivaldi.com/stable/vivaldi-stable_${LATEST}-1_$1.deb" | jq -er '.hash'
}

# Compute both hashes before touching the package file.
X86_64="$(asset_hash amd64)"
AARCH64="$(asset_hash arm64)"

sed -i -E \
  -e "s|^([[:space:]]*version = )\"[^\"]+\";|\1\"${LATEST}\";|" \
  -e "s|^([[:space:]]*x86_64-linux = )\"sha256-[^\"]+\";|\1\"${X86_64}\";|" \
  -e "s|^([[:space:]]*aarch64-linux = )\"sha256-[^\"]+\";|\1\"${AARCH64}\";|" \
  "$TARGET"

echo "Updated Vivaldi ${LOCAL} -> ${LATEST}"
