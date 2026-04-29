<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Problem Statement: Adopt PLAN_SKILLS discipline in skills-suite

## What is being decided

Whether and how to operationalize [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) — the discipline for planning
agents — within the skills-suite repository itself.

## The problem

[SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) describes a rigorous discipline for LLM planning agents:
ADRs, constraint inventories, falsifying outcomes, reversibility tags, and
CI-enforced linting. However, the skills-suite repository currently has none
of these artifacts. The document is self-describing but not self-enforcing.

This creates a meta-failure: the suite teaches "principles without CI
enforcement are decoration," yet its own planning document lacks the CI
mechanisms it prescribes.

## Falsifying outcome

This problem statement is wrong if:

- Contributors can add new `*_SKILLS.md` documents or change deployment
topology without writing an ADR, and the build stays green.
- `docs/adr/` is empty or unmaintained 90 days after this adoption.
- The constraint inventory (`docs/constraints.md`) drifts from reality without
a quarterly review, and nobody notices.

## In scope

- ADR directory, template, and initial records.
- Constraint inventory with measurable boundaries.
- SLO/NFR document for the build pipeline.
- Example artifacts (spec, diagram) demonstrating the discipline.
- CI pipeline design (not implementation; see ADR-004 or equivalent).

## Out of scope

- Rewriting [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) content (this is operationalization, not revision).
- Threat modeling ([SKILLS/SECURITY_SKILLS.md](../../SKILLS/SECURITY_SKILLS.md) scope).
- Implementing new runtime services.
- Translation infrastructure.

## Constraints

See `docs/constraints.md` for the full constraint inventory. Relevant here:

- One maintainer; processes must be automatable or low-overhead.
- No paid SaaS; tools must be free-tier or open-source.
- No production runtime; NFRs apply to build pipeline only.
