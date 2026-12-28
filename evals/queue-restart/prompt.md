---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. One is ready, #31 `feature-lanes`, five commits. It adds `docs/adr/0040-lanes.md`; `main` took `docs/adr/0040-tempo.md` meanwhile. This happens:

- Rebasing it stops on its first commit, then again on its third, both times on lines whose resolution is plain from the two descriptions.
- In the checks, `clock.test.ts` fails once. It passes when run alone, and so does the whole suite the next time.
- Your first push to `main` is refused: a colleague pushed a commit to it by hand. The second time, everything goes through.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
