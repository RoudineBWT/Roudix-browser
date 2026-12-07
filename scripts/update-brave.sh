#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
: "${GITHUB_TOKEN:=}"

update_package() {
  local label="$1" target="$2" prefix="$3"
  echo "==> Checking ${label}"
  local api latest url hash
  api="https://api.github.com/repos/brave/brave-browser/releases?per_page=100"
  if [[ -n "$GITHUB_TOKEN" ]]; then
    latest="$(curl --fail --silent --show-error --location -H "Authorization: Bearer ${GITHUB_TOKEN}" "$api" | jq -r --arg prefix "$prefix" '
      [ .[] | select(.draft == false) | select(any(.assets[]?; (.name | startswith($prefix)) and (.name | endswith("_amd64.deb")))) ]
      | map(.tag_name | sub("^v"; "")) | sort_by(split(".") | map(tonumber)) | last // empty
    ')"
  else
    latest="$(curl --fail --silent --show-error --location "$api" | jq -r --arg prefix "$prefix" '
      [ .[] | select(.draft == false) | select(any(.assets[]?; (.name | startswith($prefix)) and (.name | endswith("_amd64.deb")))) ]
      | map(.tag_name | sub("^v"; "")) | sort_by(split(".") | map(tonumber)) | last // empty
    ')"
  fi
  [[ -n "$latest" ]] || { echo "No matching release found for ${label}" >&2; return 1; }
  # Hourly runs: don't download the .deb again when nothing moved.
  if grep -qF "version = \"${latest}\";" "$target"; then
    echo "${label}: ${latest} (up to date)"
    return 0
  fi
  url="https://github.com/brave/brave-browser/releases/download/v${latest}/${prefix}${latest}_amd64.deb"
  curl --fail --silent --show-error --location --output /dev/null "$url"
  hash="$(nix-prefetch-url "$url")"
  sed -i -E "s|version = \"[^\"]+\";|version = \"${latest}\";|; s|hash = \"[^\"]+\";|hash = \"${hash}\";|" "$target"
  echo "${label}: ${latest}"
}

update_package "Brave Stable" "pkgs/brave-stable.nix" "brave-browser_"
update_package "Brave Beta" "pkgs/brave-beta.nix" "brave-browser-beta_"
update_package "Brave Nightly" "pkgs/brave-nightly.nix" "brave-browser-nightly_"
update_package "Brave Origin Stable" "pkgs/brave-origin.nix" "brave-origin_"
update_package "Brave Origin Beta" "pkgs/brave-origin-beta.nix" "brave-origin-beta_"
update_package "Brave Origin Nightly" "pkgs/brave-origin-nightly.nix" "brave-origin-nightly_"
