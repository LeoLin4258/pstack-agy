---
name: architect
description: >-
  Use when the user asks to "architect this", "design this", settle types,
  signatures, or module boundaries before coding, or before making a non-trivial
  change across function or module boundaries where jumping straight to code
  would lock in the wrong shape.
---

# Architect

*Adapted from Lauren Tan's (`poteto`) `architect` skill in `pstack` for Antigravity.*

Settle the data shape, types, ownership, and module boundaries *before* writing implementation logic — then stay grounded in that shape as the code fills in.

## Steps

1. **Trace every touched system.**
   - Inspect all callers, state owners, boundaries, and invariants the change touches. (Use a `research` subagent for broad read-only tracing to protect main context.)
   - Run `why` if existing structure has surprising constraints or legacy history.
2. **Name the domain structure before logic.**
   - Identify illegal states that types can eliminate, where data crosses system boundaries (parse/validate once at the edge; trust inside), and what state is shared across concurrent actors.
   - If workarounds have been piling up, redesign from first principles rather than bolting on another conditional branch.
3. **Sketch two genuinely different shapes.**
   - Present two concrete structural options (actual types, key function signatures, module ownership, and call flow — not hand-wavy boxes).
   - Compare them on:
     1. **Single owner per piece of state** (no synced booleans or split truth),
     2. **One clear way to perform each operation**,
     3. **Minimal caller knowledge & reader load** (fewest layers, smallest public surface),
     4. **Ease of deleting/evolving later**.
4. **Pick one — or escalate to `arena`.**
   - Recommend the cleaner shape with crisp tradeoffs.
   - If the design is large, contested, or has two strong competing directions whose differences only show up in real code, escalate to **arena** (`../arena/SKILL.md`) to compare real isolated implementations instead of theorizing.
5. **Confirm before locking in (if ambiguous).**
   - For irreversible public APIs, schema changes, or genuine product tradeoffs, align briefly before coding; for clean internal shapes with a clear winner, state the chosen shape and proceed.
