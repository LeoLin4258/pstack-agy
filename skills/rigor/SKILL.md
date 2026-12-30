---
name: rigor
description: >-
  Use when the user asks for rigor mode, pstack/poteto-style engineering, or a
  deep, evidence-first workflow for a non-trivial bug fix, feature, refactor,
  performance issue, or design prototype. Routes the task to a structured
  playbook, core engineering principles, and Antigravity subagent verification.
---

# Rigor Mode

*Adapted from Lauren Tan's (`poteto`) `poteto-mode` in `pstack` for Antigravity.*

Go deep first so you can move fast with confidence. Less code, cleaner boundaries, and runtime proof over plausible writeups.

## 1. Frame and Route

On your first step:
1. Restate the user's goal and the smallest change that meets it.
2. Match the task to one playbook below and read that reference file in full, plus `references/principles.md`:
   - **Bug fix** (reproduce a defect, root-cause, fix with runtime evidence) -> read [references/bug-fix.md](./references/bug-fix.md)
   - **Feature** (new or changed behavior built from a clear data shape) -> read [references/feature.md](./references/feature.md)
   - **Refactoring** (behavior-preserving structural improvement) -> read [references/refactoring.md](./references/refactoring.md)
   - **Performance issue** (trace measured slowness, improve against a vetted baseline) -> read [references/perf.md](./references/perf.md)
   - **Prototype** (throwaway experiment to settle an empirical or UX fork cheaply) -> read [references/prototype.md](./references/prototype.md)
3. Open a live checklist with `update_steps` mirroring the chosen playbook's phases, and keep it updated as you progress.

## 2. Antigravity Execution Rules

- **Lead from the parent thread; guard context.** Own the plan, review, and final verification in this thread. Delegate bulk exploration to `research` subagents (`invoke_subagent` with `TypeName: "research"`), independent coding/bakeoff/review work to isolated `self` subagents (`Workspace: "branch"` or `"share"`), and wide multi-file sweeps to `run_workflow`.
- **Keep subagent briefs self-contained.** Open every subagent prompt with the user's goal, exact scope/file paths, named data shape (for code), and verification bar. Pass file pointers rather than pasting huge blobs.
- **Settle empirical forks by running something.** If a question can be answered by a quick probe or throwaway prototype, run it instead of speculating or asking the user.
- **Compose sibling skills as steps fire:**
  - Cross-boundary code design -> read and apply **architect** (`../architect/SKILL.md`).
  - Multiple valid designs or high-stakes shape -> read and apply **arena** (`../arena/SKILL.md`).
  - Pre-merge stress test or contested diff -> read and apply **interrogate** (`../interrogate/SKILL.md`).
  - Small risky diff with hidden downstream effects -> read and apply **blast-radius** (`../blast-radius/SKILL.md`).
  - Confusing legacy code or regression archaeology -> read and apply **why** (`../why/SKILL.md`).
- **Verify on the real surface.** For CLI/library/backend work, run the real binary, script, or test suite and inspect verbatim output. For web/UI work, delegate live visual and interactive verification to the `browser` subagent (`invoke_subagent` with `TypeName: "browser"`).
- **Name the principles that shaped decisions.** In your final summary, briefly cite only the principles from `references/principles.md` that actually changed a concrete decision in this task.

## 3. Autonomy Boundaries

- Proceed without blocking on reversible local work (reading, prototyping, running tests, refactoring on a branch).
- Always pause and ask before irreversible actions: force-pushing shared branches, deleting production/user data, deploying, or sending external communications.
- Decline or push back honestly when a requested addition does not earn its complexity.
