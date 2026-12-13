---
name: critical-readiness
description: Use for Critical-level work before the PR, or when the developer asks whether a change is ready for production. Checks the change against the critical checklist and reports gaps first.
---

# Critical readiness

Go through each item for the change in front of you. Answer done, not needed (with the reason in a few words), or gap. Don't add work the change doesn't need.

## Checklist

1. **Brief:** the one-page brief was approved before code, and the code matches it. Any decision that changed during the build is called out.
2. **Tests:** new behaviour has tests written first; edge cases from the brief are tested; the full suite passes (show the command and output from `verify-done`).
3. **Security:** every item in `.agentic/reference/security-checklist.md` is done or not needed.
4. **Observability:** errors are logged with enough context to debug, without personal data; key operations emit the metric or trace the team uses.
5. **Failure handling:** timeouts and bounded retries on outbound calls; behaviour when each dependency is down is stated.
6. **Data:** migrations are backward compatible or the brief gives the deployment order; personal data handling matches the brief.
7. **Docs:** the living doc in `docs/features/` is updated; decision records exist for decisions future work must respect; API docs updated for public changes.
8. **Release:** the change can be rolled back, or the brief says how to recover; feature flag if the brief asked for one.
9. **Review:** the reviewer's blocking findings are fixed; anything marked for a senior eye is listed in the PR.

## Report

Reply with a short table of the items, then list the gaps first. Don't call the change ready while a gap is open. Fix what you can; bring decisions back to the developer.
