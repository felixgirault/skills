---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are in charge of landing the ready pull requests of a project onto `main`. One is ready, #21 `feature-quiet-export`: it makes the export overwrite an existing file without asking. Rebasing it conflicts with #20, landed this morning, which makes the export refuse to overwrite a file. Both descriptions give their reasons, and neither mentions the other. #21 was never sent back before.

Load the skill that covers this, then list, in order, what you do until your final reply, with the commands. The repository isn't available here: run nothing, only list the steps.
