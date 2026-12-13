---
name: skill-builder
description: Use when the developer wants to create, change or test a skill or agent for this repo or the team kit, or says the agent keeps getting something wrong that a skill could fix. Writes skills the team's way and tests them before they're shared.
---

# Skill builder

Help the developer write a skill (or an agent definition) that works in Claude Code, Copilot and Cursor, and prove it helps before it's shared.

## 1. Look first

Check `.claude/skills/`, `.agentic/` and `docs/agentic/COMMUNITY-SKILLS.md` for something that already does the job. Improving an existing skill beats adding a new one. If a community skill fits, suggest installing it instead.

## 2. Watch it fail

Agree with the developer on one or two realistic test tasks. Run the task without the new skill (in a fresh session or subagent) and note exactly where the agent goes wrong. That list is what the skill must fix. If the agent gets it right without the skill, stop: no skill needed.

## 3. Write only what's missing

- Put the skill in `.claude/skills/<name>/SKILL.md`. Name: lowercase, hyphens, a verb or job (`write-migration`, not `migrations-helper`).
- The `description` starts with "Use when" and lists the situations that should trigger it. It says when, not how; the agent decides from this line alone.
- The body covers what the agent can't work out from the code: the team's choices, the order of steps, the traps. Leave out what any good engineer would do anyway.
- Keep it short. A skill loaded often stays under about 200 words; others under about 500. Move long reference material into a file beside SKILL.md and point to it.
- Write steps as plain instructions. Show one small example if it saves explanation.
- For an agent, write the body as the agent's role and rules, and list the tools it needs and no more.

## 4. Test it

Run the same test tasks with the skill. Compare with step 2. Close each gap it left, then run again. Also try one task where the skill should not trigger, and check it doesn't.

## 5. Fit it into the kit

- Add a line to the step table in `.agentic/navigator.md` if Navigator should call it.
- Credit and licence for anything adapted from someone else's skill.
- Mark any script the skill runs for review in the PR, since it runs with the developer's permissions.
- Run `scripts/agentic/sync.sh` so Copilot and Cursor get it.

## 6. Share it

Ask the `reviewer` agent to check it. For a team-wide skill, open a PR to the central kit with the test tasks and the before-and-after results, so others can rerun them.

_Draws on Superpowers' writing-skills (github.com/obra/superpowers, MIT licence), Anthropic's skill-creator and Matt Pocock's writing-for-agents._
