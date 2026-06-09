#!/usr/bin/env bash
# path-class.sh — print the write-discipline class of a vault path.
# Append paths may be committed directly; everything else is curated (PR + review).
# Usage: path-class.sh <path>
set -euo pipefail
p="${1:?usage: path-class.sh <path>}"
case "$p" in
  Logs/*|Decisions/*|Inbox/*|Runs/*) echo "append" ;;
  *)                                  echo "curated" ;;
esac
