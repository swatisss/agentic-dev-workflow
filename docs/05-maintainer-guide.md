# Maintainer guide

For whoever owns the kit. The rule of thumb: edit the sources, run the sync script, test, release.

## Sources and generated files

| Edit this (source) | Generates |
| --- | --- |
| `.agentic/navigator.md` | `.github/agents/navigator.agent.md`, `.cursor/rules/navigator.mdc` (Claude Code reads the source through the hook) |
| `.agentic/reviewer.md` | `.claude/agents/reviewer.md`, `.github/agents/reviewer.agent.md` |
| `.claude/skills/*/SKILL.md` | `.github/skills/`, `.cursor/skills/` |

Never edit a generated file; each one says so at the top. After editing a source, run `scripts/agentic/sync.sh` inside `template/`.

## Who owns what

| File | Owner |
| --- | --- |
| Navigator, reviewer, our seven skills, the bundled copies of third-party skills, scripts, hook | The kit. Teams change them by PR to the kit repo |
| AGENTS.md Project facts, CODEOWNERS | Each team |
| `company-principles.md` | The kit owner, from review feedback |
| `stack-checklists.md` | The kit owner, with teams adding their stack |
| `architecture-principles.md`, `security-checklist.md` | The kit, reviewed with architects and security |

## Making a change

1. Edit the source in `template/`.
2. `cd template && bash scripts/agentic/sync.sh`.
3. `bash tests/test-kit.sh` from the kit root. Add a test for anything new the scripts do.
4. Try the change in one tool on a real task.
5. Bump `VERSION` (patch for wording, minor for a new skill or behaviour, major for a change in how teams work), add a CHANGELOG line, open a PR.
6. After merge, copy `template/` into the template repo and tell teams.

## Adding a skill

Use the `skill-builder` skill. It checks nothing already does the job, has you watch the agent fail without the skill, writes only what's missing, tests it, and fits it into the kit (Navigator's step table, credits, sync). Keep skills loaded often under about 200 words.

The drift report treats every skill in `template/.claude/skills/` as kit-owned, so there's nothing else to register.

## Keeping teams in step

- `bash scripts/drift-report.sh /path/to/repo` lists kit-owned files that differ from the central kit, and generated copies out of date in the repo.
- Teams update by copying the changed files from the template repo, then running `scripts/agentic/sync.sh`.
- A team's improvement belongs in the kit: ask them to send it as a PR rather than keep a local change.

## Bundled third-party skills

- They're copied into `template/.claude/skills/` at a pinned commit recorded in `template/.agentic/third-party/LICENSES.md`. Nothing installs from a marketplace, so teams only change when we release.
- To update: re-copy the skill folders from upstream at a reviewed commit, update the pin, run `sync.sh` and `tests/test-kit.sh`, bump VERSION. Review the diff like a dependency upgrade; skills can run scripts with the developer's permissions.
- Default-on skills are in `.claude/skills/`; the rest are in `docs/agentic/extras/`. Keep the default set small: add to it only when Navigator calls the skill. Review usage monthly and demote unused skills to extras.
- Keep the MIT licence texts. If an upstream skill disappears or changes badly, we keep our copy.

## Keeping it lean

- Monthly: add anything someone had to tell the agent twice; delete lines nobody needed. Keep AGENTS.md under 150 lines and Navigator's playbook under about 120.
- Prefer improving a skill to adding one.
