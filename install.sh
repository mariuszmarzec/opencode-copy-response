#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="opencode-copy-response"
SOURCE_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
PLUGIN_ROOT="${OPENCODE_DESKTOP_PLUGIN_DIR:-$CONFIG_HOME/opencode/plugins}"
DEST_DIR="$PLUGIN_ROOT/$PLUGIN_ID"

for required in plugin.toml init.js; do
  if [[ ! -f "$SOURCE_DIR/$required" ]]; then
    echo "Missing required plugin file: $SOURCE_DIR/$required" >&2
    exit 1
  fi
done

mkdir -p "$PLUGIN_ROOT"
TMP_DIR="$(mktemp -d "$PLUGIN_ROOT/.${PLUGIN_ID}.install.XXXXXX")"
cleanup() { rm -rf -- "$TMP_DIR"; }
trap cleanup EXIT
cp -- "$SOURCE_DIR/plugin.toml" "$TMP_DIR/plugin.toml"
cp -- "$SOURCE_DIR/init.js" "$TMP_DIR/init.js"

if [[ -e "$DEST_DIR" ]]; then
  BACKUP_ROOT="$PLUGIN_ROOT/../opencode-copy-response-backups"
  mkdir -p "$BACKUP_ROOT"
  BACKUP_DIR="$BACKUP_ROOT/${PLUGIN_ID}.$(date +%Y%m%d%H%M%S)"
  echo "Existing installation found; backing it up outside the plugin scan directory: $BACKUP_DIR"
  mv -- "$DEST_DIR" "$BACKUP_DIR"
fi

mv -- "$TMP_DIR" "$DEST_DIR"
trap - EXIT

echo "Installed $PLUGIN_ID to: $DEST_DIR"
echo "Fully restart OpenCode Desktop to load the plugin."
