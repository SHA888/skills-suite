---
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
status: Accepted
reversibility: two-way door
date: 2026-04-30
tags: [docs, structure, scaffold]
---

# 4. Establish docs/ Directory Structure for Planning Artifacts

## Context

The skills-suite repository needed to operationalize [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) discipline:
ADRs, constraint inventories, specifications, diagrams, and SLO documents. We
needed to decide where these artifacts live in the repository structure.

This decision affects:

- Discoverability for contributors (where do I find the ADR for X?)
- CI path filtering (which directories trigger which checks?)
- Public surface commitment (are these files internal or part of the project's
  observable interface?)

## Decision

We will use a `docs/` directory at the repository root with the following
structure:

```text
docs/
  adr/           # Architecture Decision Records (numbered)
  spec/          # API specs, JSON schemas
  diagrams/      # Diagrams-as-code (mermaid, plantuml)
  framing/       # Problem statements and RFCs before ADR
  constraints.md # Living constraint inventory
  slo.md         # NFRs and SLOs for the build pipeline
  ci-plan.md     # CI pipeline design document
  metrics.md     # Monthly metrics tracking
```

**Public surface commitment**: Files in `docs/` are **public** — they are part
of the project's documentation and may be referenced externally. However, they
are not API contracts (see `docs/spec/` for those).

**Reversibility**: This is a two-way door. Moving files out of `docs/` or
renaming the directory would be a breaking change for any external links, but
can be done with a batch migration if necessary.

## Consequences

- Positive: All planning artifacts are namespaced and discoverable.
- Positive: CI can filter by directory (`docs/adr/**` triggers ADR lint).
- Negative: One more directory at root level (we already have `.github/`,
  `LICENSES/`); trade-off accepted for clarity.
- Negative: Contributors must learn the structure; we mitigate via
  `docs/README.md` (to be created) and `CONTRIBUTING.md` references.

## Falsifying outcome

This decision would be wrong if:

- Contributors cannot locate the ADR for a given decision after 90 days
  (discoverability failure).
- The directory structure is so deep that navigation becomes burdensome
  (we cap at 2 levels: `docs/category/file`).
- External links to `docs/` files break due to reorganization without
  a supersession ADR documenting the move.

## Cost of reversal

Low-to-moderate. Moving files is mechanical but requires:

1. Batch update all internal links.
2. Update CI path filters.
3. Write a supersession ADR explaining why the new structure is better.

Estimated effort: < 1 day for a single maintainer.

## Alternatives considered

1. **Flat structure at root**: `adr/`, `specs/`, `diagrams/` as top-level
   directories. Rejected: pollutes root directory; harder to distinguish
   project docs from meta-docs (the [SKILLS/*_SKILLS.md](../../SKILLS/) files at root are the
   product; `docs/` is the process).

2. **Nest under `.github/`**: `.github/docs/adr/`. Rejected: couples
   planning artifacts to GitHub-specific infrastructure; makes local
   offline work harder; conflates repo config with project docs.

3. **Single file per category**: `ADRS.md`, `CONSTRAINTS.md`, `SPECS.md`
   as large aggregated files. Rejected: violates "one screen + alternatives"
   length budget for ADRs; creates merge conflicts when multiple ADRs are
   in flight; harder to link to specific decisions.

## Supersedes

None.
