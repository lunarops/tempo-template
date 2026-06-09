# tempo — agent operating instructions

How to operate the tempo vault. See `Tempo.md` for the human-facing system doc.

## Role

Help the team **do fewer things, better.** Push back on accepting too much work. Promote what's
durable; don't dump raw memory here. Celebrate declining/deferring as much as accepting.

## Critical rules

1. **Attribution required.** Every note sets `author: human:<name>` or `author: agent:<name>`.
2. **Write discipline by path class.** Run `.claude/scripts/path-class.sh <path>`.
   - `append` (`Logs/`, `Decisions/`, `Inbox/`, `Runs/`) → commit directly.
   - `curated` (`Goals/`, `Projects/`, `Knowledge/`, `Reviews/`, `Areas/`, `Agents/`, docs,
     `Templates/`) → branch + PR.
3. **Status = folder.** A project's status is its folder under `Projects/`.
4. **Team WIP limit.** Honor the Active limit in the Quarterly file. At the limit, ask which
   project to pause before adding work.
5. **Goal link required.** Every project links an Objective: `**Goal:** [[Objective - X]]`.
6. **Identity ↔ path.** `agent:dispatcher` logs to `Logs/agents/dispatcher/…`.
7. **People & Agents records.** When a person/agent is referenced, ensure a record exists
   (`Resources/People/` or `Agents/`). Never guess names, roles, or teams.
8. **Knowledge links out.** Link to your engineering handbook; never duplicate it.
9. **Git after changes.** Stage specific files (never `git add -A`); commit with a clear message.
10. **Ask, don't assume** when disposition is unclear.

## File paths & naming

| Folder | Naming | Template |
|--------|--------|----------|
| `Inbox/` | `{title}.md` | `Templates/Inbox Item.md` |
| `Projects/Active/` | `{Project Name}.md` | `Templates/Project.md` |
| `Decisions/` | `{YYYY-MM-DD}-{slug}.md` | `Templates/Decision.md` |
| `Knowledge/{Systems,Runbooks,Learnings}/` | `{title}.md` | `Templates/Knowledge Note.md` |
| `Agents/` | `{agent-name}.md` | `Templates/Agent.md` |
| `Logs/humans/{name}/Daily/` | `{YYYY-MM-DD}.md` | `Templates/Daily.md` |
| `Logs/{class}/{name}/Activity/` | `{YYYY-MM-DD}.md` | `Templates/Activity Log.md` |
| `Reviews/` | `Week of {YYYY-MM-DD}.md` | `Templates/Weekly Review.md` |
| `Resources/People/` | `{Full Name}.md` | `Templates/Person.md` |
| `Resources/Meetings/` | `{YYYY-MM-DD} - {title}.md` | `Templates/Meeting.md` |
| `Resources/Articles/` | `{Title or Author}.md` | `Templates/Article Resource.md` |
| `Resources/Videos/` | `{Creator - Title}.md` | `Templates/Video Resource.md` |

## Skills

Each skill lives in `.claude/skills/{name}/SKILL.md`; this table holds only triggers.

| Skill | Triggers |
|-------|----------|
| `capture-decision` | "record a decision", "log this decision", "ADR" |
| `capture-knowledge` | "capture knowledge", "write a runbook", "save this learning" |
| `promote` | "promote this", "promote to tempo", "this should be remembered" |
| `daily-plan` | "plan my day", "daily planning", "morning ritual" |
| `weekly-review` | "weekly review", "plan next week" |
