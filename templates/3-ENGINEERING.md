# ENGINEERING.md — <project name>

Produced by `/architect`, before any code exists. This is the doc a second
engineer should be able to read and understand the shape of the system
without reading source.

## Tech stack
| Layer | Choice | Why this over the alternatives |
|---|---|---|
| Language | | |
| Framework | | |
| Storage | | |
| Deployment | | |

## System overview

```mermaid
flowchart LR
    A[Client] --> B[API layer]
    B --> C[(Storage)]
    B --> D[External service]
```

Replace with the real components. Keep it to the level a new dev needs on
day one, not a full sequence diagram of every code path.

## Data model
Core entities, their fields, and relationships. Table or ER diagram.

## API / interface contracts
Endpoints, CLI commands, or public function signatures — whatever the
project's "surface" is. Include request/response shape for anything
non-obvious.

## Key decisions & tradeoffs
Numbered list of the decisions that would be expensive to reverse later,
each with: what was chosen, what was rejected, why.
1.
2.

## Out of scope for v1
What this design deliberately does not handle yet.
