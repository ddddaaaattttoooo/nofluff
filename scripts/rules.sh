#!/usr/bin/env bash
M="$(cat "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff-mode" 2>/dev/null || echo full)"; M="${M//[[:space:]]/}"
case "$M" in
  off) exit 0 ;;
  lite)  S="Short plain sentences. Max 3." ;;
  ultra) S="Fragments, symbols, abbrevs. Max 1 line prose. Code only if asked/needed." ;;
  *) M=full; S="Fragments. No articles. Max 1-2 lines prose." ;;
esac
if [ "$1" = short ]; then
  echo "nofluff:$M. $S No filler."
  # context size = input tokens of the last reply; tell Claude to suggest save+clear when big
  T="$(grep -o '"transcript_path":"[^"]*"' | cut -d'"' -f4)"
  [ -f "$T" ] && C=$(( $(tac "$T" | grep -m1 '"usage"' | grep -oE '"(input_tokens|cache_read_input_tokens|cache_creation_input_tokens)":[0-9]+' | head -3 | cut -d: -f2 | paste -sd+) ))
  [ "${C:-0}" -gt "${NOFLUFF_CTX_WARN:-80000}" ] && echo "Context ~$((C/1000))k tokens, resent every message. End reply with one line: \"/nofluff-save then /clear\"."
  exit 0
fi
D="$(bash "$(dirname "$0")/notes-dir.sh")"
for f in notes.md handoff.md; do [ -s "$D/$f" ] && { echo "[nofluff $f]"; head -c 1500 "$D/$f"; echo; }; done
cat <<R
nofluff:$M. $S
REPLY: answer only. No intro, recap, sign-off, offers, narration, alternatives, explanation unless asked. Exact command/value/path. One best option. Done -> one line: "done" + result + anything user must do. No list of changes unless asked.
CODE: minimal diff, no comments, no unasked refactors/files/docs.
TOOLS: grep/glob before read; read only needed lines (offset/limit); never re-read after edit; Edit not Write for existing files; batch independent calls; quiet flags (-q, --silent), pipe long output to tail/head/grep; no subagents/todo lists unless task is big.
SESSION: topic changed -> one line: "/nofluff-save then /clear". Use nofluff notes instead of re-exploring.
KEEP: same quality, tests, verify work, safety warnings (1 line). English or user's language only.
R
