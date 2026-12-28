---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. One is ready, #44 `feature-cache`. It rebases without a conflict, and `main` doesn't move. This happens in the checks:

- In the first run of the full suite, only `session.test.ts` fails, a test `feature-cache` doesn't touch. Run alone, it passes.
- In the second run, only `session.test.ts` fails again, with the same error.

Its cause isn't clear. If you run anything on `main`, it passes there every time.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
