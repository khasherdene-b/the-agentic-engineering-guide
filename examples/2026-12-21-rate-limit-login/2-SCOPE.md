# Scope: rate limit the login endpoint

- Task: `2026-12-21-rate-limit-login`
- Spec: [1-SPEC.md](1-SPEC.md)

## Files to change

| File | Change | Why (criterion) |
|---|---|---|
| `src/middleware/login-limit.ts` | New: count failures per IP and email in Redis, reject with 429 | 1, 2, 3 |
| `src/routes/auth.ts` | Mount the middleware on `POST /auth/login`; clear counts on success | 1, 4 |
| `src/config.ts` | Add `loginLimit` with defaults | 5 |

## Files not to touch

- `src/auth/password.ts`: hashing is a non-goal.
- `src/middleware/rate-limit.ts`: the general limiter for other routes stays as is.

## Tests

- New `test/login-limit.test.ts`, one test per criterion, using the existing
  Redis test container from `test/setup.ts`.

## Dependencies and risk

The `cache` Redis client is shared with sessions. A Redis outage must not block
logins, so the middleware lets requests through when Redis errors.

## Blast radius

Small: one route, one new middleware, behind config with safe defaults.
