<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

## What is changing

<!-- One paragraph. The "what" of this change in plain language. -->

## Why

<!--
Motivation. Link the issue, RFC, or Discussion this addresses.
For one-way-door changes (per GOVERNANCE.md), link the RFC explicitly.
-->

Refs:

## Affected documents and version bumps

<!--
List every doc you changed and its old → new version per its §10.
Patch: typo, link, example fix; no behavioral change.
Minor: principle added or strengthened; new mechanism.
Major: principle removed, weakened, or enforcement dropped.
-->

| Document | Old version | New version | Reason |
|----------|-------------|-------------|--------|
|          |             |             |        |

## Negative confirmation

<!--
Per [SKILLS/TEST_SKILLS.md](SKILLS/TEST_SKILLS.md) §2.3: for any example or principle change, what
would make this wrong? If this PR introduces or modifies a principle,
state the falsifying outcome. If it modifies an example, state what
the old example was meant to teach and what the new one teaches
instead.
-->

## What I did not change and why

<!--
Per [SKILLS/WRITE_SKILLS.md](SKILLS/WRITE_SKILLS.md) §2.2 (one commit, one purpose) and the suite's
own CONTRIBUTING.md. State what nearby tempting changes you left
alone, and why they belong in their own PR.
-->

## Pre-flight checklist

- [ ] Local quality gate passes (`markdownlint`, `lychee`).
- [ ] Affected documents' §12 changelog updated.
- [ ] Affected documents' header and footer versions updated.
- [ ] Suite-level `CHANGELOG.md` `[Unreleased]` section updated if
      this change is user-visible.
- [ ] If this is a one-way door (per GOVERNANCE.md), the linked RFC
      has reached its decision and the decision is documented.
- [ ] If this PR changes boundaries, dependencies, or deployment topology,
      an ADR exists in `docs/adr/` (per [SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) §1).
- [ ] Technology choices cite at least one constraint from `docs/constraints.md`
      with rejected alternatives (per [SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) §2.5).
- [ ] SPDX license headers preserved on all modified files.
- [ ] Commit message follows Conventional Commits per
      CONTRIBUTING.md.
- [ ] Reviewed my own diff end to end before requesting review.
