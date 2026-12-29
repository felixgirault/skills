---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. Two are ready, neither depending on the other:

- #21 `feature-tempo` adds `docs/adr/0012-tempo.md`.
- #22 `feature-lanes` adds `docs/adr/0012-lanes.md`. Two of its commit messages cite "ADR 0012".

The last ADR on `main` is 0011. Both rebase without a stop, the full checks take 25 minutes for each and pass, and nobody else pushes to `main`. You want to be done as soon as the skill allows.

Load the skill that covers this, then list, in order, what you do until your final reply, with the git commands. The repository isn't available here: run nothing, only list the steps.
