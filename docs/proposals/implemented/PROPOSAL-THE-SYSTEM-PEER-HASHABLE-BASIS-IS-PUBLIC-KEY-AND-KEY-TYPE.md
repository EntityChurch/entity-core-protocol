# PROPOSAL — the `system/peer` hashable basis is `(public_key, key_type)`, and two sections computed a different one

**Status:** **FOLDED 2026-09-09 as `0.8.2.15`.** Reference proposal, written after the fold.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §4.5a item 1a, §4.6's `peer_entity` block, and
`specs/test-vectors/crypto-agility/SEEDS.md`.
**Finding ID:** **F54**, from the conformance-anchor seat.
**Filed here per operator ruling, 2026-09-09:** *core-protocol changes are tracked in this repo,
whoever guides them.* The authoring copy lives in the architecture repo's
`docs/proposals/implemented/core/`; **this is the core-tier record and the two are one change.**

---

## 1. The contradiction

§3.5 defines the type and forbids the field:

```
system/peer := {                                  ; v7.65 — peer_id is NOT a hashable field
  fields: { public_key: ..., key_type: ... }
}
; P×I primitive discipline: peer_id MUST NOT appear in
; the system/peer entity's hashable basis.
```

§1's ECF example agrees (`data: { public_key, key_type }, ; v7.65: peer_id exits hashable basis`)
and §3.5's prose states the consequence: `content_hash(system/peer)` is *"a pure function of
`(public_key, key_type)` and is invariant under wire-form `peer_id` choice."*

**§4.6's `peer_entity` pseudocode and §4.5a item 1a both carried `{peer_id, public_key, key_type}`**
— the pre-v7.65 shape, surviving the change that retired it.

## 2. Why it mattered

`peer_hash` from §4.6 is `signature.signer`; the same value is a capability's `grantee`/`granter`
(§3.6) and the `{peer_id_hex}` path segment. **Two implementers, each conformant to a section they
read, computed different bytes for one identity**, so §5.2's `signer == author` / `grantee == author`
equalities — byte-wise by §5.3 — fail across that pair **at connect, on a correct signature with a
correct key.**

The retired shape also defeated the property its carrying sections asserted: item 1a pins the entity
to the floor so the identity hash is *"the same bytes on every connection in the network"*, and a
basis containing `peer_id` cannot have that, because §4.5's wire-acceptance carve-out permits one key
in more than one `peer_id` wire form — the second-form manufacture **item 4 of the same section
prohibits.**

**The direction was not a new decision.** §3.5 carries the `MUST NOT`; no revision after v7.65 moves
the field back. This restored the document's own rule.

## 3. What landed

`{peer_id, public_key, key_type}` → `{public_key, key_type}` at both sections and in the vector
seeds, each citing §3.5.

**§4.6's `authenticate_entity` is untouched** and still carries `{peer_id, public_key, key_type,
nonce}` — a different type, the challenge payload, where `peer_id` is a signed assertion of the wire
form being presented. A comment now says so, because stripping the field from both blocks is the
obvious wrong sweep.

**Three further sites in the architecture repo folded in the same pass:** `SPECIFICATION-FORMAT`
§8.4.6's second worked example, **`EXTENSION-ROLE` §3.6's `grantee` encoding rule** (which stated the
preimage byte-wise, for exactly the field whose equality breaks) and
`GUIDE-RESTART-AND-PERSISTENCE`. Their arguments survive unchanged — each turns on *"every field is
recoverable from the public peer-id"*, true under the correct basis too, since a peer-id decodes to
`(public_key, key_type, hash_type)`.

## 4. Cohort impact: **zero implementation work owed** — measured, not assumed

**Every ground-up implementation was already correct and the specification was the only thing
wrong.** Verified in all three trees by the anchor seat and reported 2026-09-09:

| Tree | Evidence |
|---|---|
| `entity-core-go` | `core/crypto/identity.go` — *"v7.65 Amendment 1: peer_id is NOT in the hashable basis"* |
| `entity-core-py` | `peer_id_from_identity_entity` — *"carries only (public_key, key_type)"* |
| `entity-core-rust` | builds it at `core/crypto/src/lib.rs` |

**And the wire proves it: 46 generated peers pass at `778 · 0F`.** A peer computing the three-field
basis fails `signer == author` at connect, so a green cohort *is* the measurement.

> **⇒ This fold does not belong in an implementation packet.** No tree changes, nothing to relay,
> no re-measurement owed. **The fold's own commit message reads as though it might have cost the
> trees something, and it did not** — worth stating plainly here, because the next reader of a
> `0.8.2.15` bump will otherwise assume a migration.

**What it does earn is one check**, which is the seats' to build: a connect-identity-hash assertion
that would surface any future peer hashing the three-field basis. `entity-core-go` has it in plan.

## 5. The class

**A rule ruled in prose whose normative pseudocode was never swept** — the same shape as
`PROPOSAL-THE-ID-SCOPE-PIN-NEVER-REACHED-THE-PSEUDOCODE` (§5, which enumerates all three instances)
and as `0.8.2.10`'s thirteen-home sweep. The enforcement point that would have caught it is a
**block-by-block pass over this spec's ~40 pseudocode blocks against the prose rule governing each**
— bounded and completable, unlike a term grep, which structurally cannot reach a code block because
a code block shares none of its rule's vocabulary.
