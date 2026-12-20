---
name: test
description: Write and run one test per acceptance criterion, then record the real results in 4-TEST-PLAN.md. Never marks a test passing without running it.
argument-hint: "[task]"
disable-model-invocation: true
---

Test the task: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /test gate.

1. Read `1-SPEC.md` and `2-SCOPE.md`.
2. For each numbered acceptance criterion, write or extend a test in the files
   the scope names, using the project's existing test framework and style.
3. Run the tests. Paste the summary lines of the run into the Output section.
4. Copy `${CLAUDE_SKILL_DIR}/template.md` to `4-TEST-PLAN.md` and fill the
   criteria table from that run: pass, fail or not run. A criterion with no
   test is "not run" with the reason under Gaps.
5. If a test fails, do not change the implementation here. Report which
   criterion failed and the error, and recommend running /implement again.
6. Append a line to `STATE.md` with the pass and fail counts. Next: /review,
   or /implement if anything failed.
