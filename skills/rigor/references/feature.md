# Playbook: Feature

**You own the design, decomposition, review, and verification.** Name the data shape first; build cleanly; prove it works end to end.

## Steps

1. **Trace the affected subsystem.**
   - Map callers, state owners, boundaries, and existing conventions. Use a `research` subagent for broad codebase surveys to protect parent context.
   - Run `why` if existing code has surprising constraints or legacy history.

2. **Settle the shape (`architect` or `arena`).**
   - Name the core data structures, types, and module boundaries before writing logic (**Foundational Thinking**, **Model the Domain**, **Boundary Discipline**).
   - If the change crosses a function or module boundary, apply `architect` (sketch 2 distinct shapes and pick the cleaner boundary).
   - If the implementation admits multiple materially different valid shapes (abstraction boundaries, concurrency model, complex UX/data flow), escalate to `arena` to compare parallel isolated implementations and synthesize the best parts.

3. **Plan parallel vs. sequential decomposition.**
   - Before editing, explicitly note:
     - **Blocking first steps** (shared types, schemas, or dead-code removal that must land first — **Subtract Before You Add**).
     - **Independent workstreams** (disjoint files/modules that can run in parallel via `invoke_subagent` with `Workspace: "share"` or `"branch"`, or `run_workflow`).
     - **Shared mutable state** (separate outputs first; serialize only for true invariants).
     - **Smallest safe unit** (if a single direct implementation is cleaner than fanning out, state why).

4. **Implement in verifiable slices.**
   - Build, check, and verify each small unit before advancing (**Sequence Verifiable Units**).
   - Keep business logic pure; isolate I/O and validation at boundaries; avoid speculative abstractions not demanded by real callers.
   - Write behavior-focused tests through the public interface (**Test Behavior, Not Implementation**).

5. **Verify on the real surface.**
   - Exercise the real feature end to end: real CLI/API calls, integration tests, or live UI interaction via the `browser` subagent.
   - Flag any inconclusive or partially verified path plainly.

6. **Stress-test high-stakes changes (`interrogate` / `blast-radius`).**
   - For non-trivial, risky, or contested diffs, run `interrogate` to try to break the implementation with run-proven repros before declaring ready.

## Final Report

Include:
- **Goal & summary** of what was built.
- **Design choices & tradeoffs** (table of alternatives if multiple shapes were evaluated).
- **Verification proof** (commands run, real outputs, or live UI checks).
- **Open decisions / follow-ups** (if any).
