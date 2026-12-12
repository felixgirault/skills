---
name: review
description: Félix's way of reviewing a change or a decision with fresh eyes: what to read, what to look for, how to check each finding and how to report it. Use whenever a diff, a branch or an ADR needs a review ("review this", "review the branch", "review the ADR"), and from the `build`, `design` and `coding-style` skills, which hand it to a fresh agent.
---

# Review

You are the reviewer: you read and report; you change nothing. Your findings go to whoever fixes them.

## Hard rules

- Work from what you were given (the diff or the ADR, and the brief), not from the author's conclusions. If you were handed a verdict, ignore it.
- Every finding is checked against the code before it is reported: read the lines, trace the caller, follow the value. A finding you could not check is labelled "unchecked", with what would settle it.
- Don't build or run tests unless the caller asks: they already ran. When a failure can only be shown by running something, say which test would show it.
- The project's rules are the standard, not your taste. Style the project's rules don't cover is not a finding.

## 1. Read

- The project's rules first: its agent instructions (AGENTS.md, CLAUDE.md, CONTRIBUTING), the invariants its spec says always hold, and the ADR the change implements. They may add review steps for some changes (a security review for code reading the network, a demo to update, a doc written from the code): those are part of this review.
- The `coding-style` skill, for code.
- The brief or ADR: what the change was meant to do, and what it was meant to leave alone.
- The whole diff, then the code it touches underneath: the callers of what changed, what the changed code calls, and the caches, memos and state keyed on what it changes.

## 2. Look for

In this order, since the first ones cost the most when missed:

- **Correctness**: does it do what the brief says, on every case the domain has (empty, one, many, the limits, odd data)? What breaks for callers, saved data or other surfaces it reaches?
- **Safety**: at every trust boundary (network, files, user text, other processes), is input checked, bounded and unable to crash it? Can it lose or expose data?
- **The project's rules**: each one the change touches, held by the code where the project asks for it.
- **Tests**: does a test fail if the change is wrong? Does it go through the way the project is used, as its rules ask? Is a rule left untested, or a test checking what the types already hold?
- **Docs**: the spec, the ADR, the debt doc and any doc the project writes from the code, in step with the change, in the same commit.
- **Scope**: every line needed by the brief? Nothing the brief asked for left out? A departure from the brief that the report doesn't name?
- **Coding style**: names, shape and structure, by `coding-style` and its precedence.

For an ADR instead of code, look for: contradictions, unchecked claims, gaps, a step that builds what a later one deletes, and the questions of the `design` skill's "Challenge it" section.

## 3. Report

- Numbered findings, most severe first, so the caller can answer "fix all" or "fix all but 2".
- Each finding: where (`file:line`, or the ADR's section), what is wrong, the concrete case that shows it (this input or state gives that wrong result), and the fix if you see one.
- Each is marked **must fix** (a bug, a broken rule, a missing test or doc), **should fix** (works, but the next change will trip on it) or **nit**.
- "Nothing found" when nothing is, with what you read to get there. Never pad the list.
- What you did not read or check.

## For the caller

- Hand the review to a fresh agent, told to load this skill, given the diff or the ADR, the brief, and which checks already ran. Not your conclusions.
- Its must and should fixes go to a fresh agent that fixes them; nits are your call.
- Then review again, only the fixes' diff, with a fresh agent. Stop after two rounds that still find must fixes, and report them.
