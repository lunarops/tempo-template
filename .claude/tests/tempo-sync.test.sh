#!/usr/bin/env bash
set -euo pipefail
source "$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/_harness.sh"

T="$(mktemp -d)"; make_fixture "$T"           # origin has main with README.md
DEST="$T/clone"

# first run: clones into an absent dir
bash "$REAL_REPO/.claude/scripts/tempo-sync.sh" --dir "$DEST" --repo "$T/origin"
assert_eq "sync: cloned README present" "$( [ -f "$DEST/README.md" ] && echo yes )" "yes"

# add a commit upstream, then second run: refreshes (ff-only pull)
( cd "$T/work" && echo two >> README.md && git commit -qam two && git push -q origin HEAD:main )
bash "$REAL_REPO/.claude/scripts/tempo-sync.sh" --dir "$DEST" --repo "$T/origin"
assert_contains "sync: refreshed to latest" "$(cat "$DEST/README.md")" "two"

finish "tempo-sync"
