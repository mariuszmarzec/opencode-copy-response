# OpenCode Copy Response

An OpenCode **Desktop** plugin that adds **Copy agent response** to the More actions menu of each non-empty assistant message.

Implementation details:
- Uses the official Desktop/Rune GUI plugin API (`session.message` menu).
- Copies the message text supplied by OpenCode through the host clipboard service.
- Preserves the text/Markdown passed by the host.
- Does not scrape the UI, call an LLM, access the network, or start shell processes.

## Requirements

- OpenCode Desktop with the Rune GUI plugin API and `session.message` menu support (contract 1.14 or later).
- This plugin is for Desktop. It does not add a control to the terminal TUI.

## Install

Clone the repository:

```bash
git clone https://github.com/mariuszmarzec/opencode-copy-response.git
cd opencode-copy-response
```

Run the installer:

```bash
bash install.sh
```

By default, the plugin is installed to `~/.config/opencode/plugins/opencode-copy-response`. To use another plugin directory, set `OPENCODE_DESKTOP_PLUGIN_DIR` before running the installer:

```bash
OPENCODE_DESKTOP_PLUGIN_DIR="$HOME/.local/share/opencode/plugins" bash install.sh
```

Fully quit and restart OpenCode Desktop. On first load, Desktop may show its normal trust prompt for a local plugin; review and approve it to enable the plugin.

Open an assistant response's **More actions** menu and choose **Copy agent response**. The item is hidden for user messages and empty assistant messages.

## Update

Run from the repository checkout:

```bash
git pull --ff-only
bash install.sh
```

Restart OpenCode Desktop after updating. Previous installations are kept in `~/.config/opencode/opencode-copy-response-backups` (or beside a custom plugin root), outside the plugin discovery directory.

## Uninstall

```bash
bash uninstall.sh
```

The uninstaller removes only this plugin's dedicated installation directory. It does not edit OpenCode configuration or other plugins.

## Troubleshooting

1. Confirm this is OpenCode **Desktop**, not terminal TUI.
2. Confirm `plugin.toml` and `init.js` exist in the installation directory printed by the installer.
3. Fully quit and reopen Desktop.
4. Approve the local-plugin trust prompt if Desktop asks for it.
5. Open **More actions** on an assistant response, not a user prompt.
6. Check Desktop plugin diagnostics/logs for a load or API-contract error.

The installer supports `OPENCODE_DESKTOP_PLUGIN_DIR` to override the default location.

See [AGENTS.md](AGENTS.md) for instructions intended for coding agents.