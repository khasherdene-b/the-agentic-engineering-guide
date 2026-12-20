---
name: document
description: Write 6-DOCUMENT.md, the onboarding page and a ready-to-paste pull request description, in English or Mongolian.
argument-hint: "[task] [en|mn]"
disable-model-invocation: true
---

Document the task: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /document gate.

1. Language: `mn` in the arguments uses `${CLAUDE_SKILL_DIR}/template.mn.md`
   and writes Mongolian in Cyrillic; anything else uses
   `${CLAUDE_SKILL_DIR}/template.md` in English.
2. Read every file in the task folder and the code the scope names.
3. Fill the template into `6-DOCUMENT.md`. Commands under "Run it" must be ones
   that work in this repository; check them against its scripts and README.
4. The pull request section states what changed, why, the test results from
   `4-TEST-PLAN.md` and the verdict from `5-CODE-SEC-REVIEW.md`, without
   overstating either.
5. Append a line to `STATE.md`. The pipeline is done; the person reviews,
   commits and opens the pull request.
