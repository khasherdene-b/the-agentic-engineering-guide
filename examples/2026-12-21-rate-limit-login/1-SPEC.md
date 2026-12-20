# Spec: rate limit the login endpoint

- Task: `2026-12-21-rate-limit-login`
- Kind: change
- Status: ready

## Problem

`POST /auth/login` accepts unlimited attempts. A script can try thousands of
passwords against one account per minute, and the only signal today is a
spike in 401s on the dashboard after the fact.

## Goal

Repeated failed logins are slowed down per client and per account, while a
person who mistypes their password a few times is not affected.

## Non-goals

- Account lockout or email alerts.
- Changing how passwords are hashed or checked.
- Rate limiting any other endpoint.

## Acceptance criteria

1. After 5 failed attempts from one IP within 15 minutes, the 6th returns 429.
2. After 10 failed attempts for one email within 15 minutes, from any IP, the
   next returns 429.
3. A 429 carries a `Retry-After` header in whole seconds.
4. A successful login clears the failure count for that IP and email.
5. The limits are read from config, with the numbers above as defaults.

## Constraints

- No new runtime dependency; Redis is already available as `cache`.
- Adds no more than one Redis round trip to a successful login.

## Open questions

None.
