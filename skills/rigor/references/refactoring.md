# Playbook: Refactoring

**You own the behavior contract. The structure changes; observable behavior does not.**

If cleanup uncovers a real bug or missing feature, separate it out — ship the behavior-preserving structural change first against the pinned contract.

## Steps

1. **Pin the behavior contract first.**
   - Trace the affected subsystem to understand exact current behavior (including edge cases and error contracts).
   - Write or verify a characterization test, snapshot, or equivalence harness capturing current observable behavior *before* moving structure. Type checks and lint are **not** a behavior pin.

2. **Name the missing structure.**
   - Identify what structure eliminates branches, duplicated shape assumptions, or invalid states (**Model the Domain**).
   - Leave boring code alone when it is already clear and local. Never add indirection unless it deletes branches, removes invalid states, or measurably lowers reader load.

3. **Settle the target shape (`architect`).**
   - State what the types, module layout, and call graph should look like if built today (**Foundational Thinking**, **Redesign from First Principles**).
   - Run `architect` before crossing module boundaries.

4. **Subtract before you add.**
   - Delete dead code, collapse one-caller wrappers, drop redundant internal validators, and remove orphan references first (**Subtract Before You Add**).
   - Revert any speculative cleanup that doesn't directly serve the target shape (**Laziness Protocol**).

5. **Move in small, green steps.**
   - Keep the behavior pin green after every slice (**Sequence Verifiable Units**).
   - For API reshapes within the codebase, migrate every caller and delete the old API in the same wave — no leftover compatibility shims or parallel old/new paths (**Migrate Callers, Then Delete Legacy APIs**).
   - Spot-check renames across strings, configs, docs, and tests, not just AST symbols.

6. **Prove equivalence on the real artifact.**
   - Run the behavior pin and test suite. For larger reshapes, run an equivalence script diffing old vs. new outputs or smoke-test the real app surface (**Prove It Works**).

7. **Audit reader-load delta.**
   - Ask: can a new engineer answer "where does X come from?" and "what can change X?" faster than before (**Minimize Reader Load**)? If the diff does not reduce reader load somewhere, revert it.

## Final Report

Include:
- **Structure changed** (before vs. after shape).
- **Behavior pin & equivalence proof** (exact checks run and results).
- **Reader-load delta** (what got simpler, deleted, or collapsed) and anything reverted.
