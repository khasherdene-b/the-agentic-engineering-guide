---
name: scope
description: Turn a ready spec into 2-SCOPE.md, the exact files /implement may change, the files it must not touch, the tests and the blast radius.
argument-hint: "[task]"
disable-model-invocation: true
---

Scope the task: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /scope gate.

1. Read `1-SPEC.md`. Then read the code it touches: search for the entry
   points, callers and existing tests. Do not edit anything.
2. Copy `${CLAUDE_SKILL_DIR}/template.md` to `2-SCOPE.md` and fill it.
3. Every row under "Files to change" names the acceptance criterion it serves.
   A file with no criterion does not belong in the table.
4. For Kind "new project", list the files you expect to create, and say that
   /architect will confirm the structure.
5. Append a line to `STATE.md`. Next: /architect for a new project, otherwise
   /implement.
