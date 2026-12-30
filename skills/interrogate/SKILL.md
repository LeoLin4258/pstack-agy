---
name: interrogate
description: >-
  Use when the user asks to "interrogate", adversarially review, stress-test,
  challenge, or try to break a diff, PR, implementation, or design. Spawns
  parallel isolated-workspace subagents to attack the change and keeps only
  findings proven by an executed reproduction.
---

# Interrogate (Adversarial Proof-Only Review)

*Adapted from Lauren Tan's (`poteto`) `interrogate` skill in `pstack` for Antigravity.*

Adversaries try to break a change or design. **A finding survives only when a real run proves it.** Report verified findings clearly — do **not** apply fixes unless the user asks afterward.

Open a checklist with `update_steps`: Frame -> Fan out adversaries -> Independently verify findings -> Report.

## 1. Frame

1. **Determine the scope:** use what the user named. Otherwise use the current git branch diff from its merge base with the base branch, plus any uncommitted working-tree changes.
2. **State the intent in your own words** from the user's message, commit messages, and PR/design context. Ask the user only if the intended behavior is genuinely ambiguous.
3. **Prepare a clean snapshot for adversaries:** if the scope includes uncommitted working-tree edits or untracked files, save them as a patch or reference list (e.g., via `git diff` into your scratch directory) so every isolated adversary tests the exact same code.

## 2. Fan Out Parallel Adversaries

Launch **3 parallel `self` subagents** in one turn using `invoke_subagent` with `TypeName: "self"` and `Workspace: "branch"` (or `"share"` if supported; if outside a git repo, give each adversary its own isolated scratch copy). Never let adversaries mutate the parent working tree.

Give all three the exact scope, the stated intent, instructions to apply any uncommitted patch inside their isolated workspace first, and **distinct orthogonal attack charters** so they probe different blind spots:

- **Adversary 1 (`Role: "Edge & State Adversary"`)**: Attack boundary values, null/empty/overflow inputs, invalid state transitions, partial failures, retries/idempotency, race conditions, and resource cleanup/teardown.
- **Adversary 2 (`Role: "Contract & Regression Adversary"`)**: Attack callers, downstream consumers, serialization/wire formats, backward compatibility, type vs. runtime mismatches, config/env edge cases, and subtle behavioral regressions beyond the diff.
- **Adversary 3 (`Role: "Intent & Security Adversary"`)**: Attack whether the change truly fulfills every requirement of the stated intent, silent failure modes, auth/permission boundaries, injection/path-handling bugs, and resource exhaustion.

Include this mandatory contract verbatim in every adversary prompt:

> Break this change inside your isolated workspace. Prove each finding with a run against the real code — a failing test, a minimal repro script, or an exact command output showing the wrong behavior. For a design or plan, build a minimal probe or prototype against the current tree. Keep all repro artifacts inside your own workspace.
>
> For each finding, report:
> 1. Title
> 2. Exact command to reproduce
> 3. Exact observed output
> 4. Expected output required by the intent
>
> **Omit anything you did not actually execute and prove.** That excludes style opinions, naming nits, structural preferences, and hypothetical risks that require some future change to trigger. Returning "no verified findings" is a valid and good outcome.

Wait for all adversaries to report back.

## 3. Independently Verify Every Finding

Do not trust subagent reports at face value. For every reported finding:
1. Re-run the exact reproduction command or script yourself against the real code (in a clean temp check or isolated workspace so you leave the user's working tree spotless).
2. **Keep** the finding only if:
   - The command actually reproduces the failure, **and**
   - The failure genuinely violates the stated intent (not a bogus assumption or contrived invalid harness).
3. **Drop** everything else and record why (unreproducible, didn't violate intent, style/unproven claim).
4. Merge duplicate findings from multiple adversaries that share the same root cause, crediting every adversary that caught it.

## 4. Output

Present a concise, high-signal report:
- **Intent**: your restated intent of the change.
- **Verified Findings**: for each surviving finding — title, exact repro command, verbatim failing output, how it breaks the intent, and which adversary/adversaries found it. Write **"No verified findings"** if none survive.
- **Dropped**: per adversary, count of dropped claims and brief reason.
