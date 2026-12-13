#!/usr/bin/env bash
# Build each tool's copy of Navigator, the reviewer and the skills from the sources in .agentic/ and .claude/skills/.
# Edit the sources, then run this. Never edit the generated files by hand.
#
#   scripts/agentic/sync.sh           write the generated files
#   scripts/agentic/sync.sh --check   report drift and exit 1 if any generated file is out of date
set -euo pipefail

CHECK=0
[ "${1:-}" = "--check" ] && CHECK=1
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"

for src in .agentic/navigator.md .agentic/reviewer.md; do
  [ -f "$src" ] || { echo "Missing $src. Is this an agentic-dev-workflow repo?" >&2; exit 1; }
done
[ -d .claude/skills ] || { echo "Missing .claude/skills" >&2; exit 1; }

OUT="$ROOT"
if [ "$CHECK" -eq 1 ]; then OUT="$(mktemp -d)"; trap 'rm -rf "$OUT"' EXIT; fi

note() { printf '<!-- Generated from %s by scripts/agentic/sync.sh. Edit the source, then run the script. -->\n\n' "$1"; }
REVIEWER_DESC="Reviews a plan, brief or diff in a fresh context: checks it matches what was asked, then correctness, security, design, tests and team standards, runs the team's checks, and reports findings by severity. Read-only. Use before a PR, on each commit for Standard and Critical work, and on a Critical brief before code."
NAVIGATOR_DESC="Pair-programming partner that runs the team workflow: picks the level and type of work, asks questions only when the ask is unclear, calls the right skill at each step, gets the work reviewed, and checks back with the developer at set points."

mkdir -p "$OUT/.claude/agents" "$OUT/.github/agents" "$OUT/.cursor/rules" "$OUT/.github/skills" "$OUT/.cursor/skills"

# Claude Code: reviewer subagent. Navigator is loaded at session start by .claude/hooks/navigator-context.sh.
{
  printf -- '---\nname: reviewer\ndescription: "%s"\ntools: Read, Grep, Glob, Bash\nmodel: inherit\n---\n\n' "$REVIEWER_DESC"
  note .agentic/reviewer.md
  cat .agentic/reviewer.md
} > "$OUT/.claude/agents/reviewer.md"

# GitHub Copilot: custom agents. Pick Navigator in the agent picker; it can call the reviewer.
{
  printf -- '---\nname: navigator\ndescription: "%s"\n---\n\n' "$NAVIGATOR_DESC"
  note .agentic/navigator.md
  cat .agentic/navigator.md
} > "$OUT/.github/agents/navigator.agent.md"
{
  printf -- '---\nname: reviewer\ndescription: "%s"\ntools: [read, search, execute]\n---\n\n' "$REVIEWER_DESC"
  note .agentic/reviewer.md
  cat .agentic/reviewer.md
} > "$OUT/.github/agents/reviewer.agent.md"

# Cursor: Navigator as an always-applied rule. Cursor also reads .claude/agents/, so the reviewer needs no copy.
{
  printf -- '---\ndescription: Navigator runs every task in this repo\nalwaysApply: true\n---\n\n'
  note .agentic/navigator.md
  cat .agentic/navigator.md
} > "$OUT/.cursor/rules/navigator.mdc"

# Skills: .claude/skills is the source; Copilot reads .github/skills, Cursor reads .cursor/skills.
for dest in .github/skills .cursor/skills; do
  rm -rf "$OUT/$dest"; mkdir -p "$OUT/$dest"
  cp -R .claude/skills/. "$OUT/$dest/"
done

if [ "$CHECK" -eq 1 ]; then
  drift=0
  for f in .claude/agents/reviewer.md .github/agents/navigator.agent.md .github/agents/reviewer.agent.md .cursor/rules/navigator.mdc; do
    if ! cmp -s "$OUT/$f" "$ROOT/$f"; then echo "drift: $f is out of date"; drift=1; fi
  done
  for dest in .github/skills .cursor/skills; do
    if ! diff -rq "$OUT/$dest" "$ROOT/$dest" >/dev/null 2>&1; then echo "drift: $dest is out of date"; drift=1; fi
  done
  if [ "$drift" -eq 0 ]; then echo "sync: no drift"; else echo "Run scripts/agentic/sync.sh to fix."; fi
  exit "$drift"
fi

echo "sync: wrote Claude Code reviewer, Copilot agents, Cursor rule, and skills for Copilot and Cursor"
