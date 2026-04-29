---
# SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
status: Accepted
reversibility: one-way door
date: 2026-04-30
tags: [adr, format, yaml]
---

# 2. ADR Format: Markdown with YAML Frontmatter

## Context

The skills-suite project stores ADRs as Markdown files in `docs/adr/`. We need
a format that is:

1. Human-readable (primary audience is code-reviewing humans).
2. Machine-parseable (for linting, indexing, and CI checks).
3. Zero-dependency (no build step required to read an ADR).

## Decision

We will store ADRs as Markdown files with an optional YAML frontmatter block
for machine-parseable metadata (status, reversibility, date, tags). The body
uses standard Markdown sections.

Format:

```markdown
---
status: Proposed | Accepted | Deprecated | Superseded
reversibility: two-way door | one-way door
date: YYYY-MM-DD
tags: [tag1, tag2]
---

# NNN. Title

## Context
...
```

If YAML frontmatter is absent, the linter falls back to parsing the heading
and section structure.

## Consequences

- Positive: ADRs render natively on GitHub, in IDEs, and in static site
generators without any tooling.
- Positive: YAML frontmatter enables automated indexing, dashboards, and
linter checks.
- Negative: Two formats to support (with and without frontmatter). Linter
complexity increases slightly.
- Negative: YAML is sensitive to indentation; malformed frontmatter will
cause linter errors.

## Falsifying outcome

This decision would be wrong if:

- A significant fraction (>20%) of ADRs have malformed frontmatter that
  breaks the linter, causing CI noise.
- Contributors avoid writing ADRs because the YAML frontmatter is perceived as
  bureaucracy.
- An ADR cannot be read and understood by opening it in a text editor with no
  tooling installed.

## Cost of reversal

High. Changing the ADR format after N records exist requires either:

1. A batch migration of all existing ADRs, or
2. Supporting multiple formats forever.

Both are expensive. We commit to this format for the lifetime of the project
or until a supersession ADR is written.

## Alternatives considered

1. **Pure Markdown, no frontmatter.** Rejected: machine parsing requires
   regex heuristics that are brittle. Status and reversibility are critical
   metadata for CI checks; brittle parsing defeats the purpose.
2. **JSON files with a Markdown body field.** Rejected: not human-readable
   when opened in a text editor; violates the zero-dependency requirement.
3. **Structured text format (e.g., reStructuredText).** Rejected: Markdown
   is the lingua franca of the project (all [SKILLS/*_SKILLS.md](../../SKILLS/) docs are Markdown).
   Switching formats for ADRs alone is inconsistent.

## Supersedes

None.
