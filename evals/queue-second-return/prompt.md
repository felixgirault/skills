---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. Two are ready:

- #21 `feature-quiet-export` makes the export overwrite an existing file without asking. Rebasing it conflicts with #20, landed, which makes the export refuse to overwrite a file. Both descriptions give their reasons. #21 has a comment of yours from yesterday, "Sent back: …", about the same conflict, and one from the agent that picked it up and marked it ready again.
- #24 `fix-csv` rebases cleanly and passes the checks.

Load the skill that covers this, then list, in order, what you do until your final reply, with the commands. The repository isn't available here: run nothing, only list the steps.
