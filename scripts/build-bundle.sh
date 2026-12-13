#!/usr/bin/env bash
# Assemble Battlestation bundle zips (one per platform) from the latest
# GitHub releases of the plugins listed in plugins.txt.
#
# Usage: scripts/build-bundle.sh <bundle-version> [output-dir]
# Example: scripts/build-bundle.sh 1.0.0 dist-bundle
#
# For every plugin repo this downloads, from its latest release, the four
# platform packages (mac-arm64, mac-x64, win-x64, lin-x64) and its
# main-branch README.md, then creates:
#   Battlestation-<version>-<platform>.zip
# containing one folder per plugin, each holding that platform's
# .vcvplugin package and the plugin's user-facing README.md.
# The individual .vcvplugin packages are also copied to the output
# directory root, so a Battlestation release offers each plugin as a
# standalone download next to the full bundle zips.
# Requires: curl, jq, zip. Public repositories only (no auth needed).
set -euo pipefail

VERSION="${1:?usage: build-bundle.sh <bundle-version> [output-dir]}"
OUT_DIR="${2:-dist-bundle}"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
PLUGINS_FILE="$REPO_ROOT/plugins.txt"
ORG="warrior-audio-labs"
PLATFORMS="mac-arm64 mac-x64 win-x64 lin-x64"

if ! command -v jq >/dev/null 2>&1; then
  echo "error: jq is required" >&2; exit 1
fi
if ! command -v zip >/dev/null 2>&1; then
  echo "error: zip is required" >&2; exit 1
fi

# Authenticate GitHub API calls when a token is available (Actions sets
# GITHUB_TOKEN); unauthenticated api.github.com limits are quickly hit.
gh_curl() {
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    curl -H "Authorization: Bearer $GITHUB_TOKEN" "$@"
  else
    curl "$@"
  fi
}

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
mkdir -p "$OUT_DIR"

# Read plugin list (skip blanks and comments).
PLUGINS=""
while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in
    ''|'#'*) continue ;;
  esac
  PLUGINS="$PLUGINS $line"
done < "$PLUGINS_FILE"
PLUGINS="$(echo "$PLUGINS" | sed 's/^ *//')"
if [ -z "$PLUGINS" ]; then
  echo "error: no plugins listed in $PLUGINS_FILE" >&2; exit 1
fi

for plugin in $PLUGINS; do
  echo "== $plugin =="
  rel_json="$(gh_curl -fsSL "https://api.github.com/repos/$ORG/$plugin/releases/latest")"
  # User-facing readme from the repo's default branch (main or master).
  branch="$(gh_curl -fsSL "https://api.github.com/repos/$ORG/$plugin" | jq -r '.default_branch // "main"')"
  for platform in $PLATFORMS; do
    dest="$WORK/$platform/$plugin"
    mkdir -p "$dest"
    curl -fsSL "https://raw.githubusercontent.com/$ORG/$plugin/$branch/README.md" -o "$dest/README.md"
  done
  assets="$(printf '%s' "$rel_json" | jq -r '.assets[] | "\(.name) \(.browser_download_url)"')"
  if [ -z "$assets" ]; then
    echo "error: no release assets for $plugin" >&2; exit 1
  fi
  printf '%s\n' "$assets" | while read -r name url; do
    case "$name" in
      *"-mac-arm64.vcvplugin") platform="mac-arm64" ;;
      *"-mac-x64.vcvplugin")   platform="mac-x64" ;;
      *"-win-x64.vcvplugin")   platform="win-x64" ;;
      *"-lin-x64.vcvplugin")   platform="lin-x64" ;;
      *) continue ;;
    esac
    echo "  $name -> $platform"
    curl -fsSL "$url" -o "$WORK/$platform/$plugin/$name"
    cp "$WORK/$platform/$plugin/$name" "$OUT_DIR/$name"
  done
done

for platform in $PLATFORMS; do
  out="$OUT_DIR/Battlestation-$VERSION-$platform.zip"
  (cd "$WORK/$platform" && zip -qr "$REPO_ROOT/$out" .)
  echo "created $out"
done
