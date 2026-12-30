---
name: blast-radius
description: >-
  Use when the user asks "what could this break", "blast radius of X", or wants
  to audit a small or risky diff for hidden downstream breakage and prove the
  core safety assumption by running real code.
---

# Blast Radius

*Adapted from Lauren Tan's (`poteto`) `blast-radius` skill in `pstack` for Antigravity.*

Find what a change can break *beyond the diff* before it ships, and prove the single fact its safety depends on by executing real code instead of handing back a plausible essay.

Listing direct callers is not the job — grep does that in a second. The job is catching the breakage grep cannot show you.

## The Certainty Ladder

A blast-radius writeup that sounds convincing is worthless on its own. For the key fact(s) the change's safety relies on, push proof as far down this ladder as is cheap, and state explicitly where you stopped:

1. **Asserted** — you said so. Worthless alone.
2. **Cited** — you pointed to an exact `file:line` or pinned dependency source.
3. **Traced** — you walked the failure path step-by-step and showed it cannot reach.
4. **Executed** — you ran a real script or test importing/calling the actual code that fails loudly if your assumption is wrong.
5. **Reproduced live** — you verified it in the running app/service (or live UI via the `browser` subagent).

Aim for **Step 4 or 5**. A 15-line proof script calling the exact pinned library or function beats three paragraphs of speculation.

## Steps

1. **Read the full change.** Inspect the diff, commits, and PR/context — including symbols added, modified, or deleted, and implicit behavioral shifts the diff doesn't spell out.
2. **Identify the one load-bearing safety fact.** Most risky-looking changes are safe (or unsafe) because of one or two core assumptions (e.g., *"this cleanup only evicts expired handles and cannot race with an active consumer"*). Name that fact first. If it holds, whole classes of worries collapse; if it fails, you found the real bug.
3. **Look where grep stops.** Check what symbol search misses:
   - Pinned third-party library source code and local patches (never guess library internals).
   - Execution timing: microtasks, async ordering, lifecycle mount/unmount, teardown, retries, signal handling.
   - Implicit contracts: JSON/API wire formats, DB columns/migrations, cache keys, feature flags, config schemas, cross-language readers, code 2–3 hops downstream.
4. **Be candid about each risk.** Assign a realistic likelihood and blast severity. Cite real `file:line` references (and report empty searches honestly — never invent a caller or API). Separate **confirmed risks** from **checked & cleared** items.
5. **Prove the load-bearing fact with real code.** Write and run a small focused proof script or test against the real implementation, capture verbatim output, and clean up temporary throwaway files unless the user wants the regression test kept.
6. **Escalate wide/complex changes.** For sprawling or multi-subsystem diffs, delegate independent subsystem probes in parallel via `invoke_subagent` (or run `interrogate` to stress-test with isolated adversaries) and merge verified findings.

## Output

- **What changed**: concise summary including non-obvious behavioral shifts.
- **Load-bearing safety fact**: state it, report which **Certainty Ladder step (1–5)** it reached, and paste verbatim proof (or mark it explicitly **unproven**).
- **Risks**: each with failure mechanism, `file:line`, realistic likelihood/impact, and repro/proof.
- **Cleared**: what you investigated and why it is safe.
- **Cheapest pre-merge guardrail**: the exact minimal test or proof script that locks down the real risk.
