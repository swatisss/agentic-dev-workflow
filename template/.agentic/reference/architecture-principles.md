# Architecture principles

Used by the reviewer, architecture-inception and Navigator. Short on purpose: each line is something to check, not a lecture.

## Boundaries and ownership

- Each module has one clear job and a public surface other modules use. No reaching into another module's internals or tables.
- Each piece of data has one owner. Other modules read it through the owner's API or events, never its database.
- Dependencies point one way: domain logic doesn't depend on frameworks, transport or storage details.

## Coupling and change

- Prefer the simplest thing that works today and is easy to change tomorrow. Don't build for scale or reuse nobody has asked for.
- A new shared library, service or datastore is a decision record, not a commit.
- Public APIs are versioned. Breaking changes need a migration path for callers.

## Failure handling

- Every outbound call has a timeout. Retries are bounded, with backoff, and only for operations safe to repeat.
- Say what happens when each dependency is down: fail, degrade or queue.
- Errors carry enough context to debug, without personal data or secrets.

## Data

- Migrations are backward compatible, or the brief explains the order of deployment.
- Personal and health data is stored only where the design says, encrypted at rest and in transit, and kept only as long as needed.

## Operations and cost

- Key operations emit the logs, metrics or traces the team already uses.
- Note the running cost of a new component (compute, storage, third-party calls) in its decision record.

## Patterns and trade-offs

| Pattern | Use when | Watch for |
| --- | --- | --- |
| Modular monolith | One team, one deploy, domain still settling | Enforce module boundaries with architecture tests |
| Separate service | Different scaling, release cadence or team ownership | Network failures, data consistency, operational cost |
| Events between modules | Many consumers, or consumers can lag | Ordering, duplicates (make handlers idempotent), tracing |
| Synchronous API call | The caller needs the answer now | Timeouts, cascading failure |
| Cache | Reads are hot and staleness is acceptable | Invalidation, stale personal data |
