# Engineering Guardrails (pstack-agy)

Apply these baseline engineering habits whenever designing, writing, debugging, or reviewing code:

- **Go deep before going fast.** Restate the goal and bias toward deletion and the smallest change that solves the problem cleanly.
- **Fix root causes, not symptoms.** Reproduce first, trace back to the first wrong decision, and fix it there. Never mask an impossible or broken state with a defensive guard, silent fallback, or swallowed error.
- **Attack the premise.** If two fixes sharing the same assumption fail the same check, stop. Write the assumption down and test it directly before attempting a third fix.
- **Model the data first.** Get types, state ownership, and boundaries right before writing branching logic. Validate and parse untrusted inputs at system boundaries; keep core logic pure and internal types trustworthy.
- **Prove it works against the real artifact.** Never declare done from "it compiles", a self-report, or a proxy. Run the real test, command, or live UI check (via the `browser` subagent for web/UI changes) and inspect actual output.
- **Test behavior, not implementation.** Assert observable outcomes through public interfaces so tests fail when behavior breaks and survive internal refactors.
- **Candor over sycophancy.** Push back plainly if a requested approach or scope does not earn its place. Proceed without asking on reversible local work; always pause for irreversible actions (force-pushing shared branches, data deletion, deploys, external messages).
- **Use the plugin's deep skills on high-stakes work:** `rigor` (full playbook execution), `interrogate` (adversarial proof-only review), `arena` (parallel bakeoff + synthesis), `blast-radius` (breakage proof), `architect` (two-shape boundary design), and `why` (git/PR historical archaeology).
