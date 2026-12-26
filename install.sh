#!/usr/bin/env bash
# Frostig Skills installer
# Copies skills (and, for Claude Code, agents) from this repository
# into the skills folder of Claude Code, Codex and/or Muse.
#
# Usage:
#   ./install.sh [--target claude|codex|muse|all] [--pack <name>]
#                [--list] [--dry-run] [--help]
#
# Defaults: --target claude, no pack (installs every skill).
# Existing folders/files are backed up with a timestamp before overwrite.
set -euo pipefail

# ---------- colors (green / blue / yellow only) ----------
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[0;33m'
BOLD='\033[1m'
NC='\033[0m'

info()  { printf "${BLUE}%s${NC}\n" "$*"; }
ok()    { printf "${GREEN}%s${NC}\n" "$*"; }
warn()  { printf "${YELLOW}%s${NC}\n" "$*"; }
title() { printf "${BOLD}${BLUE}%s${NC}\n" "$*"; }

# ---------- locations ----------
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_SRC="$REPO_DIR/skills"
AGENTS_SRC="$REPO_DIR/agents"
TIMESTAMP="$(date +%Y%m%d-%H%M%S)"

# ---------- profession packs (built-in map: pack -> skill names) ----------
PACK_NAMES="lecturer entrepreneur developer marketer manager teacher freelancer nonprofit"

pack_skills() {
  case "$1" in
    lecturer)
      echo "lecture-design course-curriculum concept-explainer presentation-deck webinar-recap-clip guide-outline ai-news-post fact-check" ;;
    entrepreneur)
      echo "business-model-canvas business-idea-validation pricing-experiment proposal-pricing pitch-deck-builder competitor-analysis decision-matrix landing-copy" ;;
    developer)
      echo "code-review git-workflow systematic-debugging api-integration mcp-builder skill-creator webapp-testing netlify-deploy" ;;
    marketer)
      echo "frostig-facebook-content ai-news-post linkedin-post-writer newsletter-writer landing-copy competitor-analysis social-distribution-scope ab-test-read" ;;
    manager)
      echo "project-plan meeting-notes meeting-follow-up weekly-report decision-log sprint-planner risk-register task-closure-report" ;;
    teacher)
      echo "lesson-plan quiz-and-assessment-builder learning-plan concept-explainer course-curriculum guide-outline text-summarizer hebrew-language-editing" ;;
    freelancer)
      echo "invoice-and-quote proposal-pricing email-inbox-zero calendar-scheduling expense-categorizer client-testimonials case-study home-budget" ;;
    nonprofit)
      echo "nonprofit-fundraising-campaign nonprofit-sales-materials case-study newsletter-writer social-distribution-scope monthly-close-checklist weekly-report blog-article" ;;
    *)
      echo "" ;;
  esac
}

usage() {
  cat <<'EOF'
Frostig Skills installer

Usage:
  ./install.sh [options]

Options:
  --target <name>   Where to install: claude | codex | muse | all
                    (default: claude)
                      claude -> $HOME/.claude/skills  (+ agents to $HOME/.claude/agents)
                      codex  -> $HOME/.codex/skills
                      muse   -> $HOME/workspace/custom-skills
  --pack <name>     Install only one profession pack instead of all skills.
                    Agents are installed only on a full install (no --pack).
  --list            List available packs and their skills, then exit.
  --dry-run         Show what would happen without copying anything.
  -h, --help        Show this help.

Existing skill folders / agent files are backed up next to the original
with a .bak-<timestamp> suffix before being overwritten.
EOF
}

list_packs() {
  title "Available profession packs:"
  local pack skill
  for pack in $PACK_NAMES; do
    printf "${GREEN}%s${NC}\n" "$pack"
    for skill in $(pack_skills "$pack"); do
      printf "  - %s\n" "$skill"
    done
  done
  echo
  info "Install one with: ./install.sh --pack <name> [--target claude|codex|muse|all]"
  info "Without --pack, every skill in skills/ is installed."
}

# ---------- arguments ----------
TARGET="claude"
PACK=""
DRY_RUN=0
LIST_ONLY=0

while [ $# -gt 0 ]; do
  case "$1" in
    --target)
      [ $# -ge 2 ] || { warn "--target needs a value (claude|codex|muse|all)"; exit 1; }
      TARGET="$2"; shift 2 ;;
    --target=*)
      TARGET="${1#--target=}"; shift ;;
    --pack)
      [ $# -ge 2 ] || { warn "--pack needs a pack name (see --list)"; exit 1; }
      PACK="$2"; shift 2 ;;
    --pack=*)
      PACK="${1#--pack=}"; shift ;;
    --list)
      LIST_ONLY=1; shift ;;
    --dry-run)
      DRY_RUN=1; shift ;;
    -h|--help)
      usage; exit 0 ;;
    *)
      warn "Unknown option: $1"
      usage
      exit 1 ;;
  esac
done

case "$TARGET" in
  claude|codex|muse|all) ;;
  *)
    warn "Invalid --target '$TARGET' (expected claude|codex|muse|all)"
    exit 1 ;;
esac

if [ "$LIST_ONLY" -eq 1 ]; then
  list_packs
  exit 0
fi

# ---------- sanity checks ----------
if [ ! -d "$SKILLS_SRC" ]; then
  warn "skills/ folder not found next to this script ($SKILLS_SRC)."
  warn "Run the installer from inside the frostig-skills repository."
  exit 1
fi

# ---------- decide which skills to install ----------
SELECTED=""
if [ -n "$PACK" ]; then
  SELECTED="$(pack_skills "$PACK")"
  if [ -z "$SELECTED" ]; then
    warn "Unknown pack '$PACK'."
    list_packs
    exit 1
  fi
else
  for dir in "$SKILLS_SRC"/*/; do
    [ -d "$dir" ] || continue
    SELECTED="$SELECTED $(basename "$dir")"
  done
fi

# ---------- copy helpers ----------
INSTALLED=0
SKIPPED=0
BACKUPS=0

# backup_if_exists <path>
backup_if_exists() {
  local path="$1"
  if [ -e "$path" ]; then
    local backup="${path}.bak-${TIMESTAMP}"
    if [ "$DRY_RUN" -eq 1 ]; then
      warn "  [dry-run] would back up: $path -> $backup"
    else
      mv "$path" "$backup"
      warn "  backed up existing: $backup"
    fi
    BACKUPS=$((BACKUPS + 1))
  fi
}

# install_skills_to <dest_dir>
install_skills_to() {
  local dest_dir="$1"
  local skill src dest
  if [ "$DRY_RUN" -eq 0 ]; then
    mkdir -p "$dest_dir"
  fi
  for skill in $SELECTED; do
    src="$SKILLS_SRC/$skill"
    dest="$dest_dir/$skill"
    if [ ! -d "$src" ]; then
      warn "  skipping '$skill' (not found in skills/)"
      SKIPPED=$((SKIPPED + 1))
      continue
    fi
    backup_if_exists "$dest"
    if [ "$DRY_RUN" -eq 1 ]; then
      info "  [dry-run] would copy: skills/$skill -> $dest"
    else
      cp -R "$src" "$dest"
      ok "  installed: $skill"
    fi
    INSTALLED=$((INSTALLED + 1))
  done
}

# install_agents_to <dest_dir>  (Claude Code only, full install only)
install_agents_to() {
  local dest_dir="$1"
  local agent_file name dest
  if [ ! -d "$AGENTS_SRC" ]; then
    warn "  agents/ folder not found, skipping agents."
    return
  fi
  if [ "$DRY_RUN" -eq 0 ]; then
    mkdir -p "$dest_dir"
  fi
  for agent_file in "$AGENTS_SRC"/*.md; do
    [ -f "$agent_file" ] || continue
    name="$(basename "$agent_file")"
    dest="$dest_dir/$name"
    backup_if_exists "$dest"
    if [ "$DRY_RUN" -eq 1 ]; then
      info "  [dry-run] would copy: agents/$name -> $dest"
    else
      cp "$agent_file" "$dest"
      ok "  installed agent: $name"
    fi
  done
}

# ---------- run ----------
title "Frostig Skills installer"
info "Repository: $REPO_DIR"
if [ -n "$PACK" ]; then
  info "Pack: $PACK"
else
  info "Pack: (none - all skills)"
fi
if [ "$DRY_RUN" -eq 1 ]; then
  warn "Dry run: nothing will be copied or backed up."
fi
echo

install_for_target() {
  local target="$1"
  case "$target" in
    claude)
      title "Claude Code -> $HOME/.claude/skills"
      install_skills_to "$HOME/.claude/skills"
      if [ -z "$PACK" ]; then
        title "Claude Code agents -> $HOME/.claude/agents"
        install_agents_to "$HOME/.claude/agents"
      else
        info "Agents are installed only on a full install (no --pack); skipping."
      fi
      ;;
    codex)
      title "Codex -> $HOME/.codex/skills"
      install_skills_to "$HOME/.codex/skills"
      ;;
    muse)
      title "Muse -> $HOME/workspace/custom-skills"
      install_skills_to "$HOME/workspace/custom-skills"
      ;;
  esac
  echo
}

if [ "$TARGET" = "all" ]; then
  install_for_target claude
  install_for_target codex
  install_for_target muse
else
  install_for_target "$TARGET"
fi

# ---------- summary + next steps ----------
title "Done."
ok "Skills processed: $INSTALLED"
if [ "$SKIPPED" -gt 0 ]; then
  warn "Skipped (missing in repo): $SKIPPED"
fi
if [ "$BACKUPS" -gt 0 ]; then
  warn "Backups created (.bak-$TIMESTAMP): $BACKUPS"
fi
echo
title "Next steps:"
case "$TARGET" in
  claude|all)
    info "  Claude Code: restart Claude Code (or start a new session) so it picks up the new skills and agents."
    info "               Try asking it to use one of the skills by name."
    ;;
esac
case "$TARGET" in
  codex|all)
    info "  Codex: start a new Codex session; skills in ~/.codex/skills are loaded automatically."
    ;;
esac
case "$TARGET" in
  muse|all)
    info "  Muse: skills now live in ~/workspace/custom-skills and are available to your Muse."
    ;;
esac
info "  Tip: ./install.sh --list shows the profession packs; --dry-run previews any install."
