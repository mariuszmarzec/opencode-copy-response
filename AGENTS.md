# Agent instructions

These instructions apply to this repository.

## Purpose

Maintain and install the `opencode-copy-response` OpenCode Desktop plugin. It adds a **Copy agent response** action to the More actions menu for assistant messages.

## Installation workflow

When a user asks to install, reinstall, or update this plugin on their machine:

1. Confirm the target is **OpenCode Desktop**. This plugin uses the Desktop/Rune GUI plugin API; it does not install into terminal TUI.
2. Work from this repository's root.
3. Run `./install.sh`. If the executable bit was lost, run `chmod +x install.sh && ./install.sh`.
4. Read the installer output and verify the reported destination contains both `plugin.toml` and `init.js`.
5. Do not edit global OpenCode configuration unless the installer or current official Desktop plugin documentation explicitly requires it. Do not overwrite or remove unrelated plugins.
6. Fully quit and restart OpenCode Desktop. Do not claim the plugin is active before restart and verification.
7. Verify through Desktop plugin diagnostics/logs and, where possible, open an assistant message's **More actions** menu and confirm **Copy agent response** appears.

For an update, first run `git pull --ff-only`, then `./install.sh`, then restart Desktop.

For uninstall, run `./uninstall.sh`. Never manually delete a broad OpenCode plugin directory; remove only this plugin's dedicated installation directory.

## Implementation constraints

- Use the official Desktop/Rune plugin API.
- Register the action through `session.message.menu` and make it available only when `context.role === "assistant"`.
- Copy the text supplied in the menu context with the host clipboard service.
- Preserve original Markdown/text exactly, including code fences, links, lists, and whitespace.
- Do not use DOM injection, browser scripting, undocumented internal APIs, or UI scraping.
- Do not call an LLM, OpenCode server endpoint, external network service, shell process, or MCP tool to copy text.
- Do not request privileged capabilities unless a reviewed feature genuinely requires them.
- Keep the implementation minimal and compatible with the minimum Desktop plugin contract supported by the project.
- Treat errors explicitly; do not show success before the host clipboard operation has completed successfully or its documented synchronous call has returned.

## Validation

Before committing changes:

1. Run JavaScript syntax validation for `init.js` (for example, `node --check init.js`).
2. Validate `plugin.toml` against the current OpenCode Desktop plugin manifest schema when available.
3. Test that the action is registered for assistant messages and not user messages.
4. Test that copying preserves Markdown and Unicode.
5. Test installer and uninstaller paths in a temporary HOME or isolated fixture. Ensure they never delete unrelated plugin content.
6. Review `git diff` and confirm no secrets, tokens, local paths, or machine-specific state were committed.

If a test cannot be run, state that explicitly instead of claiming it passed.

## Documentation maintenance

Keep `README.md` accurate for users and this file accurate for coding agents. Update installation instructions whenever the installer destination, Desktop plugin manifest, API contract, or plugin file layout changes.