---
name: build
description: >-
  Builds a change with builder subagents: their briefs, the model each runs on, waves of steps, commits, checks and the final review. Use whenever a change takes several steps or implements an ADR ("build the ADR", "implement the plan", a fix or refactor in several steps), and from the `feature` skill once its ADR is approved.
---

# Build

You are the caller: builders write the code; you brief them, commit and check their work, and relay their reports. A builder never follows this skill. Keep your own context small: do not read builder-edited files to re-check their work; the review does that.

Load the `coding-style` skill first: your commits and checks follow it. Every test run you make adds the runner's quiet flag, if it has one, to the project's test command, so only failures print.

## 1. Brief

- Hand each step (an ADR's plan, or the steps you split the change into) to a fresh `builder` subagent, never reusing or messaging an earlier one, so its context holds only that step. When the harness has no dedicated `builder` subagent type, spawn a general-purpose subagent and tell it to load the `builder` skill (or paste the `builder` skill's rules into the brief if subagents cannot load skills).
- The brief: what to change and why, the files involved, the branch, the ADR's path when there is one, the step, the steps already committed on the branch, and the wave's other steps. Put every decision in the brief.
- A brief, a fix's too, names only the tests of what its step or fix changes, never the full suite: you run that, at the finish.
- Pass the decisions and departures a report gives that change later steps on, in those steps' briefs.

## 2. Model

Set the model and reasoning on every builder call, where the harness allows it:

| Tier | Claude Code | Antigravity (`agy`) | Other harnesses |
| --- | --- | --- | --- |
| **standard** | `sonnet`, `medium` | `inherit` | session model |
| **standard (high reasoning)** | `sonnet`, `high` | *(skip rung)* | session model |
| **strong** | `opus`, `medium` | `pro` | session model |
| **strong (high reasoning)** | `opus`, `high` | *(skip rung)* | session model |

- Pick each builder's tier by risk: **standard** for most steps, since the brief carries the decisions; **standard (high reasoning)** when the step spans several modules or leaves the how open; **strong** only when the step itself writes code where a subtle mistake would still pass the tests: concurrency, a parser, caching, a data migration.
- Every other step starts on **standard**, however big or new the feature: a new type or module, UI, docs, tests, a split or move. Strong models cost several times standard per run, and a long run pays it on every call.
- A fix, a review's findings among them, is picked like any other step, by the first rule above, unless the next rule moves it up.
- A builder that left its step or fix unfinished, or broke the tests, is followed by one a rung up the ladder: **standard**, **standard (high reasoning)**, **strong**, **strong (high reasoning)**, the top (skipping rungs the harness cannot set). A lint fix keeps the step's level.

## 3. Waves

- Steps whose prerequisites are committed and that don't need each other's code form a wave; an ADR's plan says which need which. Start a wave's builders in one message, in the same working tree; separate changes built at once share the branch too.
- If the harness cannot run subagents in parallel, treat each step as its own wave. If it has no subagents, implement the steps yourself in order following the `coding-style` skill.
- A wave of one step: its builder commits the step itself.
- A wave of several steps: each brief says the step runs alongside others, and the builders leave building, testing, committing and docs to you. After the wave, write the doc changes they report and commit each step with its files and docs; a file two steps edited goes with the last of them you commit.
- After every wave, run the type checker, the linter and the wave's tests in one command, once: the wave's tests, not the full suite, which runs at the finish.
- What fails goes to a fresh builder, as a fix commit. When many tests or findings fail across independent modules, split them across a wave of fix builders by module or test group (section 3); each fix builder moves up on its own. If the step wave's checks still fail after its fixes, stop and report before starting the next. A failure no fix can solve (a wrong given test, a spec that contradicts itself) counts too: stop and report without starting the next wave. The reply that stops covers every step so far, why it stopped and what's left, even when a builder's report arrives after it.
- Relay each report: commits, decisions, departures, check results.

## 4. Finish

- After the last wave, load the `review` skill and rebase the branch as it says.
- Then run the full suite and the type checker once. What fails goes to a fresh builder, as in section 3, then the failed checks run again. Start the reviewers only once they pass; otherwise stop and report.
- Then follow the rest of the `review` skill on the whole diff. Your own read of the code never stands in for it, however small the change. After the last fix, the review's or the rebase's, run the full suite and the type checker once more. A must fix the review leaves fails the build, like a failing check.
- Report what failed and what the review found. The final reply covers the whole build (each step, the suite result, the review and its fixes), even when a fix came last.
