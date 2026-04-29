<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Metrics

> Tracked monthly. Updated by CI or maintainer. Last updated: 2026-04-30.

This document tracks the metrics defined in [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md) §8 and
[SKILLS/WRITE_SKILLS.md](../SKILLS/WRITE_SKILLS.md) §8 for the skills-suite repository.

## Monthly summary

| Month | ADR coverage | Falsifiability rate | Spec drift | Link freshness | Constraint freshness (days) |
|---|---|---|---|---|---|
| 2026-04 | N/A (baseline) | N/A (baseline) | 0 | N/A | 0 |

## Definitions

- **ADR coverage**: Percentage of PRs that touch boundaries (public API,
  dependency, deployment topology, trust boundary) and include a corresponding
  ADR. Calculated by reviewing merged PRs monthly.
- **Falsifiability rate**: Percentage of ADRs with a non-trivial falsifying
  outcome. Checked by `adr-tools check` in CI.
- **Spec drift**: Count of API endpoints or public types whose implementation
  diverges from spec. For this repo: count of OpenAPI schema mismatches.
- **Link freshness**: Percentage of external links that return 200 or 301.
  Checked by `lychee`.
- **Constraint freshness**: Days since `docs/constraints.md` was last updated.
  Target: < 180 days (6 months).

## Vanity metrics

Ignored per [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md) §8: ADR count, page count, diagram count, number of
buzzwords used.
