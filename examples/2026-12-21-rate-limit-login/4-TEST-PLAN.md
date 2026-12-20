# Test plan: rate limit the login endpoint

- Task: `2026-12-21-rate-limit-login`
- Spec: [1-SPEC.md](1-SPEC.md)

## Criteria

| # | Criterion | Test | Result |
|---|---|---|---|
| 1 | 6th failure from one IP returns 429 | `limits failures per IP` | pass |
| 2 | 11th failure for one email returns 429 from any IP | `limits failures per email across IPs` | pass |
| 3 | 429 has `Retry-After` in seconds | `sets Retry-After` | pass |
| 4 | Success clears the counts | `success resets both counters` | pass |
| 5 | Limits come from config | `reads limits from config` | pass |

## How to run

```bash
npm test -- test/login-limit.test.ts
```

## Output

```
Test Files  1 passed (1)
     Tests  5 passed (5)
```

## Edge cases

- Redis unavailable: the request goes through and a warning is logged
  (`fails open when Redis errors`, an extra test beyond the criteria).
- Email is lowercased before counting, so `A@x.test` and `a@x.test` share a count.

## Gaps

- Behaviour behind a proxy depends on Express `trust proxy`, which is set in
  deployment config outside this repository.
