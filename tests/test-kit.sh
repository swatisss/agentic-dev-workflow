#!/usr/bin/env bash
# End-to-end test of the kit on a throwaway sample repo. Run from anywhere:
#   bash tests/test-kit.sh
set -euo pipefail
KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORK="$(mktemp -d)"; trap 'rm -rf "$WORK"' EXIT
pass=0; failed=0
t() { if eval "$2" >/dev/null 2>&1; then echo "pass  $1"; pass=$((pass+1)); else echo "FAIL  $1"; failed=$((failed+1)); fi; }

# Copy to a writable, executable place so the test never touches the kit itself
cp -R "$KIT_DIR" "$WORK/kit"; KIT_DIR="$WORK/kit"; chmod +x "$KIT_DIR"/scripts/*.sh "$KIT_DIR"/template/scripts/agentic/*.sh "$KIT_DIR"/template/.claude/hooks/*.sh

# Sample repo: a tiny Python service with an auth module
REPO="$WORK/sample"; mkdir -p "$REPO/src/app/auth"
cd "$REPO"; git init -q; git config user.email t@example.com; git config user.name test
printf '[project]\nname="sample"\nversion="0.1.0"\n' > pyproject.toml
echo 'def login(u, p): return False' > src/app/auth/login.py
echo '# Sample' > README.md
mkdir -p .github; echo '* @sample/team' > .github/CODEOWNERS
git add -A; git commit -qm init

bash "$KIT_DIR/scripts/install.sh" "$REPO" > "$WORK/install1.log"
t "install adds AGENTS.md"              "[ -f AGENTS.md ]"
t "install adds 19 default skills" "[ \$(ls .claude/skills | wc -l) -eq 19 ] && [ -f .claude/skills/verify-done/SKILL.md ] && [ -f .claude/skills/tdd/SKILL.md ] && [ -f .claude/skills/ponytail/SKILL.md ]"
t "install keeps an existing file"      "grep -q '@sample/team' .github/CODEOWNERS && grep -q 'kept existing  .github/CODEOWNERS' '$WORK/install1.log'"
t "install records the kit version"     "[ \"\$(cat .agentic/kit-version)\" = \"\$(cat '$KIT_DIR/VERSION')\" ]"
t "Copilot gets Navigator and reviewer" "[ -f .github/agents/navigator.agent.md ] && [ -f .github/agents/reviewer.agent.md ]"
t "Cursor gets the always-on rule"      "grep -q 'alwaysApply: true' .cursor/rules/navigator.mdc"
t "Claude Code gets the reviewer"       "grep -q '^name: reviewer' .claude/agents/reviewer.md"
t "skills copied for Copilot and Cursor" "diff -rq .claude/skills .github/skills && diff -rq .claude/skills .cursor/skills"
t "sync --check: no drift"              "bash scripts/agentic/sync.sh --check"
t "settings.json is valid JSON"         "python3 -c 'import json;json.load(open(\".claude/settings.json\"))'"
t "hook prints the Navigator playbook"  "CLAUDE_PROJECT_DIR='$REPO' bash .claude/hooks/navigator-context.sh | grep -q '^# Navigator'"
t "check.sh passes (warnings allowed)"  "bash scripts/agentic/check.sh"
t "check.sh warns about TODO facts"     "bash scripts/agentic/check.sh > '$WORK/check.log'; grep -q 'warn  Project facts' '$WORK/check.log'"
t "all frontmatter is valid YAML"       "python3 - <<'PY'
import glob,yaml,sys
for f in glob.glob('.claude/skills/*/SKILL.md')+glob.glob('.claude/agents/*.md')+glob.glob('.github/agents/*.md')+glob.glob('.cursor/rules/*.mdc'):
    d=yaml.safe_load(open(f,encoding='utf8').read().split('---')[1]); assert d.get('description'), f
PY"
t "drift report: clean after install"   "bash '$KIT_DIR/scripts/drift-report.sh' '$REPO'"

# Second install changes nothing
bash "$KIT_DIR/scripts/install.sh" "$REPO" > "$WORK/install2.log"
t "second install adds nothing"         "grep -q 'Added 0 files' '$WORK/install2.log'"

# Editing a source without syncing is caught
echo "extra line" >> .agentic/navigator.md
t "sync --check catches an unsynced edit"  "! bash scripts/agentic/sync.sh --check"
t "drift report catches a changed source"  "! bash '$KIT_DIR/scripts/drift-report.sh' '$REPO'"
bash scripts/agentic/sync.sh >/dev/null
t "sync fixes the tool copies"             "bash scripts/agentic/sync.sh --check"
t "extras are off by default"           "[ -d docs/agentic/extras/writing-plans ] && [ ! -d .claude/skills/writing-plans ]"
t "skill.sh enable copies to all tools" "bash scripts/agentic/skill.sh enable writing-plans >/dev/null && [ -f .claude/skills/writing-plans/SKILL.md ] && [ -f .github/skills/writing-plans/SKILL.md ] && [ -f .cursor/skills/writing-plans/SKILL.md ]"
t "skill.sh disable removes it again"   "bash scripts/agentic/skill.sh disable writing-plans >/dev/null && [ ! -d .github/skills/writing-plans ] && bash scripts/agentic/sync.sh --check"
git checkout -q -- . 2>/dev/null || true

# A broken skill fails the health check
mkdir -p .claude/skills/broken; echo "no frontmatter" > .claude/skills/broken/SKILL.md
bash scripts/agentic/sync.sh >/dev/null
t "check.sh fails on a skill with no frontmatter" "! bash scripts/agentic/check.sh"
rm -rf .claude/skills/broken .github/skills/broken .cursor/skills/broken

# Guardrail logic: risk path needs Level: Critical
RISK_PATHS='(/auth/|/security/|/payment/|/billing/|migrations?/)'
t "risk-path regex matches src/app/auth/"  "echo src/app/auth/login.py | grep -Eq '$RISK_PATHS'"
t "risk-path regex skips src/app/orders/"  "! echo src/app/orders/api.py | grep -Eq '$RISK_PATHS'"
t "PR body 'Level: Critical' is detected"   "printf 'Level: Critical\n' | grep -qi 'Level: *Critical'"
t "guardrails workflow is valid YAML"      "python3 -c 'import yaml;yaml.safe_load(open(\".github/workflows/agentic-guardrails.yml\"))'"
t "AGENTS.md under 150 lines"              "[ \$(wc -l < AGENTS.md) -le 150 ]"

echo; echo "$pass passed, $failed failed"
[ "$failed" -eq 0 ]
