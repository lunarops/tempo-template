---
name: weekly-review
description: Weekly retrospective + prospective planning; writes Reviews/Week of {Monday}.md.
---

# Weekly Review

`Reviews/` is a **curated** path — land via PR.

## Pre-flight

1. Get the review's Monday: `.claude/scripts/next-monday.sh`.
2. On a new branch, create `Reviews/Week of {Monday}.md` from `Templates/Weekly Review.md`.

## Part 1 — Retrospective

1. Process Inbox to zero (`.claude/scripts/inbox-undispositioned.sh`; same as /daily-plan).
2. Review projects by folder/status (`.claude/scripts/project-status.sh`): Active (within team WIP?), Backlog (promote / drop?), Advisory, Paused (resume / archive?).
3. Fill the **Reflection** section (quality check, value patterns).

## Part 2 — Prospective

4. Review `Goals/Values.md` if present — which values need emphasis?
5. Build the **Weekly Plan**: ONE deep-work focus, 2-3 key outcomes, heuristics, protected time.

## Finish

6. Commit on the branch and open a PR (`Reviews/` is curated).
