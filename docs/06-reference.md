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

## Community skills Navigator calls

| Skill | From | When |
| --- | --- | --- |
| grill-me | Matt Pocock | Standard, when the ask is unclear |
| grill-with-docs | Matt Pocock | Critical work and inception |
| to-questionnaire | Matt Pocock | Decisions the developer doesn't own |
| prototype | Matt Pocock | Spikes |
| tdd | Matt Pocock | Standard and Critical builds |
| pr | Matt Pocock | Ready for PR |
| code-review, improve-codebase-architecture | Matt Pocock | Extra review and refactors |
| Ponytail | Dietrich Gebert | Every build step |
| /code-review, /security-review | Claude Code, bundled | Reviewer, for Claude Code users |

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
| `docs/agentic/COMMUNITY-SKILLS.md` | Kit | Install commands |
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
