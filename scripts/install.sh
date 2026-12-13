#!/usr/bin/env bash
# Add agentic-dev-workflow to an existing repo. Never overwrites a file that already exists.
# For a new repo, use the template repo instead (create a repo from it with "Use this template").
#
#   scripts/install.sh /path/to/repo
set -euo pipefail

KIT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
TARGET="${1:?Usage: install.sh /path/to/repo}"
[ -d "$TARGET/.git" ] || { echo "Not a git repo: $TARGET" >&2; exit 1; }
TARGET="$(cd "$TARGET" && pwd)"

added=0; kept=0
cd "$KIT_DIR/template"
while IFS= read -r -d '' f; do
  rel="${f#./}"
  dest="$TARGET/$rel"
  if [ -e "$dest" ]; then
    echo "kept existing  $rel"; kept=$((kept+1))
  else
    mkdir -p "$(dirname "$dest")"
    cp -p "$f" "$dest"
    echo "added          $rel"; added=$((added+1))
  fi
done < <(find . -type f -print0 | sort -z)

cp "$KIT_DIR/VERSION" "$TARGET/.agentic/kit-version" 2>/dev/null || true
chmod +x "$TARGET"/scripts/agentic/*.sh "$TARGET"/.claude/hooks/*.sh 2>/dev/null || true
bash "$TARGET/scripts/agentic/sync.sh"

cat <<MSG

Added $added files, kept $kept existing ones.
If AGENTS.md or CLAUDE.md already existed, merge the kit's sections in by hand
(see $KIT_DIR/template/AGENTS.md).

Next: open the repo in Claude Code, Copilot or Cursor and say "setup".
The agentic-setup skill fills in the project facts and tells you what's left.
MSG
