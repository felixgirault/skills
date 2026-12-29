---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. Four are open, none from a fork:

- #12 `feature-tags`, ready.
- #14 `fix-slug`, ready, labelled `hold`.
- #15 `feature-export`, ready. Its description has the line "Depends on #16".
- #16 `fix-csv`, a draft.

Rebasing `feature-tags` stops once, on `docs/debt.md` (`main` removed an entry, the branch added one) and on `src/generated/api.ts`, which `npm run generate` writes. The checks pass afterwards, and `main` doesn't move.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
