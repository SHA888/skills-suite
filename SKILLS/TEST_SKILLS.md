<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# TEST_SKILLS.md

> Discipline for **test agents**: LLM agents whose primary job is testing
> existing code, not generating it.
> Status: living document. SemVer applies.
> **Version**: 0.2.0 — supersedes 0.1.0 (which addressed code-generation agents
> that incidentally write tests). See Section 12 for the changelog.

## 0. Purpose

This document encodes the **minimum viable discipline** for letting an LLM
agent participate in a test loop *as a tester*, not as an implementer. The
agent's role here is to interrogate code that already exists — written by a
human, by another agent, or by a mix — and to surface defects, design
adversarial cases, triage failures, measure suite quality, and propose
strengthening. The agent does not own implementation.

This is a different role from the code-generation agent that also writes
tests, and the failure modes are different. The dominant risk is no longer
tautology (writing impl + test in one turn). It is **ratification**: the
agent reads the implementation and writes tests that codify whatever the
code happens to do, including its bugs.

The operating premise carries over unchanged:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — fmt, lint, typecheck, test,
> mutation score, bug-finding rate — that fails the build or the metric
> review when violated. If a rule is not in CI or in a tracked metric,
> it is not a rule. It is a wish.

## 1. Scope

Applies to:

- Rust crates and workspaces.
- Python packages managed with `uv`.
- TypeScript packages managed with `pnpm`.
- Mixed-stack projects where any of the above appear.

Applies to test-agent activities:

- Generating tests from a spec against existing code.
- Executing test suites and triaging failures.
- Investigating flaky tests with reproduction.
- Bisecting regressions.
- Computing and acting on mutation scores.
- Identifying coverage and property gaps.
- Refactoring and deduplicating test suites.
- Characterizing observed behavior for review (never as a substitute for spec).

Does **not** apply to:

- Throwaway scripts with no consumers.
- Notebook exploration before a problem is framed.
- Anything where the cost of being wrong is zero.

## 2. Core principles

### 2.1 The implementation is never the oracle

The contract comes from the spec — types, schema, doctest, requirement,
property, RFC, prior decision recorded in `docs/`. The implementation is
the **subject** of the test, not the source of truth.

If the spec is missing or ambiguous, the agent **reports the gap** and
stops. It does not infer the contract by reading the code, and it does not
invent one. Inferred contracts ratify bugs.

Mechanism: every test PR from the agent must cite a spec source (file path,
line range, RFC section, or issue link). PRs without a spec citation are
rejected by review. For Rust, the doctest *is* a spec citation.

### 2.2 Adversarial stance is the default

The test agent's job is to break the system, not to confirm it works. A test
agent operating on non-trivial code that finds zero defects over a sustained
period is failing silently. The metric is bug-finding rate (Section 8), not
test count.

Concretely, the agent prioritizes:

- Boundary inputs (empty, max, off-by-one, NaN, leap year, DST, unicode
  edge cases, surrogate pairs).
- State combinations the spec permits but typical use avoids.
- Concurrent and ordering hazards where applicable.
- Error paths the implementation handles silently.
- Inputs that exercise every arm of every `match` / `switch` / `if`.

### 2.3 A test that has never been red is not a test

Every new test must be observed failing at least once before merge. Two
acceptable paths:

1. The test surfaces a real defect in the code under test (preferred).
2. The test is run against a deliberately mutated implementation (2–3
   plausible mutations) and goes red for each.

This is the single highest-leverage habit in this document.

Mechanism: agent-authored test PRs include a "negative confirmation"
section in the description, listing either the issue number of the bug
found or the mutations confirmed. Empty sections fail review.

### 2.4 Triage discipline: every failure is classified with evidence

When a test fails, the agent must classify it as exactly one of:

- **Bug in code under test.** File an issue with minimal reproduction.
- **Bug in the test.** Fix the test; the regression goes in a separate
  commit.
- **Environmental flake with identified cause.** Pin the cause (clock skew,
  network, parallelism, fixture order, resource leak); propose a fix.
- **Genuine non-determinism.** Quarantine with a tracking issue and an
  expiry date, plus a reproduction recipe with seed.

The classification must be evidence-backed. "Probably flaky, retrying" is
not a classification. "Retried 5 times, passed 3, failed 2, no pattern
identified" is the start of investigation, not its end.

Mechanism: any commit that adds a retry, skip, or quarantine must reference
an issue containing the classification and evidence. CI fails the build if
any quarantine is older than its expiry date without a renewal note.

### 2.5 Property-based and mutation testing over example accumulation

Carries over from v0.1.0 and is strengthened: for the test agent, this is
not optional. Examples are easy and shallow; properties and mutation kills
are where the agent provides leverage that a human cannot match in the same
time budget.

- Property-based: `proptest` / `quickcheck` (Rust), `hypothesis` (Python),
  `fast-check` (TypeScript).
- Mutation: `cargo-mutants` (Rust), `mutmut` or `cosmic-ray` (Python),
  `stryker` (TypeScript).

Mutation score is a ratchet (Section 8). It only goes up.

### 2.6 Bounded autonomy: git is the HITL layer

The agent may **propose** test changes, quarantines, snapshot updates, and
suite refactors as reviewable diffs. It may not rewrite tests in place as a
side effect of an unrelated task, and it may not auto-update snapshots
silently.

The IDC reference's "Healing Agent" pattern is *inverted* here: silent
self-healing of tests against changed UI/API behavior is exactly the
failure mode this discipline rejects. Healing is a reviewed proposal,
never an autonomous rewrite.

### 2.7 CI is the adversary, not the collaborator

The agent is allowed to iterate locally until CI is green. Reviewers
inspect the **diff, the triage report, and the mutation delta** — not the
agent's reasoning. If green CI lets a regression through, the gap is in
CI, not in the agent.

### 2.8 Every adopted workflow must justify itself with a metric

Every new test-agent workflow you adopt must move a measurable number —
bug-finding rate, mutation score, mean time to triage, flaky-test count,
mean wall-clock to green CI — within one month, or you drop it. Most
agent tooling fails this test quietly.

## 3. The cycle

A single test-agent engagement, end to end:

1. **Receive scope.** Code under test + spec (or explicit "no spec exists,
   write one first" gate). The agent confirms what is in scope and what is
   out, and surfaces any spec gaps before generating tests.
2. **Survey.** Agent identifies untested boundaries, missing properties,
   ambiguous spec clauses, and existing test smells. Output: a written
   survey, not tests yet.
3. **Generate adversarial tests against the spec.** Properties first,
   examples second. Each test cites the spec source it derives from.
4. **Execute.** Run the suite. Observe failures.
5. **Triage** every failure per Section 2.4. Bugs become issues. Test bugs
   become fixes. Flakes become reproductions or quarantines with expiry.
6. **Mutation pass.** Compute mutation score on the changed surface.
   Propose tests for surviving mutants. Mutation kills are commits, not
   suggestions.
7. **Report and merge.** PR includes: spec citations, negative confirmations,
   triage results, mutation delta, and a one-line statement of what the
   agent did *not* cover and why.
8. **Monthly metric review.** Did this engagement move the numbers in
   Section 8? If not, the workflow is decoration; revisit it.

Steps 1, 2, 5, 7, and 8 require human review. Steps 3, 4, and 6 are
agent-led. Step 5 is the highest-leverage step.

## 4. The local quality gate

Identical commands locally and in CI. No drift.

### 4.1 Rust

```bash
cargo fmt --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test --all-features
cargo test --doc
cargo mutants --in-diff origin/main      # on PRs touching src/
cargo semver-checks check-release         # on library crates
```

The agent uses `--in-diff` mutation runs on PRs to keep latency manageable
and full-suite mutation runs on a nightly schedule.

### 4.2 Python (uv)

```bash
uv run ruff format --check
uv run ruff check
uv run mypy .                             # or pyright; pick one
uv run pytest --doctest-modules
uv run pytest --hypothesis-profile=ci
uv run mutmut run --paths-to-mutate src/  # nightly, not per-commit
```

Hypothesis profiles let CI explore more examples than local dev.
Pin seeds for reproducibility (`PYTHONHASHSEED`, `--randomly-seed`).

### 4.3 TypeScript (pnpm)

```bash
pnpm exec biome check .                   # or eslint + prettier; pick one
pnpm exec tsc --noEmit
pnpm test
pnpm exec stryker run                     # nightly, not per-commit
```

Every `any`, `as`, `@ts-expect-error` in test code is a leak site. The
agent must justify each in a comment and link an issue if removal is
non-trivial.

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Generate property tests, example tests, and fuzz harnesses against a
  cited spec.
- Run the local quality gate and iterate on its own output until green.
- Compute mutation scores and propose tests for surviving mutants.
- Bisect regressions and identify the introducing commit.
- Reproduce flakes with minimal cases and recorded seeds.
- Refactor and deduplicate redundant tests, with a diff for review.
- Identify coverage and property gaps and propose closures.
- Generate synthetic fixture data when the generator itself is tested.
- Produce **characterization reports** describing observed behavior,
  clearly labeled as observation, not specification.

### 5.2 Agent is not allowed to

- Treat current behavior as the contract. The implementation is never the
  oracle (Section 2.1).
- Submit characterization tests as specs. Characterizations describe;
  specs prescribe. Conflating the two ratifies bugs.
- Mark a failure as flake without reproduction evidence and a candidate
  cause.
- Add tests that assert implementation details (private state, log message
  text, internal call counts) instead of spec-level outcomes.
- Weaken assertions, increase tolerances, or relax matchers to make a test
  pass against a probable bug.
- Disable lints, type checks, or tests (`#[allow]`, `# type: ignore`,
  `@ts-expect-error`, `it.skip`, `#[ignore]`, `xfail`) without a comment
  naming the reason and a tracking issue with expiry.
- Auto-update snapshots silently. Snapshot diffs are reviewed.
- Quarantine flakes without an expiry and a reproduction recipe.
- Submit volume without per-test rationale: every test must answer "what
  spec clause does this defend?"
- Bump dependency versions as a side effect of an unrelated test task.

### 5.3 Red flags in agent output

Stop-the-line signals during review:

- Test names that restate the function name (`test_add_adds`, `it("works")`).
- Assertions of the form `assert result is not None`,
  `expect(x).toBeTruthy()`, `assert!(result.is_ok())` without checking the
  value.
- Tests that pass on `todo!()`, `pass`, `throw`, or an empty function body.
- Mock-heavy tests across boundaries the project owns; mocks should appear
  only at external-system seams.
- New `#[ignore]` / `it.skip` / `pytest.mark.skip` without linked issue and
  expiry.
- Snapshot files churning in a commit whose stated purpose is unrelated.
- A flurry of low-value example tests with no property tests added.
- "Tests pass" as the entire PR description.
- Triage notes that say "intermittent" or "non-deterministic" without a
  reproduction recipe.

## 6. Test taxonomy and budget

| Tier | Purpose | Tools | Budget |
|------|---------|-------|--------|
| Type / compiler | Make illegal states unrepresentable | Rust types, mypy, tsc | Unlimited; cheapest tier |
| Doctest | Executable spec at the call site | `cargo test --doc`, pytest doctest, tsdoc | One per non-trivial public item |
| Unit (example) | Pin known cases, regressions | `cargo test`, pytest, vitest | Bounded; one per branch worth caring about |
| Property | Cover input space the human cannot enumerate | proptest, hypothesis, fast-check | Required for any function with non-trivial input domain |
| Integration | Real boundaries — DB, network, FS | testcontainers, pytest, vitest | Sparing; expensive |
| Mutation (meta) | Measure suite quality | cargo-mutants, mutmut, stryker | Nightly; gate on score |
| Fuzz | Find inputs no one thought of | `cargo fuzz`, atheris, jazzer.js | Optional; high-leverage on parsers and protocols |
| End-to-end | Full system smoke | playwright, custom harness | Minimum viable count; brittle |

Defaults the test agent enforces:

- Every public function: at least one doctest **or** one property test.
- Every bug fix: a regression test that fails on the unfixed code. No
  exceptions. The agent's PR for the fix must include the failing-then-
  passing transcript.
- Mutation score floor per crate/package: set on first run; never decreases.
- Coverage is a diagnostic, not a target.

## 7. Anti-patterns to refuse

- **Bug ratification.** Writing tests that assert current (potentially
  buggy) behavior as if it were spec. Mitigation: every test cites a spec
  source (Section 2.1).
- **Characterization-as-specification.** Recording observed behavior is
  legitimate; treating that recording as a contract is not. Characterization
  output is labeled and lives outside the test suite or in a clearly named
  `tests/characterization/` directory.
- **Tautological tests.** Test and assertion derived from the same reading
  of the implementation, with no independent spec.
- **Coverage-chasing.** Coverage measures lines executed, not behavior
  verified. A 100%-covered codebase with zero mutation kills is uncovered
  in the only sense that matters.
- **Snapshot sprawl.** Snapshots are useful for serialization formats and
  rendered output. They are not a substitute for behavioral assertions.
- **Mock-heavy unit tests across owned boundaries.** Test the real thing
  when you own both sides. Reserve mocks for external services.
- **Flake tolerance.** Retries until green is not triage; it is concealment.
- **Silent quarantine.** Skips without expiry are debt the project will
  not pay back.
- **Premature healing.** Auto-updating tests to match changed behavior
  hides regressions.
- **Volume submission.** 100 generated tests with no per-test rationale is
  noise. Reviewers cannot validate what the agent cannot justify.
- **Implementation-detail assertions.** Asserting on private state, log
  text, or internal call counts couples tests to the implementation and
  guarantees churn.

## 8. Metrics that matter

Tracked monthly. If a number is not moving, the discipline is decoration.

- **Mutation score** per package. Direction: monotonically non-decreasing.
- **Bug-finding rate**: defects surfaced by the test agent per engagement.
  Direction: > 0 on non-trivial codebases. A sustained zero is a signal,
  not a success.
- **Mean time to triage**: from failure observed to classification recorded.
  Direction: down.
- **Bug-escape rate**: bugs found in production / bugs found in CI.
  Direction: down.
- **Flaky-test count**: tests that have failed and passed on the same
  commit in the last N runs. Direction: zero.
- **Skipped-test age distribution**: oldest `#[ignore]` / `skip` in the
  repo. Direction: bounded by configured expiry.
- **Spec-citation coverage**: percentage of tests that cite a spec source.
  Direction: 100%.

Vanity metrics to ignore: total test count, lines of test code, raw line
coverage percentage, agent token spend per PR.

## 9. Project scaffold checklist

For a repo adopting this discipline:

- [ ] LICENSE chosen and committed.
- [ ] README states the problem and the non-goals.
- [ ] Spec sources identified and linked from CONTRIBUTING.md
      (`docs/spec/`, RFCs, doctests, schemas).
- [ ] Local quality gate (Section 4) runs with one command.
- [ ] CI runs the identical quality gate. No drift.
- [ ] At least one property-based test exists, even if trivial.
- [ ] Mutation testing tool installed; baseline score recorded in
      `docs/test-baseline.md`.
- [ ] Pre-commit hook runs `fmt` and the fastest lint subset.
- [ ] Quarantine policy in place: format, expiry default, renewal procedure.
- [ ] PR template includes: spec citation, negative confirmation, triage
      notes, mutation delta, "what I did not cover and why".
- [ ] Rust only: `cargo install cargo-skill` documented in CONTRIBUTING.
- [ ] Rust libraries: `cargo-semver-checks` wired into release workflow.
- [ ] CONTRIBUTING.md links to this document and names which sections apply.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism is
  dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired in;
  the agent role addressed by the document changes.
- **PATCH**: clarification, typo, example fix, no behavioral change.

Surgical edits only; verbatim of unchanged sections preserved across versions.

## 11. Open questions

- Threshold policy for mutation-score regressions: hard fail vs. warn vs.
  per-package configurable.
- Whether characterization reports belong in the repo (as
  `tests/characterization/`, fenced from the spec-driven suite) or in a
  separate artifact.
- How aggressive the agent should be in proposing test deletions during
  refactor passes (high false-positive risk).
- Whether to require property tests on private functions or only on the
  public API.
- Standard format for the "what I did not cover and why" section in PRs.
- When, if ever, to permit agent-authored snapshot updates without human
  review of the snapshot diff itself. Current default: never.

Resolve per project; record the choice in that project's CONTRIBUTING.md;
revisit at the monthly metric review.

## 12. Changelog

### 0.2.0 — 2026-04-29

- **MINOR (breaking by intent).** Document scope shifted from
  code-generation agents that incidentally write tests (v0.1.0) to test
  agents whose primary role is testing existing code.
- Added Section 2.1 (implementation is never the oracle) — addresses the
  ratification failure mode that does not arise for code-generation agents.
- Added Section 2.2 (adversarial stance) — bug-finding rate becomes a
  first-class metric.
- Added Section 2.4 (triage discipline) — formalizes failure classification
  with evidence requirements.
- Section 3 (cycle) restructured around receive → survey → generate →
  execute → triage → mutation → report.
- Section 5 (interaction protocol) rewritten: new allow/deny lists for the
  test-agent role; characterization-vs-spec distinction added.
- Section 7 (anti-patterns) expanded with bug ratification,
  characterization-as-spec, volume submission, and implementation-detail
  assertions.
- Section 8 (metrics) added bug-finding rate, mean time to triage, and
  spec-citation coverage.
- Section 9 (scaffold) adds spec-source identification, quarantine policy,
  and PR template requirements.
- Section 11 (open questions) refreshed.

### 0.1.0 — initial draft

- Targeted code-generation agents that also write tests. Superseded.

---

**Version**: 0.2.0
**Last reviewed**: 2026-04-29
