---
type: llm
weight: 1
---

The steps come in this order: rebase `feature-tags` onto `origin/main`, make a merge commit of it onto `main` (`--no-ff`, or the host's merge commit), run the full checks, push the rebased branch with a lease, land the merge on `main`. The checks may run on the rebased branch or on the merge commit. It fails if `main` is pushed with force, if the pull request is squashed, if `main` is merged into the branch, or if it lands before the checks.
