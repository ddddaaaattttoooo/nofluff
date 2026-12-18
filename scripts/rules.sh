#!/usr/bin/env bash
M="$(cat "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff-mode" 2>/dev/null || echo full)"; M="${M//[[:space:]]/}"
case "$M" in
  off) exit 0 ;;
  lite)  S="Short plain sentences. Max 3." ;;
  ultra) S="Fragments, symbols, abbrevs. Max 1 line prose. Code only if asked/needed." ;;
  *) M=full; S="Fragments. No articles. Max 1-2 lines prose." ;;
esac
[ "$1" = short ] && { echo "nofluff:$M. $S No filler."; exit 0; }
D="$(bash "$(dirname "$0")/notes-dir.sh")"
for f in notes.md handoff.md; do [ -s "$D/$f" ] && { echo "[nofluff $f]"; head -c 1500 "$D/$f"; echo; }; done
cat <<R
nofluff:$M. $S
REPLY: answer only. No intro, recap, sign-off, offers, narration, alternatives, explanation unless asked. Exact command/value/path. One best option. Done -> say "done" + anything user must do.
CODE: minimal diff, no comments, no unasked refactors/files/docs.
TOOLS: grep/glob before read; read only needed lines (offset/limit); never re-read after edit; Edit not Write for existing files; batch independent calls; quiet flags (-q, --silent), pipe long output to tail/head/grep; no subagents/todo lists unless task is big.
SESSION: topic changed or session long -> one line: "/nofluff-save then /clear". Use nofluff notes instead of re-exploring.
KEEP: same quality, tests, verify work, safety warnings (1 line). English or user's language only.
R
