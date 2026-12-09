---
name: roadmap
description: Keeps the project's roadmap up to date: its goals, what is being done, the queue pulled next and the ideas. Use whenever planning work, adding or dropping an idea, or finishing something the roadmap lists ("add X to the roadmap", "what's next?", "we're done with Y"), so the roadmap stays the list of what's planned.
---

# Roadmap

The roadmap says what the project works toward and what it pulls next. Not a changelog or a spec.

## Where

The existing roadmap (`ROADMAP.md`, `docs/roadmap.md`…), else a new `ROADMAP.md`.

## What

```md
## Goals
- **Mixing: a band's session mixed in the app.** 24 stems open, play and get mixed.

## Doing
- **Live mode.** Performing. Appetite: 3 days.

## Next
- **Share.** Mixing. Needs: LUFS everywhere.

## Ideas
### Engine
- **SIMD across voices.**
```

- **Goals**: one per stage of the work, named by its stage, each with a check that says it's met. The user names the stages.
- **Doing**: at most two items (unless the project says otherwise), each with its goal and appetite.
- **Next**: an ordered queue, each item naming its goal.
- **Ideas**: everything else, by theme, unranked.
- Items: a short outcome with a unique name, referred to by that exact name. `Needs:` on the dependent item, once; `Unlocks:` only for value outside the roadmap. Detail goes in a research doc or an ADR. No prose, no dates.

## How

- **Pull**: when Doing has room, suggest the first ready item of Next. Ready means every `Needs:` is met; a need still in Ideas or Next isn't. Ask the user about needs outside the roadmap. The user picks.
- **Order Next**: items others need first, then spread across goals. The user breaks ties.
- **Appetite**: set when the item enters Doing, counted from its first commit. When it runs out, propose cutting the item down or dropping it, never extending it.
- **Capture**: a new idea goes under its theme in Ideas. It enters Next only once it names a goal.
- **Ship**: remove the item and the `Needs:` pointing to it in the same commit, then suggest the next pull.
- **Drop**: remove the item, and ask the user about the items that need it.
- **Goal met**: when its check passes, ask the user for that stage's next goal. Goals change only when the user says so.
- **Rename**: rename the item in every `Needs:` too.
