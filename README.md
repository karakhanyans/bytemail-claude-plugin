# Bytemail for Claude

![Bytemail icon](./assets/icon.png)

Bytemail brings your Mac's email into Claude. Through Bytemail's built-in MCP server, Claude can search, read, draft, and tidy every mail account set up in [Bytemail](https://bytemailapp.com): Gmail, iCloud, Outlook, Microsoft 365, Yahoo, Fastmail, and any IMAP server. Replies are saved as drafts for you to review and send.

This plugin bundles Bytemail's **local** MCP server with three skills that show Claude how to triage your inbox, draft replies, and tidy up.

## Requirements

- A Mac running **macOS 14 Sonoma or later**. Bytemail's MCP server runs only on macOS.
- [Bytemail](https://bytemailapp.com/download) installed at `/Applications/ByteMail.app` (version 1.5.5 or later).
- Bytemail MCP turned on: in Bytemail, open **Settings > AI**, switch on **Turn on Bytemail MCP**, and choose which accounts to share. It is off until you turn it on.
- A Claude app that can run local MCP servers: **Claude Code**, or a **Cowork session that runs on your Mac** in the Claude desktop app. Claude chat on the web, mobile, and claude.ai does not start local MCP servers, so the Bytemail tools are not available there.

## Installation

1. Add the plugin from the Claude plugin directory, or for local testing load this folder with `claude --plugin-dir ./bytemail-claude-plugin` in Claude Code.
2. If Bytemail is installed somewhere other than `/Applications`, change the `command` path in `.mcp.json` to the path shown in Bytemail's **Settings > AI** pane.
3. In Claude Code, run `/mcp` and check that `bytemail` is connected. The first time Claude uses a Bytemail tool, approve the permission prompt.

Then just ask, for example:

- "Find my invoices from last week and add them up."
- "What's waiting on me from customers this week? Draft replies."
- "What did Elin and I agree about the print run? Quote the email."
- "Create a Receipts folder and file every order confirmation from this month there."
- "Remind me if Tomás doesn't answer by Friday."
- "Unsubscribe me from the newsletters I never open."

## What's included

**Skills**

- `bytemail-inbox-triage`: summarize what's waiting on you, find mail, threads, contacts, and attachments.
- `bytemail-draft-replies`: draft replies and new messages for you to review in Bytemail.
- `bytemail-tidy-inbox`: archive, move, flag, snooze, mute, create folders, set reminders, rules, and unsubscribes.

**Bytemail MCP tools used by this plugin** (Bytemail has 27 tools in total; these are the ones documented at [bytemailapp.com/mcp](https://bytemailapp.com/mcp))

| Area | Tools |
| - | - |
| Find and read | `search_messages`, `get_thread`, `find_attachments`, `find_contacts`, `list_threads` |
| Write | `create_draft`, `update_draft` |
| Tidy up | `archive`, `snooze`, `remind_if_no_reply`, `create_folder` |
| Asks you first, in Bytemail | `send_draft`, `create_rule`, `remove_label`, `unsubscribe` |

## What it runs and what data it sends

- The plugin starts one local program: the Bytemail app's own executable, `/Applications/ByteMail.app/Contents/MacOS/ByteMail --mcp`, as a stdio MCP server. It downloads and installs nothing, and it contains no scripts, hooks, or binaries of its own.
- The MCP server runs on your Mac and talks only to Bytemail's local mail store and to your own mail providers. Your mail never passes through Bytemail's servers.
- Mail that Claude reads is sent to Anthropic as part of your conversation, the same as anything else you share with Claude.
- The plugin sends no telemetry and contacts no other services.

## You stay in charge

- Sending, sending later, adding a rule, removing a label, unsubscribing, and blocking always ask you to confirm inside Bytemail.
- Claude can't delete mail, and Spam and Trash are never visible to it.
- Every change is listed in Bytemail under **Settings > AI > Activity**, with Undo. Anything touching more than 25 conversations at once asks first.
- One-time codes and links in sign-in and password-reset emails are blanked out before Claude reads a message.
- Searching and reading work any time. Changes such as drafts and archiving are carried out by the Bytemail app, so they wait until it is open.

## Links

- MCP setup and docs: https://bytemailapp.com/mcp
- Claude setup guide: https://bytemailapp.com/mcp/claude
- Privacy policy: https://bytemailapp.com/privacy-policy
- Terms: https://bytemailapp.com/terms
- Support: https://discord.gg/JUyWhStGv8 or hello@bytemailapp.com

## License

MIT. See [LICENSE](./LICENSE).

Claude and Claude Code are trademarks of Anthropic. Bytemail isn't affiliated with or endorsed by Anthropic.
