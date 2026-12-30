# Playbook: Prototype

**You own the design decision, not shippable code. The prototype is a throwaway instrument; the real build follows the Feature playbook.**

This is the one playbook where "smallest diff" and production-grade polish invert: optimize for speed of learning and empirical clarity, not clean abstractions.

## Steps

1. **Name the exact decision.**
   - State the specific fork the prototype exists to settle (layout, interaction feel, information density, timing, API ergonomics, or empirical runtime behavior).
   - If there is no open decision to settle, do not prototype — switch to the Feature playbook.

2. **Build throwaway in an isolated scratch directory.**
   - Keep prototype code completely separate from production source (e.g., a scratch directory or standalone script).
   - For UI/visual forks: use the lightest stack that renders the interaction accurately (single HTML/CSS/JS file or minimal dev server).
   - For behavioral/timing/API forks: write the smallest executable script that probes the real question.
   - Skip production abstractions, boilerplate, and test suites.

3. **Compare variants side by side (**Exhaust the Design Space**).**
   - Build 2–3 distinct competing directions — include at least one direction the user didn't explicitly ask for if the design space is open.
   - For visual/UI prototypes, expose all variants behind a single instant switcher (buttons or hotkeys) with clear labels.

4. **Observe on the real surface.**
   - For visual/UI decisions: launch and inspect every variant live with the `browser` subagent, exercising interactions and comparing screenshots.
   - For behavioral/timing decisions: run the script and capture actual timings, outputs, or traces. The observation *is* the proof.

5. **Deliver the decision, not the code.**
   - Present the variants explored, concrete observations/evidence, tradeoffs table, and a candid recommendation.
   - Explicitly state that the prototype is throwaway; once the user picks a direction, build the real implementation cleanly via `architect` / the Feature playbook.
