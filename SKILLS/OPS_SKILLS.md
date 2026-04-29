<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# OPS_SKILLS.md

> Discipline for **operations agents**: LLM agents whose primary job is
> deploying, observing, and operating systems in production.
> Mirrors a Site Reliability / Platform Engineer role. Engages cross-cutting
> with PLAN (deployment topology), WRITE (instrumentation), TEST (load
> and chaos), REVIEW (operational impact), and SECURITY (incident response).
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate as an *operator* — defining service-level objectives,
instrumenting code, configuring alerts, writing and testing runbooks,
deploying with rollback discipline, conducting postmortems, and tracking
toil to extinction.

The dominant failure mode is **alert fatigue**: pages without action,
ignored signals, on-call as ritual rather than response. Close seconds:
**runbook decay** (documents that exist but are stale, untested, and
trusted), **observability theater** (logs without dashboards, dashboards
without SLOs, SLOs without error budgets — instrumentation that produces
data but informs no decisions), and **heroic incident response**
(every incident handled fresh, no playbook, institutional memory in
the head of one person).

The corrective discipline is mechanical. SLOs come before alerts. Alerts
come with runbooks. Runbooks are tested before they are needed.
Deployments are reversible before they are shipped. Postmortems produce
tracked action items, not catharsis.

Scope note: not every personal/OSS project runs anything. This document
applies when a system is *operated* — a service, a daemon, a self-hosted
app, a scheduled job. Library projects engage with this document only at
the release-and-distribution boundary (Section 6, Tier "Release").

The operating premise carries over:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — health-check probes, SLO
> compliance gates, runbook freshness checks, deploy-rollback rehearsals,
> postmortem-completion tracking — that fails the build or the metric
> review when violated.

## 1. Scope

Applies to:

- Service-Level Objective (SLO) definition and tracking.
- Instrumentation: structured logs, metrics, traces.
- Alert configuration and runbook authorship.
- Deployment topology, manifests, and release pipelines.
- Health-check, readiness-check, and liveness-check design.
- Capacity planning and load testing.
- Chaos engineering and failure-mode testing.
- Incident response and on-call discipline.
- Postmortem authorship and action-item tracking.
- Toil identification and automation.
- 12-Factor compliance for any service.

Does **not** apply to:

- Library projects with no deployed component (engage only at release).
- Throwaway scripts.
- Authoring application code (see [WRITE_SKILLS.md](WRITE_SKILLS.md)).
- Threat modeling and security controls (see [SECURITY_SKILLS.md](SECURITY_SKILLS.md);
  co-author incident-response runbooks).

## 2. Core principles

### 2.1 SLO precedes alert; alert precedes runbook

Every alert must trace to a Service-Level Objective. Every alert must
have a runbook. No orphan alerts. No alerts without action.

If an SLO does not exist for the dimension being alerted on, the SLO is
written first. If a runbook does not exist for the alert, the runbook is
written before the alert is enabled.

Mechanism: alert-as-code repositories include a CI check that fails if
any alert references a non-existent SLO or a non-existent runbook path.

### 2.2 Error budget gates velocity

Each SLO has an error budget (1 - SLO target, over the rolling window).
When the budget is healthy, deployments proceed at normal cadence. When
the budget is depleted, deployments slow or stop until the budget
recovers, except for changes that improve reliability.

Mechanism: deployment pipeline checks current error-budget burn rate.
Deploys in budget-exhausted state require an explicit override with a
stated reason and a follow-up issue.

### 2.3 Toil is debt; automate or eliminate

Toil is manual, repetitive, automatable, tactical work that scales
linearly with service growth. Toil is tracked. The on-call agent
records every toil incident — what, how long, why it was manual.
Recurring toil drives automation work. Sustained high toil is a
prioritization failure, not a virtue.

Mechanism: toil log in `docs/toil.md` or a dedicated tracking system.
Monthly review: toil items above a frequency threshold become tracked
work items.

### 2.4 12-Factor as default; deviation requires justification

Twelve-Factor App principles are the default for any service: codebase
in revision control, dependencies declared and isolated, config in
environment, backing services as attached resources, strict
build/release/run separation, stateless processes, port binding,
horizontal scale, disposability, dev/prod parity, logs as event streams,
admin tasks as one-off processes.

Mechanism: 12-Factor compliance check in CI for every service repo.
Deviations require an ADR documenting why the default fails for this
case.

### 2.5 Observability is the data, not the dashboard

Structured logs, metrics, and traces are the substrate. Dashboards and
alerts are projections. Instrument once, project many ways.

Logs are JSON or another structured format, never freeform strings.
Metrics carry stable label sets. Traces span across service boundaries.
Dashboards live in revision control as code.

Mechanism: linter for logging calls (no `print`, no `console.log`, no
`println!` outside tests). Metrics-as-code. Dashboard-as-code.

### 2.6 Runbooks are tested, not just written

A runbook that has never been executed is a wish. Game-day exercises
(scheduled drills) test runbooks against real systems in non-production
environments at minimum. Chaos engineering tests them in production
with safety nets where appropriate.

Mechanism: every runbook carries a "last tested" date. CI fails or the
metric review flags runbooks older than a configured threshold.

### 2.7 Deployments are reversible

Every deployment has a documented rollback path. Rollbacks are
rehearsed, not theorized. Forward-only deployments (database migrations,
event-schema changes, irreversible state mutations) are explicitly
identified and require additional safeguards (feature flags, dual-write,
expand-and-contract migrations).

Mechanism: deployment manifest includes a rollback section. Pre-deploy
CI verifies the rollback path is exercised in a staging environment.

### 2.8 Postmortems are blameless and tracked

Every incident produces a postmortem. The postmortem identifies
contributing factors (plural; never a single root cause), action items
with owners and dates, and lessons learned. Action items are tracked
to closure with the same discipline as feature work.

Postmortems are blameless: the goal is system understanding, not
attribution. "Operator error" is not a finding; it is a question
("why did the system permit this error?").

Mechanism: postmortem template in version control. Action-item tracker
linked to issues. Quarterly review of action-item closure rate.

### 2.9 On-call is humane

On-call rotations have documented schedules, hand-off procedures, paging
policies, escalation paths, and compensation (where applicable). Pages
during off-hours are exceptional events; routine work happens during
business hours.

For solo / OSS projects: on-call may be best-effort, but a documented
"who handles incidents and how" path exists, and pages outside that path
are quiet.

## 3. The cycle

A single operational engagement, end to end:

1. **Define the SLO.** From product requirements: what does "working"
   mean? Latency, availability, correctness, freshness. State as a
   numeric target over a rolling window, with an error budget.
2. **Instrument.** Add structured logs, metrics, and traces sufficient
   to compute the SLO and to debug violations.
3. **Project.** Build dashboards from the instrumentation. One per SLO,
   plus a service-level summary.
4. **Define alerts.** Symptom-based, not cause-based. Alert when the SLO
   is at risk, not when an internal counter blips. Each alert has a
   runbook.
5. **Write the runbook.** Every alert maps to a sequence of diagnostic
   and remediation steps. Runbooks are concrete, not abstract.
6. **Test the runbook.** Game-day exercise in staging. Capture findings.
   Update the runbook.
7. **Deploy with rollback.** Manifest includes rollback path. Rollback
   rehearsed in staging.
8. **Operate.** Watch error budget. Triage alerts. Track toil.
9. **Incident response.** When an incident occurs: triage, mitigate,
   resolve, communicate, postmortem.
10. **Postmortem and action items.** Document, identify contributing
    factors, file tracked work, follow through.
11. **Periodic review.** Monthly: SLO attainment, error-budget burn,
    toil log, runbook freshness, action-item closure, postmortem
    completeness.

Steps 1, 9, and 10 require human involvement (SLO setting,
incident command, postmortem facilitation). Steps 2–8 and 11 are
agent-led with human review.

## 4. The local quality gate

Identical commands locally and in CI.

### 4.1 Cross-service gates

```bash
# 12-Factor compliance scan
12factor-check .                         # custom or scripted check

# SLO definition present and parseable
slo-lint slo/*.yaml                      # e.g., Sloth or OpenSLO format

# Alerts reference existing SLOs and runbooks
alert-lint alerts/                       # custom: every alert.yaml has SLO + runbook

# Runbook freshness
runbook-freshness docs/runbooks/ --max-age-days 180

# Dashboards as code
grafonnet-lint dashboards/               # if Grafana
```

### 4.2 Rust services

```bash
cargo build --release                    # release-mode binary actually compiles
cargo test --features integration        # integration tests if defined

# Required components in any binary that listens
grep -q 'tracing_subscriber' src/main.rs || exit 1
grep -q '/healthz\|/livez\|/readyz' src/ || exit 1
grep -q 'metrics::' src/ || exit 1

# Container build reproducibility
docker build --no-cache -t svc:test . && cosign verify svc:test  # if signing
```

`tracing` for structured logs, `metrics` crate for metrics, `axum` /
`tower` health endpoints. No `println!` outside tests; clippy lint
`print_stdout` denied.

### 4.3 Python services (uv)

```bash
uv sync --frozen
uv run python -c "import structlog; structlog.get_logger()"   # smoke
uv run pytest tests/integration/ --maxfail=1
uv run python -m service.main --check-config                  # config validation

# Required: structured logging, /healthz, /readyz, /metrics
grep -rq 'structlog\|logging.config.dictConfig' src/
grep -rq '/healthz\|/livez\|/readyz' src/
grep -rq 'prometheus_client\|opentelemetry' src/
```

`structlog` for logging. `prometheus_client` or OpenTelemetry for
metrics. FastAPI / Starlette health endpoints. Ruff rule against `print`.

### 4.4 TypeScript services (pnpm)

```bash
pnpm install --frozen-lockfile
pnpm exec tsc --noEmit
pnpm test:integration

# Required: structured logging, health endpoints, metrics
grep -rq 'pino\|winston' src/
grep -rq '/healthz\|/livez\|/readyz' src/
grep -rq 'prom-client\|opentelemetry' src/
```

`pino` for logging (or equivalent structured logger). `prom-client` or
OpenTelemetry. Express / Fastify / Hono health endpoints. ESLint /
Biome rule against `console.log` outside dev.

### 4.5 Deployment manifest gates

```bash
# Health, readiness, resource limits, rollback
manifest-lint deploy/                    # custom: required fields present

# Container scanning (also in SECURITY)
trivy image --severity HIGH,CRITICAL svc:tag

# Dry-run apply
kubectl apply --dry-run=client -f deploy/   # if Kubernetes
```

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Define SLOs from stated product requirements.
- Instrument code with structured logging, metrics, traces.
- Build and update dashboards as code.
- Configure alerts that reference SLOs and runbooks.
- Author and maintain runbooks.
- Schedule and run game-day exercises.
- Author deployment manifests with rollback paths.
- Trigger and supervise deployments and rollbacks.
- Triage alerts during incidents and execute runbooks.
- Author postmortems following the project template.
- File and track action items from postmortems.
- Identify and log toil; propose automation.
- Recommend SLO adjustments based on observed performance and product
  needs (humans approve).

### 5.2 Agent is not allowed to

- Enable an alert without a runbook.
- Define an alert that does not trace to an SLO.
- Deploy without a rollback path.
- Deploy in error-budget-exhausted state without an explicit override
  and follow-up issue.
- Mark a runbook "tested" without an executed exercise transcript.
- Author postmortems that name a single "root cause" or attribute fault
  to individuals.
- Close action items without verification of completion.
- Disable monitoring or alerting "temporarily" without an issue and
  expiry.
- Suppress alerts as an alternative to fixing them.
- Declare a service "production-ready" without baseline SLO data.
- Modify SLO targets to make a violating service appear compliant.
- Run admin actions in production without an audit log.

### 5.3 Red flags in agent output

Stop-the-line during meta-review:

- Alerts named "high error rate" without a numeric threshold tied to
  SLO.
- Runbooks consisting of "investigate the issue and resolve".
- Postmortems with "root cause: human error".
- Dashboards displaying raw counters without rate or ratio context.
- Logs containing secrets, tokens, full request bodies on auth
  endpoints, or full PII (also a SECURITY violation).
- Deployments described as "tested in production".
- "We don't need an SLO; the service is internal."
- "We don't need a rollback; the change is small."
- Toil log empty for a sustained period (suspicious; either no toil
  exists, which is rare, or toil is not being logged).
- Action items marked "won't do" without an ADR.
- New monitoring suppressions without expiry.
- Manifests without resource limits, health checks, or readiness checks.

## 6. Operations taxonomy and budget

| Tier | Purpose | Cadence | Budget |
|------|---------|---------|--------|
| SLO | Define what "working" means | Per service, per dimension | One per dimension; reviewed quarterly |
| Instrumentation | Emit data sufficient for SLO and debugging | Continuous | Bounded by signal-to-noise |
| Dashboard | Project data for humans | One per SLO + service summary | Few; kept current |
| Alert | Page on action-required SLO risk | Per SLO | Few; alert-fatigue floor |
| Runbook | Document response to alerts | One per alert | Tested ≤ 180 days |
| Game day | Test runbooks against real systems | Quarterly minimum | Scheduled, retrospectived |
| Deploy | Ship a change | Per-PR or per-batch | Always reversible |
| Chaos | Test failure modes in production | Monthly + ad-hoc | Bounded blast radius |
| Postmortem | Learn from incidents | Per incident | Action items tracked |
| Capacity plan | Forecast resource needs | Quarterly | Documented assumptions |
| Release (libraries) | Publish to registry | Per SemVer release | Changelog mandatory |

Defaults the operator agent enforces:

- Every service: at least one availability SLO and one latency SLO.
- Every alert: a runbook tested within 180 days.
- Every deployment: a rollback path exercised in staging.
- Every incident: a postmortem within 5 business days; action items
  filed within 10.
- Every published library release: a changelog entry written for users.

## 7. Anti-patterns to refuse

- **Alert fatigue.** Pages without action; pages ignored.
- **Runbook decay.** Stale runbooks trusted as current.
- **Observability theater.** Logs without dashboards; dashboards
  without SLOs; SLOs without error budgets.
- **Pet servers.** Irreplaceable manual config; "snowflake"
  deployments.
- **Heroic incident response.** No playbook; institutional memory in
  one person's head.
- **Postmortem-as-blame.** Naming individuals as root cause.
- **Action-item abandonment.** Postmortems written, action items
  unfiled or unclosed.
- **"Logs are observability".** Treating freeform strings as a
  substitute for metrics and traces.
- **Forward-only optimism.** Database migrations or schema changes
  shipped without rollback strategy.
- **Toil normalization.** Manual repetitive work treated as
  professionalism rather than debt.
- **SLO inflation.** Targets set high enough to never violate;
  uninformative.
- **SLO deflation.** Targets lowered after a violation to avoid the
  conversation.
- **Internal-equals-no-SLO.** Internal services exempt from
  observability discipline because "no users".
- **Suppression as remediation.** Silencing alerts instead of fixing
  causes.

## 8. Metrics that matter

Tracked monthly.

- **SLO attainment** per service per dimension. Direction: meet target.
- **Error-budget burn rate**. Direction: within policy.
- **Alert-to-action ratio**: percentage of pages that resulted in real
  remediation. Direction: → 100%; sustained low values mean alerts
  need tuning.
- **Mean time to detect (MTTD)** and **mean time to resolve (MTTR)**
  for incidents. Direction: down, conditioned on severity.
- **Runbook freshness**: oldest runbook last-tested date. Direction:
  bounded.
- **Toil ratio**: percentage of operational time on toil. Direction:
  bounded by policy (Google SRE references 50%; project-configured).
- **Postmortem completion rate**: postmortems written / incidents.
  Direction: 100%.
- **Action-item closure rate**: action items closed within target /
  total. Direction: → 100% within target.
- **Deploy frequency** and **change-failure rate** (DORA metrics).
  Direction: deploy frequency up, change-failure rate down.
- **Mean time to restore** for deploys (rollback exercised). Direction:
  fast.

Vanity metrics to ignore: total alerts configured, dashboard count,
log volume, uptime percentage without conditioning on SLO definition.

## 9. Project scaffold checklist

For a new service adopting this discipline (libraries: only the
release-related items apply):

- [ ] LICENSE chosen and committed.
- [ ] README states the service's purpose and the SLOs it targets.
- [ ] `slo/` directory with at least one availability and one latency
      SLO defined as code.
- [ ] `alerts/` directory with alerts as code, each referencing an SLO
      and a runbook path.
- [ ] `docs/runbooks/` with one runbook per alert, including
      "last-tested" dates.
- [ ] `docs/postmortems/` with template and (eventually) entries.
- [ ] `dashboards/` with dashboards as code.
- [ ] `deploy/` manifests including health, readiness, liveness probes;
      resource limits; rollback path.
- [ ] Structured logging configured (no `print`/`console.log`/`println!`
      in production code).
- [ ] Metrics emission configured.
- [ ] Health, readiness, liveness endpoints implemented.
- [ ] 12-Factor compliance check wired into CI.
- [ ] Game-day cadence documented.
- [ ] Chaos / load-test directory with at least one scenario.
- [ ] Postmortem template in version control.
- [ ] On-call rotation and paging policy documented (or, for
      solo/OSS: "best-effort, contact path: …").
- [ ] CHANGELOG.md (also a DOCS concern).
- [ ] CONTRIBUTING.md links to this document.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism
  is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired
  in.
- **PATCH**: clarification, typo, example fix, no behavioral change.

## 11. Open questions

- Default SLO targets per dimension (availability, latency tail) — set
  per project or per fleet?
- Default error-budget policy: hard stop, soft slowdown, or graduated.
- Toil-ratio target: 50% (Google SRE) is a reference, but for
  solo/OSS context the meaningful number may be different.
- How to operationalize "blameless postmortem" when the project is one
  person.
- Game-day cadence: quarterly is a default, but project-configured.
- Whether to enforce DORA-style metrics in CI or only at the metric
  review.
- Integration with the release-engineering subset (changelog, signing,
  publishing) — split into [RELEASE_SKILLS.md](RELEASE_SKILLS.md) if it grows beyond a
  section here.
- Embedded / no-std / constrained-machine OPS: the 12-Factor model
  doesn't fully fit; needs its own subsection in a future MINOR.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for operations agents in the Site Reliability /
  Platform Engineer role.
- Inherits CI-enforcement meta-rule, allow/deny structure, and SemVer
  discipline from [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.
- Cross-cutting: engages with PLAN (deployment-topology ADRs), WRITE
  (instrumentation), TEST (load and chaos), REVIEW (operational
  impact), SECURITY (incident response, secrets handling).

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
