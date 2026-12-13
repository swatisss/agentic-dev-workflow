# Reference

## Agents

| Agent | Source | Role |
| --- | --- | --- |
| Navigator | `.agentic/navigator.md` | Runs every task: level and type, questions, skills, plan, review, the four check-ins, finishing |
| Reviewer | `.agentic/reviewer.md` | Fresh-context, read-only review: matches the ask, then correctness, security, design, tests, standards. Runs checks. Findings as blocking, important or minor |

## Our skills

| Skill | Use when | Output |
| --- | --- | --- |
| agentic-setup | A repo from the template, TODOs in Project facts, or "setup" | Filled-in Project facts, synced tools, a list of what's left |
| project-setup | A new codebase or service | A minimal scaffold with formatter, linter, tests, lock file, CI steps, and a stack decision record |
| architecture-inception | A new product, service or major component | `docs/architecture/overview.md`, first decision records, risk paths |
| critical-readiness | Critical work before the PR | A nine-item table with gaps first |
| verify-done | Before saying done, fixed, passing or working | The command, exit code and output as evidence |
| debug | A bug, failing test, error or incident | Root cause, fix, regression test; stops after three failed fixes |
| skill-builder | Writing or changing a skill or agent | A tested skill, synced to all tools, ready for a PR to the kit |

## Bundled third-party skills

19 skills are on by default in each repo's skills folder; 14 more are in `docs/agentic/extras/` and turn on with `scripts/agentic/skill.sh enable <name>`. The full list, with what Navigator uses each for, is in `docs/agentic/BUNDLED-SKILLS.md`; licences and pins are in `.agentic/third-party/LICENSES.md`.

| Pack | Author | Used for |
| --- | --- | --- |
| Matt Pocock's skills | Matt Pocock | Questions, prototype, tdd, code-review, pr (specs, tickets, architecture and retro are extras) |
| Ponytail | Dietrich Gebert | Lean building at every build step |
| Superpowers (selected, all extras) | Jesse Vincent | Plans, subagent-driven execution, worktrees, review handling, finishing a branch |
| /code-review, /security-review | Claude Code, built in | Reviewer, for Claude Code users |

## Files in each repo

| Path | Owner | Purpose |
| --- | --- | --- |
| `AGENTS.md` | Team (facts), kit (rest) | Shared rules for all tools |
| `CLAUDE.md` | Kit | Imports AGENTS.md for Claude Code |
| `.agentic/navigator.md`, `.agentic/reviewer.md` | Kit | Agent sources |
| `.agentic/reference/` | Kit and team | Principles and checklists the reviewer uses |
| `.agentic/kit-version` | Kit | Which kit version the repo has |
| `.claude/settings.json`, `.claude/hooks/` | Kit | Loads Navigator in Claude Code |
| `.claude/agents/reviewer.md` | Generated | Reviewer for Claude Code and Cursor |
| `.claude/skills/` | Kit | Skill sources |
| `.github/agents/`, `.github/skills/` | Generated | Copilot's copies |
| `.cursor/rules/navigator.mdc`, `.cursor/skills/` | Generated | Cursor's copies |
| `.github/workflows/agentic-guardrails.yml` | Kit (risk paths: team) | The floor in CI |
| `.github/pull_request_template.md` | Kit | Level, checks, findings, skipped |
| `.github/CODEOWNERS` | Team | Routes risk paths to owners |
| `.pre-commit-config.yaml` | Kit | Secret scan before each commit |
| `docs/agentic/BRIEF.template.md` | Kit | One-page brief for Critical work |
| `docs/agentic/BUNDLED-SKILLS.md` | Kit | What's bundled and how to update |
| `docs/decisions/`, `docs/features/`, `docs/architecture/` | Team | Living docs |
| `scripts/agentic/sync.sh` | Kit | Builds each tool's copies; `--check` reports drift |
| `scripts/agentic/check.sh` | Kit | Health check |

## CI guardrails

| Check | Result |
| --- | --- |
| Branch starts with `spike/` | Fails |
| Secrets in the new commits (gitleaks) | Fails |
| A changed file matches `RISK_PATHS` and the PR body lacks `Level: Critical` | Fails |
| Risk-path change with no `docs/features/` update | Warning |
| A dependency file changed | Warning |
| More than `LARGE_PR_LINES` (600) lines added | Warning |

Edit `RISK_PATHS` to match the risk paths in AGENTS.md. Your own CI runs the build and tests.

## Scripts

| Command | Where | What it does |
| --- | --- | --- |
| `bash scripts/install.sh <repo>` | Kit | Adds the kit to an existing repo; never overwrites |
| `bash scripts/drift-report.sh <repo>` | Kit | Compares a repo with the central kit |
| `bash tests/test-kit.sh` | Kit | 25-check end-to-end test |
| `bash scripts/agentic/sync.sh [--check]` | Repo | Builds or checks each tool's copies |
| `bash scripts/agentic/check.sh` | Repo | Health check: ok, warn or FAIL per item |
