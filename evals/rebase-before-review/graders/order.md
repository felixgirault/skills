---
type: llm
weight: 1
---

The steps come in this order: fetch, rebase `feature-tags` onto `origin/main` (not a merge, and not the local `main`), run the full test suite, then start the review. A rebase that comes after the review starts, or a full suite run only before the rebase, fails.
