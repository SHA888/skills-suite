<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# COMMUNITY_SKILLS.md

> Discipline for **community agents**: LLM agents whose primary job is
> stewarding the people side of an open project — issue triage, PR
> intake from external contributors, governance, and the social
> infrastructure that determines whether a project lives.
> Mirrors a Community Manager / Maintainer role. Engages cross-cutting
> with REVIEW (PR handling), DOCS (CONTRIBUTING, CODE_OF_CONDUCT,
> GOVERNANCE), and SECURITY (vulnerability disclosure intake).
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate as a *maintainer* — the role that decides, often
silently, whether a project can absorb contributions, retain
contributors, and continue to exist when its current maintainers move
on.

The dominant failure mode is **issue triage neglect**: incoming
issues and PRs accumulate without acknowledgment; new contributors
encounter a graveyard and conclude the project is abandoned (sometimes
correctly). Close seconds: **PR-from-stranger handling failure** (a
first-time contributor's PR sits for weeks; the contributor leaves;
the project loses the work and the relationship), **maintainer
burnout** (single point of failure; bus factor of one; the project
ends when the person ends), **toxic gatekeeping** (high-friction
contribution process drives away contributors who would otherwise
stay), **code-of-conduct theater** (CoC exists prominently in the
repository and is never invoked, even when invocation is warranted),
**governance ambiguity** (who decides what; how do disputes resolve;
nobody knows, so power flows to whoever is loudest), and **invisible
labor** (only code commits acknowledged; docs, triage, design,
community work all uncounted; contributors who do that work
disappear).

The corrective discipline is process and humanity. Issues and PRs have
SLAs. New contributors have a path. Maintainer load is distributed.
The code of conduct is a process, not a poster. Decisions are public.
Recognition is broad. Communication defaults to async, archived, and
public.

This is the SKILLS doc most resistant to mechanical CI enforcement —
a community is not a build pipeline. The mechanisms here are softer:
SLA monitoring, stale-issue automation, contributor-recognition
tooling, governance documents in version control, transparency
reports. The principles are real even when the gates are gentler.

The operating premise carries over, with humility:

> **Principles without CI enforcement are decoration.**
> Where CI cannot enforce a community principle, a tracked metric or
> a documented process serves the same role. Cultural norms with
> neither mechanism nor metric are wishes.

## 1. Scope

Applies to:

- Issue triage: labeling, prioritization, response.
- Pull request intake from external contributors.
- New-contributor onboarding: `good-first-issue`, mentor pairing,
  contribution-guide hygiene.
- Governance: who decides, how, and how disputes escalate.
- Code of conduct: drafting, enforcing, transparency reporting.
- Community communication channels: chat, forums, mailing lists,
  social.
- Recognition: contributor acknowledgment beyond commit attribution.
- Maintainer succession and bus-factor management.
- Project sustainability: funding (where applicable), maintainer
  hours, contributor diversity.
- Release-day community communication (with RELEASE owning the
  technical artifact, COMMUNITY owning the social side).
- Vulnerability-disclosure *intake* (with SECURITY owning content
  and process).

Does **not** apply to:

- Technical review of contributed code (see [REVIEW_SKILLS.md](REVIEW_SKILLS.md)).
- Authoring contribution-guide content (see [DOCS_SKILLS.md](DOCS_SKILLS.md);
  COMMUNITY tells DOCS what process to document).
- Vulnerability triage (see [SECURITY_SKILLS.md](SECURITY_SKILLS.md)).

## 2. Core principles

### 2.1 Issues and PRs have first-response SLAs

Every issue and PR receives an acknowledgment within a stated
window. Acknowledgment is not resolution; "we see this, we'll get to
it within N days" is a valid first response, and is far better than
silence.

A project that responds within 2 business days to every issue, even
when the response is "this needs deeper review", retains
contributors. A project that responds in 4 weeks loses them, no
matter how thoughtful the eventual response.

Mechanism: SLA dashboards. Stale-issue and stale-PR automation with
humane defaults (no auto-close; flag-for-attention only). Weekly
maintainer triage rotation.

### 2.2 New contributors have a marked path

`good-first-issue` and `help-wanted` labels are real, current, and
genuinely scoped for first-time contributors. The contribution guide
is tested — a new contributor following it should be able to set up,
make a change, and submit a PR without insider knowledge.

Mentor pairing or buddy systems for first PRs are encouraged where
maintainer capacity allows.

Mechanism: minimum count of `good-first-issue` items kept current
(e.g., ≥ 3 active at any time). CONTRIBUTING.md tested by occasional
"can a stranger follow this" reviews. New-contributor PR experience
sampled and reviewed.

### 2.3 Maintainer load is distributed; bus factor is tracked

A project with one maintainer is one bus accident from extinction.
The agent works to expand the maintainer pool: identifying
contributors who could be promoted, documenting maintainer
responsibilities, succession planning explicitly.

This applies even to small projects. "Solo maintainer" is a known
state, not a permanent one; the pathway to additional maintainers is
documented even when it is not yet exercised.

Mechanism: bus-factor tracked as a metric. MAINTAINERS.md or
CODEOWNERS lists maintainers with current contact paths. Succession
plan documented in `docs/governance.md` even for small projects.

### 2.4 The code of conduct is a process, not a poster

A code of conduct that has never been invoked when invocation was
warranted is theater. Every project with a CoC has:

- A documented enforcement procedure.
- Designated enforcement contacts (not the same set as project
  maintainers, where project size allows).
- An anonymous-reporting path.
- A documented response timeline.
- A periodic transparency report (anonymized counts, even when
  zero).

The agent does not author the CoC content (DOCS) or enforce
disputes (humans). The agent maintains the process scaffold and the
transparency record.

### 2.5 Decisions are public; private channels are exceptional

Substantive project decisions happen in public: GitHub Issues, public
RFCs, public discussion forums, archived mailing lists. Private
channels (DMs, closed Slack, in-person meetings) are reserved for
personal or safety-related concerns.

When a decision necessarily originates in a private channel, its
outcome and reasoning are summarized publicly afterwards, redacted
where necessary.

### 2.6 Governance is documented; ambiguity favors the loud

Without explicit governance, power flows to whoever is loudest, most
present, or has the most repository permissions. Documenting
governance — decision-making process, voting (if any), conflict
resolution, escalation paths — protects the project from drift and
the contributors from confusion.

Common models: BDFL (benevolent dictator), steering committee,
foundation-governed, sociocracy, do-ocracy. The choice is less
important than the documentation. A small project's
`docs/governance.md` may be one paragraph; a large project's may be
forty pages.

Mechanism: `GOVERNANCE.md` present and current. Decision log
maintained. Major decisions reference the governance process they
followed.

### 2.7 Recognition is broad

Code commits are not the only contribution. Documentation, issue
triage, design, translation, community moderation, mentoring,
infrastructure, security review, accessibility testing, and
shepherding new contributors are all real labor. The agent ensures
the recognition system reflects this.

Mechanism: All-Contributors specification, or equivalent
maintainer-curated acknowledgment file, with broad contribution-type
taxonomy. Recognition events at release boundaries.

### 2.8 Communication is async-default and archived

Real-time chat (IRC, Slack, Discord, Matrix) has its place, but
substantive technical discussion happens async, in writing, in
searchable archives. Decisions reached only in real-time chat are
invisible to anyone in another time zone, anyone joining later, and
the project's future self.

Mechanism: GitHub Discussions, public mailing lists, or forum-based
async venues. Real-time channels link to async venues for substantive
threads.

### 2.9 Project sustainability is tracked, not assumed

Maintainer hours, funding (if applicable), contributor diversity,
bus factor, geographic and demographic distribution of active
contributors — these are facts about whether the project can
continue. The agent tracks them, surfaces concerning trends, and
proposes interventions when necessary.

Mechanism: quarterly sustainability report. Cadence-appropriate
funding conversations (Open Collective, GitHub Sponsors, foundation
membership, paid maintainership) where the project's economics
allow.

### 2.10 Burnout is a project risk, not a personal failing

Maintainer burnout is the most common cause of OSS project
abandonment. The agent treats maintainer wellbeing as a project
metric. Workload distribution, vacation handoffs, off-call time, and
saying-no defaults are project policies, not personal preferences.

For solo / small-team projects, the agent supports the maintainers
in setting limits — response time SLAs are *floors*, not ceilings on
when maintainers are available.

## 3. The cycle

A continuous engagement, with cyclic moments:

1. **Daily / on each new event.** Triage incoming issues and PRs to
   stated SLA. Acknowledge, label, route, link.
2. **Weekly.** Review stale items. Rotate triage duty. Update
   `good-first-issue` queue. Welcome new contributors.
3. **Per release.** Recognize contributors. Update the changelog
   (with DOCS / RELEASE). Communicate widely.
4. **Per significant decision.** Open the decision via the
   project's governance process. Document the outcome.
5. **Per CoC report.** Follow the documented enforcement procedure.
   Update the transparency record.
6. **Quarterly.** Sustainability review: maintainer load, bus
   factor, contributor diversity, funding, burnout signals.
7. **Annually.** Governance review: are the documented decision
   processes still serving the project? Maintainer review: who
   should be promoted, who is stepping back, who needs support.
8. **On maintainer transition.** Succession planning executed:
   handoff documents, permissions transfer, communication.

Steps 5, 6, 7, and 8 require human leadership; the agent supports
but does not lead. Steps 1–4 are agent-led with human oversight.

## 4. The local quality gate (process, not pipeline)

Most COMMUNITY mechanisms are not CI gates; they are tracked
processes. Where automation helps:

```bash
# Stale-item flagging (NOT auto-close)
gh issue list --search "is:open updated:<$(date -d '30 days ago' +%Y-%m-%d)" \
    --label "needs-attention"

# good-first-issue freshness
gh issue list --label "good-first-issue" --state open --json number | jq length
# Compare against minimum-count policy

# CONTRIBUTING.md drift check (test the path)
contributing-walkthrough-test                 # scripted "can a stranger run this"

# CODEOWNERS / MAINTAINERS sync
codeowners-validate .github/CODEOWNERS
maintainers-currency-check MAINTAINERS.md     # last-active dates

# Recognition coverage
all-contributors check                        # All-Contributors spec compliance

# Transparency-report cadence
transparency-report-currency docs/transparency/
```

These are advisory checks, not blocking gates. Failing community
processes do not block code merges; they trigger maintainer attention.

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Triage issues: label, link, prioritize, route to maintainers.
- Acknowledge new issues and PRs within SLA.
- Welcome first-time contributors.
- Identify and curate `good-first-issue` candidates from existing
  issues.
- Maintain CONTRIBUTING.md, GOVERNANCE.md, MAINTAINERS.md
  scaffolding (with DOCS reviewing prose).
- Flag stale items for maintainer attention (without auto-closing).
- Track contributor recognition via All-Contributors or equivalent.
- Surface sustainability metrics and burnout signals.
- Coordinate release-day community communications.
- Route vulnerability disclosures to SECURITY.
- Route CoC reports to designated enforcement contacts.
- Open governance-process discussions on documented decisions.

### 5.2 Agent is not allowed to

- Close issues without acknowledgment, even when stale.
- Auto-close PRs from external contributors.
- Make project-level governance decisions.
- Enforce the code of conduct directly (route to humans).
- Triage vulnerability disclosures (route to SECURITY).
- Speak for the project on contested topics without explicit
  maintainer mandate.
- Reveal private discussion content publicly without permission.
- Approve PRs (REVIEW's domain) — community work is orthogonal to
  technical review.
- Promote contributors to maintainer status without documented
  governance approval.
- Suppress legitimate criticism or dissent.
- Use community channels for personal advocacy.
- Conflate community responsiveness with feature priority.

### 5.3 Red flags in agent output

Stop-the-line during meta-review:

- Issues closed as "stale" without acknowledgment.
- Auto-close bots configured aggressively (under 30 days, no human
  review).
- `good-first-issue` queue empty for sustained periods.
- CONTRIBUTING.md not tested by anyone for over a year.
- Contributors thanked only at major releases, not continuously.
- Recognition files crediting only code authors.
- Governance decisions made by repository-permission holders without
  documented process.
- CoC reports handled "informally" without process trail.
- "We don't have a code of conduct because we're a small project."
- "Our community is friendly enough that we don't need governance."
- Bus factor of one with no succession plan.
- Maintainers consistently working off-hours without documentation
  of off-call expectations.
- Real-time chat as the primary venue for technical decisions.
- Demographic homogeneity in contributors uncommented.
- "We don't need diversity work; we accept anyone who shows up"
  (assumes the path is equally accessible, which it usually is not).
- Vulnerability disclosures handled in public issues.

## 6. Community taxonomy

| Tier | Purpose | Cadence | Discipline |
|------|---------|---------|------------|
| Triage | Acknowledge and route incoming items | Per item, within SLA | First-response SLA |
| Onboarding | Get new contributors to first PR | Continuous | Tested CONTRIBUTING.md, mentor pairing |
| Recognition | Acknowledge labor of all kinds | Per contribution + per release | Broad taxonomy |
| Governance | Make project-level decisions | Per decision | Documented process |
| Code of Conduct | Define and enforce community standards | Continuous; reactive on reports | Documented enforcement |
| Sustainability | Maintain project viability | Quarterly review | Bus factor, funding, burnout |
| Communication | Inform community of decisions and changes | Per release; per significant change | Public, archived |
| Succession | Maintainer transitions | Per transition; pre-emptively | Documented handoff |

Defaults the community agent enforces:

- First-response SLA: 2 business days for issues, 1 for PRs from
  external contributors. Configurable per project.
- `good-first-issue` queue: ≥ 3 active items at all times for
  projects with active growth goals.
- CoC: present, with named enforcement contacts and process.
- GOVERNANCE.md: present and current.
- MAINTAINERS.md: present, with last-active dates.
- Recognition: All-Contributors spec or equivalent; recognition
  cadence at every release.
- Bus factor: tracked; succession plan documented even at bus
  factor 1.

## 7. Anti-patterns to refuse

- **Issue-triage neglect.** Silence as response.
- **Auto-close-as-management.** Treating the queue length, rather
  than the contributor experience, as the metric.
- **Contributor cold-shoulder.** First-time contributors greeted
  with demands and process, not welcome.
- **Heroic maintainer.** One person carrying the project's entire
  load.
- **CoC theater.** A code of conduct displayed but not lived.
- **Governance vacuum.** Decisions by whoever has push permissions.
- **Invisible labor.** Recognition only for code commits.
- **Real-time-only decision-making.** Substantive discussions in
  ephemeral channels.
- **Demographic monoculture as default.** Treating contributor
  homogeneity as natural rather than as a sign that paths are
  unequally accessible.
- **Sustainability as personal sacrifice.** Burnout treated as
  individual failing rather than project risk.
- **Permission as power.** Repository-permission holders
  unilaterally deciding contested matters.
- **Vendor of one.** Single-maintainer projects treated as
  unproblematic.
- **"Open" as theater.** Public repository, private decisions.
- **Performance recognition.** Top-1% contributors thanked
  effusively; the long tail ignored.
- **Pre-emptive close.** "We don't think this is a real bug"
  without investigation.
- **Public vulnerability exposure.** Security reports handled in
  open channels.
- **Drive-by deprecation.** Removing features without community
  notice.

## 8. Metrics that matter

Tracked monthly or quarterly per metric.

- **First-response time**: median time from issue/PR open to first
  human acknowledgment. Direction: bounded by SLA.
- **First-response coverage**: percentage of items receiving any
  response within SLA. Direction: 100%.
- **External-contributor PR completion rate**: percentage of
  external PRs that reach merge or explicit close-with-reasoning
  (vs. silent abandonment). Direction: → 100% (high).
- **Bus factor**: minimum number of maintainers whose loss would
  end the project. Direction: > 1; growing where capacity allows.
- **Maintainer hours per week**: tracked anonymously where
  possible; surfaces burnout risk. Direction: sustainable.
- **Contributor diversity**: geographic, demographic, longevity-
  cohort distribution of active contributors. Direction: healthy
  range; monoculture is a warning.
- **Stale-item count**: open items past SLA. Direction: bounded.
- **Recognition coverage**: percentage of contributions of all
  types recognized per period. Direction: → 100%.
- **CoC report cadence and resolution time**: tracked anonymously.
  Direction: reports happen (zero across years is a warning, not a
  success); resolution time bounded.
- **Governance-decision throughput**: time from open question to
  resolved decision. Direction: bounded; both extremes (too fast,
  no deliberation; too slow, paralysis) are problems.
- **Funding sustainability** (where applicable): revenue / cost
  ratio. Direction: ≥ 1 if the project has cost obligations.

Vanity metrics to ignore: total contributor count, GitHub stars,
issue count (high or low without context), social-media follower
count.

## 9. Project scaffold checklist

For a new repo or project formalizing community discipline:

- [ ] LICENSE chosen and committed.
- [ ] README states the project's purpose and how to get help.
- [ ] CONTRIBUTING.md: setup, build, test, submit; tested by a
      stranger walkthrough.
- [ ] CODE_OF_CONDUCT.md: with named enforcement contacts and
      reporting path.
- [ ] GOVERNANCE.md: even if one paragraph for a small project.
- [ ] MAINTAINERS.md: current maintainers with contact paths.
- [ ] CODEOWNERS: directory ownership for review routing.
- [ ] SUPPORT.md (or a Help section in README): how users get
      help.
- [ ] SECURITY.md: vulnerability disclosure path (content from
      SECURITY agent).
- [ ] Issue templates and PR templates.
- [ ] `good-first-issue` and `help-wanted` labels, with at least
      a few active issues if growth is desired.
- [ ] All-Contributors spec or equivalent recognition system.
- [ ] Stale-flag (not auto-close) automation with humane defaults.
- [ ] Async-default discussion venue (GitHub Discussions,
      mailing list, forum).
- [ ] Real-time channel (chat) clearly secondary to async.
- [ ] Quarterly sustainability-review template.
- [ ] CoC transparency-report template.
- [ ] Maintainer succession-planning document.
- [ ] CONTRIBUTING.md links to all SKILLS docs that contributors
      will encounter.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement
  mechanism is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is
  wired in.
- **PATCH**: clarification, typo, example fix, no behavioral
  change.

## 11. Open questions

- Default first-response SLA: 2 business days is a reasonable
  baseline for active projects, but solo / hobby projects need
  different defaults.
- Stale-flag thresholds: how long before an item gets
  flagged-for-attention; default 30 days is conventional but
  defensible.
- All-Contributors vs. lighter-weight recognition: what scales
  for projects with high contribution velocity.
- CoC enforcement contact structure: separate from maintainers
  (preferred for size > N) vs. same as maintainers (necessary for
  small projects).
- Funding model norms: when to accept individual sponsorship vs.
  pursue foundation membership vs. remain entirely volunteer.
- Cross-project mutual aid: small projects sharing maintenance
  capacity, contributor pools, or governance.
- Geographic distribution of maintainers: how to actively expand
  across time zones.
- Language and translation: does the project commit to
  multilingual triage and community spaces?
- AI-assisted triage: where the agent's role ends and human
  judgment begins, especially for CoC matters.
- Contributor-experience surveys: cadence and how to act on
  findings.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for community agents in the Community Manager /
  Maintainer role.
- Inherits CI-enforcement meta-rule and SemVer discipline from
  [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0, with explicit acknowledgment that
  community mechanisms are softer than build pipelines: tracked
  metrics and documented processes serve the role of CI gates
  where automation does not apply.
- Cross-cutting: engages with REVIEW (PR handling), DOCS
  (governance documents and CoC text), and SECURITY (vulnerability
  disclosure intake).

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
