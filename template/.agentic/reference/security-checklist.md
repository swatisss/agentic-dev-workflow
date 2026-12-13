# Security checklist

Used by the reviewer on every review, and by critical-readiness. Mark each item done, not needed (with the reason), or a gap.

1. **Input:** all input validated at the boundary (type, size, format). No trust in client-side checks.
2. **Authorisation:** every new endpoint, action or query checks the caller may do it, on the server, for that specific resource.
3. **Authentication:** no new auth mechanism without a decision record. Tokens and sessions expire.
4. **Secrets:** none in code, config, logs, tests or error messages. Read from the team's secret store.
5. **Injection:** queries are parameterised; no string-built SQL, shell commands or templates with user input.
6. **Personal and health data:** collected only if needed, returned only to those allowed, masked in logs, covered by the design's retention rule.
7. **Dependencies:** each new dependency is flagged in the PR with why it's needed; no known critical vulnerabilities; licence is acceptable.
8. **Output:** responses don't leak stack traces, internal IDs or other users' data. Web output is encoded.
9. **Files and uploads:** type and size checked; stored outside the web root; never executed.
10. **Logging and audit:** security-relevant actions (login, permission change, data export) are logged without sensitive values.
