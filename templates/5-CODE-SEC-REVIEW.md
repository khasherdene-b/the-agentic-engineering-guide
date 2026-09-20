# CODE & SECURITY REVIEW — <short task name>

Scope: only files listed in SCOPE.md. Reviewer should not need to (and should
not) re-litigate the plan in SPEC.md — that's a different conversation.

## Correctness
Does the diff actually satisfy SPEC.md's acceptance criteria? Any logic bugs,
off-by-ones, unhandled error paths.

## Security
- Input validation / injection risk (SQL, command, template, path traversal)
- AuthN/authZ — does this change who can do what
- Secrets — anything hardcoded, logged, or committed that shouldn't be
- Dependency risk — any new package, and its trust level

## Performance
Anything that changes complexity class, adds N+1 queries, or removes a cache
path.

## Style / maintainability
Consistency with existing conventions in the touched files. Not a nitpick
list — only things that would confuse the next reader.

## Verdict
☐ Approve  ☐ Approve with follow-ups  ☐ Changes required

## Follow-up items (if any)
Numbered, each with owner/priority if known.
