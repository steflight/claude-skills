#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$HOME/.claude/skills"
SKILLS=(log-to-book linkedin-post session-journal noemie-memoir book-v2)

usage() {
  echo "Usage: $0 [--uninstall] [skill-name ...]"
  echo ""
  echo "  No arguments    Install all skills"
  echo "  skill-name ...  Install only specified skills"
  echo "  --uninstall     Remove installed symlinks"
  exit 1
}

uninstall() {
  local targets=("${@:-${SKILLS[@]}}")
  for skill in "${targets[@]}"; do
    if [ -L "$SKILLS_DIR/$skill" ]; then
      rm "$SKILLS_DIR/$skill"
      echo "  Removed $skill"
    else
      echo "  Skipped $skill (not a symlink or not found)"
    fi
  done
  echo "Done."
}

install() {
  local targets=("${@:-${SKILLS[@]}}")
  mkdir -p "$SKILLS_DIR"

  for skill in "${targets[@]}"; do
    local src="$SCRIPT_DIR/$skill"
    local dest="$SKILLS_DIR/$skill"

    if [ ! -d "$src" ]; then
      echo "  Warning: $skill not found in $SCRIPT_DIR, skipping"
      continue
    fi

    if [ -e "$dest" ] || [ -L "$dest" ]; then
      echo "  Skipped $skill (already exists at $dest)"
      continue
    fi

    ln -s "$src" "$dest"
    echo "  Installed $skill -> $dest"
  done
  echo ""
  echo "Done. Restart Claude Code and type / to see your skills."
}

# Parse args
if [ "${1:-}" = "--uninstall" ]; then
  shift
  echo "Uninstalling skills..."
  uninstall "$@"
elif [ "${1:-}" = "--help" ] || [ "${1:-}" = "-h" ]; then
  usage
else
  echo "Installing skills to $SKILLS_DIR..."
  install "$@"
fi
