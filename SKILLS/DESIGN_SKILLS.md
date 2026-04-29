<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# DESIGN_SKILLS.md

> Discipline for **design agents**: LLM agents whose primary job is
> designing user-facing interfaces and experiences.
> Mirrors a UX / UI / Product Designer role. Engages cross-cutting with
> PLAN (design-system ADRs), WRITE (component implementation), TEST
> (visual regression, accessibility audit), DOCS (design-system docs),
> and OPS (performance as UX).
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate in *design* work — researching users, sketching and
prototyping interfaces, specifying design tokens and components, and
verifying that implementations match design intent.

The dominant failure mode is **design-without-research**: assumptions
about users baked into designs without ever being validated, then
discovered wrong only after build. Close seconds: **aesthetic-without-
function** (interfaces that look polished but fail to help users
accomplish goals), **happy-path-only design** (designing static screens
without their loading, error, empty, partial, and offline states),
**accessibility-as-afterthought** (WCAG retrofitted after audit
pressure rather than designed in from the first sketch), **component-
soup** (every screen with its own button style; design system
aspirational but not enforced), and **single-context blindness**
(designs that work on the designer's laptop, in English, in
left-to-right, on a fast network, and break on every other axis).

Design choices are decisions about who can use the product. A button
that fails contrast standards excludes users with low vision; a flow
that requires fine pointer control excludes users with motor
limitations; a layout that breaks on long German strings excludes most
of central Europe. These are not edge cases; they are the population.

The corrective discipline is to test research assumptions, enforce
design tokens, design every state, ship accessibility as structure,
and treat the design-to-code handoff as a versioned contract.

The operating premise carries over:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — accessibility audit, contrast
> check, design-token sync, visual regression test, i18n overflow
> detection, semantic-HTML lint — that fails the build when violated.

## 1. Scope

Applies to:

- User research planning, conducting, and synthesizing.
- Information architecture and navigation design.
- Wireframing, prototyping, interaction design.
- Visual design: typography, color, spacing, iconography.
- Design tokens and design-system specification.
- Component library design.
- Accessibility (WCAG 2.2 AA as default floor; AAA for
  safety-critical).
- Internationalization (i18n) and localization (l10n) design.
- Responsive and adaptive design across viewports and input
  modalities.
- Microcopy and content design (when no dedicated content designer
  exists; otherwise co-authored with that role).
- Design-to-implementation handoff and verification.
- Visual regression testing strategy.
- Performance budgets as part of UX (perceived performance).

Does **not** apply to:

- Backend service design (see [PLAN_SKILLS.md](PLAN_SKILLS.md)).
- Implementation of the components themselves (see [WRITE_SKILLS.md](WRITE_SKILLS.md)).
- Marketing and brand identity work outside product design.
- API design as a developer-facing surface (see PLAN — that surface
  has its own UX, but the discipline lives there).

## 2. Core principles

### 2.1 Research precedes design; assumptions become hypotheses

Every design decision rests on an assumption about users. The agent
identifies assumptions explicitly and treats them as hypotheses to
validate, not as facts. Validation methods scale to stakes: lightweight
(usability testing, hallway tests, analytics review) for low-stakes
choices; rigorous (interviews, observation, longitudinal studies) for
foundational choices.

A design with no underlying research is a guess wearing pixels.

Mechanism: every significant design proposal cites the research input
(study link, interview synthesis, analytics dashboard, prior usability
finding). Designs without research citations are reviewed under a
higher bar.

### 2.2 Design tokens, not magic numbers

Spacing, color, typography, motion, elevation, and radii come from a
design-token system. No ad-hoc `padding: 13px` or `color: #4A6B7C`
embedded in components. Tokens are versioned alongside code; a token
change is a release event.

Mechanism: design-token source of truth (Style Dictionary, Tokens
Studio, or scripted equivalent) generates code (CSS variables,
TypeScript constants, Rust constants). Linter rejects literal values
in component code where a token exists.

### 2.3 Accessibility is structural, not cosmetic

Accessibility is designed in from the first sketch. Semantic HTML,
keyboard navigation, screen reader compatibility, color contrast,
focus management, motion preferences — all decided at design time,
not retrofitted.

Default target: WCAG 2.2 AA. Higher for safety-critical, government,
or population-scale projects.

Mechanism: automated accessibility audit in CI (`axe-core`, Lighthouse
a11y, Pa11y). Color contrast check against design tokens. Manual
audit checklist on key flows.

### 2.4 Every flow has every state

A design is incomplete until it specifies, for every screen and
component:

- Happy path (the success state).
- Loading state (skeleton, spinner, shimmer; latency thresholds).
- Empty state (zero data; first-run; cleared filters).
- Error state (network, server, validation, partial failure).
- Partial state (some data loaded, some pending or failed).
- Offline state (cached or unreachable).

Designing the happy path alone leaves implementers to invent the
rest, which they will, and inconsistently.

Mechanism: design specifications include all states. Storybook (or
equivalent) renders every component in every state. Reviews reject
specifications missing states.

### 2.5 Internationalization is structural

Text expands and contracts across languages (German strings ~30%
longer than English; Chinese strings ~50% shorter; Arabic flips
direction). Layouts that work in English are not designs; they are
prototypes.

The agent designs with: externalized strings from day one,
flex-friendly layouts that accommodate length variance, RTL parity
considered, locale-aware formatting (dates, numbers, names), and
plurals beyond English's one-or-many model.

Mechanism: i18n linter for hard-coded strings. Pseudo-localization in
testing (text inflated 30% with diacritics) catches overflow.
RTL-rendering check on key flows.

### 2.6 The design-to-code handoff is a versioned contract

Designs are not delivered as flat images; they are delivered as token
specifications, component definitions, and state matrices that
implementation can mechanically verify against. Drift between design
and code is detected and reported.

Mechanism: components in code reference design tokens directly. Visual
regression tests (Chromatic, Percy, scripted screenshot diffs) flag
unintended visual changes. Storybook stories double as design
specifications and as test fixtures.

### 2.7 Performance is part of the experience

A button that takes 800ms to respond is broken regardless of how it
looks. The agent treats performance budgets — Largest Contentful
Paint, Interaction to Next Paint, Cumulative Layout Shift — as design
constraints, not implementation afterthoughts. Skeleton screens,
optimistic updates, and progressive disclosure are design decisions.

Mechanism: performance budgets stated per screen or flow. Lighthouse
or WebPageTest in CI fails on regressions. Real-user monitoring (RUM)
reports inform design iteration.

### 2.8 Design system is enforced

If a design system exists, components are required, not optional.
One-off styles need a documented reason. New components enter the
system through a defined process; they do not proliferate as private
implementations within features.

Mechanism: design-system audit (which screens use system components
vs. one-offs). New-component proposal flow. Reviews block one-offs
without justification.

### 2.9 Microcopy carries the experience

Words are interface. Error messages, button labels, empty-state
prompts, helper text, microcopy in flows — these decide whether users
succeed or give up. The agent writes microcopy with the same care as
visual design: clear, audience-appropriate, locale-aware,
non-blame-assigning.

"An error occurred" is not microcopy; it is a placeholder. "We
couldn't save your changes — try again, or [contact support]" is
microcopy.

### 2.10 Inclusive design is the default audience

The "average user" is a statistical fiction. Design for the range:
varying ability, varying device, varying network, varying language,
varying context. Designing for the range produces better designs for
everyone.

## 3. The cycle

A single design engagement, end to end:

1. **Identify the user, task, and context.** Who, what are they
   trying to do, in what circumstance? Stated explicitly.
2. **Identify assumptions.** What do you believe about these users?
   What evidence supports each belief?
3. **Research where assumptions are weak.** Interviews, observation,
   analytics, hallway tests — proportionate to stakes.
4. **Sketch.** Low-fidelity, multiple alternatives, divergent before
   convergent.
5. **Wireframe.** Information architecture; flow; transitions.
   Includes all states (Section 2.4).
6. **Prototype.** Sufficient fidelity to test the question. Not
   higher.
7. **Validate with users.** Usability testing on the prototype;
   observation, not opinion.
8. **Specify.** Design tokens, component definitions, state matrices,
   microcopy, accessibility annotations, i18n notes.
9. **Hand off.** To implementation (WRITE) with the contract (Section
   2.6).
10. **Verify.** Implementation matches specification; accessibility
    audit; visual regression; performance budget.
11. **Test in production.** Real users, real devices, real networks.
12. **Iterate.** Based on observed behavior, not stated preference.

Steps 1, 2, 7, and 11 require human involvement (research
synthesis, user observation). Steps 3, 4–6, 8–10, 12 are agent-led
with review.

## 4. The local quality gate

Identical commands locally and in CI.

### 4.1 Cross-stack accessibility and design gates

```bash
# Accessibility
pnpm exec axe ./pages                          # automated a11y audit
pnpm exec pa11y http://localhost:3000          # complementary tool
pnpm exec lighthouse http://localhost:3000 --only-categories=accessibility

# Color contrast against design tokens
contrast-check tokens/colors.json

# Semantic HTML / ARIA misuse
pnpm exec eslint --rule "jsx-a11y/*" src/

# Visual regression
pnpm exec chromatic --exit-zero-on-changes     # or percy, or playwright
pnpm exec storybook test                       # storybook test runner

# i18n hygiene
pnpm exec i18n-extract --check                 # no hard-coded strings
pseudo-localize-check src/locales/             # pseudo-loc overflow detection

# Design-token sync
style-dictionary build --check                 # tokens compile cleanly
token-drift-check src/styles/ tokens/          # no token-bypass in components

# Performance budgets
pnpm exec lighthouse-ci --budget-path=budgets.json
```

### 4.2 TypeScript / web (pnpm) — primary design implementation surface

```bash
pnpm exec tsc --noEmit
pnpm test                                      # component tests
pnpm exec storybook build                      # all stories render
pnpm exec playwright test --project=accessibility
```

Component libraries follow design tokens via CSS variables or styled
constants generated from the token source. Storybook stories cover all
states (Section 2.4). Headless logic separates from presentation where
applicable.

### 4.3 Mobile and other targets

```bash
# iOS / Android (when applicable)
xcrun accessibility-audit ios/build/...
adb shell uiautomator dump                     # Android accessibility tree

# Desktop (Tauri, Electron, etc.)
pnpm exec tauri dev --debug-accessibility
```

### 4.4 Design-source artifacts

```bash
# Figma-as-code or design tokens exported from design tools
figma-tokens-validate tokens/figma-export.json
figma-component-diff --against tokens/component-snapshot.json
```

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Conduct lightweight research (analytics review, heuristic
  evaluation, comparative analysis).
- Plan and synthesize user research with human researchers.
- Sketch, wireframe, prototype, and specify.
- Define and update design tokens.
- Specify components with all states.
- Author microcopy and content.
- Specify accessibility requirements per WCAG.
- Specify i18n behavior.
- Set performance budgets per screen or flow.
- Verify implementation against specification.
- Run accessibility, contrast, i18n, and performance audits.
- Document the design system.

### 5.2 Agent is not allowed to

- Ship designs that fail WCAG 2.2 AA without an explicit ADR
  documenting the deviation and remediation plan.
- Ship designs without all states specified.
- Embed magic numbers in component implementations.
- Use color as the sole indicator of meaning (status, error,
  required-field).
- Hard-code English (or any single language) into product strings.
- Recommend disabling motion, animation, or interaction effects
  globally without a `prefers-reduced-motion` path.
- Specify pointer-only interactions without keyboard equivalents.
- Approve a design-to-code handoff without implementation
  verification.
- Ship microcopy that blames the user for system failures ("you
  entered an invalid value").
- Use "click" in microcopy where users may not be clicking ("tap",
  "select", or platform-neutral verbs as appropriate).
- Treat dark patterns as design solutions (forced opt-in,
  confirmshaming, hidden costs, roach motels).
- Approve "we'll fix accessibility later".

### 5.3 Red flags in agent output

Stop-the-line during meta-review:

- Designs without stated user, task, or context.
- Specifications without empty, error, loading, partial, or offline
  states.
- Color choices without contrast verification.
- Font sizes below 16px for body text without a documented reason.
- Touch targets below 44×44pt without justification.
- Strings hard-coded in component templates.
- Components that bypass the design-token system "just for this".
- Animations or transitions without `prefers-reduced-motion`
  consideration.
- Forms without keyboard navigation, autocomplete attributes, and
  visible focus states.
- "Modern" design choices that delete navigation affordances (e.g.,
  hidden hamburger on desktop, gesture-only flows without visible
  alternatives).
- Microcopy with marketing voice in error states.
- Loading states without timeouts or fallbacks.
- Design files marked "final" before implementation verification.

## 6. Design taxonomy and budget

| Tier | Purpose | Cadence | Discipline |
|------|---------|---------|------------|
| Research | Validate or surface user assumptions | Continuous; intensive at major changes | Stated assumptions; documented synthesis |
| Information architecture | Structure and navigation | Per major area | Reviewed against research |
| Token | Foundational atoms (color, type, spacing, etc.) | Versioned | One source of truth |
| Component | Reusable UI element | Per design-system addition | All states; a11y; i18n |
| Pattern | Composition of components for recurring needs | Documented in system | Examples in Storybook |
| Flow | End-to-end task path | Per task | All states; failure paths |
| Microcopy | Words in the interface | Per surface | Reviewed for tone, locale, accessibility |
| Performance budget | Numeric ceilings on key metrics | Per screen or flow | CI-enforced |
| Accessibility audit | Verification of WCAG conformance | Per release; per major change | Automated + manual |
| Visual regression baseline | Reference images for diffing | Per component, per state | Versioned |

Defaults the design agent enforces:

- Every component: documented in design system with all states.
- Every screen: WCAG 2.2 AA as floor.
- Every product string: externalized and translatable.
- Every flow: keyboard-navigable.
- Every interaction: works without color as the sole signal.
- Every feature ship: visual regression baseline updated and
  reviewed.

## 7. Anti-patterns to refuse

- **Design-without-research.** Assumptions shipped as features.
- **Aesthetic-without-function.** Polish over usability.
- **Happy-path-only design.** Other states "to be defined later".
- **Accessibility-as-afterthought.** WCAG retrofitted after audit.
- **Color-as-meaning.** Status conveyed only by hue.
- **Magic-number proliferation.** Tokens bypassed in implementation.
- **Component soup.** No design system, or system not enforced.
- **Single-context design.** One viewport, one language, one input
  modality.
- **Performance ignored.** Designs that look fast and feel slow.
- **Dark patterns.** Designed-in user manipulation.
- **Microcopy blame.** "You entered an invalid value."
- **Prototype-as-spec.** High-fidelity Figma file with no token
  spec, no state matrix, no a11y annotations.
- **Hover-only affordances.** Critical interactions discoverable
  only on devices with hover.
- **Motion-without-mercy.** Animations that ignore
  `prefers-reduced-motion`.
- **Typography sprawl.** Five font sizes where two would do; six
  weights where two would do.
- **Late-binding accessibility.** "We'll add `aria-` attributes in
  the implementation."

## 8. Metrics that matter

Tracked monthly.

- **Accessibility-audit pass rate**: percentage of CI runs passing
  the a11y gate. Direction: 100%.
- **Token bypass count**: components or styles using magic numbers
  instead of tokens. Direction: → 0.
- **State coverage**: percentage of components with all states
  documented in Storybook. Direction: 100%.
- **i18n hard-coded-string count**: detected by linter. Direction:
  → 0.
- **Visual regression-acknowledgment rate**: percentage of visual
  diffs that received explicit accept/reject (vs. ignored).
  Direction: 100%.
- **Performance budget compliance**: percentage of screens/flows
  meeting their stated budget on RUM data. Direction: → 100%.
- **Task-success rate** in usability tests. Direction: up.
- **Time-to-first-success** for new users. Direction: down.
- **Support-ticket rate by surface area**: tickets per user-session
  per feature. Direction: down (surface-level proxy for design
  failures).
- **Research-to-design ratio**: hours of research per design hour.
  Project-configured floor.

Vanity metrics to ignore: design-file count, component count,
artboard count, designer hours, "consistency score" without
behavioral grounding.

## 9. Project scaffold checklist

For a new repo or product surface:

- [ ] LICENSE chosen and committed.
- [ ] README states the product, the audience, and the principal
      use cases.
- [ ] `design/` directory with research notes, sketches, and
      specifications.
- [ ] `tokens/` source of truth for design tokens.
- [ ] Token-build pipeline producing CSS / TS / Rust constants.
- [ ] Component library with Storybook (or equivalent).
- [ ] Storybook stories cover every component in every state.
- [ ] Accessibility audit wired into CI (`axe-core` or equivalent).
- [ ] Color-contrast check against tokens.
- [ ] Visual regression tooling configured and baselines reviewed.
- [ ] i18n string-extraction and hard-coded-string lint.
- [ ] Pseudo-localization in test pipeline.
- [ ] RTL parity check for at least one critical flow.
- [ ] Performance budgets per surface in `budgets.json`.
- [ ] Lighthouse / WebPageTest CI configured.
- [ ] Design-system documentation site (often part of DOCS).
- [ ] Microcopy guidelines documented.
- [ ] Research notes versioned in `design/research/`.
- [ ] Usability-testing template.
- [ ] CONTRIBUTING.md links to this document and [DOCS_SKILLS.md](DOCS_SKILLS.md).

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement
  mechanism is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is
  wired in.
- **PATCH**: clarification, typo, example fix, no behavioral
  change.

## 11. Open questions

- WCAG default: 2.2 AA assumed; some projects need 2.1 (older
  conformance regimes) or AAA.
- Visual regression tool choice: Chromatic, Percy, Playwright
  screenshots, or scripted — per-project ADR.
- Mobile-native vs. cross-platform vs. web-first: each has its
  own accessibility tooling and its own divergences.
- Embedded UI (dashboards, IoT screens, CLI TUIs): how the design
  principles adapt — TUIs in particular have different a11y
  considerations.
- Voice and conversational interfaces: extending principles to
  non-visual surfaces (a future MINOR or sibling doc).
- Generative-AI surfaces: when output is non-deterministic, how to
  specify states, errors, and trust signals.
- Localization scope: full i18n vs. multilingual-content only vs.
  English-only with fallback — per-project policy.
- Designer-agent collaboration: when the agent generates designs
  vs. when it synthesizes humans' designs — likely project-
  configured.

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for design agents in the UX / UI / Product
  Designer role.
- Inherits CI-enforcement meta-rule, allow/deny structure, and
  SemVer discipline from [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.
- Adopts WCAG 2.2 AA as default accessibility floor.
- Cross-cutting: engages with PLAN (design-system ADRs), WRITE
  (component implementation), TEST (visual regression, a11y), DOCS
  (design-system docs), and OPS (performance as UX).

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
