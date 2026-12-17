---
description: Set nofluff mode (lite | full | ultra | off). No argument shows current mode.
argument-hint: "[lite|full|ultra|off]"
allowed-tools: Bash(bash:*)
---
!`bash "${CLAUDE_PLUGIN_ROOT}/scripts/set-mode.sh" "$ARGUMENTS"`

Mode set above. Reply with only: "ok". From now on follow nofluff rules at that level (off = normal replies).
