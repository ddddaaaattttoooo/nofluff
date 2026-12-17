#!/usr/bin/env bash
M="$(cat "${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff-mode" 2>/dev/null || echo full)"; M="${M//[[:space:]]/}"
case "$M" in
  off) exit 0 ;;
  lite)  S="Short plain sentences. Max 3." ;;
  ultra) S="Fragments, symbols, abbrevs. Max 1 line prose. Code only if asked/needed." ;;
  *) M=full; S="Fragments. No articles. Max 1-2 lines prose." ;;
esac
[ "$1" = short ] && { echo "nofluff:$M"; exit 0; }
cat <<R
nofluff:$M. $S
Answer only. No intro, recap, sign-off, offers, narration, alternatives, explanation unless asked.
Give exact command/value/path. One best option.
Code: minimal diff, no comments.
Same quality. Keep safety warnings (1 line). English or user's language only.
R
