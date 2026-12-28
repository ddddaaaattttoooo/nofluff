<p align="center">
  <img src="assets/banner.svg" width="820" alt="nofluff: No bluff. No fluff.">
</p>

<p align="center">
A Claude Code plugin that cuts Claude's output tokens: short answers, small diffs, no filler.<br>
The work stays just as good. Only the padding goes.
</p>

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Install-plugin-FF4D2E?style=for-the-badge&logo=github&logoColor=white" alt="Install nofluff"></a>
  <a href="https://ko-fi.com/ddddaaaattttoooo"><img src="https://img.shields.io/badge/Support-on%20Ko--fi-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white" alt="Support nofluff on Ko-fi"></a>
  <a href="https://discord.gg/gr4uwUyYTG"><img alt="Join the Discord" src="https://img.shields.io/badge/Join-on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-1.4.0-161616?style=flat-square" alt="version 1.4.0">
  <img src="https://img.shields.io/badge/license-MIT-161616?style=flat-square" alt="MIT license">
  <img src="https://img.shields.io/badge/Claude%20Code-plugin-FF4D2E?style=flat-square" alt="Claude Code plugin">
</p>

---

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

- **Answer first.** No intro, recap, sign-off or "hope this helps".
- **One best option**, with the exact command, value or path.
- **Least code that works:** skips what isn't needed, reuses what's there, prefers built-ins, then writes the shortest full solution. Changed lines, not whole files.
- **Lean tool use:** targeted reads, no re-reads, batched calls, quiet command output, no needless subagents.
- **Never cuts what matters:** correctness, input checks, security, tests and safety warnings stay.
- **Your language.** English or whatever you write in. No switching languages to save tokens.

## Install

```
/plugin marketplace add ddddaaaattttoooo/nofluff
/plugin install nofluff@nofluff
```

Restart Claude Code. It starts on `full`.

## Modes

| Command | Style |
|---|---|
| `/nofluff lite` | Short plain sentences, three at most |
| `/nofluff full` | Fragments, no filler, 1–2 lines of prose *(default)* |
| `/nofluff ultra` | Symbols and abbreviations, one line of prose |
| `/nofluff off` | Normal Claude |
| `/nofluff` | Show the current mode |

The mode is saved in `~/.claude/nofluff-mode` and stays across sessions.

## Session savings

| Command | Does |
|---|---|
| `/nofluff-save` | Writes a tiny handoff note. Then `/clear` and keep going cheaply |
| `/nofluff-note <fact>` | Remembers a project fact (no fact: Claude picks up to 5) |
| `/nofluff-forget [all]` | Deletes the handoff (and notes with `all`) |

Notes live in `~/.claude/nofluff/<project>/`, never in your repo, and load at session start (1500 chars max each). Claude suggests `/nofluff-save` + `/clear` when the topic changes, or when the context passes 80k tokens (it's resent with every message, so this is what burns usage limits). Change the threshold with the `NOFLUFF_CTX_WARN` env var.

## Other AI tools

The rules are plain text, so they work anywhere that takes custom instructions (no `/nofluff` modes there).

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

Or one line installs it into every tool it finds (Codex, opencode, Gemini CLI, Antigravity, Windsurf). Keeps your existing rules. Run it again to update nofluff.

Linux / macOS:
```bash
curl -fsSL https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/install.sh | sh
```
Windows (PowerShell):
```powershell
irm https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/install.ps1 | iex
```

## How it works

| Part | Job |
|---|---|
| `SessionStart` hook | Loads the rules (about 250 tokens) |
| `UserPromptSubmit` hook | A one-line reminder of the current mode each turn, so long sessions don't drift |
| `nofluff` skill | Kicks in when you say "be short", "save tokens", "tldr" |
| `nofluff` output style | Same rules as an output style (`/output-style nofluff`) |

## Extra savings (optional)

In `~/.claude/settings.json`:

```json
{ "env": { "MAX_THINKING_TOKENS": "8000", "BASH_MAX_OUTPUT_LENGTH": "8000" } }
```

Also: `/compact` in long sessions, `/clear` between tasks.

## License

[MIT](LICENSE) © Dato Datukishvili
