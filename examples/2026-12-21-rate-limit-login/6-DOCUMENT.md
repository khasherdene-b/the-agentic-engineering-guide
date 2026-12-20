# Login rate limit

- Task: `2026-12-21-rate-limit-login`

## What it does

Failed logins are counted per IP address and per email. Too many in 15 minutes
and the login endpoint answers 429 with a `Retry-After` header until the window
passes. Logging in successfully clears both counts.

## How it fits together

`login-limit` middleware runs before the login handler and keeps two counters
in the shared Redis cache. The handler clears them on success. If Redis is
down, logins still work.

## Run it

```bash
npm install
npm test -- test/login-limit.test.ts
```

## Where things are

- `src/middleware/login-limit.ts`: counting and the 429 response.
- `src/routes/auth.ts`: where it is mounted and reset.
- `src/config.ts`: `loginLimit` defaults (5 per IP, 10 per email, 15 minutes).

## Decisions worth knowing

- Counting per email as well as per IP stops one account being attacked from
  many addresses.
- The limiter fails open: a Redis outage should not become a login outage.

## Pull request description

Rate limit `POST /auth/login`: 5 failures per IP and 10 per email in 15
minutes return 429 with `Retry-After`; a success resets both. Limits are in
config. Five tests, one per acceptance criterion, pass. Review approved with one
follow-up before release: confirm `trust proxy` is enabled in production.
