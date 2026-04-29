<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# SKILLS_INDEX.md

> Navigation hub for the SKILLS suite: which documents apply to your
> project, in what order to adopt them, and how they relate.
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This index is the entry point after the README. The README answers
"what is this and why should I care?" in 60 seconds. This index
answers "how do I navigate the suite?" in 5 minutes, and "how do I
adopt it?" in an afternoon.

If you arrived here without reading the README, read the README first.
This document assumes you have already decided to engage with the
suite.

## 1. The meta-rule

Every document in the suite shares one non-negotiable principle. It
is the first thing in every doc's Section 0, and it is restated here
because every other rule depends on it:

> **Principles without CI enforcement are decoration.**
> Every rule maps to a mechanism — fmt, lint, typecheck, test,
> mutation score, SemVer check, accessibility audit, drift monitoring,
> SLA dashboard — that fails the build or the metric review when
> violated. Cultural conventions without a red CI are not conventions;
> they are wishes.

For [COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md), where many mechanisms are softer than build
pipelines, the rule extends: tracked metrics and documented processes
serve the same role as CI gates where automation does not apply.
"Community is friendly enough that we don't need governance" is also
a wish.

## 2. The eleven documents

Each doc is independently versioned, self-contained, and follows the
same structural skeleton: Purpose → Scope → Core principles → The
cycle → Local quality gate → Agent interaction protocol → Taxonomy →
Anti-patterns → Metrics → Scaffold checklist → Versioning → Open
questions → Changelog.

### Engineering pipeline (linear flow)

**[PLAN_SKILLS.md](PLAN_SKILLS.md)** — Lead Architect. Frames problems, writes
specifications, produces ADRs. Dominant failure mode: **architecture
astronautism + spec inflation**. Distinguishing principle: every ADR
carries a falsifying outcome and a reversibility classification.

**[WRITE_SKILLS.md](WRITE_SKILLS.md)** — Software Engineer. Implements code against a
cited spec. Dominant failure mode: **scope drift + spec-free
implementation**. Distinguishing principle: no spec, no
implementation; one commit, one purpose; diffs reviewable in budget.

**[TEST_SKILLS.md](TEST_SKILLS.md)** — QA Engineer. Tests existing code by interrogating
it against the spec. Dominant failure mode: **bug ratification +
tautology**. Distinguishing principle: implementation is never the
oracle; adversarial stance is the default.

**[REVIEW_SKILLS.md](REVIEW_SKILLS.md)** — Senior Engineer. Evaluates proposed changes
against principles, specs, and the codebase. Dominant failure mode:
**rubber-stamping + bikeshedding**. Distinguishing principle: every
review comment cites a principle, spec, measurement, or scenario;
approving is signing.

### Cross-cutting disciplines

**[SECURITY_SKILLS.md](SECURITY_SKILLS.md)** — Senior Security Engineer. Engages at every
stage of the pipeline. Dominant failure mode: **compliance theater +
tools-not-threats**. Distinguishing principle: no mitigation without
an identified threat; trust boundaries are type-enforced where
possible.

**[DOCS_SKILLS.md](DOCS_SKILLS.md)** — Technical Writer. Authors and maintains
consumer-facing documentation drawn from spec, source, and operational
output. Dominant failure mode: **silent decay + tutorial-as-
marketing**. Distinguishing principle: docs are tested; Diátaxis as
default information architecture.

### Specialized engineering tracks

**[DATA_SKILLS.md](DATA_SKILLS.md)** — Data / ML Engineer. Datasets, pipelines, models,
evaluation, drift monitoring. Dominant failure mode: **silent dataset
drift + reproducibility theater**. Distinguishing principle: dataset
version is part of model version; the eval set is frozen.

**[DESIGN_SKILLS.md](DESIGN_SKILLS.md)** — UX / UI Designer. User research, design tokens,
component design, accessibility, internationalization. Dominant
failure mode: **design-without-research + happy-path-only design**.
Distinguishing principle: every flow has every state; accessibility
is structural, not cosmetic.

### Operational and lifecycle

**[RELEASE_SKILLS.md](RELEASE_SKILLS.md)** — Release Engineer. Bumps versions, validates
SemVer claims, builds and signs artifacts, publishes. Dominant
failure mode: **release-as-event + silent SemVer breakage**.
Distinguishing principle: releases are pipelines, not events; SemVer
is mechanically verified.

**[OPS_SKILLS.md](OPS_SKILLS.md)** — Site Reliability / Platform Engineer. Deployment,
observability, alerting, incident response. Dominant failure mode:
**alert fatigue + observability theater**. Distinguishing principle:
SLO precedes alert; alert precedes runbook.

### Social infrastructure

**[COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md)** — Community Manager / Maintainer. Issue
triage, contributor onboarding, governance, code of conduct,
sustainability. Dominant failure mode: **triage neglect + maintainer
burnout**. Distinguishing principle: issues and PRs have first-
response SLAs; bus factor is tracked, not assumed.

## 3. Cross-cutting topology

```text
                    ┌──────────────────┐
                    │     SECURITY     │  cross-cutting
                    │   (threats)      │  engages every stage
                    └────────┬─────────┘
                             │
   ┌─────────┐    ┌─────────┐│┌─────────┐    ┌─────────┐
   │  PLAN   │───▶│  WRITE  │┼│  TEST   │───▶│ REVIEW  │
   │ (spec)  │    │ (impl)  │ │ (verify)│    │ (gate)  │
   └────┬────┘    └────┬────┘ └─────────┘    └────┬────┘
        │              │                          │
        │              ▼                          ▼
        │         ┌─────────┐               ┌─────────┐
        ├────────▶│  DATA   │              │ RELEASE │
        │         │ (ML/    │              │(artifact│
        │         │  data)  │              │  ship)  │
        │         └────┬────┘              └────┬────┘
        │              │                        │
        │              ▼                        ▼
        │         ┌─────────┐              ┌─────────┐
        ├────────▶│ DESIGN  │              │   OPS   │
        │         │ (UI/UX) │              │ (run)   │
        │         └────┬────┘              └────┬────┘
        │              │                        │
        ▼              ▼                        ▼
   ┌────────────────────────────────────────────────┐
   │                     DOCS                       │  cross-cutting
   │  (consumer surface for everything above)       │  authored from
   └────────────────────────┬───────────────────────┘  source artifacts
                            │
                            ▼
                     ┌──────────────┐
                     │  COMMUNITY   │  cross-cutting
                     │  (people     │  the social
                     │   side)      │  infrastructure
                     └──────────────┘
```

PLAN → WRITE → TEST → REVIEW is the linear engineering path.
SECURITY engages at every stage. DATA and DESIGN are specialized
engineering tracks that fork from WRITE for ML/data work and UI work
respectively. RELEASE bridges merged code to consumable artifacts.
OPS consumes the artifacts and operates the running system. DOCS
draws from every preceding stage to produce the consumer-facing
surface. COMMUNITY is the social infrastructure that determines
whether any of this is sustainable.

## 4. Adoption by project type

Not every project needs every document. The minimum viable subset
depends on what the project produces and who uses it.

### Solo personal project, no users

Smallest subset. Discipline is mostly for future-you.

- WRITE, TEST, RELEASE (if publishing), DOCS (your future self
  reads them).
- PLAN at minimum for any decision you might regret.
- SECURITY at minimum: secret scanning, dependency audit. Skip the
  threat-model overhead until you have users.

### Library (Rust crate, Python package, npm module) — published, with users

Full engineering pipeline plus release and docs.

- PLAN, WRITE, TEST, REVIEW.
- SECURITY (full).
- RELEASE (mandatory before publishing).
- DOCS (mandatory; for libraries, docs are the product).
- COMMUNITY only if you accept external contributions.

Skip OPS, DATA, DESIGN unless your library involves data or has a
UI component (rare for pure libraries).

### Self-hosted service (deployable, operates)

Library subset plus operations.

- PLAN, WRITE, TEST, REVIEW.
- SECURITY (full; production attack surface).
- OPS (mandatory; you operate it).
- RELEASE (for the deployable artifact).
- DOCS (for operators and consumers).
- COMMUNITY if OSS with active contributors.

Add DATA if the service consumes or produces non-trivial datasets.
Add DESIGN if it has a user-facing surface beyond admin/CLI.

### ML / data pipeline

Engineering subset plus the data discipline.

- PLAN, WRITE, TEST, REVIEW.
- DATA (mandatory).
- SECURITY (model exfiltration, training data poisoning, prompt
  injection if LLM-based).
- OPS (model serving and drift monitoring).
- DOCS (model cards, data cards).
- DESIGN if there's a UI for results.
- COMMUNITY if OSS.
- RELEASE if you publish models or pipelines as artifacts.

### User-facing application (web, mobile, desktop)

Engineering subset plus design.

- PLAN, WRITE, TEST, REVIEW.
- DESIGN (mandatory).
- SECURITY (especially for any application handling user data).
- OPS if self-hosted; RELEASE if distributed (mobile app stores,
  desktop installers, etc.).
- DOCS (user help, developer docs).
- DATA if the UX involves model output.
- COMMUNITY if OSS.

### Active OSS project (any kind, with external contributors)

Add COMMUNITY to whatever subset matches the project's technical
nature.

- COMMUNITY (mandatory; without this, the project's social
  infrastructure remains implicit and fragile).

## 5. Onboarding sequence

In what order to read and adopt the docs.

### For learning the suite

If you are evaluating the suite or learning the discipline, read in
this order:

1. **SKILLS_INDEX.md** (this document) — for the map.
2. **[TEST_SKILLS.md](TEST_SKILLS.md)** — most concrete, easiest to internalize. The
   discipline of "every test must be observed failing" is a single
   habit with disproportionate leverage.
3. **[WRITE_SKILLS.md](WRITE_SKILLS.md)** — implementation discipline; "no spec, no
   implementation" is the principle that organizes everything else.
4. **[PLAN_SKILLS.md](PLAN_SKILLS.md)** — establishes the spec discipline that WRITE
   and TEST consume.
5. **[REVIEW_SKILLS.md](REVIEW_SKILLS.md)** — closes the engineering loop.
6. **[DOCS_SKILLS.md](DOCS_SKILLS.md)** — consumer surface.
7. **[SECURITY_SKILLS.md](SECURITY_SKILLS.md)** — cross-cutting; read after the linear
   pipeline so the cross-cuts make sense.
8. **[OPS_SKILLS.md](OPS_SKILLS.md)** — production operations.
9. **[RELEASE_SKILLS.md](RELEASE_SKILLS.md)** — lifecycle.
10. **[DATA_SKILLS.md](DATA_SKILLS.md), [DESIGN_SKILLS.md](DESIGN_SKILLS.md)** — specialized tracks; read
    when relevant.
11. **[COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md)** — social infrastructure; read when
    contributors exist.

### For adopting the suite

If you are introducing the discipline to an existing project, adopt
in this order. Each step's CI gates must be green before the next
step's are wired in.

1. **[TEST_SKILLS.md](TEST_SKILLS.md) Section 4 gates first.** Mutation testing and
   property tests are the highest-leverage additions to most
   existing test suites. The local quality gate (Section 4) gives
   concrete commands per language.
2. **[WRITE_SKILLS.md](WRITE_SKILLS.md) Section 4 gates.** Diff-size guards, commit-
   message linting, spec-citation requirements. Most resistance
   comes here; the discipline pays back within weeks.
3. **[PLAN_SKILLS.md](PLAN_SKILLS.md) Section 9 scaffold.** ADR directory, ADR
   template, constraint inventory. Existing projects often have
   implicit ADRs; making them explicit is the work.
4. **[REVIEW_SKILLS.md](REVIEW_SKILLS.md) Section 4 gates.** PR template, severity
   tags, CODEOWNERS. Cultural shift; expect 2–3 cycles to settle.
5. **[SECURITY_SKILLS.md](SECURITY_SKILLS.md) Section 4 gates.** Secret scanning, SAST,
   dependency audit. These are quick wins; do them early in
   parallel with the engineering adoption.
6. **[DOCS_SKILLS.md](DOCS_SKILLS.md)** — README structure check, link checking,
   doctest execution. Essential before any release.
7. **[RELEASE_SKILLS.md](RELEASE_SKILLS.md)** — adopt before the next published
   release, not after.
8. **[OPS_SKILLS.md](OPS_SKILLS.md)** — only if you operate something; SLO
   definition is the entry point.
9. **[DATA_SKILLS.md](DATA_SKILLS.md), [DESIGN_SKILLS.md](DESIGN_SKILLS.md)** — only if applicable.
10. **[COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md)** — when external contributors arrive,
    or pre-emptively if growth is the goal.

## 6. How the documents interact

Each document calls out where it engages with others. The patterns
worth knowing:

**Specs flow downstream.** PLAN authors specs → WRITE implements
against them → TEST verifies against them → REVIEW gates against
them → DOCS derives reference from them. A change to a spec
propagates: PLAN updates the ADR, WRITE updates the implementation,
TEST updates the test contract, REVIEW gates the change, DOCS
updates the reference.

**Releases gate downstream.** WRITE's commits accumulate on `main`
→ RELEASE bundles them, verifies SemVer, signs, publishes → OPS
deploys the release → DOCS updates the changelog → COMMUNITY
announces.

**Threats flow throughout.** SECURITY does not run as a pipeline
stage; it engages at every other stage. PLAN co-authors trust-
boundary ADRs. WRITE implements controls. TEST writes abuse cases.
REVIEW gates security findings. RELEASE signs artifacts. OPS handles
incident response. DOCS publishes SECURITY.md.

**Drift flows upstream.** OPS detects drift in production → DATA
investigates whether retraining is warranted → PLAN updates the spec
if behavior expectations have changed → WRITE implements → TEST
verifies. The cycle closes.

**Community shapes everything.** COMMUNITY's first-response SLA
affects how WRITE-from-strangers experiences the project. CoC
process affects who participates at all. Recognition affects who
stays. Sustainability affects whether the project exists in two
years.

## 7. Versioning across the suite

Each document carries an independent version under SemVer. There is
no suite-level version yet (the suite is itself pre-1.0).

- **MAJOR** within a single doc: a rule is removed, weakened, or its
  enforcement mechanism is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is
  wired in. The agent role addressed by the document changes.
- **PATCH**: clarification, typo, example fix, no behavioral change.

When a project adopts the suite, it should pin to specific document
versions in its `docs/skills/` directory. Updates are reviewed,
not auto-pulled. A bump from `[TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0 → v0.3.0` is
a discipline change for the project, not a docs refresh.

A future suite-level version (e.g., `SKILLS-2026.04`) may bundle
compatible doc versions for projects that prefer dated releases over
per-document tracking. Currently, per-document tracking is the
default.

## 8. Extending the suite

The eleven documents do not exhaust the agentic SDLC. Roles that may
warrant their own SKILLS docs in the future, listed without
endorsement:

- **CONTENT_SKILLS.md** — content design, distinct from microcopy in
  DESIGN; relevant for content-heavy products.
- **PROMPT_SKILLS.md** — for projects whose primary artifact is
  prompts or agent configurations.
- **`LLM_SKILLS.md`** — for projects building LLM applications, with
  discipline specific to context windows, tool use, evaluation, and
  prompt drift. Currently a candidate sub-domain of [DATA_SKILLS.md](DATA_SKILLS.md).
- **EMBEDDED_SKILLS.md** — for constrained-machine, no-std, or RTOS
  contexts where 12-Factor and other defaults don't fit.
- **PROCUREMENT_SKILLS.md** — for organizations adopting the suite
  in vendor or contractor relationships, where the agentic SDLC
  spans organizational boundaries.

Writing a new SKILLS doc requires:

1. **A distinct dominant failure mode.** If the role's failure mode
   is already covered by an existing doc, do not split.
2. **CI-enforceable mechanisms.** If every principle is cultural
   without a gate or a metric, the doc is a wish. (See COMMUNITY
   for the precedent on softer mechanisms; this is allowed but must
   be explicit.)
3. **The same structural skeleton.** Section 0 (purpose with
   failure modes) through Section 12 (changelog).
4. **An explicit cross-cutting topology entry.** Where does the new
   role engage with existing ones?
5. **An entry in this index.**

## 9. Prior art and influences

The suite draws on several traditions, openly:

- **Google SRE Book** (Beyer et al.) — SLO/SLI/error-budget
  language; toil definition; postmortem discipline.
- **Twelve-Factor App** (Wiggins) — structural discipline for
  services.
- **Diátaxis** (Procida) — documentation framework adopted in
  [DOCS_SKILLS.md](DOCS_SKILLS.md).
- **Working Effectively with Legacy Code** (Feathers) — the
  characterization-vs-specification distinction in [TEST_SKILLS.md](TEST_SKILLS.md).
- **Architecture Decision Records** (Nygard) — ADR template adopted
  in [PLAN_SKILLS.md](PLAN_SKILLS.md).
- **Keep a Changelog** (Cygan et al.) — changelog format in [DOCS_SKILLS.md](DOCS_SKILLS.md)
  and [RELEASE_SKILLS.md](RELEASE_SKILLS.md).
- **Sigstore, SLSA** — supply-chain integrity in [SECURITY_SKILLS.md](SECURITY_SKILLS.md) and
  [RELEASE_SKILLS.md](RELEASE_SKILLS.md).
- **WCAG 2.2** — accessibility floor in [DESIGN_SKILLS.md](DESIGN_SKILLS.md).
- **All Contributors** — recognition framework in [COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md).
- **Bezos one-way / two-way doors** — reversibility classification
  in [PLAN_SKILLS.md](PLAN_SKILLS.md).
- **Goodhart's Law** — repeatedly invoked across [DATA_SKILLS.md](DATA_SKILLS.md), [OPS_SKILLS.md](OPS_SKILLS.md), [REVIEW_SKILLS.md](REVIEW_SKILLS.md),
  [COMMUNITY_SKILLS.md](COMMUNITY_SKILLS.md) where metric-as-target is the failure mode.

The synthesis — applying these traditions to LLM-agent participation
in the SDLC, with role-specific failure modes and CI-enforced
mechanisms — is the contribution of this suite.

## 10. Open questions

Tracked here rather than silently deferred:

- **Suite-level versioning**: per-doc tracking is the current
  default; whether to add bundled releases (`SKILLS-2026.04`) is
  open.
- **Cross-doc linting**: a tool that validates, for example, that
  every "see PLAN_SKILLS.md §2.4" reference in WRITE actually
  resolves. Useful as the suite grows.
- **CI templates**: the suite describes the gates each doc requires
  but does not yet ship reference CI workflows (`.github/workflows/
  *.yml`) that implement them. A natural follow-up.
- **Translation policy**: if the suite is adopted internationally,
  which translations are official; what freshness is tracked.
- **Alignment with regulatory frameworks** (NIST SSDF, ISO 27001,
  SOC 2): the suite is opinionated about discipline but is not
  itself a compliance framework. Mapping documents may be useful.
- **Conflict resolution between docs**: if a project adopts both
  WRITE_SKILLS.md and DESIGN_SKILLS.md and they have contradictory
  guidance, what governs? Currently: per-project ADR.
- **Update cadence**: how often the suite itself is reviewed for
  drift against industry practice. Quarterly is a reasonable
  default; specific cadence is open.
- **Adoption telemetry**: whether projects adopting the suite
  report which docs they use and how, to inform future revisions.

## 11. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, the structure changes
  incompatibly, or a doc is removed from the suite.
- **MINOR**: a doc is added; navigation guidance changes
  substantively.
- **PATCH**: clarification, typo, link fix, no behavioral change.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial index for the eleven-document SKILLS suite.
- Documents indexed: PLAN, WRITE, REVIEW, TEST, SECURITY, OPS,
  DOCS, DATA, RELEASE, DESIGN, COMMUNITY.
- Cross-cutting topology, project-type-to-subset mapping, and
  onboarding sequences provided.

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
