#!/bin/sh
# Mirror skills/ into .claude/skills/ so Claude Code loads /ig-reel and the
# other commands in any session that has this repo checked out. skills/ stays
# the source (the plugin install reads it). Real copies, not symlinks, because
# git on Windows checks symlinks out as text files.
#   sh scripts/sync-claude-skills.sh          copy
#   sh scripts/sync-claude-skills.sh --check  fail if the copies are stale
set -e
cd "$(dirname "$0")/.."
if [ "$1" = "--check" ]; then
  diff -r -x __pycache__ skills .claude/skills && echo "in sync"
  exit
fi
rm -rf .claude/skills
mkdir -p .claude
cp -r skills .claude/skills
find .claude/skills -name __pycache__ -prune -exec rm -rf {} +
echo "synced $(ls .claude/skills | wc -l) skills into .claude/skills"
