---
name: project-setup
description: Use when starting a new codebase or service, when the repo has no source code yet, or when the developer asks to scaffold, bootstrap or set up a stack. Sets up the stack the team chose, with sound defaults, without imposing a template.
---

# Project setup

The team chooses its stack. Your job is to set that stack up well and quickly.

## 1. Settle the choices

If `docs/architecture/` has an inception from `architecture-inception`, read it and use its choices. Otherwise ask, one at a time and only what's missing:

1. Language and framework (and version).
2. Kind of project: API service, web app, worker, library, CLI, data pipeline.
3. Datastore and messaging, if any.
4. Where it will run, if it affects the setup (container, serverless, VM).

Offer a recommendation with each question, based on what other repos in the organisation use if you can see them. Note any choice outside `.agentic/reference/company-principles.md` "Approved building blocks" as a decision to record.

## 2. Scaffold with the stack's own tools

Use the framework's official generator or starter where one exists (for example Spring Initializr, `npm create`, `uv init`). Don't hand-write what the generator makes. Keep the first version minimal: one health endpoint or one example path, end to end.

## 3. Add the defaults every project gets

Take the tooling for this stack from `.agentic/reference/stack-checklists.md`:

- Formatter and linter, with config committed.
- A test framework with one passing test.
- A dependency lock file.
- Architecture tests where the stack has them, with one rule matching the inception's module boundaries.
- A `.gitignore` that covers secrets and local env files.
- A README with how to build, test and run.
- CI steps for build, test and lint added to the existing workflow.

## 4. Record and hand over

- Write the stack choices as `docs/decisions/0001-stack.md`.
- Fill in the Project facts in AGENTS.md (commands, stack, risk paths), or run `agentic-setup`.
- Run the build and tests, then `verify-done`, and show the results.

Report what you created and what the developer should decide next. Then Navigator carries on with the first feature.
