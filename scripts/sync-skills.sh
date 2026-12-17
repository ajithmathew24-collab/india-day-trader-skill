#!/bin/sh
# Copy the 11 skill folders at the repo root into .claude/skills/ so Claude Code
# loads them as project skills (/india-scanner, /india-news, ...) in any session
# opened in this repo. The root folders are the source; run this after editing one.
set -e
cd "$(dirname "$0")/.."
mkdir -p .claude/skills
for d in india-*/; do
  s=${d%/}
  [ -f "$s/SKILL.md" ] || continue
  rm -rf ".claude/skills/$s"
  mkdir -p ".claude/skills/$s"
  find "$s" -maxdepth 1 -type f ! -name '*.pyc' -exec cp {} ".claude/skills/$s/" \;
done
echo "synced: $(ls .claude/skills | tr '\n' ' ')"
