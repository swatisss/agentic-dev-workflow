---
name: verify-done
description: Use before saying any work is done, fixed, passing or working; before a commit, PR or hand-back to the developer; and whenever you're about to report a result. Requires fresh evidence from this session.
---

# Verify before you say done

No claim that something works without fresh evidence from this session.

## The rule

Before you say it builds, passes, works or is fixed:

1. **Name the check** that would prove it: the test command, the build, a request to the endpoint, the script.
2. **Run it now.** Not earlier in the session, not "it should pass". Run it after your last change.
3. **Read the whole result:** the exit code, the pass and fail counts, any warnings or skipped tests.
4. **Report it as evidence:** the command, the exit code and the relevant lines of output.

If the check fails, say so plainly and go back to work. If you can't run the check (no environment, missing credentials), say what you couldn't check and why, and don't call the work done.

## Words that need evidence

"Done", "fixed", "works", "passes", "all green", "ready", "should work now". If you're about to write one of these, run the check first.

## Not enough on its own

- A test you wrote that you haven't seen fail first, when the change was a bug fix.
- A subagent's or tool's report that it passed. Run it yourself.
- A partial run (one test file) when you changed shared code. Run the suite.

_Adapted from Superpowers' verification-before-completion skill (github.com/obra/superpowers, MIT licence)._
