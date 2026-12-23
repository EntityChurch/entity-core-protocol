# docs/proposals/ — core-protocol proposal workspace

The RFC-style proposal workspace for `entity-core-protocol` (per `CONTRIBUTING.md` §"Substantive
changes"). Mirrors the `entity-system-architecture` workspace structure so proposal work stays clean
and isolated from the normative `specs/` surface.

- `docs/proposals/{active,banked,declined,implemented}/` — proposals (the ratifiable unit), **state by
  directory**: `active/` work is owed now · `banked/` may be adopted, not being worked, still in review — it returns
  to `active/` when a named deployment needs it · `declined/` **not adopted**, kept as the record of the work so it
  can be reviewed or picked up if the analysis changes · `implemented/` folded, now a design record. A proposal states motivation → design →
  alternatives → **conformance-corpus demonstration** → impact on implementations. It lands as a spec
  edit at ratify/fold (`specs/` is the folded result; the spec's own `**Version**:` header is the
  source of truth).
- `docs/research/{explorations,reviews}/` — pre-proposal design work and cross-impl absorption.
- `docs/status/` — ephemeral dated status / handoffs.

**Lifecycle:** DRAFT → discussion → conformance gate (demonstrated against the corpus, not argument
alone) → ratify = fold into `specs/` + record. The wire core is locked ([ADR-0002]); the open frontier
is non-functional hardening + editorial/consistency reconciliation (`ROADMAP-CORE-PROTOCOL.md`).

The architecture team manages this repo directly (it *defines*; the impl repos *implement*). Proposals
here are authored by the arch team, frequently surfaced by the cross-substrate conformance cohort
(keystone) — see each proposal's provenance.
