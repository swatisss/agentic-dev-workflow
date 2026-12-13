# agentic-dev-workflow

An AI-assisted development workflow for teams using Claude Code, GitHub Copilot or Cursor, with Navigator, a pair-programming assistant that runs it. Version 2.2.0.

Every developer gets **Navigator**, a pair-programming assistant that runs the workflow for them: it picks how much process a task needs, asks questions only when the ask is unclear, calls the right skill at each step, has the work checked by a **reviewer** in a fresh context, and comes back to the developer at four set points. Developers hand over the judgment, not the decisions.

Nothing is mandatory beyond a small floor (no secrets, tests pass, a person merges). Teams choose their own stack; the kit helps them set it up well.

## Start here

| You are | Read | Time |
| --- | --- | --- |
| A developer using it | [docs/03-developer-guide.md](docs/03-developer-guide.md) | 10 min |
| Curious how it works | [docs/01-how-it-works.md](docs/01-how-it-works.md) | 10 min |
| Setting up a tool | [docs/04-tool-setup.md](docs/04-tool-setup.md) | 5 min per tool |
| Maintaining the kit | [docs/05-maintainer-guide.md](docs/05-maintainer-guide.md) | 15 min |
| Looking something up | [docs/06-reference.md](docs/06-reference.md), [docs/07-troubleshooting.md](docs/07-troubleshooting.md) | |

## Quick start

**A new project:** create a repo from the team template repo, open it in your tool and say `setup`. The `agentic-setup` skill fills in the project facts, wires up each tool and tells you what's left. On an empty repo it offers `architecture-inception` and `project-setup` first.

**An existing repo:**

```bash
bash scripts/install.sh /path/to/your/repo
```

Then open the repo in your tool and say `setup`.

**Then just work.** Describe the task. Navigator says the level and type of work in one line and takes it from there.

## What's inside

```
agentic-dev-workflow/
├── README.md                 this file
├── VERSION                   kit version
├── CHANGELOG.md, CREDITS.md
├── docs/                     guides for developers, tools and maintainers
├── scripts/
│   ├── install.sh            add the kit to an existing repo (never overwrites)
│   └── drift-report.sh       compare a repo with the central kit
├── tests/test-kit.sh         end-to-end test on a throwaway repo
└── template/                 the files that go into each repo (the template repo's contents)
    ├── AGENTS.md             shared rules, read by all three tools
    ├── CLAUDE.md             one line importing AGENTS.md
    ├── .agentic/             Navigator, reviewer and reference notes (the sources)
    ├── .claude/              skills (source), reviewer agent, session-start hook
    ├── .github/              Copilot agents and skills, CI guardrails, PR template, CODEOWNERS
    ├── .cursor/              Navigator rule and skills for Cursor
    ├── docs/                 brief, decision, feature and architecture templates
    └── scripts/agentic/      sync.sh and check.sh
```

## Our own pieces

Two agents and seven skills of our own, all optional except the floor. Bundled third-party skills are listed below the table.



| Piece | What it does |
| --- | --- |
| Navigator (agent) | Runs every task: level, questions, skills, review, check-ins with the developer |
| Reviewer (agent) | Fresh-context, read-only review in two passes, findings by severity |
| agentic-setup | One-word setup for a repo made from the template |
| project-setup | Scaffolds the stack the team chose, with sound defaults |
| architecture-inception | Architecture thinking before feature work on a new project |
| critical-readiness | Checklist for Critical work before the PR |
| verify-done | Fresh evidence before anyone says "done" |
| debug | Root cause before any fix, ends with a regression test |
| skill-builder | Writes and tests new skills and agents the team's way |

**Bundled third-party skills (MIT):** Matt Pocock's skills, Ponytail and selected Superpowers skills ship inside the template, so developers install nothing. 19 are on by default and 14 more sit in `docs/agentic/extras/` for teams to turn on with `scripts/agentic/skill.sh enable <name>`. See `template/docs/agentic/BUNDLED-SKILLS.md` and `template/.agentic/third-party/LICENSES.md`.

## Test the kit

```bash
bash tests/test-kit.sh
```

It installs the kit into a throwaway repo and runs 25 checks. All should pass.
