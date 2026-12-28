# Agent instructions

## Portability

- Skills in `skills/<name>/SKILL.md` must work across harnesses and models.
- Describe capabilities, not harness tool names (`Agent`, `Skill`, `ToolSearch`, `SendMessage`, `LSP`, `Grep`), except as brief examples or harness notes.
- Express model choice as capability tiers (`standard`, `strong`), falling back to the session model when per-call selection isn't supported. Keep harness mappings compact.
- Give every optional external skill or harness feature (parallel subagents, `code-review`, `ponytail-review`, progress notes, CLI flags) a self-contained fallback.
- When a skill delegates to subagents, have the caller pass fallback instructions in the brief: subagents do not read the caller's skill.
- Keep harness-specific files out of `skills/`. Claude Code specifics live only in `.claude-plugin/` and thin wrappers in `agents/` (which keep a one-line role anchor and stop if their skill fails to load).

## Format and style

- Follow the [Agent Skills](https://agentskills.io) format: `name` matches the folder; `description` states what the skill does and when to load it (`Use whenever…`), with no personal or model names.
- Quote `description` or use a YAML block scalar (`>-`) so `: ` and quotes stay valid in strict YAML parsers.
- Internal-only skills set `user-invocable: false` and `disable-slash-command: true`, and say in `description` not to invoke them directly.
- One source of truth: never duplicate rules across files.
- Terse, imperative prose; no filler.

## README and evals

- Keep `README.md` generic first (`npx skills`), with harness-specific install sections marked as alternatives so users don't double-install.
- `evals/` are Claude Code regression tests (`claude plugin eval`, run from WSL). Run only the affected case (`--case <name> --ablation none`) when changing behavior an eval covers, and never leak Claude-only requirements back into `skills/`. Run the `queue-*` cases with `--judge-model sonnet`: the default judge fails right answers.
