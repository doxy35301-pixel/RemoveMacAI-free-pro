#!/bin/bash
# RemoveMacAI: debloat macOS, starting with Apple Intelligence and its models.
#
#   curl -fsSL https://raw.githubusercontent.com/doxy35301-pixel/RemoveMacAI-free-pro/main/install.sh | bash
#
# Undo everything later with the same line plus "-s revert":
#
#   curl -fsSL https://raw.githubusercontent.com/doxy35301-pixel/RemoveMacAI-free-pro/main/install.sh | bash -s revert
#
# It downloads the latest release, checks its SHA-256, runs it from a temporary
# folder and deletes it afterwards. Nothing is installed.
#
# To install the app in Applications instead and open it:
#
#   curl -fsSL https://raw.githubusercontent.com/doxy35301-pixel/RemoveMacAI-free-pro/main/install.sh | bash -s app
set -euo pipefail

repo="doxy35301-pixel/RemoveMacAI-free-pro"
self="curl -fsSL https://raw.githubusercontent.com/$repo/main/install.sh | bash"

if [ "$(uname -s)" != "Darwin" ]; then
  echo "RemoveMacAI is for macOS." >&2
  exit 1
fi
if [ "$(sysctl -n hw.optional.arm64 2>/dev/null)" != "1" ]; then
  echo "Apple Intelligence only runs on Apple silicon Macs, so there is nothing to remove here." >&2
  exit 1
fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

release="$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest")"
find_asset() {
  printf '%s' "$release" | grep -o "$1" | head -n 1 | tr -d '"' || true
}
asset="$(find_asset 'https://[^"]*/releases/download/[^"]*/RemoveMacAI-[^"]*-arm64\.zip"')"
if [ -z "$asset" ]; then
  asset="$(find_asset 'https://[^"]*/releases/download/[^"]*/RemoveMacAI\.zip"')"
fi
if [ -z "$asset" ]; then
  echo "Could not find a RemoveMacAI app download in the latest release." >&2
  exit 1
fi

# Downloads the app archive and its checksum, and stops unless they match.
name="$(basename "$asset")"
curl -fsSL "$asset" -o "$tmp/$name"
curl -fsSL "$asset.sha256" -o "$tmp/$name.sha256"
expected="$(awk '{print $1}' "$tmp/$name.sha256")"
actual="$(shasum -a 256 "$tmp/$name" | awk '{print $1}')"
if [ "$expected" != "$actual" ]; then
  echo "The download does not match its checksum, so it was not used." >&2
  exit 1
fi
ditto -x -k "$tmp/$name" "$tmp/app"

if [ "${1:-}" = "app" ]; then
  dest="/Applications"
  [ -w "$dest" ] || dest="$HOME/Applications"
  mkdir -p "$dest"
  rm -rf "$dest/RemoveMacAI.app"
  ditto "$tmp/app/RemoveMacAI.app" "$dest/RemoveMacAI.app"
  echo "Installed $dest/RemoveMacAI.app"
  open "$dest/RemoveMacAI.app"
  exit 0
fi

bin="$tmp/app/RemoveMacAI.app/Contents/MacOS/RemoveMacAI"
if [ ! -x "$bin" ]; then
  echo "The download did not contain RemoveMacAI.app." >&2
  exit 1
fi
export REMOVEMACAI_UNDO="$self -s revert"
if (exec < /dev/tty) 2>/dev/null; then
  "$bin" "$@" < /dev/tty
else
  "$bin" "$@"
fi
