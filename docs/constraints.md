<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Constraint Inventory

> Living document. Reviewed quarterly. Last updated: 2026-04-30.

This document enumerates the hard boundaries that every ADR, spec, and
implementation in skills-suite must respect. If a decision violates a
constraint here, the constraint wins unless an ADR explicitly supersedes it.

## Team and expertise

- **Maintainer headcount**: 1 full-time, 0 part-time (as of 2026-04).
- **Expertise**: Markdown documentation, CI/GitHub Actions, TypeScript/Python
  tooling. No Rust expertise currently on maintainer.
- **Reviewer capacity**: maintainer is sole reviewer; review latency target
  is 2 business days for issues, 1 day for external PRs.

## Latency and performance

- **Doc build time**: < 30 seconds for local quality gate (`markdownlint` +
  `lychee`).
- **CI gate time**: < 2 minutes per PR.
- **No production services**: this is a documentation suite; there are no
  runtime SLOs.

## Cost and infrastructure

- **Hosting**: GitHub Pages (free tier for public repos).
- **CI**: GitHub Actions (free tier for public repos).
- **No paid services**: no SaaS linters, no commercial diagram tools, no
  proprietary CI.

## License compatibility

- All documents: CC-BY-4.0 OR MIT OR Apache-2.0 (triple-licensed).
- All code/tooling in `.github/workflows/`: MIT OR Apache-2.0.
- Dependencies used in CI must be OSI-approved.

## Deployment target

- **Primary**: GitHub repository (public).
- **Secondary**: GitHub Pages static site.
- **No package registries**: this is not a library; no crates.io, npm, or PyPI.

## OSS sustainability

- Favor tools with active maintenance (>1 release in last 12 months or >50
  GitHub stars with responsive issues).
- Avoid single-maintainer dependencies in CI unless no alternative exists.

## Storage and retention

- **Repository size**: Target < 100MB (currently ~5MB of text/Markdown).
- **Artifact retention**: GitHub Actions free tier: 90 days for workflow
  artifacts, 400-day cache retention.
- **No large binary assets**: Images/diagrams are text-based (mermaid, plantuml);
  no screenshots or PDFs in repo.

## Legal and compliance

- **Jurisdiction**: Project hosted on GitHub (US-based infrastructure).
- **Export control**: Documentation is not software; no EAR/ITAR classification.
- **Liability**: Triple-licensed (CC-BY-4.0 OR MIT OR Apache-2.0) to minimize
  adoption friction; no warranty disclaimer beyond license text.
- **Trademark**: "SKILLS suite" is not a registered trademark; attribution
  required per licenses but no brand enforcement.

## Accessibility

- **Target**: WCAG 2.1 Level AA for any generated HTML (GitHub Pages).
- **Current state**: Markdown source is plain text; accessibility depends on
  GitHub/GitHub Pages rendering engine.
- **Manual check**: Quarterly review of GitHub Pages output with browser
  accessibility tools.

## Regulatory and trust boundaries

- **No user data**: this is a documentation project; no PII, no auth, no
  sessions.
- **No trust boundaries between components**: single repo, single maintainer.

## Versioning policy

- Each [SKILLS/*_SKILLS.md](../SKILLS/) document versions independently under SemVer.
- Suite release tags (e.g., `v0.1.0`) are convenience snapshots, not
  product releases.

---

**Next review**: 2026-07-30 (quarterly).
**Owner**: maintainer.
