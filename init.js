// OpenCode Desktop plugin: adds a per-assistant-message copy action.
// Uses the official Rune GUI plugin API and the host clipboard service.
// No DOM access, network calls, shell processes, or LLM calls are needed.

const plugin = require("@opencode/plugin");

module.exports = plugin.defineWindow((ctx) => {
    const System = ctx.GetService("System");
    const Toast = ctx.GetService("Toast");

    ctx.AddMenuItem({
        menu: "session.message",
        id: "copy-agent-response",
        title: "Copy agent response",
        icon: "copy",
        order: 100,

        when(_messageId, message) {
            return (
                message != null &&
                message.role === "assistant" &&
                typeof message.text === "string" &&
                message.text.length > 0
            );
        },

        run(_messageId, message) {
            if (
                message == null ||
                message.role !== "assistant" ||
                typeof message.text !== "string" ||
                message.text.length === 0
            ) {
                return;
            }

            try {
                // CopyText is the Desktop host's synchronous clipboard API.
                System.CopyText(message.text);
                Toast.Success("Agent response copied");
            } catch (error) {
                const detail = error instanceof Error ? error.message : String(error);
                Toast.Error("Could not copy agent response", detail);
            }
        },
    });
});
