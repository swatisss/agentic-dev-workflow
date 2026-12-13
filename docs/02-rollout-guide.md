# Rollout guide

For the person rolling the kit out to teams. It takes about half a day to set up, then a two-week pilot.

## 1. Before you start (30 minutes)

1. Read [01-how-it-works.md](01-how-it-works.md).
2. Run the kit's own test: `bash tests/test-kit.sh`. All 25 checks should pass.
3. Fill in `template/.agentic/reference/company-principles.md` with what you already know: approved datastores and platforms, two or three principles, and what needs a senior eye. Leave the rest as TODO; it grows from review feedback.
4. Check `template/.agentic/reference/stack-checklists.md` covers the stacks your teams use. Add any that are missing, five lines each at most.
5. Check the install commands in `template/docs/agentic/COMMUNITY-SKILLS.md` against each project's README. They change often.

## 2. Create two repos in your GitHub organisation (30 minutes)

**The kit repo** (`agentic-dev-workflow`): this whole folder. It's where the kit is maintained and versioned.

```bash
cd agentic-dev-workflow
git init -b main
git add -A
# On Windows, mark the scripts as runnable for Mac and Linux users:
git add --chmod=+x scripts/*.sh template/scripts/agentic/*.sh template/.claude/hooks/*.sh
git commit -m "agentic-dev-workflow 2.0.0"
# create an internal repo on GitHub, then:
git remote add origin <your kit repo URL> && git push -u origin main
```

**The template repo** (for example `agentic-dev-template`): the contents of `template/` only.

```bash
mkdir ../agentic-dev-template && cp -R template/. ../agentic-dev-template/
cd ../agentic-dev-template
chmod +x scripts/agentic/*.sh .claude/hooks/*.sh
git init -b main && git add -A
git add --chmod=+x scripts/agentic/*.sh .claude/hooks/*.sh
git commit -m "Team template from agentic-dev-workflow 2.0.0"
git remote add origin <your template repo URL> && git push -u origin main
```

**On Windows (PowerShell).** The zip already holds an `agentic-dev-workflow` folder, so unzip it into your projects folder and work inside that folder, not the one above it.

```powershell
cd C:\path\to\Projects
Expand-Archive <path to>\agentic-dev-workflow-2.0.0.zip -DestinationPath .
cd agentic-dev-workflow
git init -b main
git add -A
git add --chmod=+x scripts/*.sh template/scripts/agentic/*.sh template/.claude/hooks/*.sh
git commit -m "agentic-dev-workflow 2.0.0"

# template repo
Copy-Item -Recurse template ..\agentic-dev-template
cd ..\agentic-dev-template
git init -b main
git add -A
git add --chmod=+x scripts/agentic/*.sh .claude/hooks/*.sh
git commit -m "Team template from agentic-dev-workflow 2.0.0"
```

On GitHub, open the template repo's Settings and tick **Template repository**. Teams can now press **Use this template** to start a new repo with everything in place.

Keep both repos internal. Point CODEOWNERS in the kit repo at the people who maintain the kit.

## 3. Pilot (two weeks)

Pick three to five developers: at least one per tool (Claude Code, Copilot, Cursor), and at least one new hire.

**Day 1, together (one hour):**

1. Each person creates a repo from the template, opens it and says `setup`. Note how long it takes and what it asks.
2. Each person runs the same small task three times, as a Spike, as Standard and as Critical. For example: "a REST API for orders with create, read, update and delete", in their usual stack.
3. One person tries a new project from an empty repo: `setup` should offer architecture-inception and project-setup.

**The pilot passes when:**

- `setup` finishes in under 15 minutes and leaves only the admin steps.
- A Spike asks nothing about security or identity.
- Standard asks only when the ask is unclear, and runs the reviewer before the PR.
- Critical writes a brief, asks the right questions, gets reviewed and runs critical-readiness.
- Navigator calls skills without being told, in all three tools.
- Nobody had to remember a skill name.

**Then real tickets for two weeks.** Track, per task: number of questions, time to first PR, how often the developer overrode Navigator, reviewer findings that turned out real, and PRs sent back by human reviewers.

**Things to confirm in the pilot** (I couldn't test these without the tools themselves):

- Copilot: whether developers can make Navigator their default agent, or have to pick it each session.
- Cursor: whether it picks up `.claude/agents/reviewer.md` as a subagent, and which skill folder it reads.
- Claude Code: that the session-start hook runs after the developer trusts the folder.

## 4. Roll out to teams

1. **Announce** with a short message: what it is, that it's optional beyond the floor, and the two-minute start ("Use this template, then say setup"). A draft is below.
2. **Run a 30-minute demo** per team: create a repo, setup, one Standard task end to end.
3. **Turn on branch protection** for each team's main branch (repo admins): require a pull request with one approval, require review from code owners, and require the `agentic-guardrails` check and the team's test check.
4. **Existing repos:** teams run `scripts/install.sh` from the kit repo, then `setup`.
5. **Name a kit owner** in each team, who sends improvements back to the kit as PRs.

### Draft announcement

> We're rolling out Navigator, a pair-programming assistant that runs our development workflow inside Claude Code, Copilot or Cursor. It works out how much process a task needs, asks questions only when something's unclear, gets your work reviewed in a fresh context, and checks back with you before anything important. You stay in charge: say "skip the questions" or "just build it" any time.
>
> To start: create your repo from the template (or run the install script on an existing one), open it in your tool and say "setup". The developer guide has everything else.

## 5. Keep it healthy

- **Monthly (30 minutes):** look at the pilot metrics, read a few PRs, and update `company-principles.md` with feedback that came up twice. Review upstream changes to community skills before moving their pin.
- **When the kit changes:** bump `VERSION`, add a CHANGELOG line, update the template repo, and tell teams to run `drift-report.sh`.
- **When a team writes a useful skill:** they use `skill-builder`, then open a PR to the kit repo with the test tasks.

## Left for later

These were left out on purpose, to keep the first rollout light:

- Organisation-wide admin settings for the tools (managed settings, allowed plugins).
- Mandatory human architecture review. The reviewer marks decisions for a senior eye; add human review for just those once you see how often they come up.
- Metrics dashboards. Start with the pilot spreadsheet.
