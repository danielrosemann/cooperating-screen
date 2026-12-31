# Licence Audit: Possible Switch to MIT (as of 2026-10-24)

> Technical inventory, not legal advice.
> Update 2026-10-24: sole authorship verified (24 commits, all refs),
> therefore switched to MIT at the owner's request (section 5 of this
> document is superseded); nobody else was contacted.

## 1. Current licence status (evidence)

- `LICENSE` = **GPL-3.0** (full GPLv3 text, commit `beed10b`, 2026-04-16).
  Before: `411edc7` (2026-01-15) contained an MIT licence
  ("Copyright (c) 2026 Daniel"). The MIT → GPL switch was made by the
  same GitHub account (`DaaanielTV`).
- `signaling_server/package.json`: `"license": "GPL-3.0-only"` — consistent with `LICENSE`.
- `cosc/pubspec.yaml`: no `license` entry (`publish_to: 'none'`).
- No `NOTICE`, `COPYING`, `CLA.md`, no DCO/CLA note in `CONTRIBUTING.md`
  or `CODE_OF_CONDUCT.md`. No SPDX headers in the sources checked.
  No git submodules, no lockfiles (`package-lock.json`, `pubspec.lock` missing),
  no shipped `cosc/assets/` (referenced in `pubspec.yaml`, absent from tree).
- Older releases/tags: no tags. The GPL text applies to the current state;
  the MIT file from `411edc7` applies only historically to that state.

## 2. Dependencies (checked without installs, versions from manifests)

Assessment key: data from manifest + public SPDX catalogue knowledge,
**not** verified against the actually installed version (no lockfiles,
no `node_modules`/`.dart_tool`). Check each version before an MIT release.

| Name | Version | Licence (catalogue) | Type | Use | Source | Assessment | Next step |
|---|---|---|---|---|---|---|---|
| express | ^4.18.2 | MIT | direct | runtime (HTTP) | `signaling_server/package.json` + SPDX | unproblematic (unconfirmed) | pin version, check licence file |
| ws | ^8.14.2 | MIT | direct | runtime (WebSocket) | as above | unproblematic (unconfirmed) | as above |
| cors | ^2.8.5 | MIT | direct | runtime (middleware) | as above | unproblematic (unconfirmed) | as above |
| dotenv | ^16.3.1 | BSD-2-Clause | direct | runtime (config) | as above | unproblematic (unconfirmed) | as above |
| uuid | ^9.0.0 | MIT | direct | runtime | as above | unproblematic (unconfirmed) | as above |
| pino | ^8.16.2 | MIT | direct | runtime (logging) | as above | unproblematic (unconfirmed) | as above |
| nodemon | ^3.0.1 | MIT | dev | build/dev | as above | unproblematic (unconfirmed) | as above |
| node:18-alpine | image tag | MIT-like (Node) + Alpine packages | runtime base | Docker base `signaling_server/Dockerfile` | Dockerfile | conditional (OS packages separate) | pull image SBOM |
| nginx:alpine | image tag | BSD-like (nginx) + Alpine packages | runtime delivery | Docker base `web_client/Dockerfile` | Dockerfile | conditional (OS packages separate) | pull image SBOM |
| provider, flutter_webrtc, supabase_flutter, hive, get_storage, flutter_secure_storage, intl, connectivity_plus, permission_handler, pointycastle, cupertino_icons, flutter_lints | ranges per `cosc/pubspec.yaml` | mostly MIT/BSD/Apache-2.0 per catalogue; `flutter_webrtc` bundles native WebRTC binaries (BSD) | direct/dev | runtime/build | `cosc/pubspec.yaml` + SPDX catalogue | unproblematic (unconfirmed), no copyleft indication | `flutter pubspec lock` + check `PUB_CACHE`/licence files per version |
| Roboto fonts | paths in `pubspec.yaml`, files missing | Apache-2.0 (catalogue) | asset | shipped font | `cosc/pubspec.yaml` (files not in tree) | unresolved | attach origin/licence file when adding |

No GPL/AGPL/LGPL visible among direct dependencies. Transitive dependencies
could not be captured reliably without lockfiles — the biggest open point
in phase 2. **No dependency was removed.**

## 3. Contributor and rights analysis (anonymised)

Git history (`main`, as of 2026-10-24): exactly **one natural person**,
appearing under two email spellings of the same account (private +
`users.noreply.github.com`). No `Co-authored-by` trailers, no foreign
authors/committers except `GitHub <noreply@github.com>` as merger on PR merges.
No CLA/DCO agreement in the repo.

| Person/organisation | Contributions affected | Indications of rights ownership | Existing approval | Open clarification needed |
|---|---|---|---|---|
| Repository owner (single person, account from git history) | all commits incl. GPL switch `beed10b` | authorship per git, **no proof** of sole ownership (employer/client possible) | no explicit MIT approval in repo | written confirmation: sole rights + consent to MIT licensing of future releases (incl. handling of GPL legacy state) |
| Possible employer/client | unknown | no indications in repo | no | clarify whether third-party rights exist |
| AI tools (Codex/agents per README/commit messages) | large code shares (incl. "Agent host session" commits) | tool terms of use unresolved | no | check the tool's terms for rights grants, document result |

No statement on percentage authorship; small contributions are classified
neither as meaningless nor as automatically requiring consent.

## 4. Prerequisites for MIT (assessment)

1. Own code: **unresolved** — one person as sole git author, but without
   proof of sole ownership.
2. Third-party contributions: no foreign commits found; **open** remain
   third-party rights (employer/client) and tool terms.
3. Adopted code: no fork indication, no copied snippets with foreign
   headers found; generated files/assets (fonts) **unresolved**.
4. Dependencies: no copyleft blockers visible, but transitive dependencies
   and exact versions **unverified** (no lockfiles).
5. Other content: docs/assets/submodules without own licence notes; missing
   `assets/` and missing font licence file open.
6. Metadata: `LICENSE` and `package.json` consistently GPL; `pubspec.yaml`
   without licence entry — to adjust on switch, **not now**.

## 5. Decision: Category B — approvals required

No licence blocker (category C does not apply), but rights are not
sufficiently documented to switch `LICENSE`/metadata to MIT. Therefore:
**no central licence file changed**, no functional logic touched.

### Required measures (priority)

1. Obtain written MIT approval from the rights holder for future releases
   (scope: whole repo from version/date X; legacy state stays GPL).
2. Clarify and document third-party rights (employer/client) and AI tool terms.
3. Create/pin lockfiles (`package-lock.json`, `pubspec.lock`), verify
   transitive licences per exact version (SBOM), Docker base images via SBOM.
4. Clarify missing `assets/` + font licence file or remove from `pubspec.yaml`.
5. Only then: MIT `LICENSE` with correct copyright, `README` note with
   effective date, `package.json`/`pubspec.yaml` metadata, THIRD-PARTY file,
   changelog entry — as a separate, commissioned step.

### Draft outreach (not sent)

> Subject: MIT licence approval for future releases of cooperating-screen
> Hello […], for the cooperating-screen repository (currently GPL-3.0,
> `LICENSE` + `package.json`) MIT licensing of future releases from
> [version/date] is planned (legacy states stay GPL). Please confirm in
> writing: (1) you hold the necessary rights (no conflicting third-party
> rights), (2) you consent to MIT licensing of future releases. Thanks!

## 6. Changed files

- `docs/license-audit-mit.md` (this file, new): audit findings as a
  preparatory document. No licence, metadata or code change.

## 7. Validation

- `git status --short` / `git diff --check`: clean before writing;
  afterwards only the new audit file expected as untracked.
- No tests run (placeholder test script; no code change).
- All dependency licence data marked **unconfirmed**.
