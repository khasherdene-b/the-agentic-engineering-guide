---
name: implement
description: Write the code the scope allows, and nothing else. Stops and asks when a file outside 2-SCOPE.md would need to change.
argument-hint: "[task]"
disable-model-invocation: true
---

Implement the task: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /implement gate.

1. Read `1-SPEC.md`, `2-SCOPE.md` and, if it exists, `3-ENGINEERING.md`.
2. Change only the files in the "Files to change" table. Leave every file under
   "Files not to touch" exactly as it is.
3. If the work needs a file that is not in the table, stop. Say which file and
   why, propose the new row, and continue only after the person agrees and the
   row is in `2-SCOPE.md`.
4. Match the conventions already in each file. No drive-by refactors, renames
   or formatting changes outside the lines you need.
5. Run the project's build, type check and linter if it has them, and fix what
   your change broke. Do not write the new tests here; /test does that.
6. Append a line to `STATE.md` listing the files changed and the checks run,
   with their results. Next: /test.
