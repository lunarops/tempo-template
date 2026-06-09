---
name: daily-plan
description: Morning ritual — process inbox, review the team pipeline, build today's plan.
argument-hint: [optional date]
---

# Daily Plan

Build the actor's daily note. `Logs/` is an **append** path — commit directly.

## Arguments

$ARGUMENTS

## Workflow

1. **Process Inbox.** Run `.claude/scripts/inbox-undispositioned.sh`. For each item, present a summary and pick a disposition: ready / project / delegate / decline / defer / think. One at a time.
2. **Review the pipeline.** Run `.claude/scripts/project-status.sh` — projects by folder + Active count vs the team WIP limit. If over the limit, ask which to pause before adding work.
3. **Build today's note.** Create `Logs/humans/{name}/Daily/{date}.md` from `Templates/Daily.md` (name = the human's identity; date from arguments or `date +%Y-%m-%d`). Fill **Theme** (from the Quarterly file's Daily Themes), **Fixed** (meetings), **Blocks** (time blocks), and ONE deep-work focus.
4. **Commit.** `Logs/` is append → `git add` the note and commit directly.
