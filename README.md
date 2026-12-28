# OpenCode Copy Response

A small OpenCode Desktop plugin that adds **Copy agent response** to the More actions menu of assistant responses.

It uses the official OpenCode Desktop plugin API: `session.message.menu` for the per-message action and the host clipboard service. It does not scrape the UI or call an LLM.

## Requirements

- OpenCode **Desktop** with the Rune GUI plugin API.
- This is a Desktop plugin; it does not add a button to the terminal TUI.

## Install

Clone the repository:

```bash
git clone https://github.com/mariuszmarzec/opencode-copy-response.git
cd opencode-copy-response
```

Run the installer:

```bash
chmod +x install.sh
./install.sh
```

Fully quit and restart OpenCode Desktop. Then open an assistant response's **More actions** menu and choose **Copy agent response**. The original response text/Markdown is copied to the clipboard.

## Update

```bash
cd opencode-copy-response
git pull --ff-only
./install.sh
```

Restart OpenCode Desktop after updating.

## Uninstall

```bash
./uninstall.sh
```

The uninstaller removes only this plugin's dedicated installation directory.

## Troubleshooting

1. Confirm this is OpenCode **Desktop**, not terminal TUI.
2. Confirm `plugin.toml` and `init.js` exist in the installed plugin directory printed by the installer.
3. Fully quit and reopen Desktop.
4. Open **More actions** on an assistant response, not a user prompt.
5. Check OpenCode Desktop plugin diagnostics/logs for a load or API-contract error.

The installer supports an alternate destination through `OPENCODE_DESKTOP_PLUGIN_DIR`.

See [AGENTS.md](AGENTS.md) for instructions intended for coding agents.