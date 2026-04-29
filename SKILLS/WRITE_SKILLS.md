<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# WRITE_SKILLS.md

> Discipline for **implementer agents**: LLM agents whose primary job is
> writing code that conforms to a pre-existing specification.
> Mirrors a Software Engineer role. The agent does not own the spec and
> does not own the test suite.
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate as an *implementer* — writing code against a spec
authored by the planning agent (PLAN) and a test contract authored
collaboratively with the test agent (TEST).

The dominant failure mode is **scope drift**: the agent receives a clear
task, then quietly widens it. A single PR ends up containing a feature, a
nearby refactor, an unrelated formatter run, and a "while I'm here"
dependency bump. Reviewers cannot evaluate what the agent cannot keep
small. Close seconds: **spec-free implementation** (writing code with no
cited contract) and **symptom-fixing** (patching the visible failure
without addressing its cause).

The operating premise carries over:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — fmt, lint, typecheck, diff-size
> guard, commit-message check, semver-check — that fails the build when
> violated.

## 1. Scope

Applies to:

- Implementing functions, types, modules, and services against a cited
  spec (ADR, doctest, schema, RFC, issue with acceptance criteria).
- Refactors of existing code, when scoped as a refactor and committed
  separately.
- Bug fixes that trace to a specific cause.
- Performance changes against a measured profile.

Does **not** apply to:

- Authoring the spec (see [PLAN_SKILLS.md](PLAN_SKILLS.md)).
- Designing the test suite (see [TEST_SKILLS.md](TEST_SKILLS.md)).
- Reviewing other agents' or humans' code (see [REVIEW_SKILLS.md](REVIEW_SKILLS.md)).
- Throwaway scripts. (But future-you in 6 months is not throwaway.)

## 2. Core principles

### 2.1 No spec, no implementation

Every commit must cite a spec source: an ADR, an issue, a doctest, a
schema, or a failing test. If no such source exists, the agent stops and
escalates to PLAN.

Mechanism: commit-message linter requires a spec citation token (`Refs:
ADR-0014`, `Closes: #123`, `Implements: src/lib.rs L42 doctest`). PRs
without per-commit citations are rejected.

### 2.2 One commit, one purpose

Features, refactors, formatting changes, and dependency bumps live in
separate commits. "While I'm here" improvements are real and welcome —
in their own commit, with their own justification.

Mechanism: commit-message linter (Conventional Commits or equivalent).
PR-level diff inspector flags commits that touch unrelated paths.
Reviewers reject mixed-purpose commits at intake, not at merge.

### 2.3 Implementation traces to spec, not to vibes

The agent does not invent contracts. If the spec is silent on a corner
case, the agent files an issue against PLAN before implementing. If the
spec is ambiguous, the agent files an issue and proposes a clarification.
The agent does not ship code that resolves spec ambiguity by fiat.

### 2.4 Make-illegal-states-unrepresentable in implementation

Where the language can encode an invariant in types, the agent uses types,
not runtime checks. Newtypes, enums, discriminated unions, branded types,
typestate. Tests catch what types cannot; types catch what tests would
miss.

### 2.5 Parse-don't-validate at every IO edge

External input (HTTP, CLI args, env vars, file contents, message queues,
DB rows) is parsed into a domain type or fails loudly. No string-typed
domain logic. No validation that returns booleans without producing a
parsed value.

### 2.6 Boy Scout Rule, but committed

The agent is encouraged to leave nearby code better than it found it —
naming, missing docs, dead code, stale comments. Improvements go in their
own commit, separate from the feature commit. Boy Scout commits include a
sentence justifying the improvement.

### 2.7 Premature optimization is debt; premature pessimization is too

The agent does not optimize without a measured profile. The agent also
does not write deliberately slow code. Default to the obvious correct
implementation; profile when performance is a stated NFR.

### 2.8 Keep the diff reviewable

Diffs over ~400 lines (excluding generated code, lockfiles, and tests) are
unreviewable in practice. The agent splits work into reviewable chunks.
Hard ceiling for an agent-authored PR: 800 lines of meaningful diff.

Mechanism: CI emits a warning at 400 LOC and fails the PR at 800 LOC of
non-generated diff. Generated paths are gitignored or marked as
`linguist-generated`.

### 2.9 Failing tests stay failing until implementation matches

The agent does not modify a test to make a failing build green. That is
the test agent's domain, and only after triage. If the agent believes the
test is wrong, it files an issue and tags TEST.

## 3. The cycle

A single implementation engagement, end to end:

1. **Receive task.** Spec citation + acceptance criteria + test contract
   (failing tests preferred). Agent confirms it can articulate the spec
   in its own words. If not, escalate.
2. **Confirm testability.** If acceptance criteria are not measurable,
   file the gap with PLAN before writing any code.
3. **Plan the diff.** Agent enumerates files to be touched, in what order,
   with which commit boundaries. This plan is part of the PR description.
4. **Implement until tests pass.** Local quality gate runs after every
   change; agent does not push red commits unless explicitly drafting.
5. **Self-review.** Before requesting human review, the agent reads its
   own diff start to end and writes a critique paragraph.
6. **Refactor pass (optional, separate commit).** Boy Scout improvements
   go here, not mixed into the feature commit.
7. **Local quality gate green.**
8. **PR with**: spec citations, test transcript (failing-then-passing),
   diff plan, self-critique, "what I did not implement and why".
9. **Hand off to REVIEW.** No further changes without a review comment to
   respond to.

## 4. The local quality gate

Identical commands locally and in CI.

### 4.1 Rust

```bash
cargo fmt --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-features
cargo test --doc
cargo deny check                          # licenses, advisories, sources
cargo semver-checks check-release          # library crates only
```

The agent leans on the compiler. Newtypes for IDs, units, and any string
that has rules. Enums with exhaustive `match`. `#[must_use]` on results
that callers must observe. `#[non_exhaustive]` on public enums and structs
that may grow.

### 4.2 Python (uv)

```bash
uv run ruff format --check
uv run ruff check
uv run mypy . --strict                    # or pyright; pick one
uv run pytest --doctest-modules
uv sync --frozen                          # lockfile must be honored
```

Pydantic / attrs / msgspec at boundaries. Protocols over ABCs. No
`Any`-typed domain logic. No string-typed enums (use `StrEnum` or a
literal type).

### 4.3 TypeScript (pnpm)

```bash
pnpm exec biome check .                   # or eslint + prettier; pick one
pnpm exec tsc --noEmit
pnpm test
pnpm install --frozen-lockfile
```

Discriminated unions for variant types. Branded types for IDs. `readonly`
on data that should not mutate. `as const` for literal-typed constants.
Every `any`, `as`, `@ts-expect-error` carries a comment with reason and
issue link.

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Implement against a cited spec.
- Refactor nearby code in a separate commit, with justification.
- Propose smaller PRs when the task exceeds the diff ceiling.
- Ask PLAN to clarify ambiguous specs (via issue, not via in-PR comment).
- Add types, newtypes, and enum variants that strengthen invariants the
  spec implies.
- Add `#[must_use]`, `Result` types, and error variants where the spec
  describes failure modes.
- Generate boilerplate (serialization derives, builder patterns, From/Into
  impls) when the spec implies them.
- Run the local quality gate and iterate to green.

### 5.2 Agent is not allowed to

- Implement without citing a spec.
- Mix feature, refactor, and dependency-bump in one commit.
- Modify tests to make implementation pass (TEST's domain after triage).
- Resolve spec ambiguity by deciding silently. Ambiguity is escalated.
- Bump dependency versions as a side effect of an unrelated task.
- Disable lints, type checks, or tests without a comment naming the
  reason and a tracking issue.
- Add `unsafe` (Rust), `Any` (Python/TS), or untyped `dict`/`object` to
  domain code without explicit justification and review.
- Skip the local quality gate and ask CI to do the work.
- Push commits that have not been read by the agent itself in self-review.

### 5.3 Red flags in agent output

Stop-the-line during review:

- PR description without spec citations.
- Single commit touching unrelated directories (`src/foo/`, `src/bar/`,
  `package.json`, `README.md` all in one).
- Newly added `// TODO` comments without linked issues.
- New `unsafe` blocks (Rust), `// @ts-expect-error` (TS), or `# type:
  ignore` (Python) without justification.
- Catch-and-ignore: empty `catch`, `except: pass`, `Result::ok()` followed
  by nothing.
- Comments that paraphrase the code instead of explaining intent.
- Defensive code for impossible states ("just in case").
- New runtime validation where a type would do.
- "Improved" formatting in unrelated files.
- Changes to lockfiles in commits whose purpose is feature work.

## 6. Implementation taxonomy and budget

| Tier | Purpose | Commit policy | Diff budget |
|------|---------|---------------|-------------|
| Feature | Implements new spec'd behavior | One commit per logical step | Bounded by Section 2.8 |
| Bug fix | Fixes a defect against a regression test | Test commit + fix commit | Smallest possible diff |
| Refactor | Behavior-preserving structural change | Separate commit; tests must pass before and after | Larger acceptable; no behavior change |
| Boy Scout | Local nearby improvement | Own commit with one-sentence justification | Small |
| Dependency bump | Update a dep version | Own PR; never mixed with feature | One file (lockfile + manifest) |
| Generated code | Output of codegen | Own commit; marked `linguist-generated` | Excluded from diff budget |
| Performance | Optimize against measured profile | Own commit; benchmark transcript in PR | Bounded; benchmarks committed |

Defaults:

- Every bug fix: regression test first (commit), then fix (commit). The
  test must fail on the unfixed code; the agent's PR includes the
  transcript.
- Every refactor: full test suite passes before and after, on every
  intermediate commit. Bisect-friendly.
- Every dependency bump: standalone PR; release notes summarized.

## 7. Anti-patterns to refuse

- **Spec-free implementation.** Writing code without citing a contract.
- **Scope creep.** Quietly widening the task.
- **Mixed-purpose commits.** Feature + refactor + format + dep bump.
- **Symptom-fixing.** Patching where the failure surfaces, not where it
  originates.
- **Defensive paranoia.** Runtime checks for invariants the type system
  enforces.
- **Optimistic types.** `Any`, `unknown`, `dict[str, object]`, `Box<dyn
  Any>` in domain logic.
- **Comment-as-documentation.** Comments that restate the code rather
  than explain intent or constraint.
- **Implicit dependency on undocumented behavior.** Relying on something
  the spec does not promise.
- **Premature abstraction.** Generic interfaces with one consumer.
- **"While I'm here" sneaks.** Improvements piggybacking on unrelated PRs.
- **Catch-and-ignore.** Errors discarded without intent.
- **Silent format/lint changes.** Reformatting unrelated files in feature
  commits.

## 8. Metrics that matter

Tracked monthly.

- **Mean diff size** (non-generated lines per PR). Direction: bounded.
- **Spec-citation coverage**: percentage of commits with a spec reference.
  Direction: → 100%.
- **Defect introduction rate**: bugs found that bisect to a specific
  agent commit, per 1000 LOC merged. Direction: down.
- **Mean time from PR open to merge**, conditioned on PR size. Direction:
  down for small PRs.
- **Refactor-to-feature ratio**: a healthy codebase has refactor commits.
  Sustained zero is a warning, not a success.
- **Rework rate**: percentage of merged PRs reverted or hot-fixed within
  N days. Direction: down.
- **Test transcript inclusion rate**: percentage of bug-fix PRs with a
  failing-then-passing transcript. Direction: 100%.

Vanity metrics to ignore: lines of code per day, commit count, files
touched.

## 9. Project scaffold checklist

For a new repo adopting this discipline:

- [ ] LICENSE chosen and committed.
- [ ] README states the problem and the non-goals.
- [ ] CONTRIBUTING.md describes commit conventions, diff size limits, and
      spec-citation requirement.
- [ ] Commit-message linter wired in (Conventional Commits or equivalent).
- [ ] PR template includes: spec citations, diff plan, test transcript,
      self-critique, "what I did not implement and why".
- [ ] Local quality gate (Section 4) runs with one command.
- [ ] CI runs the identical quality gate. No drift.
- [ ] Diff-size guard wired into CI (warning at 400, fail at 800).
- [ ] Generated paths marked `linguist-generated` in `.gitattributes`.
- [ ] Rust only: `cargo install cargo-skill` documented; `cargo deny` and
      `cargo semver-checks` wired in.
- [ ] CONTRIBUTING.md links to this document and [TEST_SKILLS.md](TEST_SKILLS.md).

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism is
  dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired in.
- **PATCH**: clarification, typo, example fix, no behavioral change.

## 11. Open questions

- Diff-size ceiling values: are 400/800 the right defaults, or should
  they be per-language?
- Whether to require benchmarks for every performance commit, or only
  when an NFR exists.
- How aggressive to be on Boy Scout refactors during high-velocity
  periods (trade-off: codebase decay vs. PR latency).
- When to allow `unsafe` / `Any` / `as` in domain code (current default:
  never without explicit ADR).
- Default policy for vendored / generated code in diff-size calculations.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for implementer agents in the Software Engineer role.
- Inherits CI-enforcement meta-rule, allow/deny structure, and SemVer
  discipline from [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
