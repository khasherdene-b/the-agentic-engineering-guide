# The Agentic Engineering Guide

A coding agent works best with a plan it cannot quietly change. This repository
is that plan as a set of Claude Code skills: seven stages, from the spec
through the onboarding doc. Each stage writes one Markdown file into the
repository, and the next stage refuses to start until that file exists.

```mermaid
flowchart LR
    spec["/spec<br/>1-SPEC.md"] --> scope["/scope<br/>2-SCOPE.md"]
    scope -->|new project| architect["/architect<br/>3-ENGINEERING.md"]
    scope -->|change| implement
    architect --> implement["/implement<br/>code"]
    implement --> test["/test<br/>4-TEST-PLAN.md"]
    test -->|a test failed| implement
    test --> review["/review<br/>5-CODE-SEC-REVIEW.md"]
    review -->|changes required| implement
    review --> document["/document<br/>6-DOCUMENT.md"]
```

## Why files instead of chat

- **The plan survives the session.** Close Claude Code and run `/test` three
  days later: the spec and scope are still on disk.
- **The team reviews it like code.** The spec, scope and review sit in the pull
  request next to the diff, and `git log` shows how they changed.
- **A person can step in between stages.** Edit `2-SCOPE.md` by hand before
  `/implement`; every stage re-reads the files and your edit wins.

## What keeps the agent honest

| Guard | Where |
|---|---|
| `/implement` only edits files listed in `2-SCOPE.md`, and stops to ask before touching any other | [implement](.claude/skills/implement/SKILL.md) |
| `/test` marks a criterion "pass" only after running its test, and pastes the output | [test](.claude/skills/test/SKILL.md) |
| `/review` hands the diff to a subagent with only `Read`, `Grep` and `Glob`, so the reviewer cannot fix what it is judging | [reviewer](.claude/agents/reviewer.md) |
| Each stage checks a gate, such as "no open questions left in the spec", before it starts | [pipeline rules](.claude/pipeline.md) |
| Every stage appends one line to `STATE.md`, so the task has an audit trail | [pipeline rules](.claude/pipeline.md) |
| No stage commits or pushes; the person does | [pipeline rules](.claude/pipeline.md) |

## Install

```bash
git clone https://github.com/khasherdene-b/the-agentic-engineering-guide
./the-agentic-engineering-guide/install.sh path/to/your-repo
```

This copies `.claude/skills/`, `.claude/agents/reviewer.md` and
`.claude/pipeline.md` into your repository. Existing files are kept; add
`--force` to replace them. Commit the `.claude/` folder so the whole team gets
the same commands.

## Use

A change to an existing codebase:

```
/spec add rate limiting to the login endpoint
/scope
/implement
/test
/review
/document
```

A new project runs the same stages, with `/architect` after `/scope` to settle
the stack, data model and interfaces before any code is written. `/spec`
decides which kind of task it is, and `/architect` declines to run for a change.

Each task gets its own folder, `docs/tasks/<date>-<slug>/`, so several can be
in flight. Stages pick the most recently active task, or the one you name:
`/test rate-limit`. `/document mn` writes the onboarding page in Mongolian.

See [`examples/`](examples/README.md) for a filled-in task folder.

## Layout

```
.claude/
├── pipeline.md          # rules every stage follows: task folder, gates, STATE.md
├── agents/reviewer.md   # read-only reviewer used by /review
└── skills/<stage>/      # SKILL.md plus the template that stage fills
examples/                # a finished task folder, written by hand
install.sh               # copy the kit into a repository
scripts/check.sh         # consistency checks, run in CI
```

## Change it

Edit a stage's `SKILL.md` to change what it does, or its `template.md` to
change what it writes. Run `./scripts/check.sh` afterwards; it checks every
skill's frontmatter, that each template a skill names exists, that the reviewer
stays read-only, and that links resolve.
