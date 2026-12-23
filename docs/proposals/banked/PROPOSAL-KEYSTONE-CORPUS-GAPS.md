# PROPOSAL — keystone corpus gaps (vacuous-green closures)

**Status:** **BANKED 2026-10-22.** No spec text; its items are corpus and oracle work (F34, F35, F44 are the reference implementation's oracle; the scalar-`data` vector is this repo's corpus). Its §4.10(b) pointer is wrong: §4.10(b) is the chain-depth limit. Correct it before anything here folds.  DRAFT (2026-07-21)
**Target:** the conformance corpus + oracle — `specs/test-vectors/` (ECF/security vectors, this repo) and the
`validate-peer` oracle (`entity-core-go`, Go handoff); with pointers from `GUIDE-CONFORMANCE §9`
(`entity-system-architecture`).
**Provenance:** keystone cross-substrate sweep — findings **F34, F35, F44** + the **scalar-`data`** accept
gap. Triaged in `entity-system-architecture/docs/research/reviews/ABSORPTION-keystone-findings-F31-F46-and-named-handoffs.md §3`.
**Scope:** corpus/oracle coverage only — **no spec-text change, no wire change.** Each is a hole where a peer
can be conformance-green yet carry a latent bug because the corpus never exercises the shape. Same class and
same remedy as **F29/F30** ("add a vector / fix the probe, re-stamp, cross-bless").
**Sibling of:** `PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING.md` (the spec-text bundle). Corpus gaps ride the
same cohort re-run.

---

## 0. The shared shape

All four are the **vacuous-green** failure class (`GUIDE-CONFORMANCE §7c.4`, the ECF-F30 lesson): a MUST whose
corpus coverage tests only the *reject* path, or only a shape the reference impls happen to share, so a peer
can pass without actually implementing the requirement. None is a spec defect — the normative text is correct;
the *fixtures/probes* under-cover it. Per `CONTRIBUTING.md` the corpus, not the argument, is the contract, so
closing these is a first-class conformance improvement.

## 1. F34 — no tampered **capability/granter**-signature vector (security)

**Gap.** The `security` category's `tampered_signature` flips bytes of the **author** signature only. There is
**no** vector that flips a **granter/capability** signature's bytes while leaving the cap's `content_hash`
unchanged. A peer that memoizes the granter-signature verdict keyed by **cap-hash alone** (rather than by
`(cap_hash, signature_bytes)`) passes every existing check while remaining exploitable — a forged granter sig
over an unchanged cap body is accepted. Surfaced on the keystone wasm-wat peer.

**Fix.** Add `tampered_capability_signature` to the `security` category: a valid cap whose granter-signature
bytes are corrupted but whose `content_hash` is unchanged → MUST reject (`403 capability_denied` on the
authorization path per §5.2a; or the cap-verify failure surface). **Spec note (informative, §4.10(b)):** a
*sound* memoization keys on `(cap_hash, signature)`, not `cap_hash` alone — name this as the headroom lever so
impls that cache verdicts do it safely.

**Owner.** `validate-peer` security register (Go); the §4.10(b) informative note rides
`PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING` if a spec touch is wanted, else stays a GUIDE-CONFORMANCE note.

## 2. F35 — §7a reentry-echo probe does not verify the reentrant EXECUTE (oracle)

**Gap.** The §7a reentry-echo handler (`handleReentryEcho`) services the inbound **reentrant** EXECUTE with
**no §5.2 verification** — so the §7a probe passes even if the peer originates an **unsigned / unauthorized
outbound** EXECUTE on the reentry seam. The outbound-authorization dimension of §6.13(b) is untested. Surfaced
on wasm-wat.

**Fix (oracle probe, not spec).** Have the reentry-echo probe (or a sibling `origination`-class probe) verify
the **author signature + capability chain** on the inbound reentrant EXECUTE, so §7a actually gates the
outbound seam's authorization. This is a `validate-peer` / `conformance_handlers.go` change (Go handoff);
note it composes with the v7.74 §6.13(b) origination normativity already in the spec.

**Owner.** Go (`validate-peer`); arch specifies the probe contract in `GUIDE-CONFORMANCE §7a`.

## 3. F44 — capability caveat **accept-path** untested (security/authz)

**Gap.** The caveat *mechanism* is a §9.1 MUST (constraint key-retention, allowance key-containment,
delegation-caveat depth/ttl — §5.6/§5.7), but only its **reject** paths are oracle-tested. A MUST with
rejection-only coverage is the vacuous-green shape: a peer that never actually *applies* an attenuation (just
rejects malformed ones) passes. (Multisig being root-only is deliberate — not a gap.)

**Fix.** Add an **accept-path** attenuation vector: a delegation that *adds* a constraint / *drops* an
allowance / honors caveat depth+ttl → MUST be accepted **and** the attenuation MUST take effect (a subsequent
request outside the attenuated scope is denied). This mirrors the §6.13 behavioral-presence pattern (test the
*effect*, not just the vocabulary).

**Owner.** `validate-peer` authz/security register (Go); arch specifies in `GUIDE-CONFORMANCE §9`.

## 4. scalar-`data` accept path (codec)

**Gap.** An entity's `data` is **any ECF value**, not necessarily a map (confirmed A-JAVA-010, folded to the
v7.75-labeled §1.1 prose). A peer with a **map-only** `data` model can pass the corpus if no vector stores a
**scalar-`data`** entity — the map-only assumption is then caught only at the §7b behavioral gate, not at the
codec bar where it belongs.

**Fix.** Add a scalar-`data` **accept-path** ECF vector (e.g. an entity whose `data` is a `primitive/int` or
`primitive/string`, not a map) to the `encoding` corpus; every impl must encode/decode it byte-identically.
Standard F29-style **cross-bless + re-stamp** (Appendix-E SHA), then re-vendor to keystone.

**Owner.** `entity-core-protocol` ECF corpus (`specs/test-vectors/ecf-conformance/`), the arch-team-in-core
add-vector/re-stamp loop (F29 precedent).

## 5. Sequencing & conformance

Per `CONTRIBUTING.md` + `GUIDE-CONFORMANCE §4`: the scalar-`data` ECF vector cross-blesses Go×Rust×Py
(byte-identical or spec arbitrates); F34/F44 are `validate-peer` security/authz vectors (Go authors, cohort
runs); F35 is a probe correctness fix. All four ride the **same cohort re-run** as
`PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING` so the matrix runs once. Re-vendor the amended corpus + MANIFEST
to keystone at close (the CDN-corridor meta-rule — not validated until the cross-impl cohort exercises it).

## References

- Determination: `entity-system-architecture/docs/research/reviews/ABSORPTION-keystone-findings-F31-F46-and-named-handoffs.md §3`.
- Precedent: the F29/F30 corpus fold (`ABSORPTION-keystone-corpus-gaps-F29-F30.md`; `be54baf`).
- `GUIDE-CONFORMANCE §7/§7a/§7c/§9` (the conformance-surface map + the pending-vector register), `entity-system-architecture`.
