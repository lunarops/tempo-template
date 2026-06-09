#!/usr/bin/env bash
# _harness.sh — shared helpers for tempo script tests. Source it; don't run it.
set -euo pipefail

# Absolute path to the real tempo repo (this file lives at <repo>/.claude/tests/).
HARNESS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REAL_REPO="$(cd "$HARNESS_DIR/../.." && pwd)"

TESTS_RUN=0
TESTS_FAIL=0

pass() { TESTS_RUN=$((TESTS_RUN+1)); printf '  ok   %s\n' "$1"; }
fail() { TESTS_RUN=$((TESTS_RUN+1)); TESTS_FAIL=$((TESTS_FAIL+1)); printf '  FAIL %s\n' "$1"; }

assert_eq()       { [ "$2" = "$3" ] && pass "$1" || { fail "$1"; printf '       want=%q got=%q\n' "$3" "$2"; }; }
assert_contains() { case "$2" in *"$3"*) pass "$1";; *) fail "$1"; printf '       %q does not contain %q\n' "$2" "$3";; esac; }

# finish: print summary and exit non-zero if anything failed. Call at end of a test file.
finish() {
  printf '%s: %d run, %d failed\n' "${1:-tests}" "$TESTS_RUN" "$TESTS_FAIL"
  [ "$TESTS_FAIL" -eq 0 ]
}

# make_fixture <dir> — build a fake tempo at <dir>/work with a bare origin at <dir>/origin.
# Copies the REAL .claude/scripts into the fixture so tests exercise current script content.
make_fixture() {
  local root="$1"
  git init -q --bare "$root/origin"
  git -C "$root/origin" symbolic-ref HEAD refs/heads/main   # deterministic default (CI may default to master)
  git clone -q "$root/origin" "$root/work"
  (
    cd "$root/work"
    git config user.email t@t; git config user.name t; git config commit.gpgsign false
    mkdir -p .claude/scripts Decisions "Knowledge/Systems"
    cp "$REAL_REPO/.claude/scripts/path-class.sh" .claude/scripts/
    cp "$REAL_REPO/.claude/scripts/tempo-write.sh" .claude/scripts/ 2>/dev/null || true
    cp "$REAL_REPO/.claude/scripts/tempo-sync.sh"  .claude/scripts/ 2>/dev/null || true
    chmod +x .claude/scripts/*.sh
    echo "# fixture" > README.md
    git add -A; git commit -qm init
    git branch -M main   # force work clone onto main regardless of init.defaultBranch
    git push -q origin HEAD:main
    git branch -q --set-upstream-to=origin/main main 2>/dev/null || true
  )
}

# mock_gh <logfile> — put a fake `gh` first on PATH that records argv and exits 0.
mock_gh() {
  local bin; bin="$(mktemp -d)"
  cat > "$bin/gh" <<EOF
#!/usr/bin/env bash
printf '%s\n' "\$*" >> "$1"
exit 0
EOF
  chmod +x "$bin/gh"
  export PATH="$bin:$PATH"
}

# write_note <work> <relpath> <author> — create a note with matching frontmatter.
write_note() {
  local work="$1" rel="$2" author="$3"
  mkdir -p "$work/$(dirname "$rel")"
  printf -- '---\ntype: decision\nauthor: %s\ncreated: 2026-06-06\n---\n\n# Test\n' "$author" > "$work/$rel"
}
