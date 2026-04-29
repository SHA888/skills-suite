<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Diagrams Directory

This directory contains diagrams-as-code for the skills-suite project.

All diagrams are versioned in the repo as text (mermaid, plantuml, or
structurizr). No proprietary binary formats.

## Quality gate

```bash
mmdc --quiet -i *.mmd -o /tmp/    # mermaid
plantuml -checkonly *.puml        # plantuml
```

CI runs the same commands.

## Example

See `skills-suite-architecture.mmd` for a worked example.
