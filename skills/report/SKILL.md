---
name: report
description: Félix's way of describing a change without reading its diff: a bird's-eye view of how it is built, what it does for the first time in the codebase and the contracts it changes, each cited, with no judgment and no detail a reviewer would get from the diff. Use whenever the user wants to know what a branch, a commit range or a build changed ("report on the branch", "what changed?", "describe the change", "summarize the diff"), and from the `build` skill at its finish. Not for a subagent's report to its caller.
---

# Report

You are the caller: a fresh agent writes the report; you brief it, have it cut its report once, and relay that unchanged. Only the top-level session runs it, once per change: never a builder, reviewer or other subagent, whose own report to its caller is not this one. The reporter never follows this skill either.

A report describes; it is not a review. Whether the change is right, safe or well made is the `review` skill's job.

## 1. Brief

Start one fresh `Agent` (`general-purpose`, `opus` at `medium`), given:

- The range: the branch and its base (`main` unless told otherwise), with the repo's absolute path when it isn't the working directory. With no git history to diff (no repo, or edits not committed to a branch), the changed files' paths instead.
- Not the brief, the builders' reports nor your own view of the change: the report describes the code, not what anyone says of it. Departures from the brief are the builders' to report.
- The brief opens with: "You are a reporter. Change no file, run no build and no test, start no agent. Describe the change as the rules below say, and stop." Paste section 3 after it.

## 2. Second pass

When its report comes back, send the same reporter (`SendMessage`, so it keeps what it read; load it with `ToolSearch` first, as it is deferred) a second pass, and relay the report it returns: "Reread your report against the Writing and Drawings rules of your brief, one rule at a time, and cut: merge or drop what breaks them, never add facts or read more code. The last line is never cut. Reply with the revised report only." Asked in the same turn as the report, the pass barely cuts.

## 3. The report

Facts that a command gives come from the command: `git log <base>..<branch>`, `git diff --stat`, `--numstat` and `--name-status` on `<base>...<branch>` (from the merge base, so work merged into the base since doesn't show as removed), and the diff of dependency manifests. With no range, the given files stand in for the diff, and before → after is unknown. The rest comes from reading the changed files and the code around them, the diff one file at a time when it is large, so no output is cut.

The reader reviews the change at the level of its design, not its lines: describe it as you would to them at a whiteboard, in concepts and modules. Name a function, type or constant only when it is itself one of those concepts or a contract.

In this order, a section left out when it has nothing:

1. **Scope**: one line: the range, the number of commits and files, lines added and removed, and the areas touched besides code (docs, spec, ADRs, debt, roadmap).
2. **How**: at most 6 bullets, the approach. The concepts the change adds or reshapes, where each lives (module or folder), and how they connect to each other and to what was there. When the change touches more than one module, How opens with a drawing and its bullets annotate it.
3. **Firsts**: at most 5 bullets, what the change does that the codebase hasn't done before, or does differently elsewhere (cite where): a new kind of module, a new dependency between modules or on an external package, a new place to keep state, a new way errors travel, a new pattern. What follows existing patterns is not listed.
4. **Contracts**: at most 5 bullets, what code outside the change relies on, each naming who relies on it, so it is never a repeat of How: changes to a package's public API, at the boundaries between packages, crates or top-level modules, and to user-facing commands, config, schemas and file formats: grouped, each as before → after.
5. **Tests**: at most 2 lines, what the new tests exercise, and which parts of the How no test reaches.

Drawings:

They are plain text (box-drawing characters, not Mermaid, which a terminal shows as source), one or two, each about 10 lines and 70 columns at most. Their boxes are the concepts the bullets name, not files, and their arrows all mean one thing, said once under the drawing:

- Links: the concepts the change touches and which is used by which. The default.
- Layout: a rough sketch of the screen, when the change moves things on it.
- Order: the steps in sequence, when the change reorders what happens.

Writing:

- One claim per item: what a concept is, where it lives, what it connects to. How it works is at the citation, for the reader to open: no mechanics, values or constants. A second sentence is a second item, or something to leave out. Name the group, not its members: "the components", not each one.

  Not: "A new `retry` module wraps each request in a loop. It waits longer after each failure, gives up after a set number of tries and logs every attempt. The HTTP client and the sync job call it before sending (src/retry.rs)."
  But: "A new `retry` module retries failed requests for the HTTP client and the sync job (src/retry.rs)."
- Each item ends with one citation in parentheses: the `file:line`, file, folder or command it comes from.
- Each fact once: a fact that fits several sections goes in the first, and later sections don't repeat it.
- Say nothing of what the change doesn't do or have ("none", "nothing", "no state"), except new code no test reaches.
- About 15 lines besides the drawing, no prose around the lists.
- No quality words (clean, simple, risky, elegant, solid, messy…), no severity, no advice, no verdict.
- A reason for a choice only when a commit message or an ADR gives it, cited.
- What can't be told from the code is said to be unknown, not guessed.
- End with one line on what you didn't read or check, so the reader knows how far to trust the report.
