# tempo

Shared Slow-Productivity vault for agents and humans. Git-tracked. Private.

## Philosophy

tempo applies Cal Newport's *Slow Productivity* — **do fewer things, work at a natural pace,
obsess over quality** — to a team where autonomous agents are first-class participants
alongside humans. The team WIP limit, the planning cascade, and the promotion discipline all
flow from these principles.

**Agents' job:** do the work, and promote what's durable. **Humans' job:** steer, decide,
and curate. tempo is what a human opens to understand *what are we doing, what did we decide,
and what do we know.*

## How tempo relates to raw memory

tempo is the **curated** layer. It sits above — and does not replace — the raw/working memory:
claude-mem (searchable observations), per-project `MEMORY.md`, and session handoffs. The
connective tissue is **promotion**: when a fact becomes settled and worth sharing (a decision,
a learning, a runbook), an agent or human writes it into tempo with proper frontmatter + links.

## Multi-actor model

- **Shared & curated (PR):** Goals, the Projects pipeline (one **team** WIP limit), Knowledge,
  Reviews. One plan everyone sees.
- **Per-actor & append (direct):** each actor's logs live under their own folder, so two actors
  never touch the same file. Identity maps to path: `human:dale` → `Logs/humans/dale/…`,
  `agent:dispatcher` → `Logs/agents/dispatcher/…`.
- **Attribution everywhere** via `author:` frontmatter. The `Agents/` registry is the source of
  truth for agent identities (mirrors `Resources/People/` for humans).
- **Agents write via the contract:** see "Agent clone-and-write contract" in `CONTRIBUTING.md`.

## Goal hierarchy

```
Values → Mission → Themes → Objectives → Projects
```

## Project pipeline (status = folder)

| Status | Folder | WIP |
|--------|--------|-----|
| Active | `Projects/Active/` | team limit (set in Quarterly file) |
| Backlog | `Projects/Backlog/` | queue |
| Advisory | `Projects/Advisory/` | overseeing, not doing |
| Paused | `Projects/Paused/` | deliberately stopped |
| Archive | `Projects/Archive/` | done |

## Planning cascade

```
Quarterly (team plan) → Weekly (Reviews/) → Daily (Logs/humans/<name>/Daily/)
```

## Folder map

| Folder | Purpose | Class |
|--------|---------|-------|
| `Goals/` | Values → Mission → Theme → Objective | curated |
| `Projects/` | the pipeline (status = folder) | curated |
| `Areas/` | ongoing responsibilities (no end date) | curated |
| `Knowledge/` | durable knowledge (Systems/Runbooks/Learnings/Glossary) | curated |
| `Reviews/` | weekly + quarterly reviews | curated |
| `Resources/` | reference (Articles/Videos/Meetings/People) | curated |
| `Decisions/` | ADR-style decision log | append |
| `Logs/` | per-actor Daily + Activity logs | append |
| `Inbox/` | quick capture, processed in reviews | append |
| `Runs/` | dark-factory run records (Phase 2) | append |
| `Agents/` | agent registry (one note per agent/role) | curated |

## Knowledge boundary

`Knowledge/` is *living* operational knowledge written as work happens. It **links to**, and
never duplicates, the org's `engineering-playbook` (the polished handbook) and
`reference-architecture` (canonical architecture).

## Success criteria

1. A human opening tempo in Obsidian sees active work, recent decisions, and where knowledge lives within a minute.
2. An agent can promote a settled decision end-to-end with correct attribution.
3. Concurrent actors never conflict in append paths.
4. The Active project count is visible and bounded by the WIP limit.
5. Knowledge notes show provenance + freshness; stale ones are visible.
