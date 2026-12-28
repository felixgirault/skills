---
name: rebase
description: >-
  Rebases a branch onto the branch it will merge into, without losing work. Use whenever a branch needs rebasing ("rebase the branch", "bring it up to date with main"), from the `build` and `coding-style` skills before a change's review, and from the `land` skill.
---

# Rebase

- Before a change's review: rebase once it is committed and before its last full test run, so both cover the code as it will merge. Don't rebase again after the review's fixes.
- In a project with a merge queue (`pull-request` skill), don't rebase before a review: the `land` skill does it once, as the change lands. One it sent back is rebased first.
- When the user asks for a rebase: do it whatever ran before, then run the full suite and report. It starts no review.
- Without a git repository, or when the user asked to leave the change uncommitted: skip it, and say so.

## Target

- Fetch. If that fails, use the last known remote copy and say so.
- The target is the branch this one was created from or, once a parent `feature-*` or `fix-*` branch is merged, that parent's own target.
- Use its remote copy (`origin/main`), or the local one when there is no remote or it has commits the remote lacks. If each has commits the other lacks, take the one that is a rebased version of the other, else ask the user.

## Rebase

- First, bring in the work only the branch's remote copy has: `git log --cherry-pick --right-only <branch>...origin/<branch> --not <target>`, minus commits reachable from the branch's `git reflog`, which it dropped on purpose. If the remote copy is a rebased version of the branch, start from it and bring in only the local commits it lacks.
- Rebase onto the target. If the parent was rebased or squash-merged since, replay only the branch's own commits: `git rebase --onto <target> <last parent commit in the branch>`.
- If the two sides of a conflict contradict each other and nothing settles it already, abort and ask the user.
- A conflict in a file written by a tool (generated code, a lock file, a doc written from the code): take the target's side, then write it again with the project's command. Never merge it by hand.
- A conflict in a list of separate entries (the debt doc, a changelog): keep the entries each side added, and drop those either side removed.
- Lose no work: compare the branch's whole diff before and after (`git diff <old base> <old tip>` against `git diff <target> HEAD`; the old base is the commit its own work started from), since a rebase drops edits made in a merge commit. Pipe both to `git patch-id --verbatim` first: the same id means nothing was lost. Otherwise read them: every change is still there, or already in the target.
- Renumber an ADR or a migration whose number the target took meanwhile, with every reference to it in the branch's files and in its commit messages, which would point at the other one.

## Report

The target, the commits brought in from the remote copy, the conflicts you resolved, the new hashes of commits already reported and, if the branch was already pushed, that its next push needs `--force-with-lease`.
