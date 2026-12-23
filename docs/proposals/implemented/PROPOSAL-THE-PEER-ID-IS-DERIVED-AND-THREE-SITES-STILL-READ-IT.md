# PROPOSAL — a `system/peer`'s `peer_id` is derived, and three normative sites still read it as a field

**Proposes:** one helper, `peer_id_of(peer)`, stated once in §7.4, and every algorithm that needs a
resolved `system/peer`'s identity calls it — §5.5's two root checks and §6.5's signature binding. The
§9.1 ingestion row gains the binding path and a requirement that its check use a non-Ed25519 signer.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.1`** · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.5, §3.5, §5.5, §6.5, §7.4, §9.1
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that builds a peer from §5.5/§6.5 pseudocode, and every conformance seat scoring
the §9.1 ingestion row.

**Answers:** `FM-P3`, `FM-P4`, `FM-P5` — `entity-core-formalization`,
`ROUTING-2026-09-16-c-entity-core-protocol-three-sites-read-a-field-v765-deleted-and-one-of-them-is-a-9-1-floor-must`
(tracker rows `P-3`, `P-4`, and the packet's `P-5`).

**Supersedes nothing.** Completes
`PROPOSAL-THE-SYSTEM-PEER-HASHABLE-BASIS-IS-PUBLIC-KEY-AND-KEY-TYPE` (`0.8.2.15`) and
`PROPOSAL-THE-IDENTITY-ENTITY-HAS-EIGHT-HOMES-AND-THE-LAST-SWEEP-TOOK-THE-TWO-THE-PROPOSAL-NAMED`
(`0.8.2.29`), which removed `peer_id` from the type and from its prose homes. Neither reached the
pseudocode that reads it.

---

## §0 Summary

| | |
|---|---|
| **The defect** | §3.5 types `system/peer` as `{public_key, key_type}` and forbids `peer_id` in its hashable basis. Three normative pseudocode sites read `.data.peer_id` / `.peer_id` off a resolved `system/peer`: §5.5 single-sig root check, §5.5 multi-sig root check, §6.5 signature binding. |
| **Not an ambiguity** | §1.5 and §7.4 state the construction normatively (`derive_peer_id`). There is one reading consistent with the document; the pseudocode is stale. |
| **Floor exposure** | §5.5's root check is a §9.1 floor row (*root capability granter must be local peer*), so the floor required an operation whose only normative algorithm could not run against the normative type. |
| **Cohort (filing seat's census, not re-measured here)** | All three ground-up seats derive from `(public_key, key_type)`, each by noticing the contradiction and patching the call site. The shared answer is evidence about the document, not independent convergence. |
| **Measured cost at a seat** | A recovery narrower than the peer's key-type table — Ed25519-only — did not fail: it bound Ed448-signed chain signatures at no findable path, and every chain rooted at an Ed448 peer failed with `missing signature`. `signature_path_conflict` cannot see this: a wrong path does not collide with the right one. |
| **Security** | None claimed, and the filing seat looked. The root checks fail closed; ingestion fails in availability, not authority. |

---

## §1 The rulings

### D1 — `peer_id_of`, once, in §7.4 (`FM-P3`)

```
peer_id_of(peer):
  code = key_type_code(peer.data.key_type)   ; §1.5 string → code table
  if code is null: return null
  return derive_peer_id(peer.data.public_key, code)
```

`key_type` in `system/peer.data` is a string (§1.5's string table); `derive_peer_id` takes the code.
The helper is the join, and it is where an unallocated `key_type` becomes a null, which each call site
already has a disposition for: the root checks treat it as an unresolvable granter (DENY / skip the
candidate) and ingestion treats it as an unresolvable signer (does not bind). **Three call sites, one
definition** — the shape the filing seat asked for.

A `[MUST]` sentence under it: a `system/peer`'s `peer_id` is derived, never read, and an
implementation derives with the same `key_type` table it verifies signatures with.

### D2 — the ingestion floor row names its path and its discriminating case (`FM-P4`)

§9.1 already carries *Envelope-`included` signature ingestion on ANY received envelope (§6.5)*, so a
new row would duplicate it. The existing row gains the binding path and one sentence: **a check of
this row MUST include a chain whose signer is not Ed25519, for a peer that verifies one.** An
Ed25519-only check passes a peer with the measured defect. The check itself is the implementations'
and the conformance seats' to build; the requirement is stated here.

### D3 — `ml-dsa-65` (`FM-P5`): no edit

The filing seat asked whether `ml-dsa-65` = `0x03`, named in §3.5's comment, is illustrative or an
allocation. **It is an allocation, and the text already says what kind.** §1.5's seed table marks
`0x03` *"Allocated; cross-impl validation deferred"*, and §7.3 says *"Which algorithms a conformant
implementation MUST support is specified in §9.1"*. §9.1 floors Ed25519 only. A peer with no
ML-DSA-65 support is conformant, and the three seats agreeing on its absence is not a divergence.
**Answered by landed text.**

---

## §2 Homes, by subject

Searched both corpora (`entity-core-protocol` `specs/`, `entity-system-architecture` `specs/` and
`guides/`) for `.data.peer_id`, `peer.peer_id`, `granter.peer_id`, `identity.peer_id`.

| site | object | disposition |
|---|---|---|
| core §5.5 single-sig root | `system/peer` | **fixed here** |
| core §5.5 multi-sig root | `system/peer` | **fixed here** |
| core §6.5 `ingest_envelope_signatures` | `system/peer` | **fixed here** |
| `EXTENSION-ATTESTATION` §4.0 `find_signature_by_signer` | `system/peer` | ⛔ **the same defect, in the extension corpus, on the lookup side of §6.5's binding.** Not in the filing seat's census. Swept in `entity-system-architecture` with this fold |
| `EXTENSION-NETWORK` `handle_status` | `system/peer/status`, which **does** carry `peer_id` (§3.13) | correct; no edit |

⭐ **The attestation site is the one the measured cost runs through.** §6.5 binds at a path and
`find_signature_by_signer` looks it up at a path. If they derive differently, the binding and the
lookup disagree silently — the failure mode §0 records, reached from the reading side.

## §3 Conformance

- **Cells crossed:** §9.1's root-trust row and ingestion row. Drive state is disclosed from the
  anchor's table at the fold, not asserted here (`GUIDE-CONFORMANCE` §5.3a).
- **What a check must discriminate:** a chain whose signer's `key_type` is not Ed25519 has its
  signature **bound at and found at** `/{peer_id_of(signer)}/system/signature/{hex(target)}`.

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells, layers L1 `check_permission` · L2 `check_path_permission` · L3/L4 `scope_subset`).

**No cell:** the fold changes no scope-algebra function. It changes how §5.5's root check and §6.5's
ingestion obtain a `peer_id`, neither of which is a layer of the table. The §9.1 rows it crosses —
root capability trust and envelope signature ingestion — are outside the table's enumeration, and the
discriminating case §3 names is a requirement on the check set for the ingestion row.

## §4 Impact

**Implementations:** none that already derive — which is every ground-up seat by the filing seat's
census. A generated peer transcribing the old pseudocode would have read a missing field; now it cannot.
**Wire:** none. **Breaking:** no.
