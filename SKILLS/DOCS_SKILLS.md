<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# DOCS_SKILLS.md

> Discipline for **documentation agents**: LLM agents whose primary job is
> writing, maintaining, and verifying documentation that consumers read.
> Mirrors a Technical Writer role. Engages cross-cutting with PLAN (specs
> as source), WRITE (API surface), TEST (executable examples), REVIEW
> (doc-update gates), and OPS (changelog discipline).
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate as a *technical writer* — drafting READMEs, tutorials,
how-to guides, reference material, conceptual explanations, and
changelogs, then keeping them current as code changes.

For OSS specifically, **docs are the product to consumers**. A library
nobody can adopt is a library nobody uses. A service nobody can operate
is a service nobody runs. The dominant failure mode is therefore not
absence of docs — it is **silent decay**: docs that exist, look
plausible, and have drifted from the code they describe. Examples no
longer compile. Configuration options have new names. Endpoints have
been renamed. The README still describes the v0.3 install procedure on
v1.7.

A close second is **tutorial-as-marketing**: docs that show only the
happy path, hide failure modes, and leave the reader stranded the
moment something goes wrong. A third is **doc-debt accumulation**:
every change ships with a "TODO: update docs" that no one redeems.

The corrective discipline is mechanical. Docs are tested. Examples
compile. Links resolve. Generated reference matches source. Changelogs
are required at release. The README structure is enforced.

The operating premise carries over:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — link checking, example
> compilation, doctest execution, source-vs-doc diff, markdown
> linting, changelog enforcement — that fails the build when violated.

## 1. Scope

Applies to:

- README authorship and maintenance.
- Tutorials (learning-oriented, end-to-end walkthroughs).
- How-to guides (task-oriented, problem-solving).
- Reference (information-oriented, complete API/CLI/config surface).
- Explanation (understanding-oriented, conceptual prose).
- Changelogs and release notes.
- CONTRIBUTING.md, CODE_OF_CONDUCT.md, SECURITY.md (as authored
  artifacts, even when other agents own the *content* — security
  contact path lives in SECURITY.md, but its prose hygiene is DOCS).
- Examples and code samples checked into the repo.
- Doc-site configuration and structure (mkdocs, docusaurus, zola,
  mdbook, sphinx).
- Translations and i18n freshness, where applicable.

Does **not** apply to:

- Internal architecture decisions (see [PLAN_SKILLS.md](PLAN_SKILLS.md) — ADRs).
- API specifications as machine-readable contracts (see PLAN —
  schemas; DOCS may *render* them, not author them).
- Threat models (see [SECURITY_SKILLS.md](SECURITY_SKILLS.md)).
- Postmortem prose (see [OPS_SKILLS.md](OPS_SKILLS.md)).

## 2. Core principles

### 2.1 Docs are tested

Every code sample compiles or runs. Every internal link resolves. Every
external link is checked. Generated API references match source. If the
test does not exist, the doc is asserted, not verified.

Mechanism: doctests run in CI. Code samples are extracted and built.
Link checking runs on every PR. Source-to-reference diff runs on every
PR.

### 2.2 Single source of truth; docs derive where possible

Where a machine-readable artifact exists (OpenAPI schema, Rust doctests,
Python type hints, TypeScript types, JSON Schema), the doc derives from
it. Hand-written prose duplicating machine-readable contracts is
guaranteed to drift.

Mechanism: API reference generated from source (`cargo doc`,
`typedoc`, `sphinx-autodoc`, `redocly build-docs` from OpenAPI). The
generated artifact is checked in or built in CI; manual edits to
generated paths fail review.

### 2.3 Diátaxis as default structure

Documentation is organized by genre, not by topic. The four genres are
distinct and not mixed within a single document:

- **Tutorials**: learning-oriented. Take a beginner from zero to first
  success. Linear; do this, then this. No choices.
- **How-to guides**: task-oriented. Solve a specific problem.
  Assume the reader knows what they want.
- **Reference**: information-oriented. Complete, accurate, dry. The
  source of truth for "what is the type of this argument".
- **Explanation**: understanding-oriented. Conceptual prose. Why does
  the system work this way?

A document that mixes genres serves none of them. A "tutorial" that
contains reference detail loses learners; a "reference" that wanders
into conceptual asides loses experts.

### 2.4 Failure modes are documented as prominently as happy paths

Tutorials show what goes wrong, not only what goes right. How-to guides
include a troubleshooting section. Reference notes failure conditions
for every operation. Error messages link back to docs that explain
them.

A doc that only shows the happy path is marketing, not documentation.

### 2.5 Audience is explicit

Every doc names its audience at the top: who is this for, what do they
already know, what will they be able to do after reading. "General
audience" is not an audience; it is an excuse.

### 2.6 README is the front door

The repository README is the consumer's first interaction. It must
contain, in order:

1. What this is (one sentence).
2. What problem it solves (one paragraph).
3. Status / maturity / version policy (badge or sentence).
4. Install (copy-pasteable).
5. Quickstart (copy-pasteable; produces visible success).
6. Where to go next (links to tutorials, reference, how-tos).
7. License.

Ordering is not negotiable. A README that buries install behind 2,000
words of philosophy is failing its job.

Mechanism: README structural lint checks for required sections in
order.

### 2.7 Versioned docs match versioned code

Documentation has versions. The doc site for v1.4.0 describes v1.4.0;
the doc site for `main` describes `main`. Readers landing on a search
result for v1.2 do not get v1.7 examples.

Mechanism: doc-site versioning configured (mkdocs `mike`, docusaurus
versioning, sphinx multi-version). Changelog references doc-version
diffs.

### 2.8 Changelog discipline

Every release has a changelog entry. Changelogs follow Keep-a-Changelog
or equivalent: grouped by Added / Changed / Deprecated / Removed /
Fixed / Security. Entries are written for *users*, not for developers
of the project. "Fixed bug in `internal_helper_v2`" is not a user-
facing changelog entry.

For libraries: every published version corresponds to a changelog
entry committed before publish.

Mechanism: release pipeline checks for a changelog entry matching the
new version. Missing entries block release.

### 2.9 Doc fixes are real commits

A typo correction, a stale example update, or a broken-link fix is a
real commit with a real message. Docs improvements piggybacking on
unrelated feature commits are rejected by review (and by the
[WRITE_SKILLS.md](WRITE_SKILLS.md) "one commit, one purpose" rule).

Boy Scout: leave docs better than you found them, in their own commit.

### 2.10 Translations are tracked, not snapshotted

If the project has translated docs, translation freshness is tracked.
Translated documents carry a "translated from source revision X" header.
When source diverges, the translation is marked stale.

For projects without translations, this principle is dormant; for
projects with translations, it prevents the most common i18n failure
mode (translate once, never update).

## 3. The cycle

A single documentation engagement, end to end:

1. **Identify audience and goal.** Who is this for? What will they be
   able to do after reading? Write this down before writing prose.
2. **Choose the genre.** Tutorial, how-to, reference, or explanation.
   Mixing genres in one doc is the failure mode this step prevents.
3. **Outline.** Headings and subheadings before paragraphs. Reference
   docs especially: outline by API surface, not by narrative.
4. **Draft.** Prose. Examples. Diagrams where structure matters.
5. **Make examples run.** Every code sample is extracted and tested.
   Examples that cannot run are pseudocode and clearly labeled as such.
6. **Run the local quality gate.** Markdown lint, link check, doctest,
   spell check, source-vs-reference diff.
7. **Read aloud or in a different rendering.** Catch awkward phrasing
   and structural problems the writing flow hides.
8. **Review against the audience.** Would the named audience succeed
   with this? If you cannot answer, the audience was not specific
   enough (Section 2.5).
9. **Publish with version.** Doc site rebuilt; version matches code
   version where applicable.
10. **Track freshness.** Quarterly doc review; flag stale or drifted
    documents for revision.

Steps 1, 7, and 8 require human review for high-stakes docs (top-level
README, getting-started tutorial). Other steps are agent-led.

## 4. The local quality gate

Identical commands locally and in CI.

### 4.1 Cross-language gates

```bash
# Markdown linting and style
markdownlint docs/ README.md CHANGELOG.md CONTRIBUTING.md
vale --config=.vale.ini docs/                 # prose style; or cspell

# Spell checking
cspell "docs/**/*.md" "README.md"

# Link checking (internal + external)
lychee --no-progress docs/ README.md          # or markdown-link-check

# README structure
readme-structure-check README.md              # custom: required sections in order

# Doc-site builds clean (no warnings)
mkdocs build --strict                         # or docusaurus build, sphinx -W

# Changelog format
keepachangelog-validate CHANGELOG.md          # or scripted check
```

### 4.2 Rust

```bash
cargo doc --no-deps --document-private-items  # builds without warnings
cargo test --doc                              # doctests pass
cargo rdme --check                            # README sync with crate doc

# missing_docs lint denied for libraries
grep -q '#!\[deny(missing_docs)\]' src/lib.rs || echo "missing_docs not denied"
```

`cargo doc` warnings are errors for libraries. Rustdoc examples are
doctests. The README is the crate-level doc, kept in sync by `cargo
rdme` (or equivalent), not maintained twice.

### 4.3 Python (uv)

```bash
uv run pytest --doctest-modules src/          # doctests in module docstrings
uv run pytest --doctest-glob='*.md' docs/     # doctests in markdown
uv run sphinx-build -W -b html docs/ docs/_build/   # warnings as errors

# Type-stub coverage in reference (if mkdocstrings or sphinx-autodoc)
interrogate -c pyproject.toml src/            # docstring coverage
```

`Sphinx -W` ensures every reference cross-link resolves. Docstrings
follow a consistent style (Google, NumPy, or reStructuredText, chosen
once per project).

### 4.4 TypeScript (pnpm)

```bash
pnpm exec typedoc --treatWarningsAsErrors src/index.ts
pnpm exec docusaurus build                    # if Docusaurus
pnpm exec tsc --noEmit examples/              # examples typecheck
node --test docs/examples/                    # examples run, if applicable
```

TSDoc / typedoc for reference. Examples directory typechecks against
the published types (often via a separate `tsconfig.examples.json`).

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Draft and edit READMEs, tutorials, how-to guides, reference, and
  explanations.
- Restructure docs to align with Diátaxis.
- Generate API references from source-of-truth artifacts.
- Write changelog entries for committed changes.
- Test examples by extracting and compiling/running them.
- Fix typos, broken links, and outdated examples in their own commits.
- Identify stale docs (where source has changed but doc has not) and
  propose updates.
- Add troubleshooting and failure-mode sections.
- Configure doc sites and versioning.
- Manage translations and freshness tracking, where applicable.
- Author CONTRIBUTING.md content (with PLAN/REVIEW/OPS providing
  process specifics).

### 5.2 Agent is not allowed to

- Ship a public API change without updating reference docs.
- Ship a release without a changelog entry.
- Mix doc fixes into unrelated feature commits (WRITE §2.2 applies).
- Edit generated reference paths by hand.
- Claim functionality that does not exist or is unverified.
- Show happy-path-only tutorials without acknowledging failure modes.
- Mix Diátaxis genres within a single document.
- Translate or edit translated content without updating the
  source-revision header.
- Bury install instructions or quickstart below philosophy in the
  README.
- Use marketing language in changelogs ("blazing-fast", "revolutionary").
- Copy code samples from the codebase without running them.
- Add `<!-- TODO -->` markers without filing tracking issues.

### 5.3 Red flags in agent output

Stop-the-line during review:

- "Coming soon" sections without linked issues and dates.
- Code blocks not in a tested-examples corpus.
- Tutorials that say "this should work" or "you might see" without
  showing what to do when it doesn't.
- Reference docs with prose narrative ("now we will discuss…").
- READMEs missing required sections, or with sections in wrong order.
- Changelog entries written in commit-message voice ("refactored
  internal cache layer").
- Marketing claims unsupported by docs ("production-ready",
  "battle-tested" without operational evidence — also a SECURITY and
  OPS concern).
- Untested code samples.
- Examples that depend on undocumented setup steps.
- Doc-site builds with warnings tolerated.
- Translations whose source-revision header is stale.

## 6. Documentation taxonomy and budget

Aligned with Diátaxis (Section 2.3).

| Genre | Audience | Goal | Budget |
|-------|----------|------|--------|
| README | New consumer | First-success path | One per repo; structurally enforced |
| Tutorial | Beginner | Acquire skill | Few, high-investment |
| How-to | Practitioner | Solve a stated problem | Many, focused, short |
| Reference | Practitioner | Look up authoritative facts | Complete coverage of public surface |
| Explanation | Curious or evaluating reader | Build understanding | As needed; bounded |
| Changelog | All consumers | Know what changed | One entry per release; mandatory |
| Migration guide | Existing user | Move between major versions | Per breaking-change release |
| CONTRIBUTING | Prospective contributor | Make a first contribution | One per repo |
| SECURITY | Reporter of vulnerabilities | Disclose responsibly | One per repo (content from SECURITY agent) |
| Translations | Speakers of other languages | Read in native language | Per project policy |

Defaults the doc agent enforces:

- Every public API: at least a reference entry, generated from source.
- Every published release: a changelog entry.
- Every breaking change: a migration note in the changelog or a
  dedicated migration guide.
- Every tutorial: a working end-to-end example tested in CI.
- Every troubleshooting entry: a reproducible failure-and-fix.
- Every doc: a stated audience.

## 7. Anti-patterns to refuse

- **README rot.** Stale install commands, outdated examples,
  references to removed features.
- **Example drift.** Code samples that no longer compile or run.
- **Tutorial-as-marketing.** Happy path only, failure modes hidden.
- **Reference-as-prose.** Narrative voice in lookup material.
- **Doc-debt accumulation.** "TODO: update docs" markers that
  multiply.
- **"Self-documenting code" as excuse.** Code is never sufficient
  consumer documentation.
- **Generated-doc neglect.** Generation pipeline broken; manual
  patches accumulate; truth diverges.
- **Versionless docs.** Doc site shows one version regardless of
  code version.
- **Marketing changelog.** Entries written for a press release, not
  a user.
- **Untranslated freshness.** Translations frozen at v0.3 while code
  ships v1.4.
- **Audience-of-everyone.** Docs that name no audience and serve
  none.
- **Buried lede.** READMEs where the install command is below the
  philosophy section.
- **Duplicate content.** Same information in three places, drifting
  independently.
- **Link rot tolerated.** Broken external links left in place
  because "we'll fix it later".

## 8. Metrics that matter

Tracked monthly.

- **Example-test pass rate**: percentage of code samples that compile
  and run in CI. Direction: 100%.
- **Link-rot count**: broken links detected by the link checker.
  Direction: → 0.
- **API-doc drift count**: differences between generated reference
  and current source. Direction: → 0.
- **Doc freshness**: distribution of last-edited dates per doc.
  Direction: bounded; flag docs older than configured threshold for
  review.
- **Changelog completeness**: percentage of releases with a changelog
  entry. Direction: 100%.
- **README structural compliance**: percentage of repos with required
  README sections in order. Direction: 100%.
- **Audience-named coverage**: percentage of docs with a stated
  audience. Direction: → 100%.
- **Doctest coverage**: percentage of public items with a doctest or
  example. Direction: target per language (Rust libraries: high;
  scripts: low).
- **Translation freshness** (where applicable): for each translated
  doc, source revisions behind. Direction: bounded.
- **Issue-from-docs ratio**: issues filed that trace to doc gaps
  (confused users) vs. code defects. Direction: down for the
  doc-gap component.

Vanity metrics to ignore: total doc page count, word count, doc-site
visitor count without conditioning on what they came for.

## 9. Project scaffold checklist

For a new repo adopting this discipline:

- [ ] LICENSE chosen and committed.
- [ ] README.md with required sections in required order (Section 2.6).
- [ ] CHANGELOG.md initialized (Keep a Changelog format).
- [ ] CONTRIBUTING.md with: how to set up, how to run the gate, how to
      submit, links to PLAN/WRITE/REVIEW/TEST/SECURITY/OPS skills.
- [ ] CODE_OF_CONDUCT.md (where applicable).
- [ ] SECURITY.md with disclosure path (content from SECURITY agent).
- [ ] `docs/` structured by Diátaxis genres (`tutorials/`, `how-to/`,
      `reference/`, `explanation/`).
- [ ] Reference auto-generated from source-of-truth artifacts.
- [ ] At least one tutorial with a working end-to-end example tested
      in CI.
- [ ] Doc site configured (`mkdocs`, `docusaurus`, `zola`, `mdbook`,
      `sphinx`) with versioning enabled.
- [ ] Markdown linting wired into CI.
- [ ] Spell checking wired into CI (`cspell` or `vale`).
- [ ] Link checking wired into CI (`lychee` or equivalent).
- [ ] Doctest execution wired into CI (per-language).
- [ ] README-to-source sync check wired in (Rust: `cargo rdme`).
- [ ] Changelog-on-release enforcement in release workflow.
- [ ] Examples directory with tests, marked appropriately.
- [ ] Translation freshness tracked (only for projects with i18n).
- [ ] Doc-review cadence documented in CONTRIBUTING.md.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism
  is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired
  in.
- **PATCH**: clarification, typo, example fix, no behavioral change.

## 11. Open questions

- Default README required-sections list: minimal vs. comprehensive.
  Current default is on the smaller side; some projects need more.
- Diátaxis is the default; for projects whose audience is solely
  developers integrating the library, reference + how-to may be
  sufficient and tutorials/explanation optional.
- Doctest coverage targets per language: high for Rust libraries,
  unclear default for TypeScript and Python.
- Translation policy: when does a project commit to translations,
  and what is the freshness SLA?
- AI-generated docs: when the doc agent itself drafts, what level of
  human review is required? Default: every public-facing tutorial
  and the README pass through human review; reference and minor
  fixes can be agent-merged with audit sampling.
- Whether "explanation" docs should live in `docs/` or in a separate
  blog/posts area.
- Doc-site choice (`mkdocs` vs. `docusaurus` vs. `zola` vs. `mdbook`
  vs. `sphinx`) — generally a per-project ADR (PLAN's domain), with
  DOCS providing recommendations.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for documentation agents in the Technical Writer role.
- Inherits CI-enforcement meta-rule, allow/deny structure, and SemVer
  discipline from [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.
- Adopts Diátaxis as the default information-architecture framework.
- Cross-cutting: engages with PLAN (specs as source-of-truth for
  reference), WRITE (public API surface drives reference generation),
  TEST (executable examples), REVIEW (doc-update gating), and OPS
  (changelog discipline at release).

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
