# Tool setup

What each tool reads, and anything a developer needs to do once. Formats checked on 11 Dec 2026.

## Claude Code

| File | What it does |
| --- | --- |
| `CLAUDE.md` | Imports AGENTS.md (`@AGENTS.md`) |
| `.claude/settings.json` | Registers the session-start hook |
| `.claude/hooks/navigator-context.sh` | Loads `.agentic/navigator.md` into every session (start, resume, clear, compact) |
| `.claude/agents/reviewer.md` | The reviewer subagent: read, search and shell tools only |
| `.claude/skills/` | Our seven skills plus the bundled third-party skills (the source copy) |

Once per developer:

1. Trust the folder when Claude Code asks. Project hooks run only in trusted folders.
2. Check the hook ran: start a session and ask "which workflow are you following?" It should name Navigator.
3. On macOS or Linux, the hook must be executable: `chmod +x .claude/hooks/*.sh scripts/agentic/*.sh` (the template and install script already do this).
4. Windows: the hook is a bash script, so it needs Git Bash or WSL. If neither is available, Navigator still runs through AGENTS.md, which tells Claude to read `.agentic/navigator.md`.

Why a hook and not the `agent` setting: Claude Code can also run the whole session as a named agent (`"agent": "navigator"` in settings), but that replaces Claude Code's own system prompt. The hook adds Navigator on top of it, so developers keep everything Claude Code already does well.

Matt Pocock's skills, Ponytail and the useful parts of Superpowers are bundled in the repo (see BUNDLED-SKILLS.md), so there is nothing to install. Optional: Anthropic's Security Guidance plugin for Critical work. Claude Code's own `/code-review` and `/security-review` are available to the reviewer.

## GitHub Copilot (VS Code and Copilot CLI)

| File | What it does |
| --- | --- |
| `AGENTS.md` | Shared rules |
| `.github/agents/navigator.agent.md` | The Navigator custom agent |
| `.github/agents/reviewer.agent.md` | The reviewer custom agent: read, search and run commands |
| `.github/skills/` | Copy of the skills |

Once per developer:

1. VS Code: open Copilot Chat, open the agent picker and choose **navigator**. Copilot CLI: use `/agent` and choose navigator.
2. Make sure Copilot reads AGENTS.md (on by default in recent versions; in VS Code look for the "use AGENTS.md file" chat setting).
3. If skills don't show up, check that agent skills are turned on in your Copilot settings.

To confirm in the pilot: whether Navigator can be set as the default agent so developers don't pick it each session.

## Cursor

| File | What it does |
| --- | --- |
| `AGENTS.md` | Shared rules |
| `.cursor/rules/navigator.mdc` | Navigator as an always-applied rule |
| `.cursor/skills/` | Copy of the skills |
| `.claude/agents/reviewer.md` | Cursor reads Claude Code's agent folder for subagents |

Once per developer: nothing beyond opening the repo. Check in Cursor's settings that the navigator rule shows as "Always".

To confirm in the pilot: that Cursor lists the reviewer as a subagent. If it doesn't, Navigator falls back to a new chat with `.agentic/reviewer.md`.

## All tools

- Secret scan before each commit: `pip install pre-commit && pre-commit install`.
- Bundled skills: `docs/agentic/BUNDLED-SKILLS.md`.
