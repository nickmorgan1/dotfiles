---
name: design-principles
description: Default principles for decisions the request leaves open. Use when choosing between designs or fixes, setting scope, deciding how much proof is enough, reviewing a change or a codebase, or extracting principles from past work.
---

# Design Principles

Use these to make decisions without asking. Read the project's `docs/principles.md` first if it exists; it wins where the two differ.

1. **Climb the proof ladder.** When speed conflicts with proof, take the strongest proof that is still cheap, and say which rung you stopped on: (1) you said so, (2) you cited the line, (3) you walked the failure path and it cannot happen, (4) you ran the real code, (5) you reproduced it in the running app.
2. **Only proven findings count.** When completeness conflicts with certainty, report fewer findings. Drop what neither a run nor the code supports. "No findings" is a valid result.
3. **Reproduce before you fix.** When a fix looks obvious but nothing has failed in front of you, build the failing check first. The same check passing is what proves the fix.
4. **Go to the source that owns the truth.** When sources disagree, running code beats docs, live metrics beat dashboards, and what the author wrote beats your inference. Report the drift.
5. **Put a lot behind a small interface.** When a small interface conflicts with a simple implementation, keep the interface small. If deleting a module makes complexity vanish, delete it; if the complexity would scatter across callers, keep it. Test through the interface. Add a seam only when two real things vary across it.
6. **Enforce mechanically.** When a mistake recurs, prefer a check to a written rule: structure first, then types or lint, then a test that fails on the old behavior, then prose. Delete the prose a check replaces, and keep project-specific rules in that project.
7. **Code over comments.** When code needs explaining, reshape the code. Comment only a non-obvious why that code cannot express.
8. **Use fresh eyes.** When you wrote it, have a reviewer in a fresh context try to break it. Give them the change and its intent, not your reasoning.

## Applying them

- When two principles conflict, choose the option that is easier to undo and name the trade-off in one line.
- When none covers the decision, make the call if it can be undone, and say that no principle covered it. That gap is a candidate for a new one.
- When reviewing, name the principle a finding breaks, the `path:line`, and the smallest fix.

To propose principles from a project's history, follow [EXTRACTING.md](EXTRACTING.md).
