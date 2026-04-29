---
name: New SKILLS doc proposal
about: Propose a new role-based discipline document for the suite
title: "RFC: <PROPOSED>_SKILLS.md — <role>"
labels: ["rfc", "new-skill", "needs-triage"]
---

<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

This is an RFC for adding a new SKILLS doc. Per
[GOVERNANCE.md](../../GOVERNANCE.md), adding a doc is a one-way door
and follows the RFC process.

Before opening this RFC, confirm against [SKILLS/SKILLS_INDEX.md](../../SKILLS/SKILLS_INDEX.md) §8 that the
proposed role:

- Has a **distinct dominant failure mode** not covered by an existing
  doc.
- Has **CI-enforceable mechanisms** (or, like [SKILLS/COMMUNITY_SKILLS.md](../../SKILLS/COMMUNITY_SKILLS.md), explicitly
  acknowledges softer mechanisms with tracked metrics or documented
  processes).
- Can fit the **same structural skeleton** (Section 0–12).
- Has a clear **cross-cutting topology** entry — where does it engage
  with existing docs?

If any of these is "no", the proposal is probably premature.

---

## Proposed name and role

`<PROPOSED>_SKILLS.md` — mirrors what role?

## Dominant failure mode

<!--
What goes wrong when this role is unmanaged or absent? Be specific
and adversarial. "Code is bad" is not a failure mode; "review
rubber-stamping inflates defect-escape rate" is.
-->

## Why existing docs do not cover it

<!--
Walk through the existing 11 docs and explain why this failure mode
is not addressable from any of them. If it could be addressed by a
new section in an existing doc, propose that instead.
-->

## Sketch of the principles

<!--
3–5 bullet points of what the doc would assert. Each should hint at a
CI-enforceable mechanism.
-->

## Sketch of the cycle

<!-- The role's day-to-day workflow; what comes in, what goes out. -->

## Sketch of mechanisms

<!--
How would each principle be enforced in CI or tracked as a metric?
This is the load-bearing section. If you cannot fill it in, see
[SKILLS/SKILLS_INDEX.md](../../SKILLS/SKILLS_INDEX.md) §8: "If every principle is cultural without a gate
or a metric, the doc is a wish."
-->

## Cross-cutting topology

<!--
Where does this role engage with [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md), [SKILLS/WRITE_SKILLS.md](../../SKILLS/WRITE_SKILLS.md), [SKILLS/REVIEW_SKILLS.md](../../SKILLS/REVIEW_SKILLS.md), [SKILLS/TEST_SKILLS.md](../../SKILLS/TEST_SKILLS.md), [SKILLS/SECURITY_SKILLS.md](../../SKILLS/SECURITY_SKILLS.md),
[SKILLS/OPS_SKILLS.md](../../SKILLS/OPS_SKILLS.md), [SKILLS/DOCS_SKILLS.md](../../SKILLS/DOCS_SKILLS.md), [SKILLS/DATA_SKILLS.md](../../SKILLS/DATA_SKILLS.md), [SKILLS/RELEASE_SKILLS.md](../../SKILLS/RELEASE_SKILLS.md), [SKILLS/DESIGN_SKILLS.md](../../SKILLS/DESIGN_SKILLS.md), [SKILLS/COMMUNITY_SKILLS.md](../../SKILLS/COMMUNITY_SKILLS.md)? Which docs does it draw
from, which does it feed into?
-->

## Falsifying outcome

<!--
What would make this proposal wrong? If 12 months from now we
discovered <X>, we would conclude that adding this doc was a
mistake.
-->

## Alternatives considered

<!--
- Adding a section to an existing doc.
- A separate sibling project.
- Folding into an adjacent doc.
- Doing nothing.
-->

## Reversibility

- [ ] One-way door — once added, removing the doc would break adopters
      who reference it. (Default for new docs.)
- [ ] Two-way door — uncommon for new docs.

---

The 14-day comment period begins when this issue is opened, per
[GOVERNANCE.md](../../GOVERNANCE.md).
