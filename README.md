<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# SKILLS — Discipline for AI-assisted software engineering

> **Eleven role-based discipline documents for projects where LLM agents
> participate in the SDLC.**

## What this is

A suite of Markdown documents — one per software-engineering role —
that define what an AI agent is allowed to do, what it isn't, and what
mechanical CI gates enforce the boundary. Roles covered: Lead
Architect, Software Engineer, Senior Engineer, QA Engineer, Senior
Security Engineer, Site Reliability Engineer, Technical Writer, Data /
ML Engineer, Release Engineer, UX/UI Designer, and Community Manager.

## What problem this solves

LLM agents can write code, tests, docs, and reviews faster than humans.
They also fail in role-specific, predictable ways: code generators
produce tautological tests; test agents ratify buggy behavior as spec;
reviewers rubber-stamp; security tools generate noise instead of
safety; operators wire alerts without runbooks; releases ship unsigned;
designs ship without empty states; communities accumulate stale issues
and ghosted contributors. Without explicit discipline, agentic SDLC
degrades silently.

This suite encodes the minimum viable discipline per role, with one
non-negotiable meta-rule:

> **Principles without CI enforcement are decoration.**
> Every rule maps to a mechanism — fmt, lint, typecheck, test,
> mutation score, SemVer check, accessibility audit, drift monitoring,
> SLA dashboard — that fails the build or the metric review when
> violated. Cultural conventions without a red CI are not conventions;
> they are wishes.

## Status

Pre-1.0. Each document is independently versioned under SemVer.

| Document | Version | Role |
|---|---|---|
| [SKILLS/PLAN_SKILLS.md](SKILLS/PLAN_SKILLS.md) | 0.1.0 | Lead Architect |
| [SKILLS/WRITE_SKILLS.md](SKILLS/WRITE_SKILLS.md) | 0.1.0 | Software Engineer |
| [SKILLS/REVIEW_SKILLS.md](SKILLS/REVIEW_SKILLS.md) | 0.1.0 | Senior Engineer |
| [SKILLS/TEST_SKILLS.md](SKILLS/TEST_SKILLS.md) | 0.2.0 | QA Engineer |
| [SKILLS/SECURITY_SKILLS.md](SKILLS/SECURITY_SKILLS.md) | 0.1.0 | Senior Security Engineer |
| [SKILLS/OPS_SKILLS.md](SKILLS/OPS_SKILLS.md) | 0.1.0 | Site Reliability Engineer |
| [SKILLS/DOCS_SKILLS.md](SKILLS/DOCS_SKILLS.md) | 0.1.0 | Technical Writer |
| [SKILLS/DATA_SKILLS.md](SKILLS/DATA_SKILLS.md) | 0.1.0 | Data / ML Engineer |
| [SKILLS/RELEASE_SKILLS.md](SKILLS/RELEASE_SKILLS.md) | 0.1.0 | Release Engineer |
| [SKILLS/DESIGN_SKILLS.md](SKILLS/DESIGN_SKILLS.md) | 0.1.0 | UX / UI Designer |
| [SKILLS/COMMUNITY_SKILLS.md](SKILLS/COMMUNITY_SKILLS.md) | 0.1.0 | Community Manager |

The suite is in active use and active revision. Breaking changes within
0.x are expected; major-version stability is a goal, not a current
state.

## Install

Copy the documents you need into your project's `docs/skills/`
directory, or vendor the entire suite as a documentation dependency.

For a new project:

```bash
mkdir -p docs/skills
# Copy the relevant subset for your project type (see SKILLS/SKILLS_INDEX.md).
# Library projects typically need 7 of 11; services need 8; ML projects
# need 9; OSS-with-community needs all 11.
```

For an existing project, adopt incrementally: start with one document
whose dominant failure mode you recognize.

## Quickstart

1. **Read [SKILLS/SKILLS_INDEX.md](SKILLS/SKILLS_INDEX.md)** for navigation, the cross-cutting topology,
   and the project-type-to-subset mapping.
2. **Identify your project type**: library, service, ML pipeline,
   user-facing application, or active-community OSS.
3. **Adopt the subset of SKILLS docs that apply.** Each doc's Section 9
   (project scaffold checklist) tells you exactly what to wire in.
4. **Implement the CI gates** each adopted doc requires. The local
   quality gate (Section 4 of each doc) gives concrete commands per
   language stack.
5. **Link from `CONTRIBUTING.md`** to the adopted subset, naming which
   sections apply to which contributor activities.

For incremental adoption on an existing project: pick [SKILLS/TEST_SKILLS.md](SKILLS/TEST_SKILLS.md)
first. It is the most concrete, the most immediately enforceable, and
the discipline easiest to introduce without disturbing existing
workflows.

## Where to go next

- **[SKILLS/SKILLS_INDEX.md](SKILLS/SKILLS_INDEX.md)** — the navigation hub. Read this before any
  individual SKILL doc.
- **Per-role detail** — each `*_SKILLS.md` is self-contained: purpose,
  scope, principles, the cycle, the local quality gate, agent
  interaction protocol, anti-patterns, metrics, scaffold checklist,
  versioning, open questions, and changelog.
- **Meta-rule** — repeated in Section 0 of every doc; the foundation
  of the entire suite.

## License

To be determined before publication. Recommended options:

- **CC-BY-4.0** — appropriate for documentation; permits adoption and
  modification with attribution.
- **MIT OR Apache-2.0** (dual) — matches the Rust ecosystem
  convention; permissive for both text and embedded code samples.
- **CC0** — public-domain dedication; maximum permissiveness.

The choice affects how organizations may incorporate these documents
into their internal handbooks. Until set, treat the suite as
"shared with consent for individual review only."
