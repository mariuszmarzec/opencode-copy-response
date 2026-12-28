#!/usr/bin/env bash
set -euo pipefail

PLUGIN_ID="opencode-copy-response"
PLUGIN_ROOT="${OPENCODE_DESKTOP_PLUGIN_DIR:-${XDG_DATA_HOME:-$HOME/.local/share}/opencode/plugins}"
DEST_DIR="$PLUGIN_ROOT/$PLUGIN_ID"

if [[ ! -d "$DEST_DIR" ]]; then
  echo "Plugin is not installed at: $DEST_DIR"
  exit 0
fi

rm -rf -- "$DEST_DIR"
echo "Removed $PLUGIN_ID from: $DEST_DIR"
echo "Restart OpenCode Desktop if it is running."
