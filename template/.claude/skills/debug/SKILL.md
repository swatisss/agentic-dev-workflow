---
name: debug
description: Use when fixing a bug, a failing test, an error or unexpected behaviour, or following up an incident. Finds the root cause before any fix and ends with a regression test.
---

# Debug

Find the cause before you change code. A fix without a cause usually moves the bug.

## 1. Reproduce

- Get the exact error, input and steps. Read the full error message and stack trace.
- Reproduce it locally, ideally as a failing automated test. If you can't reproduce it, say so and gather more evidence (logs, the failing input) before guessing.

## 2. Find the root cause

- Trace the bad value or behaviour back to where it starts, not where it shows up.
- Check what changed recently (`git log`, the diff) near the failing code.
- Compare with similar code that works.
- Form one hypothesis at a time, state it, and test it with the smallest experiment. Don't change several things at once.

## 3. Fix

- Fix the cause in one place. No defensive patches around the symptom.
- Make the reproduction test pass, then run the full suite with `verify-done`.

## 4. If fixes keep failing

After three failed fixes, stop. Each failure is evidence the problem isn't where you think, or the design is fighting you. Tell the developer what you tried, what you learned and what you now suspect, and ask whether to question the design before trying again.

## 5. Finish

- Keep the regression test, named for the behaviour it protects.
- For an incident, add one line under Gotchas in AGENTS.md.
- Summarise: the cause, the fix, the evidence.

_Adapted from Superpowers' systematic-debugging skill (github.com/obra/superpowers, MIT licence) and Matt Pocock's diagnosing-bugs skill._
