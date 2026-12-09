---
name: feature
description: Félix's workflow for building a new feature. Use whenever starting a feature, functionality, enhancement or anything new to build ("add X", "implement Y", "let's build Z"), from first question to a reviewed local branch.
---

# Feature

Code follows the `coding-style` skill.

Two hard stops: no code before the ADR, or skipping it, is approved; never push or open a pull request.

## 1. Design

- Work the feature out with the `design` skill: scope, research, options, challenges. The ADR below records its decision.

## 2. Plan

- Branch `feature-<short-slug>` from an up-to-date `main`.
- Write an ADR (`docs/adr/NNNN-slug.md` unless the repo has its own place).
- Keep it short, with no fixed template: cover what matters for this feature (goals, constraints, the chosen approach, the plan).
- When alternative implementations were discussed, record them and why they were rejected.
- For a trivial change, ask whether to skip the ADR; never skip it unasked.
- Once approved, commit it as the branch's first commit.

## 3. Build

- Build the ADR's plan in waves (`coding-style` skill, Delegation), each step to a fresh `builder` subagent given the ADR path, the branch, its step and the wave's other steps.
- Each builder's `Agent` call sets `model` and `effort`: `sonnet` at `medium` for most steps; at `high` when the step spans several modules or leaves the how open; `opus` at `medium` when a subtle mistake would still pass the tests (concurrency, a parser, caching, a data migration). A builder that left its step unfinished or broke the tests is followed by one a rung up, `opus` at `high` at most; a lint fix keeps the step's level. The review agent takes `opus` at `medium`.
- Relay each report: commits, decisions, departures from the ADR, check results. Pass decisions and departures that change later steps on in those steps' briefs.
- If a wave's checks still fail after its fixes, stop and report before starting the next.
- After the last wave, report what the full suite, the type checker and the review returned (`coding-style` skill, Delegation). If nothing fails, remove the feature from the roadmap if it is listed there (`roadmap` skill), in its own commit.
- Then give a few short, concrete ways for a human to try the feature by hand: the exact command, URL or input, and what they should see. Cover the main path and one edge case.
