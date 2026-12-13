#!/usr/bin/env bash
# SessionStart hook: loads the Navigator playbook into every Claude Code session in this repo,
# so the workflow runs without the developer having to invoke anything.
ROOT="${CLAUDE_PROJECT_DIR:-$(cd "$(dirname "$0")/../.." && pwd)}"
PLAYBOOK="$ROOT/.agentic/navigator.md"
[ -f "$PLAYBOOK" ] || exit 0
echo "This repository uses the Navigator workflow described in AGENTS.md. The team's Navigator playbook for this session is below."
echo
cat "$PLAYBOOK"
