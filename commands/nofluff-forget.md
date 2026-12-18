---
description: Delete nofluff handoff (and notes with "all").
argument-hint: "[all]"
---
!`d="$(bash "${CLAUDE_PLUGIN_ROOT}/scripts/notes-dir.sh")"; rm -f "$d/handoff.md"; [ "$ARGUMENTS" = all ] && rm -f "$d/notes.md"; echo cleared`
Reply only: "ok".
