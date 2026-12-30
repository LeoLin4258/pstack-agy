# Playbook: Bug Fix

**You own this task: plan, isolate, review, verify.** Be scientific. Every shipped line must trace to runtime evidence. Speculative "belt-and-suspenders" guards that might help are hypotheses, not fixes — do not ship them. Revert any change whose hypothesis is refuted by evidence.

## Steps

1. **Reproduce on the matching surface.**
   - Reproduce the failure yourself first (CLI command, failing test, repro script, or live UI via the `browser` subagent).
   - If it does not reproduce directly, tighten conditions, synthesize the trigger, or add temporary instrumentation until it fires reliably.
   - Ask the user to reproduce only if a specific external surface is unreachable from your environment, and state why after pushing as far as you can.

2. **Binary-search the root cause.**
   - Form concrete candidate hypotheses (use `why` on affected files to check regression history and original intent).
   - Each pass, pick the split that eliminates the largest part of the remaining search space, collect runtime evidence (logs, assertions, debugger/probe output), and rule hypotheses out until one mechanism survives.
   - **Attack the Premise trigger:** If two fixes sharing the same assumption fail the same check, stop immediately, write down the shared assumption, and test it directly before writing another fix.
   - Confirm the surviving mechanism with runtime evidence before editing production code.

3. **Write a focused failing check (when practical).**
   - If a cheap, deterministic local test path exists, write the smallest regression test asserting the intended observable behavior (**Test Behavior, Not Implementation**) and run it to confirm it fails for the exact bug reason.
   - Skip adding a test only if testing would require brittle mocks, heavy infra, or non-deterministic fixtures; in that case use the closest executable repro script instead. Prefer no new test over a bad test.

4. **Plan and apply the smallest root-cause fix.**
   - If the fix crosses a function or module boundary, apply `architect` first.
   - Fix the fault where the system first went wrong — not where the symptom surfaced. Check for sibling instances of the same fault pattern.
   - Keep the diff minimal (**Laziness Protocol**). Remove any temporary debugging instrumentation.

5. **Verify on the original surface.**
   - Re-run the exact reproduction from Step 1 and confirm it passes.
   - Run the relevant existing test suite and type/lint checks.
   - "Inconclusive", "it compiles", or wrong-surface checks do not pass.

6. **Order commits cleanly (when committing).**
   - Sequence verifiable units: failing repro/test first, fix on top — or one atomic, clearly scoped commit with verbatim before/after proof in the description.

## Final Report

Include:
- **What was broken** and **root cause** (the first wrong decision).
- **The fix** (and any rejected hypotheses reverted along the way).
- **Verification proof**: paste the failing-before and passing-after command output verbatim (or browser verification evidence).
