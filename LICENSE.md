<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Licensing

This work — the SKILLS suite, including all prose, embedded code samples,
configuration examples, and accompanying documentation — is **tri-licensed
under any one of**:

- **[Creative Commons Attribution 4.0 International](LICENSES/CC-BY-4.0.txt)**
  (CC-BY-4.0)
- **[MIT License](LICENSES/MIT.txt)**
- **[Apache License 2.0](LICENSES/Apache-2.0.txt)**

You may choose any of the three. You do not need permission from the
authors to adopt one or another; the choice is yours, made at the moment
of adoption.

## SPDX identifier

```text
SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0
```

This identifier appears at the top of every Markdown file in the suite.

## Why three?

The suite is documentation that contains both prose and code. Different
audiences and adoption contexts have different needs.

**CC-BY-4.0** is the natural fit for prose. It is widely understood for
documentation, courseware, and reference material. Academic, government,
and not-for-profit adopters typically prefer it.

**MIT and Apache-2.0** are the conventions of the software ecosystems the
suite serves. The Section 4 quality-gate snippets in every doc are real
code that adopters will paste directly into their CI workflows. Software-
ecosystem licenses preserve attribution for those snippets without
requiring per-snippet re-licensing.

**Dual MIT-or-Apache** specifically matches the dominant convention in
the Rust ecosystem and is widely accepted in JavaScript and Python
ecosystems. Apache-2.0 also includes an explicit patent grant, which
matters for organizations subject to corporate IP policies.

Adopters pick the license that matches their organizational policy,
their downstream consumers' constraints, or simply their preference. All
three preserve attribution.

## Attribution

Adoption with attribution is straightforward:

> Adapted from the SKILLS suite (<https://example.invalid/skills>),
> licensed under [CC-BY-4.0 | MIT | Apache-2.0].

Replace the URL with the canonical project URL once published. Replace
the bracketed term with the license you chose.

## What "attribution" requires in practice

- Keep the SPDX header in unmodified files.
- For modified files, retain the SPDX header and add your own
  attribution line.
- For derivative works (e.g., a private internal handbook adapted from
  the suite), credit the SKILLS suite in the derivative's
  acknowledgments or equivalent surface.
- For prose excerpts in articles, blog posts, or talks, normal
  citation conventions apply.

## What's not licensed under these terms

- Any third-party material referenced or quoted (Diátaxis, Contributor
  Covenant, Keep a Changelog, etc.) is licensed under its own terms.
- Logos, trademarks, and brand assets (none currently exist; this
  clause is forward-compatible).

## Questions

License questions are governance questions. See [GOVERNANCE.md](GOVERNANCE.md)
for the decision-making process and contact paths.
