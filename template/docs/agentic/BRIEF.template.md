# Brief: <feature or change>

One page at most. Used for Critical work. Navigator drafts it; the developer approves it before any code.
Level: Critical

## What we're building

Three to five lines: who it's for, what changes for them, and what's out of scope.

## Open decisions

Each decision as a question with options. The developer, or the owner named, answers before code.

1. **<Question?>** Owner: <developer / product / architecture / security>
   - Option A: <what it gets us> / <what it costs>
   - Option B: <what it gets us> / <what it costs>
   - Navigator suggests: <A or B, and why in one line>

## Data and risk

What personal, health or payment data it touches, and where it's stored or returned. "None" is a valid answer.

## Plan

Small tasks, each with the files it touches and the check that proves it's done.

1. <task> — files: <...> — check: <test or command>

## How we'll know it works

The tests and checks that will prove it, including edge cases and failure cases.

## Rollback

How to undo or recover if it goes wrong in production.

## Living docs that will change

- docs/features/<feature>.md
- docs/decisions/<new record, if any>

## Reviewer notes

Anything the reviewer flagged for a senior eye.
