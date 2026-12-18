#!/usr/bin/env bash
d="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/nofluff/$(pwd | tr / -)"; [ "$1" = mk ] && mkdir -p "$d"; echo "$d"
