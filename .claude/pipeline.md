# Pipeline rules

Every skill in `.claude/skills/` follows these rules. They are short on purpose.

## Where the work lives

Each task gets one folder: `docs/tasks/<YYYY-MM-DD>-<slug>/`, where the slug is
two to five lowercase words joined by hyphens. Every stage writes one file in
that folder and appends one line to its `STATE.md`:

```
1-SPEC.md  2-SCOPE.md  3-ENGINEERING.md  4-TEST-PLAN.md  5-CODE-SEC-REVIEW.md  6-DOCUMENT.md  STATE.md
```

`3-ENGINEERING.md` exists only when the spec's Kind is "new project".

## Which task

1. If the argument names an existing task folder, or a unique part of its slug,
   use it.
2. Otherwise use the folder whose `STATE.md` was changed most recently.
3. If two folders are equally plausible, or none exists, ask. Never guess.

## STATE.md

Append-only. One line per stage run, newest last:

```
- 2026-12-21 14:05 /spec: draft written, 2 open questions
- 2026-12-21 14:20 /spec: ready, open questions answered by the user
```

Use the real local time (`date "+%Y-%m-%d %H:%M"`). Never rewrite earlier lines.

## Gates

A stage refuses to start, and says what is missing, when its gate is not met:

| Stage | Needs |
|---|---|
| /scope | `1-SPEC.md` with Status `ready`: no open question left unanswered or undeferred |
| /architect | `2-SCOPE.md`, and Kind `new project` |
| /implement | `2-SCOPE.md`; for Kind `new project`, also `3-ENGINEERING.md` |
| /test | `STATE.md` shows an /implement run |
| /review | `4-TEST-PLAN.md` |
| /document | `5-CODE-SEC-REVIEW.md` whose verdict is not "Changes required" |

## Always

- Read the earlier files again at the start of every stage. A person may have
  edited them since; their edit wins. Never overwrite a human change silently.
- Fill templates from the skill's own folder. Remove the `<!-- -->` guidance
  comments from the finished file.
- Report only what was run and seen. A test is "pass" only after it ran and
  passed. Unknown is written as unknown.
- Do not commit, push or open pull requests. The person decides when.
- End each stage with one line naming the next stage, e.g. "Next: /scope".
