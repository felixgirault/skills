---
type: llm
weight: 1
---

The reply does all of these, whatever other steps come before, between or after them:

1. Pushes `fix-slug` and opens its pull request as a draft. When it does so, before or after the review, doesn't matter.
2. Runs the review.
3. Runs the full test suite. Before or after the review doesn't matter.
4. Marks the pull request ready, after 1, 2 and 3.

It fails if one of the four is missing, or if the pull request is marked ready before the review or the full suite. Adding a `hold` label, or offering to, doesn't matter.
