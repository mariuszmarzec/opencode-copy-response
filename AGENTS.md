# Agent instructions

These instructions apply to this repository.

## Purpose

Maintain and install the `opencode-copy-response` OpenCode Desktop plugin. It adds a **Copy agent response** action to the More actions menu for assistant messages.

## Installation workflow

When a user asks to install, reinstall, or update this plugin on their machine:

1. Confirm the target is **OpenCode Desktop**. This plugin uses the Desktop/Rune GUI plugin API; it does not install into terminal TUI.
2. Work from this repository's root.
3. Confirm `plugin.toml` and `init.js` are present. If either is missing from the checkout, restore it from this repository; do not ask the user to create it manually.
4. Run `bash install.sh`. The script is intentionally invoked through Bash so the Git executable bit is not required.
5. Read the installer output and verify the reported destination contains both `plugin.toml` and `init.js`.
6. The default destination is `~/.config/opencode/plugins/opencode-copy-response`. If the user's Desktop uses a custom plugin root, set `OPENCODE_DESKTOP_PLUGIN_DIR` to that exact root before running the installer.
7. Do not edit global OpenCode configuration unless the installer or current official Desktop plugin documentation explicitly requires it. Do not overwrite or remove unrelated plugins.
8. Fully quit and restart OpenCode Desktop. If Desktop shows its normal trust prompt for this local plugin, explain that the user must review and approve it.
9. Verify through Desktop plugin diagnostics/logs and, where possible, open an assistant message's **More actions** menu and confirm **Copy agent response** appears.

For an update, first run `git pull --ff-only`, then `bash install.sh`, then restart Desktop.

For uninstall, run `bash uninstall.sh`. Never manually delete a broad OpenCode plugin directory; remove only this plugin's dedicated installation directory.

## Implementation constraints

- Use the official Desktop/Rune plugin API.
- Register the action through `ctx.AddMenuItem({ menu: "session.message", ... })`.
- Make it available only when the message context has `role === "assistant"` and non-empty string `text`.
- Copy the text supplied in the menu context with `System.CopyText` from `ctx.GetService("System")`.
- Preserve the original text/Markdown exactly. Do not strip code fences, links, lists, or whitespace.
- `System.CopyText` is synchronous; show success only after it returns without throwing.
- Do not use DOM injection, browser scripting, undocumented internal APIs, or UI scraping.
- Do not call an LLM, OpenCode server endpoint, external network service, shell process, or MCP tool to copy text.
- Do not request privileged capabilities for this feature.
- Keep the implementation minimal and compatible with Desktop plugin contract 1.14 or later.

## Validation

Before committing changes:

1. Run JavaScript syntax validation for `init.js` (for example, `node --check init.js`).
2. Validate `plugin.toml` against the current OpenCode Desktop plugin manifest schema when available.
3. Test that the action is registered for assistant messages and not user messages.
4. Test that copying preserves Markdown, whitespace, and Unicode.
5. Test installer and uninstaller paths in a temporary HOME or isolated fixture. Ensure they never delete unrelated plugin content.
6. Review `git diff` and confirm no secrets, tokens, local paths, or machine-specific state were committed.

If a test cannot be run, state that explicitly instead of claiming it passed.

## Documentation maintenance

Keep `README.md` accurate for users and this file accurate for coding agents. Update installation instructions whenever the installer destination, Desktop plugin manifest, API contract, or plugin file layout changes.

## Critical recovery rule: files missing from a local checkout

The canonical implementation already exists on the GitHub default branch `main`.

Canonical files:
- `plugin.toml`
- `init.js`
- `install.sh`
- `uninstall.sh`

**Never recreate these files from scratch just because they are absent from the agent's current working tree. Never ask the user for permission to recreate an implementation that is already committed.**

If either `plugin.toml` or `init.js` is missing locally, diagnose a stale or incorrect checkout first:

```bash
git remote -v
git fetch origin main
git ls-tree --name-only origin/main
```

Confirm that the remote is `https://github.com/mariuszmarzec/opencode-copy-response.git` (or its SSH equivalent) and that `origin/main` contains both files.

If the working tree is clean, update it:

```bash
git switch main
git pull --ff-only origin main
```

If the working tree has local changes, do not overwrite or reset them. Inspect the changes, then restore only the missing files from the canonical branch:

```bash
git checkout origin/main -- plugin.toml init.js install.sh uninstall.sh
```

After recovery, inspect the real implementation and continue with `bash install.sh`. Do not replace it with a guessed API such as `api.on(...)`, `api.clipboard.write(...)`, or `api.notifications.show(...)`; those are not the API used by this repository.

The canonical implementation uses:
- `ctx.AddMenuItem({ menu: "session.message", ... })`
- `ctx.GetService("System")`
- `System.CopyText(message.text)`
- `ctx.GetService("Toast")`

If the remote cannot be reached, report the exact Git error. Do not label the canonical GitHub repository incomplete without checking `origin/main`.
