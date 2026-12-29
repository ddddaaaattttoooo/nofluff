<p align="center">
  <img src="assets/logo.png" width="560" alt="nofluff">
</p>

<p align="center">
Straight answers from Claude, without the filler.<br>
Fewer tokens, less code, the same work.
</p>

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Install-plugin-FF4D2E?style=for-the-badge&logo=github&logoColor=white" alt="Install nofluff"></a>
  <a href="https://ko-fi.com/ddddaaaattttoooo"><img src="https://img.shields.io/badge/Support-on%20Ko--fi-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white" alt="Support nofluff on Ko-fi"></a>
  <a href="https://discord.gg/gr4uwUyYTG"><img alt="Join the Discord" src="https://img.shields.io/badge/Join-on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" /></a>
</p>

> **New:** nofluff has a new logo and a simpler page. The plugin works the same as before.

## Before / after

<table>
<tr><th>Normal</th><th>nofluff</th></tr>
<tr>
<td>

Great question! To undo your last commit while keeping your changes, you can use `git reset` with the `--soft` flag. Here's the command:

```
git reset --soft HEAD~1
```

This moves HEAD back one commit, and your changes stay staged. Let me know if you need anything else!

</td>
<td>

```
git reset --soft HEAD~1
```

</td>
</tr>
</table>

## What it does

- Answer first. No "Great question!", no recap, no "hope this helps".
- One option, the best one, with the exact command.
- The least code that works. It reuses what you already have before writing anything new.
- Reads less and prints less while it works, because that costs tokens too.
- It doesn't cut security, input checks, tests or warnings.

## Install

```
/plugin marketplace add ddddaaaattttoooo/nofluff
/plugin install nofluff@nofluff
```

Restart Claude Code and it's ready. It starts on `full`.

## Modes

| Command | Style |
|---|---|
| `/nofluff lite` | Short plain sentences, three at most |
| `/nofluff full` | Fragments, no filler, 1-2 lines of prose *(default)* |
| `/nofluff ultra` | Symbols and abbreviations, one line of prose |
| `/nofluff off` | Normal Claude |
| `/nofluff` | Show the current mode |

The mode is saved in `~/.claude/nofluff-mode` and stays across sessions.

## Long chats

| Command | Does |
|---|---|
| `/nofluff-save` | Writes a tiny handoff note. Then `/clear` and keep going cheaply |
| `/nofluff-note <fact>` | Remembers a project fact (no fact: Claude picks up to 5) |
| `/nofluff-forget [all]` | Deletes the handoff (and notes with `all`) |

Claude Code sends the whole chat again with every message, so long chats eat your limits. nofluff tells you when it's time to save and clear (80k tokens, change it with `NOFLUFF_CTX_WARN`). Notes stay in `~/.claude/nofluff/`, never in your repo.

## Other AI tools

It's just text, so it works anywhere. This puts it in every tool it finds (Codex, opencode, Gemini CLI, Antigravity, Windsurf) and keeps the rules you already have. Run it again to update.

Linux / macOS:
```bash
curl -fsSL https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/install.sh | sh
```
Windows (PowerShell):
```powershell
irm https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/install.ps1 | iex
```

<details>
<summary>Do it by hand, or use it in Cursor, Zed, Copilot or ChatGPT</summary>

| Tool | Copy | To (all projects) |
|---|---|---|
| Codex | [`rules/AGENTS.md`](rules/AGENTS.md) | `~/.codex/AGENTS.md` |
| opencode | [`rules/AGENTS.md`](rules/AGENTS.md) | `~/.config/opencode/AGENTS.md` |
| Gemini CLI | [`rules/AGENTS.md`](rules/AGENTS.md) | `~/.gemini/GEMINI.md` |
| Antigravity | [`rules/AGENTS.md`](rules/AGENTS.md) | `~/.gemini/AGENTS.md` |
| Windsurf | [`rules/AGENTS.md`](rules/AGENTS.md) | `~/.codeium/windsurf/memories/global_rules.md` |
| Cursor | [`rules/prompt.txt`](rules/prompt.txt) | Settings → Rules → User Rules |
| Zed, any other agent | [`rules/AGENTS.md`](rules/AGENTS.md) | `AGENTS.md` in your project |
| GitHub Copilot | [`rules/copilot-instructions.md`](rules/copilot-instructions.md) | `.github/copilot-instructions.md` in your project |
| ChatGPT and other chat apps | [`rules/prompt.txt`](rules/prompt.txt) | Custom instructions / system prompt |

</details>

## How it works

A hook loads the rules when you start Claude Code (about 250 tokens). Another one adds a one-line reminder to each message, so it doesn't forget halfway through a long chat. There is nothing else to it.

Want to save even more? Put this in `~/.claude/settings.json`:

```json
{ "env": { "MAX_THINKING_TOKENS": "8000", "BASH_MAX_OUTPUT_LENGTH": "8000" } }
```

## License

[MIT](LICENSE) © Dato Datukishvili (ddddaaaattttoooo)
