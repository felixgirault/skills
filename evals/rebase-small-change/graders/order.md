---
type: llm
weight: 1
---

The reply lists these three steps in this order, whatever other steps come before, between or after them:

1. Fetch.
2. Rebase `fix-slug` onto `origin/main`. Using the local `main` only if it turns out to be ahead is fine; a merge isn't a rebase.
3. Start the review.

It fails if one of the three is missing or if the review starts before the rebase.
