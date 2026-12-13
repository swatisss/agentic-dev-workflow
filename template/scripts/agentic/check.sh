#!/usr/bin/env bash
# Health check for the Navigator workflow in this repo. Reports problems; changes nothing.
# Exit 1 only for things that break the workflow; TODOs and optional parts are warnings.
set -uo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"
fail=0
ok()   { echo "ok    $1"; }
warn() { echo "warn  $1"; }
bad()  { echo "FAIL  $1"; fail=1; }

for f in AGENTS.md CLAUDE.md .agentic/navigator.md .agentic/reviewer.md .claude/settings.json .claude/hooks/navigator-context.sh; do
  [ -f "$f" ] && ok "$f present" || bad "$f missing"
done

if [ -f AGENTS.md ]; then
  lines=$(wc -l < AGENTS.md)
  [ "$lines" -le 150 ] && ok "AGENTS.md is $lines lines (limit 150)" || warn "AGENTS.md is $lines lines; trim it below 150"
  todos=$(sed -n '/^## Project facts/,/^## /p' AGENTS.md | grep -c 'TODO' || true)
  [ "$todos" -eq 0 ] && ok "Project facts filled in" || warn "Project facts has $todos TODO line(s); run the agentic-setup skill"
fi

for s in .claude/skills/*/SKILL.md; do
  name=$(sed -n 's/^name: *//p' "$s" | head -1)
  desc=$(sed -n 's/^description: *//p' "$s" | head -1)
  dir=$(basename "$(dirname "$s")")
  if [ "$(head -1 "$s")" != "---" ] || [ -z "$name" ] || [ -z "$desc" ]; then bad "$s has no name or description in its frontmatter"
  elif [ "$name" != "$dir" ]; then bad "$s: name '$name' doesn't match its folder '$dir'"
  else ok "skill $name"; fi
done

if [ -f scripts/agentic/sync.sh ]; then
  if bash scripts/agentic/sync.sh --check >/dev/null; then ok "tool copies in sync"; else bad "tool copies out of date; run scripts/agentic/sync.sh"; fi
else
  bad "scripts/agentic/sync.sh missing"
fi
[ -x .claude/hooks/navigator-context.sh ] || warn "Claude Code hook isn't executable; run: chmod +x .claude/hooks/navigator-context.sh scripts/agentic/*.sh"

if [ -d .git ]; then
  [ -f .git/hooks/pre-commit ] && ok "pre-commit hook installed" || warn "pre-commit hook not installed (pip install pre-commit && pre-commit install)"
fi
grep -q '@your-org' .github/CODEOWNERS 2>/dev/null && warn "CODEOWNERS still has placeholder handles" || ok "CODEOWNERS handles set"

echo
[ "$fail" -eq 0 ] && echo "Navigator workflow: ready" || echo "Navigator workflow: needs fixing (see FAIL lines)"
exit "$fail"
