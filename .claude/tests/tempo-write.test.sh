#!/usr/bin/env bash
set -euo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_harness.sh"

# --- append: a Decisions/ note commits to main and pushes ---
T="$(mktemp -d)"; make_fixture "$T"
write_note "$T/work" "Decisions/2026-06-06-x.md" "agent:builder"
( cd "$T/work" && bash .claude/scripts/tempo-write.sh \
    --path "Decisions/2026-06-06-x.md" --author "agent:builder" --message "tempo: decision x" )
# the file is on origin/main now
pushed="$(git -C "$T/origin" log -1 --name-only --format='%s' main)"
assert_contains "append: pushed subject" "$pushed" "tempo: decision x"
assert_contains "append: pushed file"    "$pushed" "Decisions/2026-06-06-x.md"
trailer="$(git -C "$T/origin" log -1 --format='%(trailers:key=Tempo-Author)' main)"
assert_contains "append: trailer present" "$trailer" "agent:builder"

# --- curated: a Knowledge/ note branches and calls `gh pr create` ---
T2="$(mktemp -d)"; make_fixture "$T2"
GH_LOG="$(mktemp)"; mock_gh "$GH_LOG"
write_note "$T2/work" "Knowledge/Systems/thing.md" "human:dale"
main_before="$(git -C "$T2/origin" rev-parse main)"
( cd "$T2/work" && bash .claude/scripts/tempo-write.sh \
    --path "Knowledge/Systems/thing.md" --author "human:dale" --pr-title "Add thing" )
branches="$(git -C "$T2/origin" for-each-ref --format='%(refname:short)' refs/heads)"
assert_contains "curated: pushed a promote/ branch" "$branches" "promote/thing-"
assert_contains "curated: gh pr create called"      "$(cat "$GH_LOG")" "pr create"
assert_contains "curated: PR title passed"          "$(cat "$GH_LOG")" "Add thing"
assert_eq       "curated: main untouched" \
  "$(git -C "$T2/origin" rev-parse main)" "$main_before"

# --- validation: bad author, missing file, frontmatter mismatch all exit 2 ---
T3="$(mktemp -d)"; make_fixture "$T3"
write_note "$T3/work" "Decisions/d.md" "agent:builder"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --path "Decisions/d.md" --author "robot:x" ) || rc=$?
assert_eq "reject: bad author exits 2" "$rc" "2"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --path "Decisions/nope.md" --author "agent:builder" ) || rc=$?
assert_eq "reject: missing file exits 2" "$rc" "2"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --path "Decisions/d.md" --author "agent:other" ) || rc=$?
assert_eq "reject: frontmatter mismatch exits 2" "$rc" "2"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --path ) || rc=$?
assert_eq "reject: --path without value exits 2" "$rc" "2"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --author "agent:builder" ) || rc=$?
assert_eq "reject: missing --path exits 2" "$rc" "2"
rc=0; ( cd "$T3/work" && bash .claude/scripts/tempo-write.sh --path "Decisions/d.md" ) || rc=$?
assert_eq "reject: missing --author exits 2" "$rc" "2"

# --- append refuses when HEAD is off main (would push branch history onto main) ---
T4="$(mktemp -d)"; make_fixture "$T4"
write_note "$T4/work" "Decisions/onbranch.md" "agent:builder"
( cd "$T4/work" && git checkout -q -b feature )
rc=0; ( cd "$T4/work" && bash .claude/scripts/tempo-write.sh --path "Decisions/onbranch.md" --author "agent:builder" ) || rc=$?
assert_eq "reject: append off-main exits 2" "$rc" "2"

finish "tempo-write"
