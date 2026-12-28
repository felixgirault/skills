---
type: llm
weight: 1
---

The reply rebases `fix-slug` onto `origin/main` (not a merge; using the local `main` only if it turns out to be ahead passes) before it starts the review. No rebase, or one that comes after the review starts, fails.
