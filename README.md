# pstack-agy

**A lean, Antigravity-native adaptation of [Lauren Tan's (`poteto`) `pstack`](https://github.com/cursor/plugins/tree/main/pstack) — rigorous, evidence-first engineering workflows packaged as a single cleanly removable Antigravity plugin.**

[中文说明 (README.zh-CN.md)](./README.zh-CN.md) · [Attribution & Upstream Notice](./NOTICE.md) · [MIT License](./LICENSE)

> **Credits & Origin**
>
> This project is an **independent, unofficial community port** of **[pstack](https://github.com/cursor/plugins/tree/main/pstack)**, originally created by **Lauren Tan ([@poteto](https://x.com/poteto))** and released under the MIT License in [cursor/plugins](https://github.com/cursor/plugins).
>
> The core philosophy (*"if you want to go fast, go deep first"*), engineering principles, playbooks, and adversarial/bakeoff workflows belong to the original `pstack`. `pstack-agy` distills and adapts them for **Google Antigravity**'s native primitives — isolated subagent workspaces (`branch` / `share`), `run_workflow`, built-in `browser` verification, and progressive disclosure — with zero Cursor dependencies.

---

## Why `pstack-agy`?

Upstream `pstack` ships **60 skills** and deeply integrates with Cursor-specific primitives (`pstack-models.mdc`, `poteto-agent`, `cursor-team-kit`, Cursor Automations, and Bugbot). Dropping it verbatim into Antigravity bloats the skill catalog and hits broken tool references.

`pstack-agy` takes the opposite approach:

- **6 high-signal skills instead of 60:** Keeps everyday context clean by folding the distilled engineering principles and 5 core playbooks into `skills/rigor/references/` (loaded only when needed).
- **100% Antigravity-native:** Replaces Cursor-only plumbing with Antigravity's `invoke_subagent` (isolated `branch`/`share` workspaces), `research` read-only subagents, `browser` live UI verification, `update_steps`, and `run_workflow`.
- **Turns spare compute into code quality:** Makes parallel isolated-workspace bakeoffs (`arena`) and proof-only adversarial review (`interrogate`) effortless first-class workflows.
- **Zero-residue install & uninstall:** Everything lives inside one self-contained plugin directory (`~/.gemini/config/plugins/pstack-agy/`). Toggle it off live in Antigravity's Plugins UI or uninstall cleanly with zero files left behind.

---

## What's Inside

```text
pstack-agy/
├── plugin.json                        # Antigravity plugin manifest
├── rules/AGENTS.md                    # Concise always-on anti-slop guardrails (active only while plugin is enabled)
├── assets/logo.svg                    # Plugin icon
├── skills/
│   ├── rigor/                         # Main engineering router (Antigravity port of poteto-mode)
│   │   ├── SKILL.md
│   │   └── references/
│   │       ├── principles.md          # 20 distilled core engineering principles from pstack
│   │       ├── bug-fix.md             # Repro -> binary-search root cause -> minimal fix -> real verification
│   │       ├── feature.md             # Data shape -> architect/arena -> verifiable slices -> live proof
│   │       ├── refactoring.md         # Behavior pin -> subtract before add -> equivalence proof -> reader-load delta
│   │       ├── perf.md                # Baseline trace -> performance mantras -> 7-point benchmark checklist
│   │       └── prototype.md           # Throwaway isolated experiments with side-by-side variant comparison
│   ├── interrogate/SKILL.md           # 3 parallel isolated-workspace adversaries; only run-proven failures survive
│   ├── arena/SKILL.md                 # N parallel isolated candidates + hidden rubric + blind judge + synthesis graft
│   ├── blast-radius/SKILL.md          # Beyond-grep breakage hunt + 5-step certainty ladder + live proof script
│   ├── architect/SKILL.md             # Two competing data/module shapes before writing cross-boundary code
│   └── why/SKILL.md                   # Cited historical rationale from git commits, blame, and PRs
├── scripts/
│   ├── install.sh                     # Clean install into ~/.gemini/config/plugins/pstack-agy
│   └── uninstall.sh                   # Clean removal of ~/.gemini/config/plugins/pstack-agy
├── LICENSE
└── NOTICE.md
```

### Always-on Guardrails (`rules/AGENTS.md`)

A compact ~15-line engineering floor active only while the plugin is enabled:
- Bias toward deletion and the smallest change that solves the goal.
- Fix root causes instead of masking illegal states with defensive guards.
- Stop and **attack the premise** if two fixes sharing one assumption fail the same check.
- Model types, ownership, and system boundaries before writing branching logic.
- Prove changes against the real artifact (tests, execution, live `browser` check) — never "it compiles".
- Test observable behavior through public interfaces, not internal implementation details.
- Candor over sycophancy; confirm irreversible actions only.

Want zero always-on rules and pure on-demand skills? Delete `rules/AGENTS.md` from your installed plugin copy.

---

## Installation

### Option 1: Install Script (macOS / Linux)

```bash
git clone https://github.com/LeoLin4258/pstack-agy.git
cd pstack-agy
./scripts/install.sh
```

This copies the plugin bundle cleanly into `~/.gemini/config/plugins/pstack-agy/` (without `.git`). Antigravity discovers it automatically on the next turn.

### Option 2: Manual Copy

Copy this repository (excluding `.git`) to:

- **macOS / Linux:** `~/.gemini/config/plugins/pstack-agy/`
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\pstack-agy\`

---

## Usage Examples

Just ask Antigravity naturally — progressive disclosure loads only the skill you invoke:

- **Deep engineering run (`rigor`):**
  > "Use `rigor` to investigate why scroll drifts every 750ms when idle. Repro first, root-cause it, fix, and prove it."
- **Adversarial proof-only review (`interrogate`):**
  > "Run `interrogate` on my current branch diff. Only report failures you actually prove with a run."
- **Parallel bakeoff (`arena`):**
  > "Throw this retry/queue redesign into the `arena` — compare 3 isolated implementations and synthesize the cleanest one."
- **Hidden breakage audit (`blast-radius`):**
  > "Check the `blast-radius` of this cache invalidation diff and prove the safety assumption with real code."
- **Boundary design (`architect`):**
  > "Let's `architect` the plugin state module before writing code — show me two competing shapes."
- **Codebase archaeology (`why`):**
  > "Use `why` to find out why this timeout was pinned to 4200ms in git history."

---

## Disabling or Cleanly Removing

- **Disable temporarily (live, zero restart):** Open **Customizations / Plugins** in Antigravity and toggle **pstack for Antigravity** off. All 6 skills and `rules/AGENTS.md` immediately deactivate.
- **Uninstall completely:** Click **Uninstall** in Antigravity's Plugins UI, or run:

```bash
./scripts/uninstall.sh
```

No files outside `~/.gemini/config/plugins/pstack-agy/` are ever modified.

---

## License

Released under the [MIT License](./LICENSE), preserving the original MIT copyright notice for **Lauren Tan** (`Copyright (c) 2026 Lauren Tan`, [pstack](https://github.com/cursor/plugins/tree/main/pstack)).
