#!/usr/bin/env bash
# structure-lint.sh — validate the tempo vault scaffold. Run from the repo root.
# Exits non-zero (with a list) if anything required is missing or malformed.
set -euo pipefail

fail=0
note() { printf '  - %s\n' "$1"; }

required_dirs=(
  "Goals"
  "Projects/Active" "Projects/Backlog" "Projects/Advisory" "Projects/Paused" "Projects/Archive"
  "Areas"
  "Decisions"
  "Knowledge/Systems" "Knowledge/Runbooks" "Knowledge/Learnings"
  "Agents"
  "Logs/humans" "Logs/agents"
  "Inbox"
  "Runs"
  "Reviews" "Reviews/Quarterly"
  "Resources/Articles" "Resources/Videos" "Resources/Meetings" "Resources/People"
  "Templates"
  ".claude/skills" ".claude/scripts"
)

required_files=(
  "Tempo.md" "README.md" "CLAUDE.md" "CONTRIBUTING.md" ".gitignore"
  "Knowledge/Glossary.md"
  ".github/CODEOWNERS" ".github/workflows/lint.yml"
  ".claude/scripts/structure-lint.sh" ".claude/scripts/path-class.sh"
  ".claude/scripts/tempo-write.sh" ".claude/scripts/tempo-sync.sh"
)

required_templates=(
  "Project.md" "Daily.md" "Activity Log.md" "Inbox Item.md"
  "Weekly Review.md" "Weekly Template.md" "Meeting.md"
  "Article Resource.md" "Video Resource.md" "Person.md"
  "Decision.md" "Knowledge Note.md" "Agent.md"
)

required_skills=(
  "capture-decision" "capture-knowledge" "promote" "daily-plan" "weekly-review"
)

echo "Checking required directories…"
for d in "${required_dirs[@]}"; do
  [[ -d "$d" ]] || { note "MISSING dir: $d"; fail=1; }
done

echo "Checking required files…"
for f in "${required_files[@]}"; do
  [[ -f "$f" ]] || { note "MISSING file: $f"; fail=1; }
done

echo "Checking required templates…"
for t in "${required_templates[@]}"; do
  [[ -f "Templates/$t" ]] || { note "MISSING template: Templates/$t"; fail=1; }
done

echo "Checking template frontmatter…"
for t in "${required_templates[@]}"; do
  f="Templates/$t"
  [[ -f "$f" ]] || continue
  [[ "$(head -n1 "$f")" == "---" ]] || { note "Template missing YAML frontmatter: $f"; fail=1; }
done

echo "Checking required skills…"
for s in "${required_skills[@]}"; do
  [[ -f ".claude/skills/$s/SKILL.md" ]] || { note "MISSING skill: .claude/skills/$s/SKILL.md"; fail=1; }
done

if [[ "$fail" -ne 0 ]]; then echo "structure-lint: FAIL"; exit 1; fi
echo "structure-lint: OK"
