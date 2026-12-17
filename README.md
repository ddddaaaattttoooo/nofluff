# nofluff

Claude Code plugin. Fewer output tokens. Same quality.

<p align="center">
  <a href="#install"><img src="https://img.shields.io/badge/Install-plugin-222222?style=for-the-badge&logo=github&logoColor=white" alt="Install nofluff"></a>
  <a href="https://ko-fi.com/ddddaaaattttoooo"><img src="https://img.shields.io/badge/Support-on%20Ko--fi-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white" alt="Support nofluff on Ko-fi"></a>
  <a href="https://discord.gg/gr4uwUyYTG"><img alt="Join the Discord" src="https://img.shields.io/badge/Join-on%20Discord-5865F2?style=for-the-badge&logo=discord&logoColor=white" /></a>
</p>

- Answer first. No preamble, no recap, no "hope this helps".
- Short code: diffs, not whole files.
- Safety warnings always kept.
- English or your own language. No language-switching tricks.

## Install
```
/plugin marketplace add ddddaaaattttoooo/nofluff
/plugin install nofluff@nofluff
```
Restart Claude Code. On by default (`full`).

## Modes
```
/nofluff lite    # short, normal grammar
/nofluff full    # fragments, no filler (default)
/nofluff ultra   # symbols, 1 line
/nofluff off     # normal Claude
/nofluff         # show mode
```

## Example
**Normal:** "Great question! To undo your last commit while keeping your changes, you can use git reset with the soft flag. Here's the command: ... This will move HEAD back one commit ... Let me know if you need anything else!"

**nofluff:** `git reset --soft HEAD~1`

## How it works
- `SessionStart` hook loads the rules.
- `UserPromptSubmit` hook adds a one-line reminder each turn (~3 tokens) so it doesn't drift.
- Mode saved in `~/.claude/nofluff-mode`.
- Also ships a `nofluff` skill and output style (`/output-style nofluff`).

## License
MIT
