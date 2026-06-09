#!/usr/bin/env bash
# inbox-undispositioned.sh — list Inbox items whose "## Disposition" is still empty.
set -euo pipefail
found=0
shopt -s nullglob
for f in Inbox/*.md; do
  disp=$(awk '/^## Disposition/{flag=1;next} flag && NF && $0 !~ /^[[:space:]]*<!--/{print; exit}' "$f")
  if [ -z "$disp" ]; then echo "  - $f"; found=1; fi
done
[ "$found" -eq 0 ] && echo "(inbox clear)"
