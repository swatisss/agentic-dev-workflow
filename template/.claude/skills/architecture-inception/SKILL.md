---
name: architecture-inception
description: Use when starting a new product, service or major component, before any feature code, or when the developer asks for an architecture, design or inception. Works through domain, boundaries, quality needs and first decisions with the developer.
---

# Architecture inception

Do the architecture thinking before feature work, in about an hour of conversation. Keep it lean: a page or two, not a design document nobody reads.

Read `.agentic/reference/architecture-principles.md` and `.agentic/reference/company-principles.md` first. Use `grill-with-docs` to drive the questions if it's installed; otherwise ask one question at a time, each with options and your recommendation.

## Work through these, in order

1. **Purpose:** who uses it, the problem it solves, and what success looks like in numbers.
2. **Scope:** what's in the first release and what's explicitly out.
3. **Domain:** the main concepts and their words (a short glossary), and who owns each piece of data.
4. **Boundaries:** the modules or services, what each one owns, and how they talk (calls or events). Start with the fewest that work.
5. **Integrations:** other systems it depends on or serves, and what happens when each one is down.
6. **Quality needs:** expected load, latency, availability, data sensitivity (personal or health data?), regulatory needs, audit, cost limits.
7. **Risks and unknowns:** what could sink it, and a Spike to answer each big unknown.
8. **First decisions:** stack, datastore, hosting, identity, the riskiest choices. Each with options, trade-offs and the choice.

## Write it down

- `docs/architecture/overview.md`: purpose, scope, glossary, a simple diagram (Mermaid), boundaries, integrations, quality needs.
- `docs/decisions/NNNN-*.md`: one short record per first decision, using `docs/decisions/0000-template.md`.
- The risk paths that follow from the design, ready for AGENTS.md.

## Get it checked

Hand the overview and decisions to the `reviewer` agent for an architecture review. Bring its findings back to the developer with your view on each. Mark any decision that should go to a senior architect.

Then offer `project-setup` to scaffold the stack.
