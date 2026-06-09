# Contributing to tempo

tempo is operated by humans (Obsidian/GitHub) and agents (Software Factory). The write model keeps
many concurrent actors from clobbering each other while keeping the vault curated.

## Write discipline (the contract)

Classify any path with `.claude/scripts/path-class.sh <path>`:

- **append** — `Logs/`, `Decisions/`, `Inbox/`, `Runs/`. Date + actor partitioned, so direct commits
  never conflict. Commit straight to `main`.
- **curated** — everything else (`Goals/`, `Projects/`, `Knowledge/`, `Reviews/`, `Areas/`,
  `Agents/`, top-level docs, `Templates/`). Make changes on a branch and open a PR;
  `CODEOWNERS` requests review.

> Phase 1 enforces this by convention + an advisory CI warning + the required `structure`
> check. Hard path-scoped blocking arrives in Phase 4 (an off_limits-style diff-gate).

## Attribution

Every note carries `author:` frontmatter: `human:<name>` or `agent:<name>`. The identity maps
to the log path (`agent:dispatcher` → `Logs/agents/dispatcher/…`). Agent identities are
registered in `Agents/`.

## Agent clone-and-write contract

Agents (e.g. the `builder` running in the Software Factory) reach tempo the same way humans do, via
two helper scripts — the portable interface, usable from any working directory:

1. **Sync** — `bash .claude/scripts/tempo-sync.sh --dir "$TEMPO_DIR"` clones tempo if absent,
   else refreshes `main` (ff-only).
2. **Write the note** with correct frontmatter (`author: agent:<name>`, `provenance`, etc.).
3. **Commit & route** — `bash .claude/scripts/tempo-write.sh --path <p> --author agent:<name> …`
   classifies the path and either commits+pushes (append) or opens a PR (curated), stamping a
   `Tempo-Author:` commit trailer.

Promotion is **best-effort and additive**: it must never fail or delay the agent's real work. If
a write can't complete, the agent logs it and moves on.

## Structure

Run `bash .claude/scripts/structure-lint.sh` before pushing structural changes. It validates
required directories, docs, and templates (and that templates have YAML frontmatter). CI runs
it on every push and PR.

## Privacy

tempo is **private**. Even so, keep secrets and credentials out of it — link to the secret
store, don't paste secrets.
