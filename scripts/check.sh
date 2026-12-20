#!/bin/sh
# Checks the kit is consistent: every skill has frontmatter with a name that
# matches its folder and a description, every template a skill names exists,
# and every relative link in the Markdown files (except templates) resolves.
set -eu
cd "$(dirname "$0")/.."
fail=0
err() { echo "FAIL $*"; fail=1; }

for skill in .claude/skills/*/SKILL.md; do
  dir=$(dirname "$skill")
  name=$(basename "$dir")
  [ "$(head -n 1 "$skill")" = "---" ] || err "$skill: frontmatter must start on line 1"
  grep -q "^name: $name\$" "$skill" || err "$skill: name must be '$name'"
  grep -q "^description: ." "$skill" || err "$skill: missing description"
  for tpl in $(grep -o 'CLAUDE_SKILL_DIR}/[A-Za-z0-9._-]*' "$skill" | sed 's|.*}/||' | sort -u); do
    [ -f "$dir/$tpl" ] || err "$skill: names $tpl, which does not exist"
  done
done

agent=.claude/agents/reviewer.md
grep -q '^tools: Read, Grep, Glob$' "$agent" || err "$agent: reviewer must stay read-only"

# Templates link to files that exist only once a task folder is filled in.
for md in $(find . -name '*.md' -not -path './.git/*' -not -name 'template*.md'); do
  for link in $(grep -o '](\([^)#]*\))' "$md" | sed 's/^](//; s/)$//'); do
    case "$link" in http*|mailto:*) continue ;; esac
    [ -e "$(dirname "$md")/$link" ] || err "$md: broken link $link"
  done
done

if command -v shellcheck >/dev/null 2>&1; then
  shellcheck install.sh scripts/check.sh || fail=1
fi

[ "$fail" -eq 0 ] && echo "ok: $(ls .claude/skills | wc -l | tr -d ' ') skills, reviewer read-only, links resolve"
exit "$fail"
