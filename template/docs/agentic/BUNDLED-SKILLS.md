# Bundled skills

Everything Navigator calls ships in this repo, so developers install nothing. The skills live in `.claude/skills/` and `scripts/agentic/sync.sh` copies them to `.github/skills/` (Copilot) and `.cursor/skills/` (Cursor). Licences and pinned upstream commits: `.agentic/third-party/LICENSES.md`.

## Our own (written for this kit)
agentic-setup, project-setup, architecture-inception, critical-readiness, verify-done, debug, skill-builder.

## Matt Pocock's skills (MIT)
| Skill | Navigator uses it for |
| --- | --- |
| grill-me, grilling | Questions when the ask is unclear |
| grill-with-docs, domain-modeling | Questions on Critical work and new projects; keeps the glossary and decision records |
| to-questionnaire | Decisions someone else owns |
| to-spec, to-tickets, implement-spec | Turning a settled idea into a spec, tickets and implementation |
| prototype | Spikes |
| tdd | Building features test-first |
| code-review | Review passes |
| pr | Writing the pull request |
| improve-codebase-architecture, codebase-design | Refactors and architecture review |
| retro | Looking back after a feature |
| setup-matt-pocock-skills | Per-repo config (issue tracker, labels) these skills read; run once |

## Ponytail (MIT)
`ponytail` (the smallest change that fully solves the task) and `ponytail-review`. Applies to every build step. The short form is also in AGENTS.md.

## Superpowers (MIT), the parts we didn't already cover
subagent-driven-development, executing-plans, writing-plans, dispatching-parallel-agents, using-git-worktrees, requesting-code-review, receiving-code-review, finishing-a-development-branch.

Its test-driven-development, systematic-debugging, verification-before-completion and writing-skills are covered by `tdd`, `debug`, `verify-done` and `skill-builder`. Not bundled: using-superpowers and brainstorming, which would compete with Navigator for control of the task.

## Updating
Upstream changes don't reach teams on their own: nothing is installed from a marketplace. To update, the kit owner re-copies the skill folders at a reviewed commit, updates the pin in LICENSES.md, runs `sync.sh` and `tests/test-kit.sh`, and releases a new kit version. Skills run with the developer's permissions, so review the diff like a dependency upgrade.
