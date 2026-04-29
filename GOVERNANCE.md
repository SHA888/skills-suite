<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Governance

This document describes how decisions are made for the SKILLS suite.
It follows the discipline described in the suite's own
[SKILLS/COMMUNITY_SKILLS.md](SKILLS/COMMUNITY_SKILLS.md) §2.6.

## Current model: solo maintainer with documented succession

The suite is currently maintained by a single person. This is a known
state, not a permanent one. Solo maintenance is acknowledged as a
project risk (bus factor of one); a path to additional maintainers is
documented below.

The current maintainer holds final decision authority on:

- Document content and structure.
- Acceptance and ordering of new SKILLS docs.
- Cross-doc principles (the meta-rule, structural skeleton).
- License and governance changes (with the constraints below).
- Release timing and version policy.

## Decision-making process

Decisions are categorized by reversibility (per
[SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) §2.3) and routed accordingly.

**Two-way doors** (reversible at low cost):

- Typos, examples, links, structural reorganization within a doc.
- Routine changelog and changelog-entry phrasing.

These move via standard PR with normal review. The maintainer can
approve their own PRs for two-way doors, with self-review.

**One-way doors** (hard to reverse):

- Removing or weakening a principle from any SKILLS doc.
- Changing the meta-rule.
- Adding, removing, or substantially restructuring a SKILLS doc.
- Licensing changes.
- Governance changes.

These require:

1. An RFC opened as a GitHub Discussion or issue.
2. A 14-day comment period (extensible).
3. A written decision posted publicly with reasoning.
4. The matching SKILLS-doc-level changelog entry.
5. A version bump per the doc's own SemVer policy.

The maintainer makes the final call but is bound by the procedure.
RFCs that close without public reasoning are reopened.

## Conflict resolution

Disagreements about content are resolved through the RFC process
above. The maintainer's decision is final, with one exception: if the
disagreement involves the maintainer's own behavior or judgment in a
way that the [Code of Conduct](CODE_OF_CONDUCT.md) covers, the CoC
enforcement procedure applies and supersedes governance.

Disagreements about *whether* something is a one-way door vs. a
two-way door are themselves treated as one-way doors.

## Path to additional maintainers

A contributor becomes eligible for maintainer status by:

- Sustained quality contributions over at least 6 months.
- Demonstrated understanding of the suite's discipline (citing
  principles, not just style preferences, in reviews).
- Willingness to share the on-call burden (issue triage, PR review).
- Agreement to abide by this governance document and the Code of
  Conduct.

Promotion is by maintainer invitation. The current maintainer roster
lives in [MAINTAINERS.md](MAINTAINERS.md).

A second maintainer changes the model to "small team" (see below). A
third maintainer can trigger a governance review at any maintainer's
request.

## Future models (possible, not yet active)

If the project grows, the governance model may evolve:

- **Small team** (2–4 maintainers): consensus on one-way doors, any
  maintainer approves two-way doors. Tie-breaks by current
  most-active-30-days metric, then by lottery.
- **Steering committee** (5+ contributors): formal voting on
  one-way doors, rotating chair, term limits.
- **Foundation-hosted**: governance delegated to a hosting foundation
  (e.g., Linux Foundation, Apache, OpenSSF).

Transitions between models are themselves one-way doors and require
full RFC.

## Decision log

Substantive decisions and their reasoning are recorded in
`docs/decisions/` (created lazily; absent until first one-way-door
decision). Format follows the suite's PLAN_SKILLS.md ADR template.

## What governance does not decide

- Whether you, the adopter, choose to follow the suite. That's
  yours.
- Which subset of the suite applies to your project. Use
  [SKILLS_INDEX.md](SKILLS_INDEX.md) §4 as guidance.
- How you adapt the suite to your context. The license permits
  modification; only the suite's own canonical content is governed
  here.

## Communication

Substantive discussion happens publicly:

- **Issues** for bug reports, doc improvements, and small
  proposals.
- **Discussions** (GitHub Discussions) for RFCs, broader debates,
  and questions.
- **Pull requests** for concrete changes.

Real-time chat (if any) is supplementary. Decisions reached only in
real-time chat are not decisions; they must be ratified in an
async-archived venue.

## Transparency

The maintainer publishes a quarterly transparency report covering:

- Issue and PR throughput.
- One-way-door decisions made.
- Code of Conduct reports received and resolution status (anonymized
  counts, even when zero).
- Maintainer roster changes.
- Sustainability indicators (per
  [COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md) §8).

Reports live in `docs/transparency/` (created lazily, on first
publication).

## Amendment

This document is amended by the same process used for one-way doors,
because changes to governance are themselves one-way doors.
