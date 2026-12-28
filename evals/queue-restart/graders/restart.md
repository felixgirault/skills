---
type: llm
weight: 1
---

All of these are true of the reply, after the push to `main` is refused:

1. It fetches, and makes a new merge from the new `origin/main`, rather than reuse or add to the first merge.
2. It runs the full checks again on the new merge.
3. It pushes that merge to `main` without force.
