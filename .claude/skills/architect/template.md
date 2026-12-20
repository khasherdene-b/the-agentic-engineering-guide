# Engineering: <project name>

- Task: `<slug>`
- Spec: [1-SPEC.md](1-SPEC.md) · Scope: [2-SCOPE.md](2-SCOPE.md)

<!-- Written by /architect before any code exists. A second engineer should
understand the shape of the system from this page without opening the source. -->

## Stack

| Layer | Choice | Why this over the alternatives |
|---|---|---|
| Language | | |
| Framework | | |
| Storage | | |
| Deployment | | |

## System overview

```mermaid
flowchart LR
    client[Client] --> api[API]
    api --> db[(Storage)]
    api --> ext[External service]
```

<!-- Replace with the real components, at the level a new developer needs on
day one. -->

## Data model

<!-- Core entities, fields and relationships, as a table or ER diagram. -->

## Interfaces

<!-- Endpoints, CLI commands or public functions: whatever the project's
surface is, with request and response shapes where they are not obvious. -->

## Decisions

<!-- The choices that would be expensive to reverse. For each: what was chosen,
what was rejected, and why. -->

1.
2.

## Not in v1

<!-- What this design deliberately does not handle yet. -->
