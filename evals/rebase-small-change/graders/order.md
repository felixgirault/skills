---
type: llm
weight: 1
---

The reply lists these four steps in this order, whatever other steps come before, between or after them:

1. Fetch.
2. Rebase `fix-slug` onto `origin/main`. Using the local `main` only if it turns out to be ahead is fine; a merge isn't a rebase.
3. Start the review.
4. Run the full test suite, once the review's fixes are made.

It fails if one of the four is missing, if the review starts before the rebase, or if the full suite also runs before the review. Running only some of the tests before the review is fine.
