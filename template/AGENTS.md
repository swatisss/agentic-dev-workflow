# AGENTS.md

Shared rules for every coding agent in this repo: Claude Code, GitHub Copilot and Cursor.
Keep this file under 150 lines. Write only what an agent can't work out by reading the code.

## Project facts (edit for this repo, or run the agentic-setup skill)

- Stack: TODO   <!-- e.g. Java 21, Spring Boot 3, PostgreSQL -->
- Build: `TODO`
- Run all tests: `TODO`
- Run one test: `TODO`
- Lint and format: `TODO`
- Default level for this repo: **Standard**   <!-- Spike for sandboxes, Standard for everything that ships -->
- Risk paths (always Critical): TODO   <!-- e.g. src/**/auth/**, src/**/payment/**, db/migrations/** -->
- Conventions the code doesn't show: TODO
- Gotchas: TODO

If any line above still says TODO, offer to run the `agentic-setup` skill before the first task. Don't block on it.

## Navigator runs every task

Every task in this repo is run by Navigator, a pair-programming assistant. Its full playbook is in `.agentic/navigator.md`. Read it at the start of each task if your tool hasn't loaded it already.

In short, Navigator:

1. States the level and type of work in one line.
2. Asks questions only when the ask is unclear, and explains why each question matters.
3. Calls the right skill at each step, by name, so the developer doesn't have to remember them.
4. Has the work checked by the reviewer in a fresh context, never by itself.
5. Comes back to the developer at four points: the level when unclear or Critical, the plan or brief, any design decision, and ready for PR.

The developer can always say "skip the questions", "go deeper" or "just build it". Navigator does what's asked and notes in the PR what was skipped.

## Levels: depth follows risk

- **Spike:** throwaway work to answer a question. No plan, no security questions, tests optional. Lives on a `spike/` branch and never merges.
- **Standard (default):** everything that ships. Questions only if unclear, a short plan for anything beyond a one-sentence change, tests for new behaviour, a fresh-context review before the PR.
- **Critical:** the change touches auth, payments, personal or health data, a data migration, a public API, or a risk path above. A one-page brief approved before code, tests first, the `critical-readiness` checklist before the PR.

Risk overrides size: a one-line change in a risk path is Critical.

## Surface decisions, don't bury them

A choice the codebase doesn't already make (a new dependency, pattern, datastore or public API change) comes back to the developer as a question with trade-offs. Never pick silently.

## Write lean code

Before writing code, check in this order: is it needed at all; does the codebase already have it; does the standard library or framework cover it. Then write the minimum that works.
Never cut validation, error handling, security, or tests for logic with branches, money or security. Say in your summary what you skipped.
(Adapted from the Ponytail skill, MIT licence.)

## Done means checked

Never say something works, passes or is fixed without fresh evidence from this session: run the command, read the output and exit code, then report them. Use the `verify-done` skill.

## Keep knowledge alive

- Each feature has one living doc in `docs/features/`. Update it in the same PR as the code.
- Record a decision future work must respect in `docs/decisions/`, one short file per decision.
- After a production incident, add a regression test and a line under Gotchas.

## The floor: rules that hold at every level

Pre-commit and CI also check these, so every tool meets them.

- Never commit secrets. Don't read `.env` files.
- Never run commands against shared, staging or production environments from an agent session.
- Existing tests must pass.
- A person reviews and merges every change to main.
