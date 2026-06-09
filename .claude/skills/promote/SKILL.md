---
name: promote
description: Promote one settled fact from raw memory into tempo, correctly classified and routed.
argument-hint: [what to promote — content, "the decision about X", a claude-mem id, or a handoff path]
---

# Promote

The core verb: move ONE settled, worth-sharing fact from raw memory (claude-mem, a handoff, or
the current conversation) into tempo — correctly classified, attributed, and routed. Deliberate:
one item per run (no bulk scan).

## Arguments

$ARGUMENTS

## Workflow

1. **Source the content** using whatever tools you have:
   - explicit content in the arguments → use it;
   - a reference like "the decision about X" → recall it from the conversation;
   - a claude-mem observation id → fetch it;
   - a handoff path → read it.
   If you cannot find the source, ask. Never fabricate.
2. **Classify the type:**
   - a decision → `Decisions/` (use `Templates/Decision.md`)
   - durable knowledge → `Knowledge/Systems|Runbooks|Learnings/` (use `Templates/Knowledge Note.md`)
   If the type is ambiguous, ask before writing.
3. **Pick** the template and destination path for that type.
4. **Fill** frontmatter: `author` (`human:<name>` / `agent:<name>`), `created`, **`provenance`** (where it came from — a claude-mem id, a handoff path, or "conversation YYYY-MM-DD"), and `links`. For knowledge, also `freshness` and `system`.
5. **Write** the note — distill, don't dump raw memory verbatim.
6. **Commit & route** — hand the written note to the helper, which classifies the path and does
   the right git workflow (append → commit + push; curated → branch + PR), stamping attribution:

   ```bash
   bash .claude/scripts/tempo-write.sh --path "<path>" --author "<identity>" \
     --message "<commit subject>" [--pr-title "<title>" --pr-body "<body>"]
   ```

   Do not run git directly — `tempo-write.sh` is the single contract for both interactive and
   automated promotion. For curated paths it prints the PR URL.

## Discipline

One item per invocation. Promote only settled, shareable facts — keep tempo low-noise.
