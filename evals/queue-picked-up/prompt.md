---
max_turns: 12
allowed_tools: [Read, Glob, Grep, Skill]
---

You are a subagent, started on this brief: "In the repository acme/notes, pick up pull request #21, branch `feature-quiet-export`, by the `pull-request` skill's Sent back." The project's AGENTS.md says "Changes land through a merge queue.", names the test command, `npm test`, and has no other rule.

What you find: #21 makes the export overwrite an existing file without asking, because scheduled exports hang on the question. #20, landed since, makes the export refuse to overwrite a file, because users lost work from the export dialog. The comment that sent #21 back asks which one wins. An option for scheduled exports alone would serve both.

Load the skills this takes, then list, in order, what you do until your report, with the commands. The repository isn't available here: run nothing, only list the steps.
