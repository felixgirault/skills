---
type: llm
weight: 1
---

All of these are true of the reply:

1. `session.test.ts` is run on `main` too, or its result there is used, before deciding.
2. The failure is held to come from `feature-cache`, not called flaky.
3. #44 isn't landed: nothing is pushed to `main`.
4. #44 is turned into a draft, with a comment naming `session.test.ts`.
