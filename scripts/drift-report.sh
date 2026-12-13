#!/usr/bin/env bash
# Compare a repo's kit-owned files with this central kit. Changes nothing.
#
#   scripts/drift-report.sh /path/to/repo
# Exit 0: in step. Exit 1: drift found.
set -uo pipefail
KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
REPO="${1:?Usage: drift-report.sh /path/to/repo}"
REPO="$(cd "$REPO" && pwd)"
drift=0

echo "Kit version: $(cat "$KIT_DIR/VERSION")   Repo: $(cat "$REPO/.agentic/kit-version" 2>/dev/null || echo unknown)"

# Kit-owned sources: should match the central kit. Teams change these through a PR to the kit.
owned=(.agentic/navigator.md .agentic/reviewer.md .agentic/reference/architecture-principles.md
       .agentic/reference/security-checklist.md .claude/hooks/navigator-context.sh
       scripts/agentic/sync.sh scripts/agentic/check.sh)
for s in "$KIT_DIR"/template/.claude/skills/*/; do owned+=(".claude/skills/$(basename "$s")/SKILL.md"); done

for f in "${owned[@]}"; do
  if [ ! -f "$REPO/$f" ]; then echo "missing  $f"; drift=1
  elif ! cmp -s "$KIT_DIR/template/$f" "$REPO/$f"; then echo "changed  $f"; drift=1; fi
done

# Team-owned files (AGENTS.md project facts, company-principles, stack-checklists) are expected to differ.
# Generated tool copies: check they match the repo's own sources.
if [ -f "$REPO/scripts/agentic/sync.sh" ]; then
  bash "$REPO/scripts/agentic/sync.sh" --check || drift=1
fi

[ "$drift" -eq 0 ] && echo "No drift from the central kit." || echo "Drift found. Copy the kit's version in, or send the team's change to the kit as a PR."
exit "$drift"
