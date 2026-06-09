#!/usr/bin/env bash
# project-status.sh — list projects by status folder; flag Active vs the team WIP limit.
set -euo pipefail
for s in Active Backlog Advisory Paused Archive; do
  dir="Projects/$s"
  [ -d "$dir" ] || continue
  count=$(find "$dir" -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')
  echo "## $s ($count)"
  find "$dir" -maxdepth 1 -name '*.md' -exec basename {} .md \; | sed 's/^/  - /'
done
wip=$(grep -hoE 'Active projects:\*\* *[0-9]+' Quarterly*.md 2>/dev/null | grep -oE '[0-9]+' | head -1 || true)
active=0
[ -d Projects/Active ] && active=$(find Projects/Active -maxdepth 1 -name '*.md' | wc -l | tr -d ' ')
if [ -n "${wip:-}" ] && [ "$active" -gt "$wip" ]; then
  echo "WARNING: $active active projects exceeds team WIP limit ($wip)"
fi
