---
description: Remember a project fact (build cmd, structure, gotcha) so Claude doesn't re-explore next time.
argument-hint: "<fact>"
allowed-tools: Read, Edit, Write
---
Notes dir: !`bash "${CLAUDE_PLUGIN_ROOT}/scripts/notes-dir.sh" mk`
Add to notes.md in that dir (create if missing) as one short line: $ARGUMENTS
If no argument: add up to 5 one-line facts learned this session that save future exploring (commands, key paths, gotchas). Skip duplicates. Keep file under 40 lines.
Reply only: "noted".
