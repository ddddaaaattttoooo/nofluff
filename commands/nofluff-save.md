---
description: Save a tiny handoff note so you can /clear and continue cheaply.
allowed-tools: Write
---
Notes dir: !`bash "${CLAUDE_PLUGIN_ROOT}/scripts/notes-dir.sh" mk`
Write handoff.md in that dir. Max 120 words, fragments:
Goal / Done / Decisions / Files touched / Next step.
Overwrite old file. Reply only: "saved. run /clear".
