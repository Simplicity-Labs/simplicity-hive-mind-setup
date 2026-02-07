# 🐝 Simplicity Hive Mind — AGENTS.md

This folder contains everything that powers the Hive Mind — Simplicity Labs' multi-agent orchestration system.

## The Four Repos

### 📦 simplicity-platform
**The brain.** Orchestration logic, configuration, and tooling.

- `packages/hive/` — Main hive skill (Queen Bee orchestrator)
- `packages/hive/departments/` — All 9 department head skills
- `packages/hive/souls/` — Department souls + WAY-OF-WORKING files
- `packages/hive/souls/BASE-WAY-OF-WORKING.md` — Rules every department follows
- `packages/hive/scripts/` — Token tracker, monitoring, setup tools

### 📚 simplicity-skills
**The knowledge.** 72+ domain skills that department heads use to do their work.

- `domains/` — Backend, frontend, data engineering, ML, DevOps, UX, etc.
- Skills are loaded by sub-agents on-demand

### 🔬 simplicity-methodology
**The process.** How agents work — workflows, memory systems, and operational patterns.

### 📂 hive-drive
**The workspace.** Shared documents, project files, and audit trail.

- `PROJECTS.md` — Master project index (symlinked to agent workspace)
- `hive-config.json` — Hive configuration (symlinked to agent memory/)
- `projects/<name>/plan.json` — Machine-readable project plan (Queen maintains)
- `projects/<name>/PROGRESS.md` — Human-readable progress tracker
- `projects/<name>/01-research/` through `07-finance/` — Department deliverables
- `templates/` — Starter templates for new projects

## How They Work Together

```
           ┌─────────────┐
           │   Queen Bee  │  (simplicity-platform)
           │ Orchestrates │
           └──────┬───────┘
                  │ spawns department heads
           ┌──────┴───────┐
           │  Department   │  (simplicity-platform/departments/)
           │    Heads      │
           └──────┬───────┘
                  │ read skills on-demand
           ┌──────┴───────┐
           │    Skills     │  (simplicity-skills)
           │  + Methods    │  (simplicity-methodology)
           └──────┬───────┘
                  │ write outputs to
           ┌──────┴───────┐
           │  Hive Drive   │  (hive-drive)
           │  (workspace)  │
           └───────────────┘
```

## 🔄 Project Recovery System (CRITICAL)

After context compaction, the agent recovers 100% of project state in 3 reads:

1. **Read `hive-drive/PROJECTS.md`** — master index of all projects
2. **Read the project's `plan.json`** — machine-readable state (steps, decisions, blockers, GitHub issues, deliverables)
3. **Read the project's `PROGRESS.md`** — human-readable summary with activity log

**Recovery chain:** `MEMORY.md → PROJECTS.md → plan.json → fully caught up`

**Queen's responsibilities:**
- Update `plan.json` after every sub-agent completion
- Update `plan.json` after every human decision
- Update `PROGRESS.md` in sync with plan.json
- Update `PROJECTS.md` when projects start, change status, or ship

## Key Rules

- **ALL hive-related files live in these 4 repos** — nothing loose in workspace
- **Symlink from workspace to repos** — PROJECTS.md, hive-config.json, skills
- **Git commit at every phase transition** — full audit trail
- **Queen never executes directly** — always delegates to department heads
- **plan.json is source of truth** — survives any context loss
