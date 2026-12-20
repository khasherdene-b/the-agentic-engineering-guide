---
name: architect
description: For a new project, decide the stack, components, data model, interfaces and the expensive-to-reverse decisions in 3-ENGINEERING.md before any code exists.
argument-hint: "[task]"
disable-model-invocation: true
---

Design the system for: $ARGUMENTS

Follow `${CLAUDE_PROJECT_DIR}/.claude/pipeline.md` and check the /architect gate.
If Kind is "change", say this stage is not needed and stop, unless the person
asks for it anyway.

1. Read `1-SPEC.md` and `2-SCOPE.md`.
2. Copy `${CLAUDE_SKILL_DIR}/template.md` to `3-ENGINEERING.md` and fill it.
   Write no code.
3. For each stack choice name the strongest alternative and why it lost, in
   terms of the spec's constraints.
4. Draw the real components in the mermaid diagram.
5. If the design changes which files will exist, update the "Files to change"
   table in `2-SCOPE.md` and say so.
6. Append a line to `STATE.md`. Next: /implement.
