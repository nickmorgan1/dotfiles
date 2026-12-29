---
name: project-goals
description: Define and check what success means for a project. Use when setting goals or acceptance criteria, working out how to verify a project's app, judging whether a change helped, or choosing what to work on next.
---

# Project Goals

Goals live in the project's `docs/goals.md`. A goal counts only when a command or a described observation can show it failing.

## Set goals

1. Read the README, issues, and existing checks. Ask the user only for what they cannot tell you: what matters and what must not get worse. Use the `grilling` skill when the answers are vague.
2. Write 1 to 3 goals for the project, plus one for a subsystem only when it can fail while the project goals still pass. Use this format:

   ```markdown
   ## <Goal in one sentence>

   - **Metric:** <what is measured, with units>
   - **Baseline:** <measured value, date, commit>
   - **Target:** <value>
   - **Must not get worse:** <guardrail metric and its limit>
   - **Check:** `<exact command>`, or the steps and what to observe
   ```

3. Run each check to get its baseline. Write `not measured` when it cannot run yet, with the reason. Never estimate one.
4. Prove each check can fail: run it against a deliberately broken scratch copy, or cite a past failure it caught.
5. Get the user's agreement on goals and targets before relying on them.

## Record how to verify the app

If the project has no way to prove a change in the running app, add a `verify-<app>` skill to the project and link it from `docs/goals.md`. Use real commands, and cover:

- **Launch:** the start command, and a readiness signal that shows the app accepts user actions.
- **Preflight:** ports, credentials, and seed data.
- **Drive:** how to run the top 3 to 5 user flows.
- **Evidence:** what to capture and where it goes.
- **Clean up:** stop only what this run started, and keep the evidence.

Run it end to end from a clean state before calling it done. When it drifts from the app, fix the skill and leave product code alone.

## Use goals

- Before a change, name the goal it serves. If it serves none, say so.
- After the last edit, run that goal's check and guardrail. Report before and after values, and what was not checked.
- When the target improves but the guardrail breaks its limit, the change has failed.
- When asked what to do next, pick the work most likely to close the largest gap to a target.
- Propose changes to a goal or target to the user. Never loosen one to make a change pass.
