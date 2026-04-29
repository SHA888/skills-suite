---
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
status: Accepted
reversibility: two-way door
date: 2026-04-30
tags: [constraints, process, metrics]
---

# 3. Constraint Inventory as Living Document, Reviewed Quarterly

## Context

[SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) §2.5 requires every technology choice to cite at least one
constraint. Without a maintained inventory, constraints are invented at decision
time, producing "resume-driven design" (Section 7 anti-pattern) or
architecture astronautism. The skills-suite project needs a single source of
truth for its hard boundaries.

## Decision

We will maintain `docs/constraints.md` as a living document, reviewed quarterly.

- One file per project/repo; not one per ADR.
- Sections: Team/expertise, Latency/performance, Cost/infrastructure,
  License compatibility, Deployment target, OSS sustainability, Regulatory,
  Versioning policy.
- Each constraint has an owner (default: maintainer) and a last-updated date.
- Reviews are recorded in the file header; missed reviews are tracked as a
  metric.

## Consequences

- Positive: ADR authors have a pre-validated list of constraints to cite.
- Positive: Quarterly review forces the project to confront drift (team growth,
  cost changes, new deployment targets).
- Negative: One file can become large; we mitigate by keeping each section
  to one paragraph plus bullet list.
- Negative: If the maintainer forgets the review, constraints rot silently.
  We mitigate by tracking "constraint freshness age" as a metric.

## Falsifying outcome

This decision would be wrong if:

- An ADR is written citing a constraint that does not exist in
  `docs/constraints.md`, and the review does not flag it.
- The constraint inventory is >6 months old and no one has updated it.
- A technology choice cites a constraint that is no longer true (e.g.,
  "single maintainer" after hiring), and the old constraint is not retired.

## Cost of reversal

Low. Changing review cadence or splitting into multiple files is a two-way
door. The existing constraints remain valid; only the process changes.

## Alternatives considered

1. **Constraints embedded in each ADR.** Rejected: duplication; constraints
   that affect many ADRs would be repeated. Updates require touching every ADR.
2. **Constraints in GitHub Issues, labeled `constraint`.** Rejected: issues are
   not versioned with the code; they can be closed or lost. Also not
   discoverable during offline work.
3. **No formal inventory; constraints cited ad hoc.** Rejected: violates
   [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) §2.5 and §7 anti-pattern "resume-driven design."

## Supersedes

None.
