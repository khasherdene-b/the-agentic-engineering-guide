---
name: review
description: Review the change for correctness, security, performance and scope with the read-only reviewer subagent, and write its findings to 5-CODE-SEC-REVIEW.md.
argument-hint: "[task] [base ref]"
disable-model-invocation: true
---

Review the task: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /review gate.

1. Work out the base: the ref given in the arguments, otherwise the merge base
   with the default branch. Run `git diff --stat <base>` and
   `git diff --name-only <base>` (plus untracked files from `git status`).
2. Hand the review to the `reviewer` subagent. Give it the task folder path,
   the base ref, the list of changed files and the full diff. It can read the
   code but cannot edit it, so its verdict is not influenced by fixing things.
3. Copy `${CLAUDE_SKILL_DIR}/template.md` to `5-CODE-SEC-REVIEW.md` and fill
   it from the subagent's report. Keep its findings as written; add nothing it
   did not find. Flag every changed file that is not in `2-SCOPE.md`.
4. Do not fix findings in this stage.
5. Append a line to `STATE.md` with the verdict and finding count. Next:
   /implement if changes are required, otherwise /document.
