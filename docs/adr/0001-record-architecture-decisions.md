---
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
status: Accepted
reversibility: two-way door
date: 2026-04-30
tags: [adr, process]
---

# 1. Record Architecture Decisions

## Context

The skills-suite project makes architectural decisions that affect how the
SKILLS discipline documents are authored, reviewed, and enforced. We need to
record those decisions in a consistent, discoverable format so that future
contributors can understand *why* a constraint exists before proposing to
remove or weaken it.

This ADR establishes the Michael Nygard ADR format as the project's standard.

## Decision

We will use Architecture Decision Records (ADRs) in the Michael Nygard format,
stored as Markdown files in `docs/adr/`.

- ADRs are numbered sequentially (`0001-`, `0002-`, etc.).
- The filename is the title, lowercased, with hyphens (`0001-record-architecture-decisions.md`).
- Once accepted, an ADR is immutable; changes go through supersession by a new ADR.
- Every ADR includes: Status, Context, Decision, Consequences, Falsifying outcome, Reversibility, Alternatives considered, Supersedes.

## Consequences

- Contributors can trace any architectural constraint back to a dated decision.
- ADR sprawl is a risk; we guard against it by requiring a falsifying outcome
  and a one-screen length budget (plus alternatives).
- The `adr-tools check` linter enforces required sections.

## Falsifying outcome

This decision would be wrong if:

- ADRs are written but never consulted when proposing changes to boundaries,
  dependencies, or deployment topology.
- The format becomes so bureaucratic that contributors skip it and rely on
  verbal agreements instead.

## Alternatives considered

1. **No ADRs, use GitHub Discussions only.** Rejected: discussions are
   searchable but not versioned with the code; they rot silently.
2. **RFCs for everything.** Rejected: RFCs are heavy and appropriate only for
   cross-cutting changes (per [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) §3). ADRs are lighter and
   per-boundary.
3. **Plain issues with labels.** Rejected: issues lack the structured
   sections (consequences, reversibility, falsifying outcome) that enforce
   rigor.

## Supersedes

None.
