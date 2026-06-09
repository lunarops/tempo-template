---
name: capture-knowledge
description: Record durable knowledge (system / runbook / learning) in Knowledge/.
argument-hint: [topic]
---

# Capture Knowledge

Record durable knowledge in `Knowledge/` — a **curated** path, so land it via PR.

## Arguments

$ARGUMENTS

## Workflow

1. Ask the subtype: **system** (`Knowledge/Systems/`), **runbook** (`Knowledge/Runbooks/`), or **learning** (`Knowledge/Learnings/`).
2. Create `{subtype-dir}/{title}.md` from `Templates/Knowledge Note.md`.
3. Set frontmatter: `author`, `created`, `freshness` (today), `system` (if applicable), `provenance` (where this came from), `links`.
4. Write a 2-3 sentence **Summary** + **Details**. In **See also**, link OUT to your engineering handbook; never duplicate it.
5. `Knowledge/` is **curated** (`.claude/scripts/path-class.sh` → `curated`): create a branch, commit, and open a PR. CODEOWNERS requests review.
