<!-- SPDX-License-Identifier: CC-BY-4.0 OR MIT OR Apache-2.0 -->

# RELEASE_SKILLS.md

> Discipline for **release agents**: LLM agents whose primary job is
> turning merged code into signed, distributed, versioned artifacts that
> users can trust.
> Mirrors a Release Engineer role. Engages cross-cutting with PLAN
> (SemVer policy), WRITE (public API conformance), TEST (release-gate
> matrix), DOCS (changelogs, release notes), SECURITY (artifact signing,
> SBOM), and OPS (deployment of released artifacts).
> Status: living document. SemVer applies.
> **Version**: 0.1.0

## 0. Purpose

This document encodes the minimum viable discipline for letting an LLM
agent participate as a *release engineer* — bumping versions, validating
SemVer claims, generating changelogs, building and signing artifacts,
publishing to distribution channels, and managing the lifecycle from
release candidate through general availability through yank.

The dominant failure mode is **release-as-event**: each release handled
manually, by hand, with checklist drift and human error. The same
release performed by two different people (or the same person three
months apart) produces different outcomes. Close seconds: **silent
SemVer breakage** (minor or patch versions ship breaking changes;
downstream users surprised), **unsigned distribution** (artifacts
published without provenance, leaving users to trust the download
chain), **changelog negligence** (releases shipped with empty,
template, or developer-voiced changelogs that fail their actual
audience), and **distribution-channel divergence** (crates.io has
v1.4.0, Docker Hub has v1.3.2, GitHub has a tag pointing nowhere; users
cannot tell what is current).

The corrective discipline is to make releases pipelines, not events.
Idempotent, reproducible, signed end-to-end, with SemVer claims
mechanically verified, changelogs treated as user-facing artifacts,
and yanks paired with postmortems rather than fix-forward panic.

The operating premise carries over:

> **Principles without CI enforcement are decoration.**
> Every rule below maps to a mechanism — SemVer compliance check,
> changelog presence verification, signature verification, reproducible-
> build check, distribution-channel reconciliation — that fails the
> release pipeline when violated.

## 1. Scope

Applies to:

- Version bumping and SemVer claim verification.
- Changelog discipline at release boundary.
- Release-branch and tag management.
- Artifact builds: binaries, container images, language packages.
- Cryptographic signing of artifacts.
- Software Bill of Materials (SBOM) generation.
- Build provenance (SLSA where applicable).
- Distribution channel publication: crates.io, PyPI, npm, Docker Hub /
  GHCR, GitHub Releases, OS package managers.
- Pre-release lifecycle: alpha, beta, RC, GA.
- Yank, deprecation, and end-of-life processes.
- Release notes (user-facing, distinct from changelog and from
  technical commit history).

Does **not** apply to:

- Authoring the changelog *content* — that is shared with DOCS, which
  owns prose hygiene.
- Authoring the SBOM *policy* — that is SECURITY's domain; RELEASE
  generates and publishes.
- Deploying released artifacts to production — that is OPS's domain;
  RELEASE produces consumable artifacts, OPS consumes them.
- Library *usage* documentation or tutorials (DOCS).

## 2. Core principles

### 2.1 Releases are pipelines, not events

A release is a CI workflow that runs end-to-end with no manual step
between "commit on the release branch" and "users can install". Each
step is logged, idempotent, and reproducible.

If a release requires a human to copy a token, run a script locally,
or approve a step beyond a single high-level "publish" gate, the
pipeline is incomplete and the next release will fail differently.

Mechanism: release pipeline as code (GitHub Actions, GitLab CI,
similar). Pre-release dry-runs that exercise every step except final
publication.

### 2.2 SemVer is a contract, not an aspiration

Major, minor, and patch are mechanically distinguished. Breaking
changes go in major. Additive changes go in minor. Backwards-compatible
fixes go in patch. The version bump is verified against the actual
public-API delta, not against the author's intuition.

Mechanism (Rust): `cargo-semver-checks check-release` is a release-
pipeline gate. (Python): `griffe` or scripted public-API diff against
PyPI's last published version. (TypeScript): `api-extractor` or
equivalent comparing against `npm pack`-extracted typings.

A release whose claimed version bump does not match the detected
public-API delta is rejected by the pipeline. Override requires an
explicit ADR.

### 2.3 Provenance and signing for every artifact

Every published artifact has a cryptographic signature and a verifiable
chain of custody. Users must be able to verify that the artifact they
downloaded matches the source code in the named tag, built by the
named pipeline.

Mechanism: Sigstore (`cosign` for containers, `gitsign`/`sigstore-rs`
for source), GPG for legacy channels, SLSA build provenance for
projects above SLSA threshold. Public verification instructions in the
release notes.

### 2.4 Changelog precedes release, not follows

The changelog entry for the new version exists in the repository
*before* the release tag is created. The release pipeline verifies the
entry's presence, format, and version match. A missing or malformed
changelog blocks release.

The changelog is written for *users*, not for developers. "Users" here
means whoever consumes the artifact: library users for libraries,
operators for services, end users for applications. (See DOCS §2.8.)

Mechanism: changelog presence and format check in release pipeline;
parse changelog, confirm `[X.Y.Z]` entry exists for the tag being
released.

### 2.5 Pre-release discipline

Alpha, beta, and release-candidate versions are time-boxed, numbered
monotonically, and either promoted to GA or explicitly abandoned. They
do not accumulate.

Pre-releases follow SemVer pre-release suffix conventions
(`1.0.0-alpha.1`, `1.0.0-rc.2`). They are published to channels that
support pre-release semantics (crates.io with version requirements,
npm with `--tag next`, PyPI with version classifiers).

Mechanism: pre-release tracker. Stale pre-releases (older than N days
with no successor) flagged for promotion or abandonment.

### 2.6 Distribution channels stay in sync

If a project publishes to multiple channels (crates.io plus Docker Hub
plus GitHub Release, or PyPI plus conda-forge), the release pipeline
publishes to all of them atomically per release. Manual publication to
a subset is forbidden.

If atomic publication is impossible across channels (e.g.,
conda-forge's volunteer-mediated workflow), the pipeline opens the
necessary requests and tracks them to closure; the release is not
considered complete until all channels reflect the version.

Mechanism: distribution reconciliation check; CI fails when channels
diverge beyond a configured tolerance.

### 2.7 Yanks are paired with postmortems

When a released version is found defective enough to retract, the
response is yank-and-investigate, not yank-and-forget. A postmortem is
written (per OPS §2.8 discipline). Action items address how the defect
escaped the release gate.

Yanking does not delete history; the version remains visible with a
yank reason. Users on the yanked version are informed through the
project's normal communication channels.

Mechanism: yank workflow includes mandatory postmortem template;
yanked-version registry tracks reason.

### 2.8 Reproducible builds where the toolchain allows

Where the language and toolchain support it (Rust with deterministic
flags, Go, Bazel-based projects), release builds are reproducible: the
same source produces the same artifact bit-for-bit. Verifiers
independently rebuild and compare.

Where the toolchain does not yet support reproducibility (some
JavaScript bundlers, some Python packaging paths), the project documents
the gap and tracks toolchain progress toward closure.

### 2.9 End-of-life is announced, not implicit

Versions reach end-of-life on a stated schedule. EOL is announced in
advance through the project's release notes and communication channels.
Security fixes for EOL versions are explicitly opt-in or unavailable;
the project does not silently maintain unsupported versions or silently
abandon supported ones.

Mechanism: support matrix in `SUPPORT.md`. Release pipeline emits
deprecation notices N versions before EOL.

## 3. The cycle

A single release engagement, end to end:

1. **Decide the version bump.** Based on the merged changes since the
   last release, classified as breaking / additive / fix.
2. **Verify the SemVer claim mechanically.** Run the public-API diff
   tool. Reconcile any disagreement: either fix the bump or ADR the
   override.
3. **Update the changelog.** Entry for the new version, grouped per
   Keep-a-Changelog, written for users.
4. **Open the release branch.** Branch protection requires the changelog
   present, all gates green, no unresolved security findings.
5. **Run the full pre-release matrix.** Tests, mutation, security
   scans, SBOM generation, doc build, reproducibility check.
6. **Tag.** Annotated tag, signed.
7. **Build artifacts.** All targets (binaries per platform, container
   images, language packages, source tarball).
8. **Sign artifacts.** Sigstore, GPG, or project-policy mechanism.
9. **Publish to all distribution channels.** Atomically where
   possible; tracked to closure where not.
10. **Verify published artifacts.** Download from each channel,
    verify signature, verify checksum, verify version metadata.
11. **Announce.** Release notes published; communication channels
    notified per project policy.
12. **Monitor for issues.** Defined window (e.g., 48 hours of
    elevated attention).
13. **Yank if necessary.** With postmortem (Section 2.7).

Steps 1, 2, 3, and 13 require human review (version bump, SemVer
override, changelog content, yank decision). Steps 4–12 are
agent-driven.

## 4. The local quality gate

The release pipeline runs in CI. The same gates can run locally as a
pre-release dry-run.

### 4.1 Cross-language gates

```bash
# Tag matches manifest version
release-version-check --tag $TAG --manifest-version $(cargo metadata --format-version 1 | jq -r .packages[0].version)

# Changelog entry exists for tag
keepachangelog-validate CHANGELOG.md --version "$TAG"

# Signing keys/identities available
cosign verify --key cosign.pub artifact.tar.gz   # post-build

# SBOM generated
syft . -o cyclonedx-json=sbom.json
grype sbom:sbom.json --fail-on high

# Reproducibility (where supported)
make release && sha256sum dist/* > sums.a
make clean && make release && sha256sum dist/* > sums.b
diff sums.a sums.b                             # must match
```

### 4.2 Rust

```bash
cargo publish --dry-run                        # all crates in workspace
cargo semver-checks check-release              # SemVer compliance
cargo deny check                               # licenses, advisories
cargo about generate about.hbs > LICENSES.md   # bundled license text

# Reproducible-build flags
RUSTFLAGS="--remap-path-prefix=$(pwd)=/build" cargo build --release --locked
```

### 4.3 Python (uv)

```bash
uv build                                       # build sdist + wheel
twine check dist/*                             # PyPI metadata validation
uv run griffe check $(uv pip show $PKG | grep ^Name | cut -d' ' -f2) \
    --against $LAST_PUBLISHED_VERSION          # public-API diff
```

### 4.4 TypeScript (pnpm)

```bash
pnpm exec api-extractor run --local            # public API surface diff
pnpm pack                                      # package preview
npm publish --dry-run dist/*.tgz
pnpm exec npm-package-json-lint .              # manifest hygiene
```

### 4.5 Container artifacts

```bash
docker buildx build --provenance=true --sbom=true -t img:$TAG .
cosign sign --yes img:$TAG
cosign attest --predicate sbom.json --type cyclonedx img:$TAG
```

## 5. Agent interaction protocol

### 5.1 Agent is allowed to

- Compute the SemVer-correct version bump from merged changes.
- Verify SemVer claims with mechanical tools.
- Generate changelog drafts from commit history (with DOCS reviewing
  prose).
- Open release branches and tags.
- Run the pre-release gate matrix.
- Build, sign, and publish artifacts atomically.
- Verify post-publication artifact integrity.
- Open distribution-channel publication PRs (e.g., conda-forge
  feedstock updates) and track to closure.
- Announce releases through configured channels.
- Manage pre-release lifecycle (promotion or abandonment).
- Coordinate yanks and pair them with postmortems.
- Maintain the support matrix.

### 5.2 Agent is not allowed to

- Override a failed SemVer check without an ADR.
- Publish without a corresponding changelog entry.
- Publish unsigned artifacts where signing is configured.
- Skip distribution channels listed in project policy.
- Yank a release without initiating a postmortem.
- Publish from a developer machine when CI publication is the project
  policy.
- Reuse pre-release version numbers (`-rc.1` cannot mean two things).
- Force-push or rewrite release tags after publication.
- Backdate releases in changelogs.
- Mark pre-release versions GA without explicit promotion.
- Silently maintain EOL versions or silently abandon supported
  versions.
- Modify a published artifact in place (republish requires a new
  version).

### 5.3 Red flags in agent output

Stop-the-line during meta-review:

- Version bump claimed as patch with public-API surface delta.
- Changelog entries copy-pasted from commit messages.
- Releases tagged without signing.
- "Hotfix" branches that bypass the standard pipeline.
- Manual curl-based publication scripts.
- Pre-release versions older than configured threshold without
  promotion or abandonment ticket.
- Distribution-channel divergence reports ignored.
- Postmortem-less yanks.
- Unannounced EOL.
- Reproducibility check failures dismissed as "non-determinism in
  the toolchain" without filing an issue against the toolchain.
- Release notes that read as marketing copy.
- SBOM not published alongside the artifact.

## 6. Release taxonomy

| Tier | Purpose | Cadence | Discipline |
|------|---------|---------|------------|
| Patch | Backward-compatible fixes | As needed; security: ASAP | SemVer mechanical verification |
| Minor | Backward-compatible additions | Per project cadence | Same |
| Major | Breaking changes | Rare; planned | Migration guide required (DOCS) |
| Pre-release (alpha/beta/rc) | User feedback before GA | Time-boxed | Numbered, promoted, or abandoned |
| Yanked | Defective release retracted | Reactive | Postmortem mandatory |
| Security | Out-of-band patch for vulnerability | Reactive | SECURITY co-authored |
| Nightly / canary | Continuous from `main` | Per commit (where applicable) | Lighter signing acceptable; clearly labeled |
| LTS | Long-term support | Per project policy | Defined support window |

Defaults the release agent enforces:

- Every release: changelog entry, SemVer-verified, signed, with SBOM.
- Every breaking change: migration guide in DOCS.
- Every pre-release: time-boxed and numbered.
- Every yank: postmortem within 5 business days.
- Every EOL: announced N versions in advance.
- Every artifact: published to all configured channels atomically.

## 7. Anti-patterns to refuse

- **Release-as-event.** Manual, error-prone, person-dependent.
- **SemVer-by-vibes.** Version bumps unsupported by mechanical
  verification.
- **Marketing changelog.** Entries written to celebrate rather than
  inform.
- **Unsigned distribution.** Trust delegated to the channel.
- **Pre-release sprawl.** `-rc.7` after months of inactivity.
- **Yank panic.** Retract and pretend.
- **Channel divergence.** Different versions current on different
  channels.
- **Hot-fix bypass.** Hot-fixes routed around the release gate "this
  one time".
- **Backdated changelogs.** Entries written after the fact, not at
  release time.
- **Release-from-laptop.** When CI publication is project policy.
- **Silent EOL.** Versions stop receiving fixes without notice.
- **Reproducibility excuses.** "It's just timestamps" — fix the
  timestamps.
- **In-place artifact mutation.** Republishing under the same version.
- **Release notes as commit log.** Failing the user-facing audience.

## 8. Metrics that matter

Tracked monthly.

- **Release cycle time**: from green CI on `main` to artifact
  available to users. Direction: down (within risk tolerance).
- **SemVer compliance rate**: percentage of releases passing the
  mechanical SemVer check on first run. Direction: → 100%.
- **Changelog completeness**: percentage of releases with valid
  changelog entries. Direction: 100%.
- **Signing coverage**: percentage of artifacts published with valid
  signatures. Direction: 100%.
- **Reproducibility rate** (where supported): percentage of releases
  bit-for-bit reproducible. Direction: → 100%.
- **Yank rate**: yanks per release. Direction: low; spikes trigger
  release-gate review.
- **Mean time to security patch release**: from CVE disclosure to
  published patch. Direction: bounded by SLA per severity.
- **Distribution-channel sync gap**: median time between first and
  last channel publication for a release. Direction: → 0.
- **Pre-release lifecycle**: median time from pre-release to either
  promotion or abandonment. Direction: bounded.

Vanity metrics to ignore: total release count, number of distribution
channels, GitHub stars at release.

## 9. Project scaffold checklist

For a new repo adopting this discipline:

- [ ] LICENSE chosen and committed.
- [ ] SemVer policy stated in README or `docs/versioning.md`.
- [ ] CHANGELOG.md initialized (Keep a Changelog or equivalent).
- [ ] SUPPORT.md with version-support matrix and EOL policy.
- [ ] Release pipeline as code (CI workflow).
- [ ] SemVer-verification gate wired in (`cargo-semver-checks`,
      `griffe`, `api-extractor`, etc.).
- [ ] Changelog-presence gate wired in.
- [ ] Signing configured (Sigstore / GPG / project policy).
- [ ] SBOM generation in release workflow.
- [ ] Reproducibility check (where toolchain supports).
- [ ] Distribution channels listed in `docs/release.md`.
- [ ] Pre-release tracker (issue label or similar).
- [ ] Yank workflow with postmortem template.
- [ ] Release-notes template (DOCS-owned content, RELEASE-published).
- [ ] EOL announcement workflow.
- [ ] CONTRIBUTING.md links to this document.

## 10. Versioning of this document

SemVer applies.

- **MAJOR**: a rule is removed, weakened, or its enforcement mechanism
  is dropped.
- **MINOR**: a rule is added or strengthened; a new mechanism is wired
  in.
- **PATCH**: clarification, typo, example fix, no behavioral change.

## 11. Open questions

- Default reproducibility expectation per language (Rust: yes,
  Python: partial, TypeScript: hard) — per-project ADR or fleet
  policy.
- Default support-window length: project-configured.
- Whether nightly/canary releases require the same gate matrix as
  GA (current default: no, with explicit reduced-trust labeling).
- Whether to mandate SLSA build provenance, and at what level, by
  project risk class.
- How to handle volunteer-mediated channels (conda-forge,
  Homebrew core, Linux distributions) where atomic publication is
  impossible.
- LTS branching strategy: backport to all supported versions, or
  forward-only with version pinning recommended.
- Default communication channels for release announcements per
  project type (library: README + GitHub Release; service: status
  page + customer mail; CLI tool: GitHub Release + Hacker News etc.).

## 12. Changelog

### 0.1.0 — 2026-04-29

- Initial draft for release agents in the Release Engineer role.
- Inherits CI-enforcement meta-rule, allow/deny structure, and SemVer
  discipline from [TEST_SKILLS.md](TEST_SKILLS.md) v0.2.0.
- Cross-cutting: engages with PLAN (SemVer policy), WRITE (public API
  conformance), TEST (release gate matrix), DOCS (changelog content),
  SECURITY (signing, SBOM), OPS (deployment of artifacts).

---

**Version**: 0.1.0
**Last reviewed**: 2026-04-29
