#!/usr/bin/env bash
# Turn an extra skill on or off for this repo.
#   scripts/agentic/skill.sh list | enable <name> | disable <name>
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$ROOT"
ON=.claude/skills; OFF=docs/agentic/extras
cmd="${1:-list}"; name="${2:-}"
case "$cmd" in
  list)
    echo "On:";  ls "$ON" | sed 's/^/  /'
    echo "Available extras:"; for d in "$OFF"/*/; do [ -d "$d" ] && echo "  $(basename "$d")"; done ;;
  enable|disable)
    [ -n "$name" ] || { echo "Usage: skill.sh $cmd <name>" >&2; exit 1; }
    if [ "$cmd" = enable ]; then from="$OFF/$name"; to="$ON/$name"; else from="$ON/$name"; to="$OFF/$name"; fi
    [ -d "$from" ] || { echo "No such skill to $cmd: $name" >&2; exit 1; }
    [ ! -e "$to" ] || { echo "Already there: $to" >&2; exit 1; }
    mkdir -p "$(dirname "$to")"; mv "$from" "$to"
    bash scripts/agentic/sync.sh
    echo "$cmd: $name. Commit the change." ;;
  *) echo "Usage: skill.sh list | enable <name> | disable <name>" >&2; exit 1 ;;
esac
