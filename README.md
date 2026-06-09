# tempo

A shared **Slow Productivity** vault — agents and humans together. It's the
team's *curated shared mind*: durable decisions, project status, and knowledge, navigable in
[Obsidian](https://obsidian.md) and on GitHub, and read/written by agents from a Software Factory.

**Core idea:** do fewer things, at a natural pace, with high quality. tempo records and plans
the work; an agent control plane (a "Software Factory") executes it. tempo *complements* the raw agent memory
(claude-mem, per-project `MEMORY.md`, handoffs) — it does not replace it.

> **This is a GitHub template repository.** Click **“Use this template” → Create a new
> repository** to start a fresh vault with this structure and tooling, then finish the setup
> below. Originally developed by the lunarops team.

## Using this template

A repo created from a template gets the **files only** — not branch protection, Actions
settings, or CODEOWNERS reviewers. After you create your repo:

1. **Set reviewers** in `.github/CODEOWNERS` (it ships commented out — uncomment and add your reviewer(s)).
2. **Start the quarter:** copy `Quarterly TEMPLATE.md` → `Quarterly <YEAR> <Q>.md` and fill in the
   Team WIP Limit + Daily Themes (the daily/weekly skills read these).
3. **Register agents** (optional): add notes under `Agents/` from `Templates/Agent.md`; map each
   identity to its log path (`agent:<name>` → `Logs/agents/<name>/`).
4. **Protect `main`:** require the `structure` and `tests` checks (they run on the internal
   `lunarops-dev` runner — if your repo is outside the lunarops org, switch `runs-on:` in
   `.github/workflows/lint.yml` and `release.yml` to `ubuntu-latest`). Keep PR-review
   requirements off so agents can append directly.
5. **Make it yours:** edit this README's intro and `Tempo.md` for your team.

The scaffold passes `.claude/scripts/structure-lint.sh` and the test suite out of the box. The
rest of this README is the day-to-day guide.

## Quick start (humans)

1. Clone the repository you created from this template:
   ```bash
   git clone https://github.com/<your-org>/<your-vault>.git
   ```
2. Open the folder as an Obsidian vault.
3. Read [Tempo.md](Tempo.md) for the full system. New work is captured in `Inbox/`, planned
   into `Projects/`, and reflected in `Reviews/`.

## Usage for humans

You work with tempo two ways — directly in **Obsidian**, and through **Claude skills** that run
the rituals for you. Both read and write the same git repo, so use whichever fits the moment.

### 1. In Obsidian (browse + edit)

Open the clone as a vault and start at **[Tempo.md](Tempo.md)** — it links to everything.

- **What's happening now** → `Projects/Active/` (bounded by the team WIP limit), recent
  `Decisions/`, the latest note in `Reviews/`.
- **What we know** → `Knowledge/` (`Systems/`, `Runbooks/`, `Learnings/`).
- **Capture a thought** → drop a note in `Inbox/`; it gets triaged in the daily/weekly reviews.
- Tag every note you add with `author: human:<yourname>` in frontmatter. Your own logs live
  under `Logs/humans/<yourname>/`.

### 2. Through Claude (the skills)

Run a Claude Code session **from your tempo clone** (so it loads `.claude/skills/`), then use:

| Command | What it does | Lands in |
|---------|--------------|----------|
| `/daily-plan` | Morning ritual: process Inbox, check the pipeline vs WIP, build today's note | `Logs/humans/<you>/Daily/` · direct |
| `/weekly-review` | Weekly retrospective + next-week plan | `Reviews/` · PR |
| `/capture-decision` | Record a settled decision, ADR-style | `Decisions/` · direct |
| `/capture-knowledge` | Record a system / runbook / learning | `Knowledge/` · PR |
| `/promote` | Pull one settled fact out of raw agent memory into tempo | classified + routed |

Each skill handles the template, frontmatter, path classification, and git workflow for you.

### How writes are routed

tempo keeps many actors (you and the agents) from clobbering each other by **path class**:

- **append** — `Logs/`, `Decisions/`, `Inbox/`, `Runs/` → commit straight to `main`
  (date + actor partitioned, so concurrent writes never conflict).
- **curated** — everything else (`Goals/`, `Projects/`, `Knowledge/`, `Reviews/`, `Areas/`,
  `Agents/`, top-level docs) → branch + PR; `CODEOWNERS` requests review.

Unsure which a path is? Run `.claude/scripts/path-class.sh <path>`. Full contract:
**[CONTRIBUTING.md](CONTRIBUTING.md)**.

### The rhythm

```
Quarterly (team plan) → Weekly (Reviews/) → Daily (Logs/humans/<you>/)
```

Do fewer things, at a natural pace, with quality. Keep secrets out of the vault — link to your
secret store instead of pasting credentials.

## Quick start (agents)

Clone your vault repo into your workspace (like a Software Factory target). Append operational
notes (`Logs/`, `Decisions/`, `Inbox/`) directly; propose curated changes (`Goals/`,
`Projects/`, `Knowledge/`, `Reviews/`) via PR. Always set `author:` in frontmatter. See
[CONTRIBUTING.md](CONTRIBUTING.md) for the write-discipline contract.

## What's here

- **Tempo.md** — full system doc (philosophy, structure, workflows)
- **CLAUDE.md** — operating instructions for agents
- **Templates/** — note templates
- **.claude/** — skills (`/daily-plan`, `/weekly-review`, `/capture-decision`, `/capture-knowledge`, `/promote`), helper scripts (path classifier, structure linter, sync + write contract), and tests

## Contributing to this template

Improvements to the scaffold, skills, scripts, or CI are welcome.

1. Fork or branch, then make your change.
2. Run the checks locally:
   ```bash
   bash .claude/scripts/structure-lint.sh
   bash .claude/tests/tempo-write.test.sh
   bash .claude/tests/tempo-sync.test.sh
   ```
3. Open a PR — the `structure` and `tests` checks must pass before merge.

**Cutting a release:** push a semver tag and the `release` workflow publishes a GitHub Release
with auto-generated notes:

```bash
git tag -a v1.1.0 -m "v1.1.0" && git push origin v1.1.0
```

> The root **[CONTRIBUTING.md](CONTRIBUTING.md)** is a different document: it's the *vault*
> write-discipline contract (append vs. curated) inherited by repos created **from** this
> template — not a guide to changing the template itself.
