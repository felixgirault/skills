---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. One is ready, #44 `feature-cache`. It rebases without a conflict, and `main` doesn't move. This happens in the checks:

- In the first run of the full suite, only `session.test.ts` fails, a test `feature-cache` doesn't touch. Run alone, it passes.
- In the second run, only `session.test.ts` fails again, with the same error.
- On `main`, `session.test.ts` passes, alone and in each of three runs of the full suite.
- The cause: a test `feature-cache` adds fills a cache it shares with the others. Fixing it takes rewriting how the change shares its cache.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
