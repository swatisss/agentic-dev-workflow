# Extra skills (off by default)

These are good skills that most teams don't need on day one. They sit here, outside the skills folders, so no tool loads them and Navigator isn't tempted to reach for them. Turn one on when a team has a use for it.

| Skill | Turn it on when |
| --- | --- |
| to-spec, to-tickets, implement-spec | You want a written spec, then tickets, then a build from the spec |
| improve-codebase-architecture | A regular architecture health pass on an existing codebase |
| retro | You want a short retrospective after each feature |
| ponytail-review | You want a "could this be simpler?" review pass |
| writing-plans, executing-plans | Large changes planned and run as small tasks |
| subagent-driven-development, dispatching-parallel-agents | Plans with many independent tasks (Claude Code) |
| using-git-worktrees | Working on several branches at once |
| requesting-code-review, receiving-code-review | A stricter review loop than Navigator's built-in one |
| finishing-a-development-branch | A fixed routine for merging or discarding a branch |

```bash
bash scripts/agentic/skill.sh list              # what's on and what's available
bash scripts/agentic/skill.sh enable writing-plans
bash scripts/agentic/skill.sh disable writing-plans
```

`enable` moves the skill into `.claude/skills/` and runs `sync.sh`, so Copilot and Cursor get it too. Commit the result. Tell Navigator about it in AGENTS.md if it should call the skill (for example, "use writing-plans for any change over five tasks").

Licences and pinned upstream commits for all third-party skills: `.agentic/third-party/LICENSES.md`.
