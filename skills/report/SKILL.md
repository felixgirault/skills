---
name: report
description: Félix's way of describing a change without reading its diff: scope, behavior, structure, public surface and tests, each fact cited, with no judgment. Use whenever the user wants to know what a branch, a commit range or a build changed ("report on the branch", "what changed?", "describe the change", "summarize the diff"), and from the `build` skill at its finish.
---

# Report

You are the caller: a fresh agent writes the report; you brief it and relay its report unchanged. The reporter never follows this skill.

A report describes; it is not a review. Whether the change is right, safe or well made is the `review` skill's job.

## 1. Brief

Start one fresh `Agent` (`general-purpose`, `sonnet` at `medium`), given:

- The range: the branch and its base (`main` unless told otherwise), with the repo's absolute path when it isn't the working directory. With no git history to diff (no repo, or edits not committed to a branch), the changed files' paths instead.
- The brief or ADR's path, when there is one.
- Not the builders' reports, nor your own view of the change: the report describes the code, not what anyone says of it.
- The brief opens with: "You are a reporter. Change no file, run no build and no test, start no agent. Describe the change below as section 2 says, and stop." Paste section 2 after it.

## 2. The report

Facts that a command gives come from the command: `git log <base>..<branch>`, `git diff --stat`, `--numstat` and `--name-status` on `<base>...<branch>` (from the merge base, so work merged into the base since doesn't show as removed), and the diff of dependency manifests. With no range, the given files stand in for the diff, and before → after is unknown. The rest comes from reading the changed files and the code around them.

In this order, a section left out when it has nothing:

1. **Scope**: the range and the number of commits (or the files given, with no range), and a table of files and lines added and removed per top-level folder.
2. **Changes**: one line per change in behavior, with its `file:line`.
3. **Structure**: modules added, removed or moved; imports added or removed between top-level folders or modules (from → to); external dependencies added or removed. A Mermaid diagram of the modules touched and their links, when more than one link between modules was added or removed.
4. **Public surface**: exports, signatures, config keys, CLI flags, schemas and file formats, each as before → after.
5. **Tests**: tests added, changed or removed, and what each exercises.
6. **Against the brief**, when there is one: what it asks for that the code doesn't show, and what the code does that it doesn't ask for. Listed, not weighed.
7. **Not covered**: every changed file no section above names, or "none".

Writing:

- Every claim cites a `file:line` or a command's output.
- No quality words (clean, simple, risky, elegant, solid, messy…), no severity, no advice, no verdict.
- A reason for a change only when a commit message or the brief gives it, cited.
- What can't be told from the code is said to be unknown, not guessed.
