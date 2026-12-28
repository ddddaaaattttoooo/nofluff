#!/bin/sh
# nofluff rules installer for Linux + macOS
set -eu
U=https://raw.githubusercontent.com/ddddaaaattttoooo/nofluff/main/rules/AGENTS.md
H=$HOME

fetch() {
  if command -v curl >/dev/null 2>&1; then curl -fsSL "$U"
  elif command -v wget >/dev/null 2>&1; then wget -qO- "$U"
  else echo "need curl or wget" >&2; exit 1; fi
}

RULES=$(fetch)
n=0

add() { # name, detect dir, detect cmd, target file
  if [ -d "$2" ] || { [ -n "$3" ] && command -v "$3" >/dev/null 2>&1; }; then
    mkdir -p "$(dirname "$4")"
    was=added
    if [ -f "$4" ] && grep -q '^# nofluff' "$4"; then
      if ! awk '/^# nofluff/{on=1} on&&(/^<!-- \/nofluff -->/||/^- English or the user.s language\./){ok=1} END{exit !ok}' "$4"; then
        echo "skip  $1 (its nofluff text was edited: $4)"; n=$((n+1)); return
      fi
      rest=$(awk '/^# nofluff/&&!done{on=1} !on{print} on&&(/^<!-- \/nofluff -->/||/^- English or the user.s language\./){on=0;done=1}' "$4")
      printf '%s' "$rest" > "$4"; was=updated
    fi
    [ -s "$4" ] && printf '\n\n' >> "$4"
    printf '%s\n' "$RULES" >> "$4"
    echo "$was $1 -> $4"
    n=$((n+1))
  fi
}

add Codex       "$H/.codex"              codex    "$H/.codex/AGENTS.md"
add opencode    "$H/.config/opencode"    opencode "$H/.config/opencode/AGENTS.md"
add "Gemini CLI" "$H/.gemini"            gemini   "$H/.gemini/GEMINI.md"
add Antigravity "$H/.gemini/antigravity" ""       "$H/.gemini/AGENTS.md"
add Windsurf    "$H/.codeium/windsurf"   ""       "$H/.codeium/windsurf/memories/global_rules.md"

[ "$n" -eq 0 ] && echo "no supported AI tools found"
echo
echo "Claude Code: /plugin marketplace add ddddaaaattttoooo/nofluff  then  /plugin install nofluff@nofluff"
echo "Cursor: paste rules/prompt.txt into Settings -> Rules -> User Rules"
echo "Start a new chat in each tool to load the rules."
