#!/bin/bash
# 🐝 Hive Mind Setup — Clone and configure the entire hive system
#
# Usage:
#   ./setup.sh                    # Clone repos, basic setup
#   ./setup.sh --workspace ~/clawd  # Also integrate with OpenClaw agent workspace
#   ./setup.sh --update           # Pull latest on all repos
#
# Can also be run via curl:
#   curl -fsSL https://raw.githubusercontent.com/Simplicity-Labs/simplicity-hive-mind-setup/main/setup.sh | bash
#   curl -fsSL ... | bash -s -- --workspace ~/clawd

set -e

ORG="Simplicity-Labs"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE=""
UPDATE_ONLY=false

# Parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --workspace|-w) WORKSPACE="$2"; shift 2 ;;
    --update|-u) UPDATE_ONLY=true; shift ;;
    --help|-h) 
      echo "Usage: ./setup.sh [--workspace <path>] [--update]"
      echo ""
      echo "  --workspace, -w   OpenClaw agent workspace dir (e.g. ~/clawd)"
      echo "  --update, -u      Just pull latest on all repos"
      exit 0
      ;;
    *) shift ;;
  esac
done

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log() { echo -e "${GREEN}[hive]${NC} $1"; }
warn() { echo -e "${YELLOW}[hive]${NC} $1"; }

echo ""
echo "🐝 Simplicity Hive Mind Setup"
echo "=============================="
echo ""

# Clone or update repos
REPOS="simplicity-platform simplicity-skills simplicity-methodology hive-drive"

for repo in $REPOS; do
  if [ -d "$SCRIPT_DIR/$repo" ]; then
    log "✅ $repo — pulling latest..."
    (cd "$SCRIPT_DIR/$repo" && git pull --quiet 2>/dev/null) || warn "⚠️  $repo pull failed (check auth)"
  else
    log "📦 Cloning $repo..."
    git clone --quiet "https://github.com/${ORG}/${repo}.git" "$SCRIPT_DIR/$repo" || {
      warn "⚠️  Failed to clone $repo — check GitHub access"
      continue
    }
  fi
done

if $UPDATE_ONLY; then
  echo ""
  log "✅ All repos updated!"
  exit 0
fi

# Make scripts executable
chmod +x "$SCRIPT_DIR/simplicity-platform/packages/hive/scripts/"*.sh 2>/dev/null || true

# OpenClaw workspace integration
if [ -n "$WORKSPACE" ]; then
  if [ ! -d "$WORKSPACE" ]; then
    warn "Workspace dir $WORKSPACE doesn't exist. Skipping integration."
  else
    echo ""
    log "🔗 Integrating with OpenClaw workspace: $WORKSPACE"
    
    SKILLS_DIR="$WORKSPACE/skills"
    HIVE_PKG="$SCRIPT_DIR/simplicity-platform/packages/hive"
    
    # 1. Symlink PROJECTS.md to workspace root
    if [ -f "$SCRIPT_DIR/hive-drive/PROJECTS.md" ]; then
      ln -sf "$SCRIPT_DIR/hive-drive/PROJECTS.md" "$WORKSPACE/PROJECTS.md"
      log "  ✅ PROJECTS.md → $WORKSPACE/PROJECTS.md"
    fi

    # 1b. Symlink standards/ to workspace for easy access
    if [ -d "$SCRIPT_DIR/hive-drive/standards" ]; then
      ln -sf "$SCRIPT_DIR/hive-drive/standards" "$WORKSPACE/standards"
      log "  ✅ standards/ → $WORKSPACE/standards/"
    fi
    
    # 2. Symlink hive-config.json to agent memory
    mkdir -p "$WORKSPACE/memory"
    if [ -f "$SCRIPT_DIR/hive-drive/hive-config.json" ]; then
      ln -sf "$SCRIPT_DIR/hive-drive/hive-config.json" "$WORKSPACE/memory/hive-config.json"
      log "  ✅ hive-config.json → $WORKSPACE/memory/hive-config.json"
    fi
    
    # 3. Create skill symlinks
    if [ -d "$SKILLS_DIR" ]; then
      # Main hive skill
      ln -sf "$HIVE_PKG" "$SKILLS_DIR/hive" 2>/dev/null && log "  ✅ skill: hive"
      
      # Department skills
      for dept in queen mason amber scout pollen keeper drone sage configure; do
        if [ -d "$HIVE_PKG/departments/$dept" ]; then
          ln -sf "$HIVE_PKG/departments/$dept" "$SKILLS_DIR/hive_$dept" 2>/dev/null && log "  ✅ skill: hive_$dept"
        fi
      done
    else
      warn "  Skills dir $SKILLS_DIR not found. Create it and re-run."
    fi
    
    # 4. Check if AGENTS.md has recovery instructions
    if [ -f "$WORKSPACE/AGENTS.md" ]; then
      if grep -q "PROJECTS.md" "$WORKSPACE/AGENTS.md"; then
        log "  ✅ AGENTS.md already has recovery instructions"
      else
        echo ""
        warn "  ⚠️  Add this to your AGENTS.md 'Every Session' section:"
        echo ""
        echo "    ### 🔄 Project Context Recovery (CRITICAL)"
        echo "    When asked about ANY project, or after context compaction:"
        echo "    1. Read \`PROJECTS.md\` — master index of all projects"
        echo "    2. Read the project's \`plan.json\` — full machine-readable state"
        echo "    3. Read the project's \`PROGRESS.md\` — human-readable summary"
        echo ""
      fi
    fi
    
    # 5. Check if MEMORY.md references PROJECTS.md
    if [ -f "$WORKSPACE/MEMORY.md" ]; then
      if grep -q "PROJECTS.md" "$WORKSPACE/MEMORY.md"; then
        log "  ✅ MEMORY.md already references PROJECTS.md"
      else
        echo ""
        warn "  ⚠️  Add this to your MEMORY.md:"
        echo ""
        echo "    ## Project Recovery System — PERMANENT"
        echo "    If you've lost context on any project, read \`PROJECTS.md\` first."
        echo ""
      fi
    fi
  fi
fi

echo ""
log "✅ Hive Mind ready!"
echo ""
echo "  Structure:"
echo "  $(basename $SCRIPT_DIR)/"
echo "  ├── simplicity-platform/   🧠 Brain (orchestration)"
echo "  ├── simplicity-skills/     📚 Knowledge (72+ skills)"
echo "  ├── simplicity-methodology 🔬 Process (workflows)"
echo "  └── hive-drive/            📂 Workspace (projects)"
echo "      ├── PROJECTS.md        📋 Project index"
echo "      └── projects/          📁 Per-project plan.json + PROGRESS.md"
echo ""
echo "  Recovery chain: MEMORY.md → PROJECTS.md → plan.json → full context"
echo ""

if [ -n "$WORKSPACE" ]; then
  echo "  OpenClaw workspace: $WORKSPACE (integrated ✅)"
fi

echo ""
echo "  To update later: ./setup.sh --update"
echo ""
