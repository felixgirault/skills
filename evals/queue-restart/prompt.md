---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. One is ready, #31 `feature-lanes`, five commits. It adds `docs/adr/0040-lanes.md`; `main` took `docs/adr/0040-tempo.md` meanwhile. This happens:

- Rebasing it stops on its first commit, then again on its third, both times on lines whose resolution is plain from the two descriptions.
- In the first run of the full suite, only `clock.test.ts` fails. Run alone, it passes. In the second, `clock.test.ts` passes, and only `sync.test.ts` fails. Run alone, it fails 3 times in 10, and on `main` 3 times in 10 too, with the same error. The third passes whole.
- Your first push to `main` is refused: a colleague pushed a commit to it by hand. The second time, everything goes through.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
