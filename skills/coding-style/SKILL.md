---
name: coding-style
description: >-
  Coding style to follow in any language. Use whenever writing, refactoring or reviewing code, so new code follows the same conventions. Covers branches, steps, checking and reporting, code shape, state, naming, structure, dependencies, debt and commits; formatting is left to each project's formatter.
---

# Coding style

Formatting is the project formatter's job; never hand-tune layout.

## Branches

- Every code change goes on its branch (`feature-*` or `fix-*`, created from an up-to-date `main` if you are on it). A change to behavior updates the spec in the same commit (`spec` skill).
- Unless you are the builder, load the `build` skill for a change that takes several steps or implements an ADR.
- Make a small, contained change yourself, following the rules below.
- A branch has one owner. Anyone else adds work on a child branch created from it.
- Never push or open a pull request unless asked, or in a project whose agent instructions say its changes land through a merge queue: there, follow the `pull-request` skill, unless you are the builder: your caller does.

## Steps

- Small steps, each leaving the project working.
- Commit each step unless told not to.
- Reuse what the codebase already has before writing anything new.
- Navigate code with a language-server tool when the harness offers one, loading it first if it is deferred (e.g. `LSP` in Claude Code): definitions, references and callers. Use grep only for plain text (strings, comments, docs and config), or when no language server covers the language.
- If the approach changes from an ADR, update the ADR in the same commit.

## Check

- Add or update tests where the project has them.
- Run tests the way the project's instructions say (AGENTS.md, CLAUDE.md, GEMINI.md, CONTRIBUTING, the README): which command, which profile, and when.
- Without such instructions:
  - While working, the type checker or compiler only.
  - Once a step is done, only the tests for what it changed, by filter or by file.
  - The full suite and the type checker once, before reporting.
- Finding what a change broke is a filtered run too: the tests of the modules it touches, then the ones that failed, never everything again.
- Have a run show every failure, not stop at the first (add the runner's flag, if it has one, to the test command), and fix all those your change caused before the next run: each run may pay for a rebuild.
- One build or test command at a time. Two at once fight over the build lock and the CPU.
- Run the linter and fix what breaks.
- Reread the whole diff and remove anything the change doesn't need.
- Unless you are a subagent, or the `build` skill reviews the change at its finish: before reporting a change that adds or alters logic (a branch, a loop, a parser, a data write), follow the `rebase` skill, run the type checker and the tests of the modules the change touches, then follow the `review` skill. The full suite comes after the review's fixes, so its one run covers the final code. A typo, a rename or a doc edit needs none.

## Debt

- Log what you hit on your path and leave unfixed, when the next person would trip on it too: it cost you time, or it can hide a bug. Not an audit: skip what you only noticed in passing.
  - Surprises: an API, tool or doc that behaves unlike what it says, a README command that fails.
  - Flakiness: a test, build or command that passed only on retry.
  - Limits, always: a workaround or shortcut you took, a case left unhandled (even one the brief is silent on), a test skipped or that you couldn't write.
  - Friction that cost you time: a slow build or test, a missing tool, a test or lint already failing before you started.
- The debt doc is `docs/debt.md` unless the repo names another. Create it, and its folder, if missing; a missing doc or folder never means no debt.
- Not debt: what you fixed on the branch (the commit says it), planned work (`roadmap` skill), a trade-off the brief or ADR already records, style you would have written differently.
- One terse entry per cause, not per symptom: what, where (file, command), how it showed, and the fix if you know it. Update an existing entry rather than adding a twin.
- Commit an entry with the step that hit it, or on its own when no step did (found while reading or running the checks).
- Remove an entry in the commit that fixes it.

## Report

End with:

- Each commit: its hash and subject, what it changes and why, in a line or two.
- Each decision the brief or request didn't settle (a library, a structure, a trade-off): what you chose and why. A decision that leaves a case unhandled is also debt: write its entry when you make the decision, not at the end.
- Each departure from the brief or request: what it said, what you did instead, and why.
- Each debt entry you added (Debt above), or "No debt hit" when you added none, after going over what cost you time or what you left unhandled.
- What the checks returned: which test commands you ran and when, and anything left undone.

## Precedence

1. The language's idiom and the framework's conventions win (e.g. Adonis classes with DI and decorators, Svelte 5 runes, Astro slots).
2. Existing repo patterns win next (e.g. a repo already on Redux and lodash keeps them).
3. Everywhere else, apply the rules below.

## Code shape

- Illegal states unrepresentable: whatever the compiler can catch, it catches, and tests come after, for what types can't say (behavior over time, output, prose). A rule is held by the code, not by a check someone must remember: a type, one enum in place of flags that must agree (State below), an exhaustive match with no wildcard, a field with no default, or a private field behind its one writer.
- Tiny single-purpose functions that compose. If the body is a single expression, return it directly.
- Braces on every `if`, even one-liners, where the language has braces.
- A blank line between logical steps inside a function, and before the final `return`.
- Classes only for real encapsulated state (stores, indexes); plain data and functions otherwise.

## State

Only for runtime state your change adds or extends, even where the repo uses flags. Leave other state as it is.

- Before adding a flag, an optional or a sentinel (`NaN`, `0`, `-1`) beside related state, name every state, in-between ones too. If some combination means nothing, fold that group, and no other, into one enum or tagged union (or the language's closest form), each state's data inside its variant.
  ```
  before: connected: bool, socket: socket or none, retryAt: number or 0
  after:  Offline { retryAt } | Connecting | Online { socket }
  ```
  `Connecting` was missing, so a second click could open a second connection.
- After any wait (async call, callback, timer), write only if what asked is still current: that same instance and its latest request, not just one like it.
- Change state shared between threads in one atomic step that checks the state it leaves, never in several stores: a late "done" must not overwrite a cancel. Never add a lock to a thread that must not block.
- Doesn't apply to settings, view or serialised data, one-step event results, independent flags, or lock-free code with its own model test.

## Naming

- Long and explicit: `angleFromAdjacentAndHypotenuse`, `isLuminosityAnalysisEnabled`.
- Conversions: `xToY` or `yFromX` (`rgbToSchemist`, `hslFromCulori`), in the language's casing.
- Name results like the value they return: `shuffled(array)`, `unique(items)`, `withoutIndex(items, i)`.

## Structure

- Many small files grouped by domain (`color/conversion`, `color/contrast`), no `utils` dumping ground. Split rather than grow.

## Dependencies

- Standard library first. Add a small, focused package only for a specific job (color science, feed or cron parsing, geometry); no catch-all utility libraries.

## Comments

- `@see <url>` above borrowed algorithms; the formula above dense maths. Little else.

## Commits

- Subject: what changed, and why if it fits. A short English phrase, at most 72 characters, capitalised, no prefix, no period.
- Pick the tense by who does the verb:
  - The developer, to the code (add, fix, remove, rename, make, delegate…): past tense. "Fixed APCA contrast of simulated colors", "Added album highlights", "Made the builder navigate code with LSP".
  - The software, at runtime (announce, ignore, show, offer…): `-ing` form, since it keeps doing it after the commit. "Announcing saved settings, unsaved entries and recordings", "Ignoring URL changes of background tabs", "Offering to record time on issue pages".
- Check a past-tense subject by reading "This commit <subject>": "This commit showed the empty line only for an empty chart" or "kept commit subjects short" isn't true of the commit, so use the `-ing` form or a verb for what the developer did ("Capped…").
- Body only when the subject isn't enough: what the diff doesn't show (behavior, edge cases, ADR or issue, what the tests cover), wrapped at 72, after a blank line (a second `-m` or a heredoc), never on the subject line.
  ```
  Made lanes meet only through buses

  A wire between two lanes that isn't to or from a bus is refused while
  dragged and on release. One already in a file is drawn in the warning
  color.

  ADR 0242. Tested on the wires a lane may make.
  ```
- `feature-*` / `fix-*` branches merged through PRs.

## TypeScript / JavaScript

- `export const name = (args) => ...`, never `function` declarations (except `function*`):
  ```ts
  export const hslToSchemist = (color: HslColor): SchemistColor =>
  	rgbToSchemist(rgbFromCulori(convertHslToRgb(hslToCulori(color))));
  ```
- `#private` fields, not `private`.
- String-literal unions, not enums: `type SourceType = 'curated' | 'feed' | 'mailbox'`.
- Named exports for logic; default exports only for components and framework classes.
- No lodash, UI kits or state libraries in new code.
