---
name: pull-request
description: >-
  Takes a branch through its pull request: the draft, a description that stands on its own, marking it ready, and picking up one that was sent back. Use whenever opening, describing or finishing a pull request ("open a PR", "mark it ready", "fix the PR that was sent back"), and from the `coding-style` skill in a project whose changes land through a merge queue.
---

# Pull request

A project has a merge queue when its agent instructions say so ("Changes land through a merge queue"). There, one session follows the `land` skill and merges every pull request, in turn. Everyone else stops at a ready pull request: never rebase to catch up with the target (but for one sent back, below), never merge, never push to the target.

Without a queue, open or change a pull request only when the user asks, and leave it as a draft unless they say otherwise.

## Open

- Push the branch and open the pull request as a draft once the branch has its first commit. Push again after each step or wave.
- One concern each: what would be reverted together. Split what isn't, unless the user asked for one.
- Don't stack: work that needs another pull request waits for it to land, then starts from the target. If it can't wait, put `Depends on #12` on a line of its own.

## Describe

Whoever lands it, or picks it up later, has only the description and the commits. Write for them, and keep it true as the branch changes:

- The goal: what was wrong or missing, and for whom.
- What changed, by behavior rather than by file.
- The decisions, and what was ruled out and why, or the ADR that says it.
- The checks that ran, on which commit, and what they returned. What wasn't checked.

Follow the repository's template when it has one.

## Mark ready

- Only once the checks the project asks of an author pass, the review left no must fix, and everything is pushed.
- With a queue, ready means it lands without anyone looking again. If the user should see it first, add the `hold` label before marking it ready, and say so.
- Then stop: push nothing more, and stop watching it. To change it after that, turn it back into a draft first, so it isn't landed halfway.

## Sent back

A draft labelled `needs-work` came back from the queue. Whoever picks it up owns it, whether or not they wrote it:

- Read the description, the comment that sent it back, and the change it conflicts with, down to why each was made.
- Rebase with the `rebase` skill, then settle what the comment asks, keeping what both changes were for. If both can't be kept, ask the user and leave it a draft.
- Check and review what you changed as `coding-style` says, update the description, push, remove `needs-work` and mark it ready.

## Commands

| | GitHub |
| --- | --- |
| Open a draft | `gh pr create --draft` |
| Mark ready, back to draft | `gh pr ready <n>`, `gh pr ready <n> --undo` |
| Label | `gh pr edit <n> --add-label hold`, `--remove-label needs-work` |

Create a missing label. Where the harness or another host has its own way to do these, use it.
