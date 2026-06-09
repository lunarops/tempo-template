#!/usr/bin/env bash
# tempo-write.sh — route a written tempo note to the right git workflow.
#   append  paths → commit + push to main
#   curated paths → branch + push + PR
# Resolves its own repo root from BASH_SOURCE so it works from any cwd (e.g. a runner pod).
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(git -C "$SCRIPT_DIR" rev-parse --show-toplevel)"

path="" author="" message="" pr_title="" pr_body=""
while [ $# -gt 0 ]; do
  case "$1" in
    --path)
      [ $# -ge 2 ] || { echo "tempo-write: --path requires a value" >&2; exit 2; }
      path="$2"; shift 2;;
    --author)
      [ $# -ge 2 ] || { echo "tempo-write: --author requires a value" >&2; exit 2; }
      author="$2"; shift 2;;
    --message)
      [ $# -ge 2 ] || { echo "tempo-write: --message requires a value" >&2; exit 2; }
      message="$2"; shift 2;;
    --pr-title)
      [ $# -ge 2 ] || { echo "tempo-write: --pr-title requires a value" >&2; exit 2; }
      pr_title="$2"; shift 2;;
    --pr-body)
      [ $# -ge 2 ] || { echo "tempo-write: --pr-body requires a value" >&2; exit 2; }
      pr_body="$2"; shift 2;;
    *) echo "tempo-write: unknown arg: $1" >&2; exit 2;;
  esac
done

[ -n "$path" ]   || { echo "tempo-write: --path required" >&2; exit 2; }
[ -n "$author" ] || { echo "tempo-write: --author required" >&2; exit 2; }
echo "$author" | grep -qE '^(human|agent):[a-z0-9-]+$' \
  || { echo "tempo-write: bad --author '$author' (want human:<name> or agent:<name>)" >&2; exit 2; }
[ -f "$REPO_ROOT/$path" ] || { echo "tempo-write: no file at $path" >&2; exit 2; }

# frontmatter author must match (value is everything after the first colon on the author: line)
fm_author="$(sed -n 's/^author:[[:space:]]*//p' "$REPO_ROOT/$path" | head -1 \
             | tr -d '"\r' | sed 's/[[:space:]]*$//')"
[ "$fm_author" = "$author" ] \
  || { echo "tempo-write: frontmatter author '$fm_author' != --author '$author'" >&2; exit 2; }

# refuse if the index already holds unrelated staged changes
git -C "$REPO_ROOT" diff --cached --quiet \
  || { echo "tempo-write: refusing — index has staged changes; commit/stash first" >&2; exit 2; }

ORIG_BRANCH="$(git -C "$REPO_ROOT" rev-parse --abbrev-ref HEAD)"
class="$("$REPO_ROOT/.claude/scripts/path-class.sh" "$path")"
: "${message:=tempo: add $path}"

if [ "$class" = "append" ]; then
  # append pushes HEAD:main, so HEAD MUST be main — otherwise we'd shove the current
  # branch's whole history onto main. Refuse otherwise. (The runner's tempo-sync always
  # leaves HEAD on main, so this only guards stray interactive use from a feature branch.)
  [ "$ORIG_BRANCH" = "main" ] || {
    echo "tempo-write: refusing append from branch '$ORIG_BRANCH' — checkout main first" >&2
    exit 2
  }
  git -C "$REPO_ROOT" add -- "$path"
  git -C "$REPO_ROOT" commit -q -m "$message" --trailer "Tempo-Author: $author"
  n=0
  until git -C "$REPO_ROOT" push -q origin HEAD:main 2>/dev/null; do
    n=$((n+1)); [ "$n" -le 3 ] || { echo "tempo-write: push failed after retries" >&2; exit 1; }
    git -C "$REPO_ROOT" pull --rebase -q origin main
  done
  echo "appended: $path"
else
  slug="$(basename "$path" .md | tr '[:upper:] ' '[:lower:]-' | tr -s '-' | sed 's/-$//')"
  uniq="$(git -C "$REPO_ROOT" hash-object "$REPO_ROOT/$path" | cut -c1-7)"
  branch="promote/$slug-$uniq"
  git -C "$REPO_ROOT" checkout -q -b "$branch"
  git -C "$REPO_ROOT" add -- "$path"
  git -C "$REPO_ROOT" commit -q -m "$message" --trailer "Tempo-Author: $author"
  git -C "$REPO_ROOT" push -q -u origin "$branch"
  : "${pr_title:=$message}"
  : "${pr_body:=Promoted by $author via tempo-write.sh.}"
  # In an automated runner, TEMPO_GH_TOKEN scopes a tempo-only token for the PR without
  # disturbing the ambient gh auth; locally (unset) we use the existing gh auth.
  if [ -n "${TEMPO_GH_TOKEN:-}" ]; then
    ( cd "$REPO_ROOT" && GH_TOKEN="$TEMPO_GH_TOKEN" gh pr create --base main --head "$branch" --title "$pr_title" --body "$pr_body" )
  else
    ( cd "$REPO_ROOT" && gh pr create --base main --head "$branch" --title "$pr_title" --body "$pr_body" )
  fi
  git -C "$REPO_ROOT" checkout -q "$ORIG_BRANCH"
fi
