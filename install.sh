#!/bin/sh
# Copy the pipeline's skills, reviewer agent and rules into a repository.
# Usage: ./install.sh <target-repo> [--force]
# Existing files are kept unless --force is given.
set -eu

src=$(cd "$(dirname "$0")" && pwd)/.claude
target=${1:-}
force=${2:-}

if [ -z "$target" ] || [ ! -d "$target" ]; then
  echo "usage: $0 <target-repo> [--force]" >&2
  exit 2
fi
if [ -n "$force" ] && [ "$force" != "--force" ]; then
  echo "unknown option: $force" >&2
  exit 2
fi

copied=0
kept=0
cd "$src"
for file in pipeline.md agents/reviewer.md skills/*/*; do
  dest="$target/.claude/$file"
  if [ -e "$dest" ] && [ "$force" != "--force" ]; then
    echo "kept     .claude/$file (exists; --force to replace)"
    kept=$((kept + 1))
    continue
  fi
  mkdir -p "$(dirname "$dest")"
  cp "$file" "$dest"
  echo "copied   .claude/$file"
  copied=$((copied + 1))
done

echo
echo "$copied copied, $kept kept. In Claude Code, start with: /spec <what to build or fix>"
