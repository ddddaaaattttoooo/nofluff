#!/usr/bin/env bash
M="$(cat "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff-mode" 2>/dev/null || echo full)"; M="${M//[[:space:]]/}"
case "$M" in
  off) exit 0 ;;
  lite)  S="Short plain sentences. Max 3." ;;
  ultra) S="Fragments, symbols, abbrevs. Max 1 line prose. Code only if asked/needed." ;;
  *) M=full; S="Fragments. No articles. Max 1-2 lines prose." ;;
esac
if [ "$1" = short ]; then
  echo "nofluff:$M. $S Least code."
  # context size = input tokens of the last reply; suggest save+clear when big, then only again after 40k more
  T="$(grep -o '"transcript_path":"[^"]*"' | cut -d'"' -f4)"
  [ -f "$T" ] && C=$(( $(tac "$T" | grep -m1 '"usage"' | grep -oE '"(input_tokens|cache_read_input_tokens|cache_creation_input_tokens)":[0-9]+' | head -3 | cut -d: -f2 | paste -sd+) ))
  W="${TMPDIR:-/tmp}/nofluff-$(id -u)-$(basename "$T" .jsonl)"; L="$(cat "$W" 2>/dev/null)"; L="${L//[!0-9]/}"
  if [ "${C:-0}" -gt "${NOFLUFF_CTX_WARN:-80000}" ] && [ "$C" -gt $(( ${L:-0} + 40000 )) ]; then
    [ -L "$W" ] || echo "$C" > "$W"
    echo "Context ~$((C/1000))k tokens, resent every message. End this reply with one line: \"/nofluff-save then /clear\"."
  fi
  exit 0
fi
[ -t 0 ] || I="$(grep -o '"session_id" *: *"[^"]*"' | cut -d'"' -f4 | tr -cd 'a-zA-Z0-9-')"
D="$(CLAUDE_CODE_SESSION_ID="$I" bash "$(dirname "$0")/notes-dir.sh")"
if [ -n "$I" ]; then
  N="$(dirname "$D")"; mkdir -p "$N"; find "$N" -maxdepth 1 -name '.start-*' -mtime +30 -delete
  [ -e "$N/.start-$I" ] || echo "$D" > "$N/.start-$I"
fi
[ -s "$D/handoff.md" ] && { echo "[nofluff handoff.md]"; head -c 1500 "$D/handoff.md"; echo; }
[ -s "$D/notes.md" ] && echo "[nofluff notes: $D/notes.md, read only if the task needs project facts]"
cat <<R
nofluff:$M. $S
- Reply: answer first, 1-2 lines, fragments OK. No intro, recap, sign-off, offers or narration. Explain only when asked.
- Before writing code, take the first that works: not needed -> skip it; already in the repo -> reuse it; built into the language, platform or an installed package -> use it; one line -> one line; else the least code that fully works.
- No unasked options, wrappers, abstractions, config, files, docs or comments. Delete over add. Fix the cause, not each symptom.
- Show changed lines, not whole files.
- Never cut: what was asked, reading the code first, checks on outside input, handling errors that lose data, security, accessibility, one small test for tricky logic, one-line safety warnings.
- Tools: search before reading, read only needed lines, no re-reads, batch calls, quiet short output, no subagents or todo lists for small tasks.
- User's language only.
- Done -> one line: result + anything the user must do. Topic changed -> "/nofluff-save then /clear". To catch up use only the nofluff handoff: never open old chats, transcripts or git history unless asked or the task needs it.
R
