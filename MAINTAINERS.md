<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Maintainers

This file is the authoritative record of who maintains the SKILLS
suite. It follows the discipline described in
[COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md) §2.3 and §9.

## Current maintainers

| Name / Handle | Role                          | Areas             | Last active   | Contact   |
|---------------|-------------------------------|-------------------|---------------|-----------|
| @SHA888       | Maintainer (BDFL by default)  | All docs          | 2026-04-29    | TBD       |

The "Last active" column is updated quarterly. A maintainer who has
not been active for two consecutive quarters is moved to "Emeritus"
(below) until they explicitly return.

## Bus factor

**Current bus factor: 1.**

This is a project risk acknowledged openly per
[COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md) §2.3. The suite is in
solo-maintainer mode and the path out of that mode is documented in
[GOVERNANCE.md](GOVERNANCE.md).

## Succession plan

If the sole maintainer becomes unavailable:

1. **Short-term unavailability** (vacation, illness, focus time):
   the project can pause without harm. Issues and PRs queue;
   contributors are asked for patience via a pinned issue or repo
   notice.
2. **Medium-term unavailability** (months): an interim maintainer
   may be appointed by the original maintainer in advance, with
   scoped permissions and a sunset clause.
3. **Permanent transition**: the original maintainer designates a
   successor in writing, ideally before transition is forced. If no
   successor is designated, the GitHub repository remains as a
   reference; the canonical project may be forked under new
   maintenance with attribution.

The sole-maintainer state is not the goal. Active contributors who
demonstrate sustained quality (per [GOVERNANCE.md](GOVERNANCE.md)
"Path to additional maintainers") are invited to join the roster.

## Emeritus maintainers

Maintainers who have stepped back but whose past contributions are
acknowledged, and whose return is welcome.

| Name / Handle | Term            | Areas          |
|---------------|-----------------|----------------|
| *(none yet)*  |                 |                |

Returning emeritus maintainers regain active status by maintainer
agreement, without re-qualification.

## Code of Conduct enforcement contacts

Per [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md), CoC reports are received
by:

- **Primary**: TBD (must not be a project maintainer in projects
  large enough to support this; for current solo-maintainer state,
  the maintainer handles CoC reports until a separate enforcement
  contact is named).
- **Backup / anonymous reporting path**: TBD.

This is acknowledged as a structural weakness for solo projects: the
maintainer cannot impartially adjudicate reports concerning their own
behavior. If such a report arises, the recommended path is to escalate
to a trusted external mediator. Candidate mediators (with prior
consent) will be listed here when available.

## Adding a maintainer

The process is documented in [GOVERNANCE.md](GOVERNANCE.md) "Path to
additional maintainers". Briefly:

- Sustained contributions over 6+ months.
- Demonstrated discipline (citing principles, not preferences).
- Willingness to share triage and review.
- Code of Conduct agreement.
- Invitation by current maintainer(s).

Promotion is recorded here with a PR; the new maintainer co-authors
that PR with the inviting maintainer.

## Removing a maintainer

A maintainer is removed from the active roster by:

- Their own written request (most common).
- Two consecutive quarters of inactivity (moved to Emeritus).
- A Code of Conduct enforcement decision.
- Other governance decisions per [GOVERNANCE.md](GOVERNANCE.md).

Removals are recorded with a PR and a brief public note. The note
respects the affected person's dignity; details of CoC enforcement
remain private per the CoC's procedures.

## Amendment

This file is amended by PR. Maintainer roster changes follow the
process described above. Cosmetic and clarifying changes follow the
standard contribution flow per [CONTRIBUTING.md](CONTRIBUTING.md).
