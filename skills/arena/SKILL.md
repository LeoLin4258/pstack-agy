---
name: arena
description: >-
  Use when the user asks to "arena this", run a bakeoff, compare competing
  implementations in parallel, or synthesize the best solution from multiple
  candidates for a non-trivial feature, architecture, refactor, or algorithm.
---

# Arena (Parallel Bakeoff & Synthesis)

*Adapted from Lauren Tan's (`poteto`) `arena` skill in `pstack` for Antigravity.*

Spawn N parallel candidates in isolated workspaces on the same contract, judge them against a rubric, pick the strongest base, graft the best ideas from the losers from first principles, and verify the synthesized result.

Open a live checklist with `update_steps`: Frame -> Fan out -> Blind judge -> Pick base -> Graft -> Verify.

## Phase A: Frame

Every candidate receives the same prompt, so the prompt is the contract.

1. **State the target artifact** each candidate must produce (files, interface, behavior, constraints).
2. **Derive the rubric**: 3–6 concrete, gradeable criteria for what success looks like on *this* task (e.g., invariant safety, API ergonomics, failure handling, minimal reader load, performance, testability).
   - **Keep the rubric hidden from candidates.** Candidates see only the task contract and shared context pointers; the rubric is used for judging in Phases C and D.
3. **Decide candidate count** (default **3**; use 2 for narrow choices):
   - Give each candidate its own isolated workspace via `invoke_subagent` with `TypeName: "self"` and `Workspace: "branch"` (or separate `/tmp/arena-<slug>/candidate-<n>/` directories when outside a git repo). Never let candidates write to shared state.
   - If the design space is wide open, you may optionally assign each candidate a brief architectural lean (e.g., minimal/direct vs. domain-modeled vs. functional/pure) while keeping the functional contract identical.

## Phase B: Fan Out

Launch all N candidates in parallel in a single turn via `invoke_subagent` (`TypeName: "self"`, `Workspace: "branch"`).

Each candidate brief includes:
- The user's goal and exact task contract.
- File pointers to shared grounding (never paste giant blobs).
- Instructions to produce the complete working artifact in its isolated workspace, run local verification, and return:
  1. The path/diff summary of its implementation,
  2. Its verification output, and
  3. A brief rationale naming the alternatives it considered and rejected.

If a candidate fails or drops out, proceed with N-1 and note the dropout.

## Phase C: Blind Judge

After all Phase B candidates complete, stage or point to anonymized snapshots (`candidate-1`, `candidate-2`, `candidate-3`) and launch **1 read-only judge** via `invoke_subagent` (`TypeName: "research"`, `Workspace: "inherit"`).

Give the judge:
- The task contract,
- The Phase A rubric, and
- The anonymized candidate paths/diffs (without revealing which approach you prefer).

Ask the judge to score every candidate criterion-by-criterion with concrete file/line citations and recommend a base candidate plus any standout ideas worth porting from the others.

## Phase D: Pick a Base

Read every candidate end to end yourself before deciding. Score each against the rubric criterion-by-criterion — never on vague holistic feel — and compare against the judge's scorecard:
- **Agreement** confirms the pick.
- **Disagreement** means either you or the judge is biased or a criterion was ambiguous — inspect the specific disputed code paths before deciding.

Prefer the base that a future maintainer can extend most easily without breaking invariants. On a tie, prefer the cleaner boundary and smaller API (**Laziness Protocol**).

## Phase E: Graft

Inspect each losing candidate once more for specific strengths worth porting into the base (typically 1–2 focused ideas per candidate, not bulk merging):
- Fold each graft in by hand from first principles so the final code reads as **one coherent mental model** — never stitch together mismatched styles.
- **Strong convergence**: if candidates independently converged on the same shape, note that agreement and ship the consensus shape without forced grafting.
- **Wild divergence**: if candidates solved completely different problems, Phase A was underspecified — clarify the contract and re-run instead of averaging incompatible designs.

## Phase F: Verify

Land the synthesized implementation into the active workspace and verify it against the real artifact (tests, build, real execution, or `browser` subagent for UI).
- If verification exposes a flaw the arena missed, check whether a losing candidate already solved it (return to Phase E) or whether the Phase A contract missed a constraint (reframe). Never paper over a failed check.

## Output

Deliver the synthesized implementation alongside a concise synthesis note:
- **Rubric & scorecard** (concise table comparing candidates).
- **Chosen base & judge comparison** (where you agreed or diverged, and why).
- **Grafts applied** (each borrowed idea + source candidate) and **what was rejected**.
- **Dropouts / convergence notes** and **verbatim verification proof**.
