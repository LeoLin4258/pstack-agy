# Attribution & Upstream Notice

**pstack-agy** is an independent, unofficial community adaptation of **[pstack](https://github.com/cursor/plugins/tree/main/pstack)** for Google Antigravity.

## Original Work & Author

- **Original Project:** [pstack](https://github.com/cursor/plugins/tree/main/pstack) (part of [cursor/plugins](https://github.com/cursor/plugins))
- **Original Author:** **Lauren Tan** ([@poteto](https://x.com/poteto))
- **Original License:** MIT License (`Copyright (c) 2026 Lauren Tan`)

All core engineering philosophy, workflow designs, adversarial proof-only review mechanics (`interrogate`), parallel bakeoff synthesis (`arena`), certainty-ladder breakage proofs (`blast-radius`), record-first archaeology (`why`), two-shape boundary design (`architect`), playbooks, and anti-slop principles originate from Lauren Tan's `pstack`.

This project is **not affiliated with, sponsored by, or endorsed by Lauren Tan or Cursor**.

## What Was Adapted for Antigravity

To avoid context bloat and fit Antigravity's native customization architecture cleanly, this adaptation makes the following deliberate changes relative to upstream `pstack`:

| Upstream `pstack` (Cursor) | `pstack-agy` (Antigravity) |
| :--- | :--- |
| 60 skills (36 workflow skills + 24 standalone `principle-*` skills) | 6 focused top-level skills; principles and 5 core playbooks folded into `skills/rigor/references/` via progressive disclosure |
| Cursor `Task`, `poteto-agent`, and `~/.cursor/rules/pstack-models.mdc` | Antigravity native `invoke_subagent` (`TypeName: "self"` / `"research"`, isolated `Workspace: "branch"` / `"share"`), `run_workflow`, and `update_steps` |
| Cursor `control-ui` / `cursor-team-kit` UI verification | Antigravity built-in `browser` subagent |
| Multi-vendor model panel (`interrogate`) | 3 parallel isolated-workspace adversaries with distinct orthogonal attack charters (Edge & State, Contract & Regression, Intent & Security) + mandatory parent re-execution verification |
| Always-on model config rule | Minimal always-on `rules/AGENTS.md` scoped strictly to this plugin's lifecycle (disabling or uninstalling the plugin removes it immediately) |
| Cursor-specific skills (`setup-pstack`, `automate-me`, `benny` automations, `make-bot-ui`, `ketchup-video`, etc.) | Omitted to keep the bundle lean, portable, and Cursor-free |
