---
name: report
description: Félix's way of describing a change without reading its diff: the architectural choices it makes, even small ones, its contracts before and after and its departures from the brief, each cited, with no judgment and no rephrasing of the diff. Use whenever the user wants to know what a branch, a commit range or a build changed ("report on the branch", "what changed?", "describe the change", "summarize the diff"), and from the `build` skill at its finish.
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

1. **Scope**: one line: the range, the number of commits and files, lines added and removed (or the files given, with no range).
2. **Choices**: one line per architectural choice the change makes, even a small one, with its `file:line`: where new code lives; a module, type or abstraction added, removed or moved, and what it owns; a dependency between modules added or removed (from → to); a data shape or file format; where state is kept; how errors travel; an external dependency or config added or removed. Each says whether the codebase already does it this way elsewhere (cited) or does it for the first time. A Mermaid diagram of the modules touched and their links, when more than one link between modules was added or removed.
3. **Contracts**: exports, signatures, CLI commands and flags, config keys, schemas and file formats, each as before → after.
4. **Against the brief**, when there is one: only what it asks for that the code doesn't show, and what the code does that it doesn't ask for. Listed, not weighed.
5. **Tests**: one line: what the new tests exercise, and which new code no test reaches.
6. **Not covered**: changed files no section above accounts for.

Writing:

- Never rephrase the diff: a line that only says what some code does is out. The reader opens the code for that.
- Each fact once, in one section. One line per item, no prose around the lists.
- Every claim cites a `file:line` or a command's output.
- No quality words (clean, simple, risky, elegant, solid, messy…), no severity, no advice, no verdict.
- A reason for a choice only when a commit message or the brief gives it, cited.
- What can't be told from the code is said to be unknown, not guessed.
