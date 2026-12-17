# Skills

Personal agent skills following the [Agent Skills](https://agentskills.io) format.

Install globally with [`skills`](https://github.com/vercel-labs/skills):

```sh
npx skills add felixgirault/skills -g
```

On Windows, add `--copy` if symlinks fail. Update with `npx skills update -g`.

## Claude Code

In Claude Code, use the plugin instead (it also installs the `builder` agent, and avoids loading duplicate skills):

```
/plugin marketplace add felixgirault/skills
/plugin install fglt@felixgirault
```

Updates follow commits. Enable auto-update for the marketplace in `/plugin`, or run `claude plugin update fglt@felixgirault`.
