#!/usr/bin/env bash
# tempo-sync.sh — clone tempo into --dir if absent, else fetch + ff-only refresh to main.
# Idempotent. Uses ambient git auth. Set the source with --repo or $TEMPO_REPO.
set -euo pipefail

dir="${TEMPO_DIR:-$HOME/.tempo}"
repo="${TEMPO_REPO:-https://github.com/YOUR_ORG/YOUR_VAULT.git}"
while [ $# -gt 0 ]; do
  case "$1" in
    --dir)
      [ $# -ge 2 ] || { echo "tempo-sync: --dir requires a value" >&2; exit 2; }
      dir="$2";  shift 2;;
    --repo)
      [ $# -ge 2 ] || { echo "tempo-sync: --repo requires a value" >&2; exit 2; }
      repo="$2"; shift 2;;
    *) echo "tempo-sync: unknown arg: $1" >&2; exit 2;;
  esac
done

if [ -d "$dir/.git" ]; then
  git -C "$dir" fetch -q origin
  git -C "$dir" checkout -q main
  git -C "$dir" pull --ff-only -q origin main || {
    echo "tempo-sync: ff-only pull failed in $dir — local branch may have diverged from origin/main" >&2
    exit 1
  }
  echo "refreshed: $dir"
else
  git clone -q "$repo" "$dir"
  echo "cloned: $dir"
fi
