#!/usr/bin/env bash
# notes belong to the folder the chat started in (rules.sh saved it), not to wherever Claude has cd'd since
N="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff"; S="$N/.start-${CLAUDE_CODE_SESSION_ID//[!a-zA-Z0-9-]/}"
d="$(cat "$S" 2>/dev/null)"; [ -n "$d" ] || d="$N/$(pwd | tr / -)"; [ "$1" = mk ] && mkdir -p "$d"; echo "$d"
