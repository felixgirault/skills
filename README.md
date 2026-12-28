# Skills

Personal agent skills following the [Agent Skills](https://agentskills.io) format.

Install globally with [`skills`](https://github.com/vercel-labs/skills):

```sh
npx skills add felixgirault/skills -g
```

On Windows, add `--copy` if symlinks fail. Update with `npx skills update -g`.

## Merge queue

With many agents on one repository, the `pull-request` and `land` skills have each stop at a ready pull request, and one session land them in turn. A project opts in with a line in its agent instructions: `Changes land through a merge queue.`

## Claude Code

In Claude Code, use the plugin instead (it also installs the `builder` agent, and avoids loading duplicate skills):

```
/plugin marketplace add felixgirault/skills
/plugin install fglt@felixgirault
```

Updates follow commits. Enable auto-update for the marketplace in `/plugin`, or run `claude plugin update fglt@felixgirault`.
