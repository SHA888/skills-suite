<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Contributing

Thank you for considering a contribution. The SKILLS suite is itself
governed by the discipline it describes; this guide tells you how to
participate without violating any of the eleven docs.

This is a *meta* situation: you are reading the contribution guide to
the documents that describe how to write contribution guides. Treat
that as confirmation that the discipline applies all the way down.

## Quick start

If you have a one-line typo fix:

1. Fork, edit, open a PR. Title: `docs: fix typo in <file>`.
2. The CI gate runs (markdownlint, link check, SPDX-header check).
3. The maintainer reviews and merges.

If you have anything else, read on.

## Setup

```bash
git clone https://github.com/OWNER/REPO.git
cd REPO

# Install the local quality gate tools
# (Choose what your changes touch; not all are needed for every PR)
npm install -g markdownlint-cli2
brew install lychee     # or: cargo install lychee
# cspell is deferred for v0.1.0; see CHANGELOG.md "Known limitations".
```

Run the gate locally before pushing:

```bash
make check               # if Makefile is present
# or, manually:
markdownlint-cli2 "**/*.md"
lychee --no-progress "**/*.md"
```

CI runs the same commands on every PR. If you break the gate, CI will
say so before a human does.

## Types of contributions

### Typo fixes, dead links, broken examples

Always welcome. Open a PR; expect quick turnaround. Use the
`docs:` commit prefix.

### Clarifications and small improvements

Welcome. Open a PR. Use the `docs:` prefix. If your change might be
read as weakening a principle, flag it in the PR description.

### New examples or scaffold-checklist items

Welcome. Open a PR. The new example must follow the doc's existing
discipline (per [SKILLS/WRITE_SKILLS.md](SKILLS/WRITE_SKILLS.md) §2.1: every example cites a spec
source — in this suite's case, the principle the example illustrates).

### New principles, new sections, new docs

Significant changes. **Open a Discussion or RFC issue first.** Per
GOVERNANCE.md, these are one-way doors and require:

1. An RFC with stated motivation, proposal, alternatives considered,
   and falsifying outcome.
2. A 14-day comment period.
3. A written decision posted publicly.

Skipping the RFC for a one-way-door change is the most common reason
for an otherwise good PR to be closed.

### Translations

Welcome but currently unsupported by infrastructure. Open a Discussion
to coordinate before starting. Translation freshness will be tracked
per [SKILLS/DOCS_SKILLS.md](SKILLS/DOCS_SKILLS.md) §2.10 once we have a translation policy.

## Commit and PR conventions

This suite follows its own [SKILLS/WRITE_SKILLS.md](SKILLS/WRITE_SKILLS.md) §2.2 (one commit, one
purpose) and Conventional Commits.

**Commit prefixes:**

- `docs:` — content changes to any SKILLS doc or governance doc.
- `meta:` — changes to the suite's structure (new doc, removal,
  restructuring).
- `ci:` — changes to `.github/workflows/`.
- `chore:` — repository maintenance (dependencies, config).

**Commit messages:**

```text
docs(test): clarify mutation testing budget per language

Addresses confusion in TEST_SKILLS.md §4 where "nightly" was
ambiguous. Clarifies that mutation runs on a schedule, not per-PR,
and that the schedule is project-configured.

Refs: #123
```

**One commit, one purpose** is enforced by review. Do not bundle a
typo fix with a content change with a CI tweak. Open three PRs.

## PR template

Every PR includes:

- **What is changing** (one paragraph).
- **Why** (motivation; for one-way doors, link the RFC).
- **Which docs are affected** and at what version.
- **What the version bump is**, per the affected doc's §10.
- **Negative confirmation** (per [SKILLS/TEST_SKILLS.md](SKILLS/TEST_SKILLS.md) §2.3): for any
  example or principle change, what would make this wrong?
- **What you did not change and why** (the "I left X alone because
  Y" disclosure).

The repository ships a template at
`.github/pull_request_template.md`; the fields above are required.

## Review process

Per [SKILLS/REVIEW_SKILLS.md](SKILLS/REVIEW_SKILLS.md):

- Reviewers cite a principle, spec, or scenario for every comment.
- Findings are tagged `blocking:`, `recommending:`, or `optional:`.
- Approving means signing — reviewers read the diff end to end.
- Style is enforced by tools, not by review comments.

Currently, the maintainer is the sole reviewer. Other contributors'
comments on PRs are welcome and weighted, but do not gate merge.

## Doc-version discipline

Every SKILLS doc carries an independent version under SemVer (see the
doc's §10).

When your PR changes a doc, you bump that doc's version:

- **PATCH** (e.g., `0.1.0 → 0.1.1`): typo, link, example fix; no
  behavioral change to the principles or mechanisms.
- **MINOR** (e.g., `0.1.0 → 0.2.0`): a principle is added or
  strengthened; a new mechanism is wired in; the agent role changes.
- **MAJOR** (e.g., `0.1.0 → 1.0.0`): a principle is removed,
  weakened, or its enforcement mechanism is dropped.

Update three places when bumping:

1. The doc's header `**Version**: X.Y.Z`.
2. The doc's footer (last line).
3. The doc's §12 changelog entry.

PRs that change content without bumping version are returned for
correction.

## Stranger-walkthrough test

Per [SKILLS/COMMUNITY_SKILLS.md](SKILLS/COMMUNITY_SKILLS.md) §2.2, this guide is tested by people unfamiliar
with the project. If you followed it and got stuck, that's a bug —
open an issue. If you have suggestions for how this guide could be
clearer, that's also a contribution.

## Code of Conduct

All contributions are subject to the [Code of Conduct](CODE_OF_CONDUCT.md).
Reports of CoC violations follow the procedure documented there.

## Scaling expectations

This is currently a low-volume project. Reasonable expectations:

- First-response SLA: within 2 business days for issues, 1 for PRs
  from external contributors. Per [SKILLS/COMMUNITY_SKILLS.md](SKILLS/COMMUNITY_SKILLS.md) §2.1.
- "We see this, we'll get to it" is a valid first response.
- Substantive review may take longer; the maintainer will say so.

If a PR sits longer than 14 days without a response, ping politely.
Contributors get lost in inbox; we genuinely value the reminder.

## Recognition

Contributions of all kinds — code, docs, triage, design, translation,
mentoring, community moderation — are tracked per the All-Contributors
specification (when adopted). For now, contributors are credited in
the affected release's changelog and in `THANKS` (created lazily).

## When in doubt

Open an issue and ask. The cost of a clarifying question is low; the
cost of a misdirected PR is higher. We would rather discuss your idea
before you've invested an evening on a draft we cannot accept.

## Planning and ADRs

For changes that affect boundaries, dependencies, deployment topology, or
public API, follow [SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) §3 (the planning cycle) and write an ADR.

- ADRs live in `docs/adr/` and follow the template at `docs/adr/template.md`.
- Every ADR requires: Status, Context, Decision, Consequences, Falsifying
  outcome, Reversibility, Alternatives, Supersedes.
- The constraint inventory is at `docs/constraints.md`; cite it when
  justifying technology choices.
- For one-way-door changes, an RFC is required per GOVERNANCE.md.

## Cross-references

- [README.md](README.md) — what this suite is.
- [SKILLS/SKILLS_INDEX.md](SKILLS/SKILLS_INDEX.md) — navigation hub.
- [GOVERNANCE.md](GOVERNANCE.md) — decision-making process.
- [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) — community standards.
- [SECURITY.md](SECURITY.md) — vulnerability reporting.
- [MAINTAINERS.md](MAINTAINERS.md) — current maintainer roster.
- [SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) §1–3 — scope and planning cycle.
- [SKILLS/WRITE_SKILLS.md](SKILLS/WRITE_SKILLS.md) §2.1–2.2 — spec citations and commit
  discipline.
- The eleven `*_SKILLS.md` docs — the suite's content; this guide is
  itself a worked example of applying them.
