<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Changelog

All notable changes to the SKILLS suite as a whole are documented
here. Per-document changelogs live in §12 of each `*_SKILLS.md` file.

The format follows [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/),
and the suite-level version follows [Semantic Versioning 2.0.0](https://semver.org/).

## Suite-level versioning

The suite-level version is independent of individual document versions.

- **MAJOR**: a document is removed, the navigation index changes
  incompatibly, the meta-rule changes, or licensing changes.
- **MINOR**: a new document is added; navigation guidance changes
  substantively; multiple documents bump compatibly together.
- **PATCH**: clarifications, link fixes, governance scaffolding
  updates that do not change discipline.

Per-document versions evolve independently between suite-level
releases. The suite-level changelog summarizes; the per-document
§12 changelogs are authoritative for the document.

## [Unreleased]

### Added

- _(nothing yet)_

### Changed

- _(nothing yet)_

### Fixed

- _(nothing yet)_

## [0.1.0] — 2026-04-29

Initial release of the SKILLS suite.

### Added

- **Eleven role-based discipline documents** for LLM-agent
  participation in the SDLC:
  - `PLAN_SKILLS.md` v0.1.0 — Lead Architect.
  - `WRITE_SKILLS.md` v0.1.0 — Software Engineer.
  - `REVIEW_SKILLS.md` v0.1.0 — Senior Engineer.
  - `TEST_SKILLS.md` v0.2.0 — QA Engineer (begins at v0.2.0
    because the document was iterated through a v0.1.0 draft
    targeting code-generation agents before being rewritten for the
    test-agent role; see TEST §12).
  - `SECURITY_SKILLS.md` v0.1.0 — Senior Security Engineer.
  - `OPS_SKILLS.md` v0.1.0 — Site Reliability Engineer.
  - `DOCS_SKILLS.md` v0.1.0 — Technical Writer.
  - `DATA_SKILLS.md` v0.1.0 — Data / ML Engineer.
  - `RELEASE_SKILLS.md` v0.1.0 — Release Engineer.
  - `DESIGN_SKILLS.md` v0.1.0 — UX / UI Designer.
  - `COMMUNITY_SKILLS.md` v0.1.0 — Community Manager / Maintainer.
- **Navigation and entry-point documents**:
  - `README.md` — front door, structured per DOCS_SKILLS.md §2.6.
  - `SKILLS_INDEX.md` v0.1.0 — navigation hub with cross-cutting
    topology, project-type-to-subset mapping, and onboarding
    sequences.
- **Repository governance documents**:
  - `LICENSE.md` and `LICENSES/` directory establishing tri-license
    arrangement (CC-BY-4.0 OR MIT OR Apache-2.0).
  - `SECURITY.md` — vulnerability disclosure policy for the suite
    itself.
  - `GOVERNANCE.md` — decision-making process; reversibility-tagged
    decisions; path to additional maintainers.
  - `CONTRIBUTING.md` — contribution guide with doc-version
    discipline, PR template requirements, and stranger-walkthrough
    expectations.
  - `MAINTAINERS.md` — current roster with succession plan.
  - `CODE_OF_CONDUCT.md` — Contributor Covenant 2.1.
- **Repository CI scaffold**:
  - `.github/workflows/ci.yml` — markdownlint, link check
    (lychee), SPDX-header check, changelog presence on release
    branches. Spell checking is deferred (see Known limitations).
  - `.github/pull_request_template.md` — required fields per
    CONTRIBUTING.md.
  - `.github/ISSUE_TEMPLATE/` — bug, doc improvement, new-skill
    proposal templates plus `config.yml`.
  - `.github/CODEOWNERS` — review routing.
  - `.github/dependabot.yml` — workflow dependency updates.
- **SPDX license identifiers** in every Markdown file:
  `SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0`.

### Discipline meta-rule

The suite is unified by one principle, repeated in every document:

> Principles without CI enforcement are decoration. Every rule maps
> to a mechanism — fmt, lint, typecheck, test, mutation score,
> SemVer check, accessibility audit, drift monitoring, SLA dashboard
> — that fails the build or the metric review when violated.
> Cultural conventions without a red CI are not conventions; they
> are wishes.

### Cross-cutting topology

The eleven documents are organized along a linear engineering pipeline
(PLAN → WRITE → TEST → REVIEW), with cross-cutting disciplines
(SECURITY, DOCS) engaging at every stage, specialized engineering
tracks (DATA, DESIGN) forking from WRITE, and lifecycle / social
disciplines (RELEASE, OPS, COMMUNITY) wrapping the pipeline. See
`SKILLS_INDEX.md` §3.

### Adoption guidance

Subsets of the suite apply to different project types: libraries
(7 docs), services (8 docs), ML pipelines (9 docs), user-facing
applications (9–10 docs), active-community OSS (all 11 docs). See
`SKILLS_INDEX.md` §4.

### Known limitations

- License contact paths in `SECURITY.md` and `MAINTAINERS.md` are
  marked TBD pending the canonical project's establishment.
- No CI workflow templates ship in v0.1.0 of this repository; a
  sibling `skills-actions` repository is planned to provide
  reusable GitHub Actions implementing each doc's Section 4.
- No dedicated documentation site is configured. Markdown is
  consumed directly from the repository or via GitHub's rendering.
- **Spell checking is deferred.** DOCS_SKILLS.md §4.1 prescribes
  spell checking; the suite's own implementation will be wired
  when the project's vocabulary stabilises and a `.cspell.json` is
  authored. Acknowledged audit gap: the suite currently does not
  fully satisfy DOCS_SKILLS.md §9 for itself.

[Unreleased]: https://example.invalid/skills/compare/v0.1.0...HEAD
[0.1.0]: https://example.invalid/skills/releases/tag/v0.1.0
