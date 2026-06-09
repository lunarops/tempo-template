---
name: capture-decision
description: Record a settled decision as an ADR-style note in Decisions/.
argument-hint: [short description of the decision]
---

# Capture Decision

Record a settled decision in `Decisions/` — an **append** path, so commit directly.

## Arguments

$ARGUMENTS

## Workflow

1. Gather the decision's **context** (what forced it), the **decision** (stated as a directive), **alternatives considered**, and **consequences**. If anything is unclear, ask — don't invent.
2. Create `Decisions/{YYYY-MM-DD}-{slug}.md` from `Templates/Decision.md` (date via `date +%Y-%m-%d`; slug = kebab-case of the title).
3. Set frontmatter: `author` (`human:<name>` or `agent:<name>`), `created`, `status: accepted`; add related `links`.
4. Confirm the path class: `.claude/scripts/path-class.sh Decisions/<file>` → `append`. Then `git add` the file and commit directly to the current branch.
