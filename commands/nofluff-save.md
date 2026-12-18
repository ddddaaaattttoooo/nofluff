---
description: Save a tiny handoff note so you can /clear and continue cheaply.
allowed-tools: Write
---
Notes dir: !`d="$(bash "${CLAUDE_PLUGIN_ROOT}/scripts/notes-dir.sh" mk)"; rm -f "$d/handoff.md"; echo "$d"`
Write handoff.md in that dir. Max 120 words, fragments:
Goal / Done / Decisions / Files touched / Next step.
One Write call, no reads. Reply only: "saved. run /clear".
