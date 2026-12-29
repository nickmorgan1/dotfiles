---
name: empirical-research
description: Answer a question or test an idea with primary sources and real runs. Use when asked to research something, evaluate a new idea or tool, find out how a system behaves or why it is that way, diagnose a bug, or find what a change could break.
---

# Empirical Research

Settle the question with evidence you gathered. Read the code, run the thing, and report what happened.

## Workflow

1. **Frame it.** State the claim to settle and what result would prove it wrong. For an idea or request, read the project's `docs/principles.md` and `docs/goals.md` if they exist, and note which goal it serves and which principle it strains.
2. **Go to the source that owns the truth.**
   - How something behaves: code, configs, schemas, and tests, before docs.
   - How often something happens: live metrics and logs, with a time window and environment, before dashboards.
   - Why it is shaped this way: commits, PR discussions, and decision records. Mark your inferences as inferences.
   - External APIs and standards: the current official docs or spec, at the version in use.
   - Product or market claims: raw data and original documents.

   Follow a secondary source to the primary one and cite that. If you cannot reach it, mark the claim unverified.
3. **Run the cheapest test that could prove the claim wrong.** Use the real code or library in a throwaway script or branch. Show the command and its output. If nothing can be run, say so and why.
4. **Conclude.** For a question, answer it. For an idea, choose one: **adopt**, **adapt** (say what changes), **reject**, or **ask** (name the decision only the user can make).

When the reading is heavy and the host supports subagents, run it in a fresh read-only one.

## Bugs

1. Build the cheapest repeatable command that fails because of the bug: a focused test, a CLI or HTTP call, a browser script, or a replay. For a flake, loop it. For a regression, use `git bisect run`.
2. Confirm it fails for the right reason before changing production code, then use it to narrow the cause.
3. Make the smallest root-cause fix and rerun the command until it passes.
4. Keep a regression test when it is cheap and tests behavior. Otherwise report the command and output.

## What a change could break

1. Find the one fact the change is safe because of, and prove it by running real code.
2. Look where a symbol search stops: library source at the pinned version, timing and teardown, retries, wire formats, database columns, feature flags, and other languages reading the same data.
3. For a risky change, have a fresh reviewer try to break it. Rerun each failure they report, and keep only those that reproduce.
4. List confirmed risks with `path:line`, likelihood, and impact. List what you checked and cleared separately.

## Report

Reply in chat with:

- **Answer or verdict,** first.
- **Confidence:** High, Medium, or Low, with a one-line basis.
- **Findings:** each claim with its source, or the command and output.
- **Not checked:** gaps and anything unverified.

Save a note only when asked, or when the repo already has a `research/` or `notes/` directory. When the question came from a customer, add a summary they can read, without internal names, paths, links, or queries. Remove secrets and customer data from saved output.
