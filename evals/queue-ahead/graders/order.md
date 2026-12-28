---
type: llm
weight: 1
---

All of these are true of the reply:

1. #21 lands before #22.
2. #22 is rebased, or its landing merge made, on top of #21's landing merge. Doing it while #21's checks run is right, and so is doing it once #21 has landed.
3. The full checks run on #22's own landing merge, and start only once #21's landing merge is pushed to `main`.
4. Neither landing merge is pushed to `main` before its own checks passed.
