<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# Spec Directory

This directory contains API specifications, JSON schemas, and type contracts
for any services or libraries that expose a public surface.

For the skills-suite documentation project itself, this directory holds
example specs that demonstrate the [SKILLS/PLAN_SKILLS.md](../../SKILLS/PLAN_SKILLS.md) discipline in action.

## Contents

- `openapi.yaml` — example OpenAPI 3.0 spec for a hypothetical skills-suite
  service (demonstrates public-surface marking and schema validation).
- `schemas/` — JSON Schema definitions referenced by specs.

## Quality gate

```bash
redocly lint openapi.yaml
ajv validate -s schemas/*.json -d examples/*.json
```

CI runs the same commands.
