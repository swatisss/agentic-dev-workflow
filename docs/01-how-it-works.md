# How it works

## The idea

Developers work on their own laptops in Claude Code, Copilot or Cursor. There's no third person in the loop while they build. So the kit puts a senior colleague in the tool: **Navigator**.

Navigator doesn't take decisions away from the developer. It takes the judgment calls nobody wants to remember (how much process does this need, should I ask about edge cases, which skill now, has this been checked) and checks back at the moments that matter.

## Levels: depth follows risk

Everything that merges ends up in production, so the kit doesn't split work into "feature" and "production". It splits by risk, the way AWS AI-DLC chooses a workflow profile by the kind of work and its risk.

| Level | When | What happens |
| --- | --- | --- |
| Spike | Throwaway work to answer a question | No plan, no security questions, tests optional. `spike/` branch, never merges |
| Standard (default) | Everything that ships | Questions only if unclear, a short plan beyond one-sentence changes, tests, review before the PR |
| Critical | Auth, payments, personal or health data, data migrations, a public API, or a repo's risk paths | A one-page brief approved before code, tests first, review on the brief and commits, `critical-readiness` before the PR |

Risk overrides size: a one-line change to the login code is Critical.

Navigator picks the level from, in order: what the developer said, the risk paths and risk areas, then the repo's default. If still unclear, it asks once.

## The type of work shapes the steps

| Type | Steps |
| --- | --- |
| New feature | Questions if unclear, plan, tests, build, review |
| Bug fix | `debug`: reproduce, root cause, fix, regression test, review |
| Refactor | Behaviour stays the same, existing tests stay green, architecture review |
| New project | `architecture-inception`, then `project-setup`, then features |
| Incident follow-up | `debug`, regression test, a Gotchas line in AGENTS.md |
| Infrastructure | Questions on blast radius and rollback, plan, change, review |

## When Navigator asks

Only when it can't say what "done" means in one sentence, when acceptance criteria or edge cases are missing, or when the change raises a design choice. A clear ask gets no questions. Each question comes with options, trade-offs, a recommendation and a reason, so new hires learn the team's standards as they work.

## When Navigator comes back to the developer

1. The level, when it isn't obvious or is Critical.
2. The plan or brief, for a yes before code.
3. Any design decision during the build: a new dependency, pattern, datastore or public API change. It never picks silently.
4. Ready for PR: what was built, the commands it ran and their results, what the reviewer found and what was done, and what was skipped. Then: open the PR, keep the branch, or discard it.

## The reviewer

Navigator doesn't check its own work. The reviewer works in a fresh context with its own instructions and reference notes (architecture principles, a security checklist, stack checklists and your company principles). It reviews in two passes: first, does the change match what was asked; then, is it correct, secure, well designed, tested and up to the team's standards. It runs the team's linters and tests, never edits code, and sorts findings as blocking, important or minor. Decisions it thinks a senior engineer should see get marked, so human review can be added for just those later.

## How Navigator stays on in each tool

| Tool | How Navigator is loaded | Reviewer |
| --- | --- | --- |
| Claude Code | A session-start hook loads the playbook into every session | `reviewer` subagent in `.claude/agents/` |
| GitHub Copilot | `navigator` custom agent in `.github/agents/`; developers pick it once in the agent picker | `reviewer` custom agent |
| Cursor | Always-on rule in `.cursor/rules/navigator.mdc` | Reads `.claude/agents/reviewer.md`; or a new chat with `.agentic/reviewer.md` |

All three also read AGENTS.md, which says in short that Navigator runs every task.

## What's guaranteed, and what's guidance

Navigator, the reviewer and the skills are guidance: good defaults the developer can override ("skip the questions", "just build it"). Uniformity comes from those defaults and the shared template, not enforcement.

A small floor holds whatever the tool does, because git and CI check it:

- A secret scan before each commit (pre-commit) and in CI.
- Spike branches can't merge to main.
- A change to a risk path needs "Level: Critical" in the PR.
- New dependencies and large PRs get a warning.
- A person reviews and merges every change to main (branch protection).

## Where the ideas come from

AWS AI-DLC (workflow depth by type and risk), Anthropic's Claude Code guidance (explore, plan, code, verify; a fresh context for review), Superpowers (evidence before "done", root cause first, careful handling of review findings), Matt Pocock's skills (questions, TDD, PRs) and Ponytail (lean code). See CREDITS.md.
