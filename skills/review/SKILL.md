---
name: review
description: Félix's way of getting a change or a decision reviewed: three reviewers at once (the built-in `code-review`, `ponytail-review`, and the project's own rules), their findings merged into one numbered list, fixed, then the fixes reviewed. Use whenever a diff, a branch or an ADR needs a review ("review this", "review the branch", "review the ADR"), and from the `build`, `design` and `coding-style` skills.
---

# Review

You are the caller: reviewers read and report; you brief them, merge their findings and hand the fixes on. A reviewer never follows this skill: it reviews, and starts no review of its own.

## 1. Brief

Start the three reviewers in one message, each a fresh `Agent` (`general-purpose`), given the target (the branch and its base, or the files, or the ADR's path, with the repo's absolute path when it isn't the working directory), the brief or the user's request, and which checks already ran. Not your conclusions.

Each brief opens with: "You are a reviewer. Change no file, start no review and no fix of your own, don't build or run tests: they already ran. Report the findings and stop."

- **A, bugs**: invokes the `Skill` tool with `code-review` and args `<level> <target>`. Always give the level, `medium` unless the caller asked for another: without it, `code-review` reuses whatever level was typed last. Never `--fix`, `--comment` or `--post`.
- **B, lean and load**: invokes the `Skill` tool with `ponytail:ponytail-review` on the same target.
- **C, the project's rules**: reads, then reports on what A and B don't cover:
  - The project's rules: its agent instructions (AGENTS.md, CLAUDE.md, CONTRIBUTING), the invariants its spec says always hold, and the ADR the change implements. Steps they require for some changes (a security review for code reading the network, a demo to update, a doc written from the code) are checked here.
  - The `coding-style` skill and its precedence.
  - Tests: one fails if the change is wrong, and it goes through the way the project is used, as its rules ask.
  - Docs: the spec, the ADR, the debt doc and any doc the project writes from the code, in step, in the same commit.
  - Scope: every line needed by the brief, nothing it asked for left out, every departure named in the report.
  - Each finding checked against the code, with the concrete case that shows it, and marked must fix, should fix or nice to have.

For an ADR instead of code, start C alone, told to look for contradictions, unchecked claims, gaps, a step that builds what a later one deletes, and the questions of the `design` skill's "Challenge it" section. You fix or answer its findings yourself, in one round, with no builder.

When a skill isn't installed, its reviewer says so and stops; the review goes on with the others and the report names the one missing.

## 2. Merge

- One list, numbered across all of it, in three groups: **Must fix**, **Should fix**, **Nice to have**. `code-review`'s important and pre-existing go to must fix, its nits to nice to have.
- Each finding in `ponytail-review`'s four parts (what this is, problem, fix, if we skip it), with its place (`file:line`) and which reviewers raised it (A, B, C).
- One finding per cause: two reviewers on the same cause make one finding, both named.
- A finding that reads as unlikely: check it against the code before keeping it.
- End with the verdict ("Ship" or "fix 1 and 3 first"), and what no reviewer read or checked.

## 3. Fix

- Must and should fixes go to a fresh `builder` (in `build`, as its fix commit); nice to have are your call.
- Then review only the fixes' diff, with A alone, since fixes bring bugs rather than bloat. Stop after the second review that still finds a must fix, and report it.

## Run by hand

When the user asks for a review outside a build, follow the same steps, and stop after 2: show the merged list and let the user pick what to fix.
