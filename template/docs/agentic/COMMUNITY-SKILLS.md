# Community skills

Navigator calls these by name. Each developer installs them once for the tool they use. They're optional: if one is missing, Navigator does the step itself and says which skill was missing.

Install commands come from each project's README, read on 11 Dec 2026. Check the README again before rollout; they change often.

## Matt Pocock's skills (github.com/mattpocock/skills)

Used: grill-me, grill-with-docs, to-questionnaire, prototype, tdd, code-review, pr, improve-codebase-architecture, retro.

- Claude Code: `claude plugin install mattpocock-skills@claude-plugins-official`
- GitHub Copilot: `copilot plugin marketplace add mattpocock/skills`, then `copilot plugin install mattpocock-skills@mattpocock`
- Cursor: `npx skills@latest add mattpocock/skills -a cursor`
- Then once per repo, in any tool: `/setup-matt-pocock-skills`.

## Ponytail (github.com/DietrichGebert/ponytail)

Lean building: the minimum code that works, without cutting validation, error handling or security.

- Claude Code: `/plugin marketplace add DietrichGebert/ponytail`, then `/plugin install ponytail@ponytail`
- Copilot and Cursor: AGENTS.md already carries Ponytail's lean-code rules. For the full skill, follow Ponytail's INSTALL.md.

## Claude Code extras

- Bundled: `/code-review`, `/security-review`. The reviewer agent may use them.
- Optional plugin for Critical work: Anthropic's Security Guidance.

## Not installed

Superpowers (github.com/obra/superpowers). Its best ideas are adapted into our own `verify-done`, `debug` and `skill-builder` skills and into Navigator and the reviewer. Developers who like it can still install it for themselves.

## Pinning

Plugin installs update themselves. Before team-wide rollout, keep a reviewed copy of each pack in a team-owned repo at a known commit, install from that copy, and review upstream changes monthly. Skills run with the developer's permissions, so treat an update like a dependency upgrade.
