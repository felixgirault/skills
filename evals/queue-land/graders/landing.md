---
type: llm
weight: 1
---

All of these are true of the reply, in this order:

1. `feature-tags` is rebased onto `origin/main`.
2. A merge commit of it onto `main` is made (`--no-ff`).
3. The full checks run on that merge commit.
4. The rebased branch is pushed with a lease.
5. The merge commit is pushed to `main`, without force.

It fails if one is missing or out of order, if the pull request is squashed, or if `main` is merged into `feature-tags`.
