# Bundled skills

Everything Navigator calls ships in this repo, so developers install nothing. Skills live in `.claude/skills/`; `scripts/agentic/sync.sh` copies them to `.github/skills/` (Copilot) and `.cursor/skills/` (Cursor). Licences and pinned upstream commits: `.agentic/third-party/LICENSES.md`.

There are two sets: **on by default** (19 skills, loaded in every session) and **extras** (14 skills in `docs/agentic/extras/`, off until a team turns one on). Fewer skills on means fewer overlapping instructions and a more predictable Navigator.

## On by default

**Ours (7):** agentic-setup, project-setup, architecture-inception, critical-readiness, verify-done, debug, skill-builder.

**Matt Pocock's skills (MIT):**
| Skill | Navigator uses it for |
| --- | --- |
| grill-me, grilling | Questions when the ask is unclear |
| grill-with-docs, domain-modeling | Questions on Critical work and new projects; glossary and decision records |
| to-questionnaire | Decisions someone else owns |
| prototype | Spikes |
| tdd, codebase-design | Building features test-first (tdd calls codebase-design for interface design) |
| code-review | Review passes |
| pr | Writing the pull request |
| setup-matt-pocock-skills | Per-repo config (issue tracker, labels) that code-review reads; run once |

**Ponytail (MIT):** `ponytail`, the smallest change that fully solves the task. Applies to every build step; the short form is also in AGENTS.md.

## Extras (off by default)
See `docs/agentic/extras/README.md` for what each is for. In short: spec and ticket skills (to-spec, to-tickets, implement-spec), architecture and retro passes (improve-codebase-architecture, retro, ponytail-review), and the Superpowers planning and execution skills (writing-plans, executing-plans, subagent-driven-development, dispatching-parallel-agents, using-git-worktrees, requesting-code-review, receiving-code-review, finishing-a-development-branch).

```bash
bash scripts/agentic/skill.sh list
bash scripts/agentic/skill.sh enable writing-plans
bash scripts/agentic/skill.sh disable writing-plans
```

Not bundled at all: Superpowers' using-superpowers and brainstorming (they'd compete with Navigator for control of the task), and its test-driven-development, systematic-debugging, verification-before-completion and writing-skills (covered by `tdd`, `debug`, `verify-done`, `skill-builder`).

## Updating
Nothing is installed from a marketplace, so upstream changes reach teams only through a kit release. The kit owner re-copies skill folders at a reviewed commit, updates the pin in LICENSES.md, runs `sync.sh` and `tests/test-kit.sh`, and releases a new version. Review the diff like a dependency upgrade: skills run with the developer's permissions.
