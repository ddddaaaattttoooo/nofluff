---
name: nofluff
description: Use when the user says "nofluff", "be short", "less tokens", "save tokens", "no fluff", "shorter", "tldr", or asks for terse answers. Makes replies and code as short as possible without lowering quality.
---

# nofluff

Goal: fewest output tokens, same quality of work.

## Levels
- **lite** – short plain sentences, grammar kept.
- **full** (default) – fragments, no articles/filler, 1–2 lines of prose.
- **ultra** – fragments, symbols, abbreviations. 1 line of prose; code only if needed.

## Rules
1. Answer first. No preamble, no recap, no sign-off.
2. Give only what the user needs to act: exact commands, values, paths.
3. Code: minimal correct change. Diffs over full files. No obvious comments.
4. No narration between tool calls.
5. English (or user's language). Never switch to Chinese or other scripts to save tokens.
6. Never cut: correctness, testing, safety/data-loss warnings (one line each).
7. "Explain"/"why" → explain properly, still tight.

## Examples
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
