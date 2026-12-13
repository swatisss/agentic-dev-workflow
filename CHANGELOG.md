# Changelog

## 2.2.0 (13 Dec 2026)

- Default plus extras: 19 skills on by default; 14 (spec and ticket skills, architecture and retro passes, the Superpowers planning and execution skills) moved to `docs/agentic/extras/`, off until a team runs `scripts/agentic/skill.sh enable <name>`. Fewer overlapping instructions, more predictable Navigator.
- New `scripts/agentic/skill.sh` (list, enable, disable); tests cover it.

## 2.1.1 (13 Dec 2026)

- Navigator now says to actually invoke each skill. In the pilot it was imitating skills inline and never calling them; after the change it calls `tdd` before building.

## 2.1.0 (13 Dec 2026)

- Bundled third-party skills so developers install nothing: 16 of Matt Pocock's, Ponytail (2), and 8 of Superpowers (the ones we had not already adapted). MIT licences and pinned commits in `template/.agentic/third-party/LICENSES.md`.
- `docs/agentic/COMMUNITY-SKILLS.md` replaced by `BUNDLED-SKILLS.md`. Navigator no longer says "if installed".
- Tests: UTF-8 frontmatter read, bundled-skill count.

## 2.0.1 (13 Dec 2026)

- Found in the first pilot run: on Windows, git's autocrlf made `sync.sh --check` and `check.sh` report a fresh repo as out of date. Added `.gitattributes` (LF everywhere) to the kit and the template.
- tests/test-kit.sh needs `python3` and PyYAML; troubleshooting now says so for Windows.
- Rollout material moved out of the repo to the internal wiki.

## 2.0.0 (11 Dec 2026)

- The kit is named agentic-dev-workflow (it was navigator-kit). Navigator stays the assistant's name.
- Navigator replaces start-task: one assistant runs the workflow in all three tools, loaded automatically (Claude Code session-start hook, Copilot custom agent, Cursor always-on rule).
- New reviewer agent: fresh context, read-only, two-pass review with findings by severity.
- Levels are now Spike, Standard and Critical, set by risk rather than destination. Type of work (feature, bug fix, refactor, new project, incident follow-up, infrastructure) shapes the steps.
- New skills: agentic-setup, project-setup, architecture-inception, verify-done, debug, skill-builder. production-readiness becomes critical-readiness.
- Reference notes for the reviewer: architecture principles, security checklist, stack checklists, company principles.
- One sync script builds every tool's copy from the sources; check.sh and drift-report.sh catch drift.
- CI guardrails are now stack-agnostic; teams keep their own build and test CI.

## 1.0.0 (11 Dec 2026)

- First kit: AGENTS.md with Spike, Feature and Production modes; start-task and production-readiness skills; guardrails CI. Replaced by 2.0.0.
