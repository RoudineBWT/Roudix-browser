#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
: "${GITHUB_TOKEN:=}"

REPO="ardia-browser/ardia"
API="https://api.github.com/repos/${REPO}/releases?per_page=100"

command -v curl >/dev/null || { echo "curl is required" >&2; exit 1; }
command -v jq >/dev/null || { echo "jq is required" >&2; exit 1; }
command -v nix-prefetch-url >/dev/null || { echo "nix-prefetch-url is required" >&2; exit 1; }

AUTH=()
if [[ -n "$GITHUB_TOKEN" ]]; then
  AUTH=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
fi

RELEASES="$(curl --fail --silent --show-error --location "${AUTH[@]}" "$API")"

# Newest release of a channel that actually ships the Linux .deb:
# some Ardia releases only contain macOS assets.
latest_version() {
  local prerelease="$1"
  jq -r --argjson pre "$prerelease" '
    map(select(
      .draft == false and .prerelease == $pre and
      (.assets | any(.name | test("^Ardia-.*-linux-x64\\.deb$")))
    ))
    | sort_by(.published_at)
    | reverse
    | .[0].tag_name // empty
    | sub("^v"; "")
  ' <<<"$RELEASES"
}

update_package() {
  local label="$1" target="$2" prerelease="$3"
  echo "==> Checking ${label}"

  local latest url hash
  latest="$(latest_version "$prerelease")"
  if [[ -z "$latest" ]]; then
    echo "${label}: no Linux release (.deb) found yet, skipping"
    return 0
  fi

  # Hourly runs: don't download the .deb again when nothing moved.
  if grep -qF "version = \"${latest}\";" "$target"; then
    echo "${label}: ${latest} (up to date)"
    return 0
  fi

  url="https://github.com/${REPO}/releases/download/v${latest}/Ardia-${latest}-linux-x64.deb"
  curl --fail --silent --show-error --location --output /dev/null "$url"
  hash="$(nix-prefetch-url "$url")"
  sed -i -E "s|version = \"[^\"]+\";|version = \"${latest}\";|; s|hash = \"[^\"]+\";|hash = \"${hash}\";|" "$target"
  echo "${label}: ${latest}"
}

update_package "Ardia Stable"  "pkgs/ardia.nix"         false
update_package "Ardia Nightly" "pkgs/ardia-nightly.nix" true
