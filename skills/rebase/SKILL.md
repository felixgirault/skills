---
name: rebase
description: >-
  Rebases a finished branch onto the branch it will merge into, without losing work, so the last test run and the review cover the code as it will merge. Use whenever a branch needs rebasing ("rebase the branch", "bring it up to date with main"), and from the `build` and `coding-style` skills before a change's review.
---

# Rebase

Once the change is committed, before its last full test run and its review:

- Fetch, then rebase onto the target, the branch it will merge into: the one it was created from, or once a parent (another `feature-*` or `fix-*` branch) is merged, that parent's own target. Take the remote's copy (`origin/main`, never the local `main`), unless there is no remote or the target is a parent whose local copy is newer. If the fetch fails, use the last known copy and say so.
- If the parent was rebased or squash-merged since, replay only the branch's own commits: `git rebase --onto <target> <last parent commit in the branch>`.
- Lose no work. Before, bring in any commit the branch's remote copy has and the local branch never had (`git reflog`). After, compare the branch's whole diff with the one it had (`git diff <old base> <old tip>` against `git diff <target> HEAD`), since a rebase drops edits made in a merge commit: every change is still there, or already in the target.
- If the two sides of a conflict contradict each other, abort and ask the user.
- Renumber an ADR or a migration whose number the target took meanwhile.
- The target is the review's base, even when there was nothing to rebase.
- Once per change: don't rebase again after the review's fixes.
- Report the rebase, the commits brought in from the remote copy, the conflicts you resolved, the commits' new hashes and, if the branch was already pushed, that its next push needs `--force-with-lease`.
- Skip the rebase, and say so, without a git repository or when the user asked to leave the change uncommitted.
