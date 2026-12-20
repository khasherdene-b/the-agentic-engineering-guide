---
name: spec
description: Start a task by writing 1-SPEC.md, the problem, goal, non-goals and numbered acceptance criteria every later stage reads. First stage of the pipeline.
argument-hint: <what to build or fix>
disable-model-invocation: true
---

Write the spec for: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md`.

1. If the request is empty, ask what to build or fix and stop.
2. Create `docs/tasks/<today>-<slug>/` and copy `${CLAUDE_SKILL_DIR}/template.md`
   to `1-SPEC.md` inside it.
3. Look at the repository just enough to set Kind: "change" when there is an
   existing codebase this touches, "new project" when there is not.
4. Fill every section from the request and what you found. Write acceptance
   criteria someone could test without asking you what you meant.
5. Put every real ambiguity under Open questions, each as a question with the
   options you see. Do not invent answers to make the spec look finished.
6. Set Status to `ready` only when Open questions is "None." or each remaining
   one starts with "Deferred:". Otherwise leave `draft`, list the questions in
   your reply, and update the file when the person answers.
7. Append a line to `STATE.md`. Next: /scope.
