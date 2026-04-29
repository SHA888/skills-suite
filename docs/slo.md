<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Non-Functional Requirements and Service Level Objectives

> This project is a documentation suite with no production runtime. The NFRs
> below apply to the documentation build pipeline, CI gate, and contributor
> experience. For a project with production services, this document would
> contain latency, availability, and durability SLOs.

## CI gate reliability

- **SLO**: 99% of PRs pass the CI gate on first run (excluding failures caused
  by contributor errors).
- **Measurement**: GitHub Actions dashboard, tracked monthly.
- **Alert threshold**: < 95% pass rate over a 7-day window.

## Local quality gate speed

- **NFR**: Local quality gate (`make check` or equivalent) completes in < 30
  seconds on a modern laptop.
- **Measurement**: `time make check` on a clean checkout.
- **Alert threshold**: > 60 seconds.

## Link freshness

- **NFR**: < 1% of external links in the suite are broken at any time.
- **Measurement**: weekly `lychee` run on `main`.
- **Alert threshold**: > 5% broken links.

## ADR coverage

- **NFR**: 100% of architectural changes (public API, dependency, deployment,
  trust boundary) have a corresponding ADR.
- **Measurement**: manual review at each PR; tracked monthly in `docs/metrics.md`.
- **Alert threshold**: any PR that changes boundaries without an ADR is blocked.

## Spec-to-implementation drift

- **NFR**: 0 drift between spec and implementation for any public surface.
- **Measurement**: schema/type diff in CI (when applicable).
- **Alert threshold**: any detected drift fails the build.

## Falsifiability rate

- **NFR**: 100% of ADRs have a non-trivial falsifying outcome.
- **Measurement**: `adr-tools check` lint in CI.
- **Alert threshold**: any ADR with empty or platitudinous falsifying outcome
  fails the build.

## Measurement methods

| NFR | Tool | Frequency | Owner |
|-----|------|-----------|-------|
| CI gate reliability | GitHub Actions API | Monthly | maintainer |
| Local gate speed | `time` | Per PR | contributor |
| Link freshness | `lychee` | Weekly (CI cron) | maintainer |
| ADR coverage | `adr-tools check` | Per PR | CI |
| Spec drift | Schema/type diff | Per PR | CI |
| Falsifiability | `adr-tools check` | Per PR | CI |
