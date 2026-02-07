# 🐝 Simplicity Hive Mind — Setup

The entry point for setting up the Simplicity Hive Mind system. One repo to rule them all.

## What is Hive Mind?

A multi-agent orchestration system where a Queen Bee routes tasks to department heads (Mason 🔧, Amber 🎨, Scout 📦, Sage 🔬, Pollen 📣, Keeper ⚙️, Drone 💰), each with their own skills, way of working, and personality.

## Quick Start

```bash
# Clone this repo
git clone https://github.com/Simplicity-Labs/simplicity-hive-mind-setup.git
cd simplicity-hive-mind-setup

# Set up everything (clones 4 repos, configures workspace)
./setup.sh

# For OpenClaw/Clawdbot — also pass your workspace dir:
./setup.sh --workspace ~/clawd
```

That's it. You'll have:

```
simplicity-hive-mind-setup/     ← you are here
├── setup.sh                    ← run this
├── README.md
├── AGENTS.md                   ← how the system works
├── simplicity-platform/        ← 🧠 Brain (orchestration, departments)
├── simplicity-skills/          ← 📚 Knowledge (72+ domain skills)
├── simplicity-methodology/     ← 🔬 Process (workflows, memory)
└── hive-drive/                 ← 📂 Workspace (projects, deliverables)
    ├── PROJECTS.md             ← project index (recovery entry point)
    ├── hive-config.json        ← hive configuration
    └── projects/
        └── <project>/
            ├── plan.json       ← machine-readable project state
            ├── PROGRESS.md     ← human-readable progress
            └── 01-research/ through 07-finance/
```

## Recovery Chain

After context compaction (memory reset), an agent recovers full project context in 3 reads:

```
MEMORY.md → PROJECTS.md → plan.json → fully caught up
```

No session history needed. No archaeology. Just files.

## The Four Repos

| Repo | Purpose | What's in it |
|------|---------|--------------|
| [simplicity-platform](https://github.com/Simplicity-Labs/simplicity-platform) | 🧠 Brain | Queen, department heads, WAY-OF-WORKING, scripts |
| [simplicity-skills](https://github.com/Simplicity-Labs/simplicity-skills) | 📚 Knowledge | 72+ domain skills (backend, frontend, UX, etc.) |
| [simplicity-methodology](https://github.com/Simplicity-Labs/simplicity-methodology) | 🔬 Process | Agent memory system, workflows |
| [hive-drive](https://github.com/Simplicity-Labs/hive-drive) | 📂 Workspace | Projects, deliverables, PROJECTS.md, config |

## Supported Tools

- **OpenClaw / Clawdbot** — Full integration with skill symlinks and workspace hooks
- **Claude Code** — CLAUDE.md with all personas
- **Cursor** — .cursor/rules/ with persona files

## Updating

```bash
./setup.sh   # Re-run anytime — pulls latest on all repos
```
