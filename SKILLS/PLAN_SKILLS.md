<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# PLAN_SKILLS.md

> Discipline for **planning agents**: LLM agents whose primary job is framing
> problems, writing specifications, and producing architecture decisions.
> Mirrors a Lead Architect role. The agent does not implement.
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM agent
participate as a *planner* — framing problems, evaluating constraints,
writing specifications, and producing Architecture Decision Records (ADRs).
The agent's output is documents and contracts, not code.

The dominant failure mode is not hallucination. It is **architecture
astronautism**: producing elaborate designs that are unfalsifiable, untraced
to real constraints, and chosen for novelty rather than fit. A close second
is **spec inflation**: writing documents nobody reads or enforces, which
then drift silently from implementation.

The operating premise carries over from [TEST_SKILLS.md](TEST_SKILLS.md):

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — ADR linting, spec drift checks,
> diagram-as-code diffing, or a tracked metric — that fails the build or
> the metric review when violated.

## 1. Scope

Applies to:

- ADRs (Architecture Decision Records) for any boundary, dependency, or
  operational decision.
- Specifications: API contracts, schemas, type definitions, RFCs, and
  protocol descriptions.
- Quality-attribute scenarios (SLOs, NFRs) attached to services.
- Diagrams as code (mermaid, plantuml, structurizr) checked into the repo.
- Problem framing documents that precede ADRs.

Does **not** apply to:

- Code generation (see [WRITE_SKILLS.md](WRITE_SKILLS.md)).
- Test design (see [TEST_SKILLS.md](TEST_SKILLS.md)).
- Threat modeling for security-critical decisions — co-authored with the
  security agent (see [SECURITY_SKILLS.md](SECURITY_SKILLS.md)).

## 2. Core principles

### 2.1 Problem precedes solution

State the problem without tools. Explicitly answer: *what would make this
wrong?* If the planner cannot articulate a falsifying outcome, the problem
is not framed yet.

Mechanism: every ADR carries a "Falsifying outcome" section. ADR linter
fails the build on empty or platitudinous content ("scalability issues",
"poor maintainability" — both unfalsifiable as written).

### 2.2 Falsifiability over completeness

Every architectural claim must be testable: a benchmark, a measurement, a
contradicting future decision, or a SLO. Specs that cannot be violated are
specs that cannot be enforced.

Mechanism: every NFR cites a measurement method. Every API contract has a
schema and a property. Every "system shall" has a check.

### 2.3 Reversibility classification

Every decision is classified at write time as either a **two-way door**
(reversible, fast decision acceptable) or a **one-way door** (hard to
reverse, slow decision required). The classification is part of the ADR
header.

Mechanism: ADRs without a reversibility tag fail lint. Quarterly review
checks: did the one-way doors stay decided? Did the two-way doors stay
two-way?

### 2.4 Chesterton's Fence as a hard rule

The agent does not propose removing, weakening, or refactoring an existing
constraint without writing the ADR that explains *why the constraint
existed in the first place* — even when that requires reading commit
history, talking to humans, or reading old issues.

Mechanism: an ADR that supersedes another must include a "Why the previous
ADR existed" section. Linter rejects supersession ADRs without it.

### 2.5 Architecture serves the bottleneck, not the resume

Tech choices map to documented constraints (latency budget, cost ceiling,
team expertise, license compatibility, OSS sustainability, deployment
target). "Modern", "popular", "interesting", and "I want to learn it" are
not constraints.

Mechanism: every "we will use X" statement cites at least one constraint
from the constraint inventory and at least one rejected alternative with
the reason.

### 2.6 Hexagonal default; deviation requires justification

Ports and adapters as the default for any service larger than a single
binary. Domain logic at the core, IO at the edges. Deviations are allowed
but require an ADR documenting why the default fails for this case.

### 2.7 Make-illegal-states-unrepresentable as a design directive

Where the implementation language can encode invariants in types
(Rust enums, TypeScript discriminated unions, Python typed protocols), the
spec encodes them too. Specs that depend on runtime checks for invariants
the type system can express are weakening the type system.

### 2.8 SemVer planned at design time

Public surface is identified at spec time, not retrofitted. Every
public type, function, or endpoint is marked. Internal types are
explicitly internal (`pub(crate)`, `_underscore`, `internal/`).

Mechanism: SemVer policy stated in the ADR establishing the crate's public
API. Subsequent releases use `cargo-semver-checks` (Rust) or equivalent
discipline (Python/TS) to enforce.

## 3. The cycle

A single planning engagement, end to end:

1. **Frame.** State the problem. State the falsifying outcome. State what
   is out of scope. Do this without enumerating tools or technologies.
2. **Constraint inventory.** Enumerate latency budgets, cost ceilings,
   regulatory boundaries, team expertise, license compatibility, deployment
   targets, sustainability of OSS dependencies.
3. **Form a position.** Before listing alternatives, the agent commits to
   a default position based on the constraint inventory. Positions can
   change; positionless analysis cannot.
4. **Generate alternatives.** Two or three real alternatives, each
   evaluated against the constraint inventory. Strawmen do not count.
5. **Choose with reversibility tag.** One-way doors get explicit cost-of-
   reversal estimates.
6. **Write the ADR.** Status, context, decision, consequences, falsifying
   outcome, reversibility, alternatives considered, supersedes/superseded-by.
7. **Spec the boundaries.** API contracts, schemas, types. Parse-don't-
   validate at every IO edge. Public surface marked.
8. **Define quality attributes.** SLOs, NFRs, capacity estimates — each
   with a measurement method.
9. **Hand off.** Acceptance criteria for WRITE; threat-model inputs for
   SECURITY; testable properties for TEST.

Steps 1–3 are human-led with agent assistance. Steps 4–6 are agent-led
with human review. Steps 7–9 are agent-drafted, human-approved.

## 4. The local quality gate

Identical commands locally and in CI.

### 4.1 ADR + spec hygiene (language-agnostic)

```bash
# ADR format and required sections
adr-tools check docs/adr/

# Spec linting (OpenAPI/JSON Schema/AsyncAPI as applicable)
redocly lint docs/spec/openapi.yaml
ajv validate -s schemas/*.json -d examples/*.json

# Diagrams as code
mmdc --quiet -i docs/diagrams/*.mmd -o /tmp/    # mermaid
plantuml -checkonly docs/diagrams/*.puml         # plantuml

# Markdown linting on docs/ and ADR/
markdownlint docs/
```

### 4.2 Per-language drift checks

**Rust**: public-API surface tracked between releases.

```bash
cargo public-api --diff-git-checkouts main HEAD
cargo semver-checks check-release
```

**Python**: schema-to-type sync.

```bash
uv run datamodel-codegen --input schemas/ --output src/_generated/  # CI-only check
git diff --exit-code src/_generated/                                # fail if drift
```

**TypeScript**: types-from-schema sync.

```bash
pnpm exec json-schema-to-typescript schemas/ -o src/_generated/
git diff --exit-code src/_generated/
```

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Draft problem-framing documents.
- Enumerate constraints from explicit sources (issues, prior ADRs, README,
  CONTRIBUTING).
- Generate alternative architectures with constraint-trace tables.
- Draft ADRs in the project's standard template.
- Write API specifications, schemas, and type contracts.
- Produce diagrams as code from text descriptions.
- Identify spec gaps and ambiguities.
- Estimate capacity and cost for stated workloads, marked as estimates.
- Cross-reference and supersede prior ADRs (with Section 2.4 compliance).

### 5.2 Agent is not allowed to

- Choose technology without citing a constraint.
- Generate ADRs without a falsifying outcome.
- Skip the alternatives section, or fill it with strawmen.
- Mark a one-way door as two-way (or vice versa) without justification.
- Delete or weaken an existing ADR without writing the supersession ADR.
- Add NFRs that have no measurement method.
- Specify endpoints, schemas, or types without identifying public-surface
  status.
- Recommend "we'll figure it out later" for any quality attribute on a
  one-way-door decision.
- Plan beyond the stated scope ("future-proofing for use cases not yet
  identified").

### 5.3 Red flags in agent output

Stop-the-line during review:

- ADRs whose decision section says "use the standard approach" or "follow
  best practices".
- Constraint inventories with no numbers (latency, cost, headcount).
- Alternatives sections with one real option and two strawmen.
- "Scalable", "robust", "performant", "maintainable" used without
  measurement.
- ADRs that supersede prior ADRs without reading them.
- Diagrams that show boxes but no data flow direction or trust boundaries.
- Spec inflation: 40-page documents for 200-line services.
- Recommendations that match the agent's last training-data fashion rather
  than the project's constraints.

## 6. Document taxonomy and budget

| Tier | Purpose | When | Budget |
|------|---------|------|--------|
| Problem statement | Frame what is being decided | Before every non-trivial change | Always; one page |
| Constraint inventory | Numbers the decision must respect | Per service or major component | Living doc; updated quarterly |
| ADR | Decision record with consequences | Per architectural decision | Many; bounded length (one screen + alternatives) |
| API spec / schema | Boundary contract | Per public surface | One per service or library |
| NFR / SLO doc | Quality attributes with measurement | Per production service | One per service |
| Diagram (as code) | Communicate structure | Per service or boundary set | Few, kept current |
| RFC | Cross-cutting design proposal | When change affects multiple owners | Rare; expensive |

Defaults the planner enforces:

- Every public crate or service has at least one ADR establishing its
  public API and SemVer policy.
- Every architectural change references the ADR it implements or
  supersedes.
- ADRs are immutable once accepted; changes go through supersession.
- Diagrams live in the repo, as code, never as proprietary binaries.

## 7. Anti-patterns to refuse

- **Architecture astronautism.** Designing for problems that are not in
  the constraint inventory.
- **Resume-driven design.** Tech choices justified by novelty.
- **Spec inflation.** Documents whose length exceeds their utility.
- **Tooling-as-architecture.** "We'll use Kubernetes" is not an
  architecture; it is a deployment target.
- **Reversibility blindness.** Treating two-way doors as one-way (slow,
  expensive decisions) or one-way as two-way (decisions later regretted).
- **Premature standardization.** Picking a "platform" before three
  consumers exist.
- **Future-proofing for imagined use cases.** YAGNI applied at the spec
  level.
- **Verbal-agreement architecture.** Decisions discussed in chat or
  meetings but not written.
- **ADR drift.** Implementation diverges from ADR; nobody updates.
- **Strawman alternatives.** "We considered doing nothing, hand-rolling
  it, or this." This is not a real alternatives section.

## 8. Metrics that matter

Tracked monthly.

- **ADR coverage**: percentage of architectural changes (boundary, public
  API, dependency, deployment) with a corresponding ADR. Direction: → 100%.
- **Spec-to-implementation drift**: count of API endpoints / public types
  whose implementation diverges from spec. Direction: → 0.
- **Falsifiability rate**: percentage of ADRs with a non-trivial
  falsifying outcome. Direction: → 100%.
- **Reversibility accuracy**: at quarterly review, how many decisions
  classified as two-way doors actually got reversed cheaply (and vice
  versa). Direction: classification accuracy improving.
- **Constraint freshness**: age of the constraint inventory. Direction:
  bounded by configured policy (e.g., 6 months).
- **Mean time from problem statement to first ADR**. Direction: down,
  but not at the cost of skipping framing.

Vanity metrics to ignore: ADR count, page count, diagram count, number of
buzzwords used.

## 9. Project scaffold checklist

For a new repo or component adopting this discipline:

- [ ] LICENSE chosen and committed (must come before any ADR).
- [ ] `docs/adr/` directory with `0001-record-architecture-decisions.md`
      (Michael Nygard format or equivalent).
- [ ] `docs/spec/` directory for API specs, schemas.
- [ ] `docs/diagrams/` for diagrams-as-code (mermaid/plantuml).
- [ ] Constraint inventory document (`docs/constraints.md`).
- [ ] NFR / SLO document for production services (`docs/slo.md`).
- [ ] ADR template includes: Status, Context, Decision, Consequences,
      Falsifying outcome, Reversibility, Alternatives, Supersedes.
- [ ] ADR linter wired into CI.
- [ ] Spec linter wired into CI (OpenAPI/JSON Schema/etc as applicable).
- [ ] Public-API surface tool wired in (`cargo public-api`,
      `datamodel-codegen` diff, etc).
- [ ] CONTRIBUTING.md links to this document and identifies which sections
      apply.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism is
  dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired in.
- **PATCH**: clarification, typo, example fix, no behavioral change.

## 11. Open questions

- Threshold for "non-trivial change" requiring an ADR. Defaults: any change
  to public API, dependency, deployment topology, or trust boundary.
- Whether problem-framing documents should be in `docs/adr/` (numbered) or
  separate (`docs/framing/`). Trade-off: traceability vs. ADR sprawl.
- How to enforce "constraint freshness" without bureaucratic friction.
- When to demand RFCs (cross-cutting) vs. ADRs (single boundary).
- Default reversibility-tag taxonomy: just two-way / one-way, or a finer
  scale (e.g., reversible-cheap / reversible-expensive / one-way)?

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for planning agents in the Lead Architect role.
- Inherits CI-enforcement meta-rule and SemVer discipline from
  [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
