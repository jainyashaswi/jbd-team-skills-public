#!/usr/bin/env bash
set -euo pipefail

# Syncs public-safe skills from your Mac (~/.gemini/config/skills) into ./skills/
# Excludes private JBD/internal skills (yj-*, jbd-*, google-maps-scraper) and personal trading skills (nse-*, trader-*).
# Usage:
#   ./sync.sh                     # Sync files only (preview changes)
#   ./sync.sh "Update skills"     # Sync, commit, and push to GitHub

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_DIR="${SKILLS_SOURCE:-$HOME/.gemini/config/skills}"
TARGET_DIR="$REPO_DIR/skills"

if [[ ! -d "$SOURCE_DIR" ]]; then
  echo "Error: Source folder not found: $SOURCE_DIR" >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"

rsync -a --delete \
  --exclude='.git' \
  --exclude='.git/' \
  --exclude='node_modules/' \
  --exclude='.venv/' \
  --exclude='venv/' \
  --exclude='__pycache__/' \
  --exclude='.DS_Store' \
  --exclude='.env' \
  --exclude='.env.*' \
  --exclude='*.pem' \
  --exclude='*.key' \
  --exclude='yj-*' \
  --exclude='jbd-*' \
  --exclude='google-maps-scraper' \
  --exclude='nse-*' \
  --exclude='trader-*' \
  "$SOURCE_DIR/" "$TARGET_DIR/"

echo "Synced public skills to $TARGET_DIR"
git -C "$REPO_DIR" status --short

if [[ $# -ge 1 ]]; then
  git -C "$REPO_DIR" add -A
  if git -C "$REPO_DIR" diff --cached --quiet; then
    echo "No changes to commit."
  else
    git -C "$REPO_DIR" commit -m "$1"
    git -C "$REPO_DIR" push
    echo "Pushed to GitHub!"
  fi
fi
