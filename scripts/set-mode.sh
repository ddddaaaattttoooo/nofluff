#!/usr/bin/env bash
DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"; mkdir -p "$DIR"
case "$1" in
  lite|full|ultra|off) echo "$1" > "$DIR/nofluff-mode"; echo "nofluff: $1" ;;
  "") echo "nofluff: $(cat "$DIR/nofluff-mode" 2>/dev/null || echo full)" ;;
  *) echo "usage: /nofluff [lite|full|ultra|off]"; exit 1 ;;
esac
