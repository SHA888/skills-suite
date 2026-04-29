<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Security policy

The SKILLS suite is documentation, but documentation can have security
implications. CI workflows ship as part of the repository. Code samples
are paste-ready for adopter projects. Recommendations influence how
adopter organizations configure their own systems. We take the security
of the suite seriously.

This policy follows the discipline described in the suite's own
[SECURITY_SKILLS.md](SECURITY_SKILLS.md) §2.10.

## What's in scope

Security reports are welcome for:

- **Code samples** in any SKILL doc that, if copied verbatim, would
  introduce a vulnerability (injection, secret exposure, weak
  defaults, etc.).
- **CI workflows** in `.github/workflows/` of this repository
  (privilege escalation, supply-chain compromise, secret exposure).
- **Recommended tools or configurations** that are demonstrably
  unsafe at the recommended version or configuration.
- **Trust assumptions** in any doc that turn out to be unfounded
  (e.g., a tool we recommend has been compromised).

## What's not in scope

- General disagreement with our recommendations (open an issue
  instead).
- Security issues in tools the suite *recommends* but does not
  *ship* (report those to the tool's own maintainers; we will
  coordinate disclosure if the suite needs to respond).
- Issues in adopter projects that adopted the suite (those are the
  adopters' responsibility; the suite is opinionated guidance, not
  a managed service).
- Third-party text quoted with attribution (Diátaxis, Contributor
  Covenant, etc.) — report to the upstream source.

## How to report

**Preferred:** [GitHub Security Advisories](https://github.com/OWNER/REPO/security/advisories/new)
on this repository. This is private until disclosure.

**Alternative:** Email security@TBD with `[SKILLS security]` in the
subject line. PGP key fingerprint: `TBD` (to be set before publication).

Please include:

- A description of the issue and its security impact.
- Steps to reproduce or evidence.
- Affected files, versions, or configurations.
- Suggested remediation, if any.
- Your preferred disclosure timeline.

## Response timeline

- **Acknowledgment**: within 2 business days.
- **Initial assessment**: within 7 business days.
- **Fix or mitigation plan**: within 30 days for confirmed issues.
- **Public disclosure**: coordinated with the reporter; typically 90
  days from initial report, sooner if the issue is being exploited or
  if a coordinated upstream advisory requires it.

If we cannot meet these timelines (volunteer maintenance, complex
issue), we will say so explicitly rather than letting the report sit.

## Recognition

Reporters of confirmed issues are credited in the affected release's
changelog and in a `THANKS` section we maintain, unless they request
anonymity. We do not currently offer monetary rewards.

## Disclosure history

A transparency log of confirmed security issues, fixes, and credits
will be maintained at `docs/security/disclosures.md` once the first
issue is processed. Empty for now is the honest state; we will not
fabricate a history.

## Vulnerabilities in adopter projects

If an adopter of the SKILLS suite reports a vulnerability they believe
stems from following our recommendations, we treat that as in-scope
even though it manifests in their project. Coordinated disclosure with
the adopter is standard.

## Contacts

Security disclosure: as above.
General governance contact: see [GOVERNANCE.md](GOVERNANCE.md).
Maintainer roster: see [MAINTAINERS.md](MAINTAINERS.md).
