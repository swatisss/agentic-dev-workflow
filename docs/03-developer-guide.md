# Developer guide

Navigator is your pair-programming partner. You drive; it navigates. This page is all you need day to day.

## First time in a repo

1. Nothing to install: every skill Navigator uses is bundled in the repo (`docs/agentic/BUNDLED-SKILLS.md`). You never need to remember skill names; Navigator calls them.
   You can always say **"skip the questions"**, **"go deeper"** or **"just build it"**.
2. Open the repo in your tool and say `setup`. If the project facts are already filled in, it just checks everything's wired up.
3. In Copilot, pick **navigator** in the agent picker. In Claude Code and Cursor it's on already.

## Working with Navigator

Describe the task the way you'd describe it to a colleague. Navigator replies with one line, like:

> Standard, new feature. The ask is clear, so no questions. Here's a four-step plan.

Then it works, and stops for you only at four points:

1. **The level**, if it's unclear or Critical.
2. **The plan or brief**: say yes, or change it.
3. **A design decision**: it gives you options, trade-offs and a recommendation. You choose.
4. **Ready for PR**: what it built, the commands it ran and their results, what the reviewer found, what it skipped. You choose: open the PR, keep the branch, or throw it away.

## Saying what you want

| You say | Navigator does |
| --- | --- |
| `spike: try a Redis cache for the product list` | Spike: no plan, no questions, `spike/` branch |
| `add pagination to the orders API` | Standard: picks the type of work from your words |
| `critical: change how we store member addresses` | Critical: brief first |
| `fix: login fails when the email has a plus sign` | Bug fix: reproduces it before changing anything |
| `skip the questions` | Stops asking; states its assumptions instead |
| `go deeper` | Moves up a level, or asks the questions it skipped |
| `just build it` | Skips the plan; still runs tests and checks |
| `review this` | Calls the reviewer on your current changes |
| `setup` | Runs agentic-setup |
| `write a skill for our migration steps` | Runs skill-builder |

You don't need to remember skill names. If you want one, name it and Navigator will use it.

## The levels in one line each

- **Spike:** answer a question fast. Never merges.
- **Standard:** everything that ships. The default.
- **Critical:** auth, payments, personal or health data, migrations, public APIs, and your repo's risk paths. Brief first, tests first.

## Your PR

Navigator fills in the PR template: level, type, before and after, what it checked, reviewer findings, docs changed, and what was skipped. Keep "Level: Critical" in the description for Critical work; CI checks it for risk paths.

A person still reviews and merges every PR.

## The floor

These hold whatever you or the tool do:

- No secrets in code. The pre-commit hook and CI scan for them.
- No commands against shared, staging or production environments from an agent session.
- Existing tests pass.
- Spike branches don't merge.

## Tips

- Short, specific asks get better results. Point to an existing file that shows the pattern you want.
- If Navigator asks a question the code could answer, say so. That's a bug in the kit worth reporting.
- When it gets something wrong twice, add a line to AGENTS.md (Conventions or Gotchas), or ask for a skill with `skill-builder`.
