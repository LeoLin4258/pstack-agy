# Core Engineering Principles

*Distilled from Lauren Tan's (`poteto`) `pstack` principles.*

## Core

- **Laziness Protocol.** Bias toward deletion and the smallest change that solves the problem. Consolidate decisions behind one source of truth; fewer lines beat "elegant" boilerplate.
- **Foundational Thinking.** Get the data shape right before writing logic. Define core types early, trace access patterns, and choose structures that make downstream logic obvious. DRY the structure, not every line.
- **Redesign from First Principles.** When integrating a new requirement, don't bolt on workarounds. Ask what you would build from scratch if the requirement had been foundational on day one, then converge incrementally.
- **Attack the Premise.** When two or more fixes sharing one premise fail the same gate, stop. Write down the single sentence every failed fix assumed and test that premise directly before writing another fix.
- **Subtract Before You Add.** Sequence removal before construction. Delete dead code, collapse redundant validators, and strip orphan references first, then build on the simpler base.
- **Minimize Reader Load.** Guard two axes: layers between question and answer, and hidden/mutable state held in the reader's head. Collapse one-caller wrappers, shrink mutable scope (returns > locals > fields > module > global), and derive instead of sync.
- **Exhaust the Design Space.** For novel interactions or high-stakes architecture with no clear precedent, build 2–3 competing prototypes or candidates (`arena`) and compare side by side before committing.
- **Build the Lever.** For non-trivial edits, migrations, analyses, or checks, build the deterministic tool or script that executes or proves it instead of working by hand.

## Architecture

- **Model the Domain.** Encode domain invariants in a data structure instead of scattered conditionals — state machines over synced booleans, discriminated unions or registries over sprawling `if/else` chains. Keep boring local code when it's already clear and unlikely to grow.
- **Boundary Discipline.** Validate, narrow types, and handle errors strictly at system boundaries (CLI args, config, network, external APIs, DB). Inside, trust internal types and keep business logic in pure functions.
- **Type System Discipline.** Make illegal states unrepresentable, brand distinct semantic primitives, parse external data at boundaries, handle variants exhaustively, and derive types from authoritative schemas.
- **Make Operations Idempotent.** Design commands, migrations, and lifecycle steps to converge to the same end state across retries or partial prior runs.
- **Migrate Callers, Then Delete Legacy APIs.** Avoid leaving throwaway compatibility shims or parallel old/new paths when all callers are in scope — migrate callers and delete the old API in the same wave.
- **Separate Before Serializing Shared State.** When concurrent actors write to a shared file, branch, or object, eliminate the sharing first (give each actor its own isolated workspace/file/key and merge at read time). Serialize structurally only when a single writer is a true invariant.

## Verification & Meta

- **Prove It Works.** Verify against the real artifact (run the feature, read actual output, inspect the diff, drive live UI with the `browser` subagent). Proxies ("it compiles", self-reports, mtimes) never count.
- **Fix Root Causes.** Trace each symptom back to the first place the system went wrong. A defensive guard is a fix only when the state it handles is legitimate; otherwise it hides the real bug.
- **Sequence Verifiable Units.** Break multi-step work into small brackets: known-good state -> one change -> verify -> proceed. Order commits so the history proves itself (failing repro before fix; subtraction before reshape; baseline before optimization).
- **Test Behavior, Not Implementation.** Assert observable outcomes through public interfaces. Keep tests that fail when behavior breaks and survive internal refactors; delete tests pinned to mocks or private call order.
- **Explain the Number.** Before trusting or reporting any measurement (speedup, latency, eval score), name what limits it ("why not double?") and rule out errors, caching, untuned settings, or code that never ran.
- **Encode Lessons in Structure.** When you catch yourself repeating the same correction or writing more warning prose, encode the invariant as a type, lint rule, runtime assertion, or CI check instead.
