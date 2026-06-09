#!/usr/bin/env bash
# next-monday.sh — print the Monday date for the weekly review.
# If today is Monday, prints today; otherwise prints the upcoming Monday.
set -euo pipefail
dow=$(date +%u)   # 1=Mon .. 7=Sun
if [ "$dow" -eq 1 ]; then
  date +%Y-%m-%d
else
  add=$(( (8 - dow) % 7 ))
  date -v+"${add}"d +%Y-%m-%d 2>/dev/null || date -d "+${add} days" +%Y-%m-%d
fi
