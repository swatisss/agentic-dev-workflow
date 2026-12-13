# Stack checklists

One short list per stack the teams use. Add a stack when a team adopts it; keep each list to what reviewers actually miss. The `project-setup` skill adds the tooling named here.

## Java / Spring Boot

- Formatter: Spotless. Linter: Checkstyle or Error Prone. Architecture tests: ArchUnit. Dependency scan: OWASP Dependency-Check or the platform's scanner.
- Controllers stay thin; logic lives in services. No `@Transactional` on controllers.
- Validate request bodies with Bean Validation; return problem details for errors.

## TypeScript / Node

- Formatter: Prettier. Linter: ESLint with the TypeScript rules. Type check: `tsc --noEmit` in CI. Dependency scan: `npm audit` or the platform's scanner.
- `strict` mode on. No `any` in new code without a comment saying why.
- Validate external input with a schema (for example Zod) at the boundary.

## Python

- Formatter and linter: Ruff. Type check: mypy or Pyright. Dependency scan: pip-audit.
- Pin dependencies with a lock file. Type hints on public functions.
- Validate external input with Pydantic or similar at the boundary.

## Add your stack

Copy a section above and keep it to five lines or fewer.
