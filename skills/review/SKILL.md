---
name: review
description: >-
  Reviews a change or a decision with three reviewers at once (bugs, lean and load, and the project's own rules), merges their findings into one numbered list, then gets them fixed. Use whenever a branch, a whole change or an ADR needs a full review ("review the branch", "full review", "review the ADR"), and from the `build`, `design` and `coding-style` skills.
---

# Review

You are the caller: reviewers read and report; you brief them, merge their findings and get them fixed. A reviewer never follows this skill: it reviews, and starts no review of its own.

## Rebase first

For a change you built, once it is committed and before its last full test run, so the tests and the review cover the code as it will merge. Not for an ADR, nor a review run by hand.

- Fetch, then rebase onto the target, the branch it will merge into: the one it was created from, or once a parent `feature-*` or `fix-*` branch is merged, that parent's own target. Take the remote's copy, unless there is none or a parent's local copy is newer. If the fetch fails, use the last known copy and say so.
- If the parent was rebased or squash-merged since, replay only the branch's own commits: `git rebase --onto <target> <last parent commit in the branch>`.
- Lose no work. Before, bring in any commit the branch's remote copy has and the local branch never had (`git reflog`). After, compare the branch's whole diff with the one it had (`git diff <old base> <old tip>` against `git diff <target> HEAD`), since a rebase drops edits made in a merge commit: every change is still there, or already in the target.
- If the two sides of a conflict contradict each other, abort and ask the user.
- Renumber an ADR or a migration whose number the target took meanwhile.
- The target is the review's base, even when there was nothing to rebase.
- Once per change: don't rebase again after the review's fixes.
- Report the rebase, the commits brought in from the remote copy, the conflicts you resolved, the commits' new hashes and, if the branch was already pushed, that its next push needs `--force-with-lease`.
- Skip the rebase, and say so, without a git repository or when the user asked to leave the change uncommitted.

## 1. Brief

Start the three reviewers in one message, each a fresh general-purpose subagent (**A** and **B** on **strong**, **C** on **standard**; in Claude Code: `opus`/`sonnet` at `medium`, in Antigravity: `pro`/`inherit`, otherwise the session model), given the target, the brief or the user's request, and which checks already ran. Not your conclusions. If the harness has no subagents, run the three passes yourself in order and note in the verdict that the review was not independent.

- The target: the branch and its base, with the repo's absolute path when it isn't the working directory. With no git history to diff (no repo, or edits not committed to a branch), the changed files' paths instead.
- Each brief opens with: "You are a reviewer. Change no file, start no review and no fix of your own, don't build or run tests: they already ran. Start from the diff and read only the callers, spec, rules or ADR needed to find and verify findings. Report the findings and stop." Then give it its reviewer's instructions below, fallback included.

The reviewers:

- **A, bugs**: if the `code-review` skill is installed, load and run it with `<level> <target>`. Always give the level (`medium` unless the caller asked for another, since `code-review` otherwise reuses whatever level was typed last), and never pass `--fix`, `--comment` or `--post`. Otherwise review the diff and its surrounding callers directly for bugs: logic errors, edge cases, off-by-ones, race conditions, stale caches or state, unhandled errors and regressions. Before reporting a finding, trace the execution path and drop anything callers, types or the framework already prevent; mark each remaining finding must fix, should fix or nice to have, and flag pre-existing bugs the diff didn't cause.
- **B, lean and load**: if `ponytail:ponytail-review` or `ponytail-review` is installed, load and run it on the same target. Otherwise review the diff and surrounding context for bloat and avoidable load: check each addition against what already exists in the repo, the standard library or platform, existing dependencies, or simpler code; flag dead code, premature abstractions and avoidable work on hot paths, without cutting validation, error handling, security or accessibility. Mark each finding must fix, should fix or nice to have, and flag pre-existing issues.
- **C, the project's rules**: reads, then reports on what A and B don't cover:
  - The project's rules: its agent instructions (AGENTS.md, CLAUDE.md, GEMINI.md, CONTRIBUTING), the invariants its spec says always hold, and the ADR the change implements. Steps they require for some kinds of change are checked here too.
  - The `coding-style` skill and its precedence.
  - Tests: one fails if the change is wrong, and it goes through the way the project is used, as its rules ask.
  - Docs: the spec, the ADR, the debt doc and any doc the project writes from the code, in step, in the same commit.
  - Scope: every line needed by the brief, nothing it asked for left out, every departure named in the report.
  - Each finding checked against the code, with the concrete case that shows it, and marked must fix, should fix or nice to have.

When an optional review skill isn't installed, the reviewer follows its fallback brief above and notes which skill was unavailable.

## For an ADR

Start C alone on **strong**, given the ADR's path, told to skip its code checks (style, tests, docs) and look instead for contradictions, unchecked claims, gaps, a plan step that builds what a later one deletes, and the questions of the `design` skill's section 4. You fix or answer its findings yourself, in one round.

## 2. Merge

- One list, numbered across all of it, in three groups: **Must fix**, **Should fix**, **Nice to have**. `code-review`'s important findings go to must fix and its nits to nice to have; fallback findings keep their severity. Pre-existing bugs the change didn't cause go to nice to have, and to the debt doc if they stay unfixed.
- Each finding in four parts: what this is, the problem (the concrete case), the fix, and what happens if we skip it. With its place (`file:line`) and which reviewers raised it (A, B, C).
- One finding per cause: two reviewers on the same cause make one finding, both named.
- A finding that reads as unlikely: check it against the code before keeping it.
- End with the verdict ("Ship" or "fix 1 and 3 first"), and what no reviewer read or checked.

## 3. Fix

- In `build`: must and should fixes go to a fresh `builder` (or you, without subagents), as a fix commit. Outside it, you fix them yourself, as `coding-style` says. Nice to have are your call.
- Then review only the fixes' diff, with A alone on **strong**, since fixes bring bugs rather than bloat. Its must fixes get one more fix round, the last: at most two fix rounds in all. What is still left after it:
  - A must fix: the review failed. Stop, put it first in the reply, and ask the user to pick: one more round, a fix by hand, or accepting it as debt.
  - A should fix: an entry in the debt doc (`coding-style`'s Debt), committed.
  - A nice to have: reported only.

## Run by hand

When the user asks for a review, follow 1 and 2, then stop after Merge: show the list and let the user pick what to fix.
