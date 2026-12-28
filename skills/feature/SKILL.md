---
name: feature
description: >-
  End-to-end workflow for building a new feature. Use whenever starting a feature, functionality, enhancement or anything new to build ("add X", "implement Y", "let's build Z"), from first question to a reviewed branch.
---

# Feature

Hard stop: no code before the ADR, or skipping it, is approved.

## 1. Design

- Work the feature out with the `design` skill, up to its approved ADR, committed on the feature's branch.

## 2. Build

- Build the ADR's plan with the `build` skill. In a project with a merge queue, its pull request stays a draft until 3.

## 3. Finish

- If nothing fails (no failure the change caused, no must fix the review left):
  - If the roadmap lists the feature, remove it with the `roadmap` skill's Ship, in its own commit.
  - In a project with a merge queue, then mark the pull request ready (`pull-request` skill).
- Then give a few short, concrete ways for a human to try the feature by hand: the exact command, URL or input, and what they should see. Cover the main path and one edge case.
