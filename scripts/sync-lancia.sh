#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source="${1:-https://raw.githubusercontent.com/owickstrom/nixos/master/vim/colors/lancia.lua}"
tmp="$(mktemp)"

cleanup() {
  rm -f "$tmp"
}
trap cleanup EXIT

if [[ "$source" == http://* || "$source" == https://* ]]; then
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$source" -o "$tmp"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$tmp" "$source"
  else
    echo "curl or wget is required to download $source" >&2
    exit 1
  fi
else
  cp "$source" "$tmp"
fi

if ! grep -q 'local colors_name = "lancia"' "$tmp"; then
  echo "Expected upstream lancia.lua to define colors_name as lancia" >&2
  exit 1
fi

cp "$tmp" "$repo_root/upstream/lancia.lua"

{
  printf '%s\n' "-- Synced from:"
  printf '%s\n' "-- $source"
  sed 's/local colors_name = "lancia"/local colors_name = "lanciabones"/' "$tmp"
} > "$repo_root/colors/lanciabones.lua"

printf 'Updated upstream/lancia.lua and colors/lanciabones.lua\n'
