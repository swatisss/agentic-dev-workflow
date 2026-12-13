---
name: agentic-setup
description: Use when a repo was just created from the team template or the kit was just copied in, when AGENTS.md still has TODO in Project facts, or when the developer says "setup", "set up this repo" or "onboard this repo". Fills in the project facts, wires the workflow into each tool and reports what's left.
---

# Agentic setup

Set this repo up for the Navigator workflow. Work it out from the repo first; ask only what you can't tell. Show every change before you make it, never overwrite a file the team has edited without asking, and never push.

## 1. Look at the repo

- Is there source code yet? If not, this is a new project: say so and offer to run `architecture-inception`, then `project-setup`, before coming back here. Stop until the developer answers.
- Find the stack from the build files (`pom.xml`, `build.gradle`, `package.json`, `pyproject.toml`, `go.mod`, `*.csproj` and so on).
- Find the build, test, single-test and lint commands from those files, the README and CI config. Prefer commands the repo already uses.
- Find likely risk paths: folders or packages named like auth, security, payment, billing, account, patient, member, pii, migration, and any public API definitions.
- Check which tool folders exist: `.claude/`, `.github/`, `.cursor/`.

## 2. Fill in Project facts

Draft the Project facts section of AGENTS.md from what you found. Show it to the developer as a short list and ask one question: "Anything to change before I save this?" Mark anything you guessed with "(guessed)". Ask for the default level only if the repo looks like a sandbox; otherwise use Standard.

Save it once they agree. Leave a TODO for anything nobody knows yet; don't invent conventions.

## 3. Wire up the tools

Run `scripts/agentic/sync.sh`. It copies the skills and agents into the folders Copilot and Cursor read and checks nothing drifted. Show its output.

## 4. Offer the optional parts

Offer each one in a line; do only what the developer says yes to. These install things on the developer's machine, so never run them without a yes.

1. **Bundled skills**: nothing to install. Mention that Matt Pocock's skills read per-repo config, and offer `setup-matt-pocock-skills` once (issue tracker, labels).
2. **Secret scan before each commit:** `pre-commit install` (needs `pip install pre-commit` first).
3. **CODEOWNERS:** ask for the team handles for the risk paths, or leave the TODO.
4. **CI risk paths:** copy the risk paths into `.github/workflows/agentic-guardrails.yml` so CI agrees with AGENTS.md.

## 5. Check and report

Run `scripts/agentic/check.sh` and show the result. Then report in this order:

- What you set up.
- What's still TODO, with who usually fills it in.
- What only a repo admin can do: branch protection on main (require a PR, one approval, code owner review, and the `agentic-guardrails` and test checks).

Offer to commit the changes on a branch named `chore/agentic-setup`. Don't push unless the developer asks.
