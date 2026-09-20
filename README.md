# Claude Code pipelines: feature/fix vs. new project

Two command sets for `.claude/commands/`. Pick the one that matches the task,
copy its `.claude/` folder into your repo root (merge if you already have one).

```
templates/           -> the .md skeletons each command fills in
```

## Pipeline A — existing project (feature / bugfix)

```
/spec        "add rate limiting to the login endpoint"
/scope
/implement
/test
/review
```

`/spec` → `/scope` → `/implement` → `/test` → `/review`

Each command reads the artifact(s) the previous one wrote. That's the whole
mechanism — no hidden state, just files in the repo (`1-SPEC.md`, `2-SCOPE.md`,
`4-TEST-PLAN.md`, `5-CODE-SEC-REVIEW.md`) plus a running `STATE.md` log.

## Pipeline B — new project

```
/spec         "a CLI tool that syncs local markdown notes to Notion"
/scope
/architect
/implement
/test
/review
/document
```

Same shape, with `/architect` inserted before `/implement` to force a design
decision (`3-ENGINEERING.md`) before code gets written — this is the step that's
meaningless for a small existing-codebase fix but load-bearing for a
greenfield project. `/document` here produces a full onboarding doc for a new
dev / PR description, and (per your spec) is set to answer in Mongolian —
change that one line if you want a different language per project.

## Install

```bash
# from your project root
cp -r dir/.claude .
```

If you want both available in the same repo, rename one set's commands
(e.g. `/spec-new`, `/scope-new`...) to avoid collisions, or keep them in
separate repos/worktrees.

## Why files instead of relying on conversation memory

- Survives session restarts — you can close Claude Code and resume `/test`
  three days later because `SPEC.md` and `SCOPE.md` are still on disk.
- Gives you a diffable audit trail — `git log` on `SPEC.md`/`CODE-SEC-REVIEW.md`
  shows how the plan and the review evolved.
- Lets you edit the artifact by hand between stages (e.g. correct `2-SCOPE.md`
  before `/implement` runs) — the pipeline never fights a human edit.

## Optional: restrict what each stage can touch

`.claude/agents/reviewer.md` in both pipelines defines a subagent with only
`Read`/`Grep`/`Glob` tools — it can write `5-CODE-SEC-REVIEW.md` but literally
cannot call `Edit` on your source files. This is the cheapest way to stop a
review pass from "helpfully" patching the code it's supposed to be judging.
Wire it up by having `/review` invoke the `reviewer` subagent instead of
running inline.
