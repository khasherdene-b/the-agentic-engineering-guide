# Review: rate limit the login endpoint

- Task: `2026-12-21-rate-limit-login`
- Diff: `main..rate-limit-login`
- Reviewer: `reviewer` subagent (read-only)

## Verdict

Approve with follow-ups

## Correctness

All five criteria are met by the diff. No findings.

## Security

1. `src/middleware/login-limit.ts:18`: the IP comes from `req.ip`. If
   `trust proxy` is off in production, every request counts against the load
   balancer's address and criterion 1 locks out everyone after 5 failures.
   Confirm the deployment setting.

## Performance

A successful login does one `DEL` with both keys: one round trip, within the
constraint. No findings.

## Scope

Only the three files in the scope changed. No findings.

## Maintainability

2. `src/middleware/login-limit.ts:7`: the key prefix `ll:` is cryptic next to
   the existing `session:` keys; `login-fail:` would read better.

## Follow-ups

1. High: confirm `trust proxy` in production before release (finding 1).
2. Low: rename the key prefix (finding 2).
