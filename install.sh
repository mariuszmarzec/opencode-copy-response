#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="opencode-copy-response"
SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PLUGIN_ROOT="${OPENCODE_DESKTOP_PLUGIN_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/opencode/plugins}"
DEST_DIR="$PLUGIN_ROOT/$PLUGIN_ID"

for required in plugin.toml init.js; do
  if [[ ! -f "$SOURCE_DIR/$required" ]]; then
    echo "Missing required plugin file: $SOURCE_DIR/$required" >&2
    exit 1
  fi
done

mkdir -p "$PLUGIN_ROOT"
if [[ -e "$DEST_DIR" ]]; then
  BACKUP_DIR="$DEST_DIR.backup.$(date +%Y%m%d%H%M%S)"
  echo "Existing installation found; backing it up to: $BACKUP_DIR"
  mv -- "$DEST_DIR" "$BACKUP_DIR"
fi

TMP_DIR="$(mktemp -d "$PLUGIN_ROOT/.${PLUGIN_ID}.install.XXXXXX")"
cleanup() { rm -rf -- "$TMP_DIR"; }
trap cleanup EXIT
cp -a "$SOURCE_DIR/." "$TMP_DIR/"
rm -rf -- "$TMP_DIR/.git" "$TMP_DIR/.github" "$TMP_DIR/node_modules"
mv -- "$TMP_DIR" "$DEST_DIR"
trap - EXIT

echo "Installed $PLUGIN_ID to: $DEST_DIR"
echo "Restart OpenCode Desktop to load the plugin."
