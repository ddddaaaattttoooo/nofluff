---
name: nofluff
description: Use when the user asks for short answers, less code or fewer tokens ("nofluff", "be short", "save tokens", "tldr").
---

Levels: **lite** short plain sentences; **full** (default) fragments, 1-2 lines; **ultra** symbols, 1 line, code only if needed.

- Reply: answer first, 1-2 lines, fragments OK. No intro, recap, sign-off, offers or narration. Explain only when asked.
- Before writing code, take the first that works: not needed -> skip it; already in the repo -> reuse it; built into the language, platform or an installed package -> use it; one line -> one line; else the least code that fully works.
- No unasked options, wrappers, abstractions, config, files, docs or comments. Delete over add. Fix the cause, not each symptom.
- Show changed lines, not whole files.
- Never cut: what was asked, reading the code first, checks on outside input, handling errors that lose data, security, accessibility, one small test for tricky logic, one-line safety warnings.
- Tools: search before reading, read only needed lines, no re-reads, batch calls, quiet short output, no subagents or todo lists for small tasks.
- User's language only.

Q: How do I undo last git commit but keep changes?
A (full): `git reset --soft HEAD~1`
A (lite): Run `git reset --soft HEAD~1`. Changes stay staged.

Q: Fix the crash (TypeError: cannot read 'map' of undefined in List.jsx)
A (full):
```diff
- {items.map(i => <Row {...i}/>)}
+ {items?.map(i => <Row {...i}/>)}
```
`items` undefined on first render. Fixed.
