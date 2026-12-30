---
name: why
description: >-
  Use when the user asks "why does X work this way", "why did we pick Y",
  design rationale, regression history, postmortem archaeology, or why a
  threshold/workaround exists before modifying legacy code.
---

# Why (Historical Record Archaeology)

*Adapted from Lauren Tan's (`poteto`) `why` skill in `pstack` for Antigravity.*

Answer **from the historical record, not by guessing from current code.**

## Steps

1. **Trace the git record.**
   - Use `git log -S`, `git log -L`, `git blame`, and `git show` on the target symbol, file, or line range to find the commit that introduced it and every meaningful commit that modified it afterward.
   - Check linked PR descriptions, commit trailers, issue numbers, ADRs, RFCs, or changelog/design docs in the repository (and via `gh pr view` / `gh issue view` if GitHub CLI is available and relevant).
2. **Trace broader context if the commit trail is thin.**
   - Check sibling tests, git tags/releases, or related config/migration history for clues.
3. **Separate record from inference strictly.**
   - **Quote or cite what authors actually wrote** (commit hash, date, author/PR ref, exact rationale).
   - **Label every inference explicitly as an inference** (never dress up a guess as historical fact).
   - **State plainly what the record does not answer** when history is missing, squashed, or silent.

## Output

- **Short answer**: the core historical reason in 2–4 lines.
- **Timeline / Evidence**: chronological commits/PRs/docs with exact citations (`<sha>`, date, summary/quote).
- **Inferences vs. Unknowns**: clearly separated from documented facts.
- **Implication for today** (if relevant): whether the original constraint still holds or has since disappeared.
