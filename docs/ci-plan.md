<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# CI Pipeline Design

> **Status: Design Only — Not Yet Implemented**
>
> This document specifies a future CI pipeline. The gates described here
> **do not currently run in CI**. See `.github/workflows/ci.yml` for the
> current implementation (markdownlint, link check, SPDX headers only).
>
> Tracking: Issue to be created for implementation of ADR lint,
> spec validation, diagram render, and diff-size guard stages.

This document specifies the CI pipeline that enforces [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md)
discipline in the skills-suite repository. It is a design artifact; the
actual `.github/workflows/*.yml` files are out of scope for this plan and
will be implemented in a follow-up task.

## Scope

Applies to every PR touching `docs/`, `*.md`, or CI configuration.
Does not apply to: repository meta-files (CODEOWNERS, .gitignore), releases,
or translation-only PRs (when translation policy exists).

## Pipeline stages

### Stage 1: Markdown hygiene

```bash
markdownlint-cli2 "**/*.md"
```

- Enforces consistent Markdown formatting across all docs.
- Fails on trailing whitespace, missing newline at EOF, inconsistent heading
  levels.
- Runs on every PR.

### Stage 2: Link freshness

```bash
lychee --no-progress "**/*.md"
```

- Checks all external links in Markdown files.
- Fails if any link returns 404 or permanent redirect.
- Weekly cron job on `main` in addition to PR gate.

### Stage 3: ADR linting

```bash
adr-tools check docs/adr/
```

- Validates that every ADR in `docs/adr/` (except `template.md`) contains
  required sections: Status, Context, Decision, Consequences, Falsifying outcome,
  Reversibility, Alternatives considered, Supersedes.
- Fails on missing sections or empty platitudes in Falsifying outcome
  ("scalability issues", "poor maintainability").
- Fails if an ADR lacks a reversibility tag.
- Fails if a supersession ADR does not include a "Why the previous ADR
  existed" section (Chesterton's Fence, [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md) §2.4).

**Note:** `adr-tools` is a placeholder for a custom linter or a configured
Markdown parser. The specific tool is TBD; the behavior is specified.

### Stage 4: Spec validation (conditional)

```bash
redocly lint docs/spec/openapi.yaml   # if openapi.yaml changed
ajv validate -s docs/spec/schemas/*.json -d docs/spec/examples/*.json
```

- Runs only when files in `docs/spec/` are modified.
- Validates OpenAPI schema, JSON Schema examples.

### Stage 5: Diagram rendering (conditional)

```bash
mmdc --quiet -i docs/diagrams/*.mmd -o /tmp/
plantuml -checkonly docs/diagrams/*.puml
```

- Runs only when files in `docs/diagrams/` are modified.
- Verifies that all mermaid and plantuml files render without syntax errors.

### Stage 6: Diff-size guard

```bash
# Pseudocode
diff_lines = git diff --stat | grep -v "lockfile\|generated"
if diff_lines > 800:
    fail("Diff exceeds 800-line ceiling")
if diff_lines > 400:
    warn("Diff exceeds 400-line warning threshold")
```

- Per [SKILLS/WRITE_SKILLS.md](../SKILLS/WRITE_SKILLS.md) §2.8.
- Fails the PR at 800 lines of non-generated diff; warns at 400.
- Generated paths are excluded based on `.gitattributes` `linguist-generated`
  markers or a configured exclusion list.

## Metrics collection

After each successful CI run on `main`, the pipeline appends a row to
`docs/metrics.md` (or a separate metrics database, TBD):

| Timestamp | PR | ADR coverage | Falsifiability rate | Spec drift | Link freshness |
|---|---|---|---|---|---|
| 2026-04-30 | #N | % | % | count | % |

**Metrics tracked (per [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md) §8):**

- **ADR coverage**: percentage of PRs that touch boundaries and include an ADR.
  Measured by label or commit-message keyword. Direction: → 100%.
- **Falsifiability rate**: percentage of ADRs passing the "non-trivial
  falsifying outcome" lint. Direction: → 100%.
- **Spec-to-implementation drift**: count of endpoints/types diverging from spec.
  For this repo: count of OpenAPI schema mismatches. Direction: → 0.
- **Reversibility accuracy**: quarterly manual review (cannot be automated
  without observing actual reversals). Direction: classification accuracy improving.
- **Constraint freshness**: age of `docs/constraints.md` last-updated date.
  Direction: < 6 months.
- **Mean time from problem statement to first ADR**: PR time from opening to
  ADR commit. Direction: down.

## Workflow outline (GitHub Actions)

```yaml
name: CI
on:
  pull_request:
    branches: [main]
  push:
    branches: [main]
  schedule:
    - cron: '0 0 * * 1'  # Weekly link check

jobs:
  markdown-lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm install -g markdownlint-cli2
      - run: markdownlint-cli2 "**/*.md"

  link-check:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: lycheeverse/lychee-action@v1
        with:
          args: --no-progress "**/*.md"

  adr-lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/adr-lint.sh docs/adr/   # TBD

  spec-validate:
    if: ${{ contains(github.event.pull_request.changed_files, 'docs/spec/') }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm install -g @redocly/cli
      - run: redocly lint docs/spec/openapi.yaml

  diagram-render:
    if: ${{ contains(github.event.pull_request.changed_files, 'docs/diagrams/') }}
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: npm install -g @mermaid-js/mermaid-cli
      - run: mmdc --quiet -i docs/diagrams/*.mmd -o /tmp/

  diff-size:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: ./scripts/diff-size-guard.sh 400 800
```

## Metrics automation

Per [SKILLS/PLAN_SKILLS.md](../SKILLS/PLAN_SKILLS.md) §8, metrics are tracked monthly. Automation per metric:

| Metric | Collection method | CI integration |
|--------|-------------------|----------------|
| ADR coverage | PR label parsing (`adr-required`, `adr-present`) | Monthly job appends to `docs/metrics.md` |
| Falsifiability rate | `adr-tools check --json` output parsing | Per-PR check; monthly aggregation |
| Spec drift | `redocly lint` + `ajv validate` exit codes | Per-PR check; monthly summary |
| Link freshness | `lychee --format json` weekly run | Weekly cron; monthly aggregation |
| Constraint freshness | `git log -1 --format=%ct docs/constraints.md` vs current date | Monthly job calculates days since last update |
| Mean time to ADR | GitHub API PR timeline analysis (`created_at` to first ADR commit) | Monthly job via `gh pr list` query |

**Status**: Partially automated. The per-PR checks (falsifiability, spec drift)
are wired; the monthly aggregation is manual pending a maintainer script.

## Open questions

- The `adr-tools` equivalent for this repo: write a Python script, use an
  existing npm package, or integrate into the markdownlint pipeline?
- Metrics storage: `docs/metrics.md` (git-tracked) vs. GitHub Issues with
  labels vs. a lightweight database?
- Diff-size guard: use an existing GitHub Action or a shell script?
- Should the weekly `lychee` cron run on `main` or on a dedicated branch?

## Falsifying outcome

This CI design is wrong if:

- CI passes on a PR that adds an ADR without a falsifying outcome.
- CI passes on a PR that changes deployment topology without an ADR.
- CI runtime exceeds the 2-minute ceiling defined in `docs/constraints.md`.
- Metrics are not collected or are ignored for 3 consecutive months.
