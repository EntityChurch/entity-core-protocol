# PROPOSAL — a reserved code is held, not allocated

**Proposes:** the `Status` column of §1.2's `content_hash_format` table and §1.5's `key_type` table has
normative force, stated once: **Production** MUST be supported; **Validated** and **Allocated; validation
deferred** MAY be; **Reserved** is held and not allocated — a peer MUST NOT emit it and MUST refuse it with
the table's unsupported code; the **Experimental** range is deployment-local.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.8`** · revision 1. **Revision 3 FOLDED 2026-10-01 as `0.8.3.16`** — §8; read it first. **Revision 2 FOLDED 2026-10-01 as `0.8.3.12`** (with
`ENTITY-CBOR-ENCODING` 1.9, `ENTITY-NATIVE-TYPE-SYSTEM` 4.5) — §7 closes four sites revision 1 left contradicting it.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.2, §1.5, §4.6 step 0, §8.1, §8.2, §9.3.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that hashes, verifies, or negotiates a format or key type.

**Answers:** `entity-core-keystone` `KS-55`
(`HANDOFF-TO-ARCH-2026-09-08-repin-ready-f57-closed-and-two-new-items` §5) — *give §1.5's `Status` column
a stated force, so* Reserved *answers "may a peer verify this?"* The driving code is `0x02`, which is in
§1.2's table, not §1.5's; both tables use the same vocabulary, so the ruling covers both.

---

## §1 The gap

Both tables carry a `Status` per code — Production, Validated, Allocated; validation deferred, Reserved,
Experimental — and nothing says what a status obliges. §9.3 then permits *"additional hash formats beyond
SHA-256"* and *"additional key types beyond Ed25519"* without limit. So a peer implementing `0x02`
(SHA-512, Reserved) is conformant under §9.3, and a check that sends `0x02` expecting
`400 unsupported_content_hash_format` fails it. Two conformant readings, opposite answers on the wire.

## §2 The force is already implied by landed text — this states it

- **§4.6 step 0** requires *"a supported, **allocated** key_type (§1.5)"*. *Allocated* is a status in the
  same tables, distinct from *Reserved*. The only reading under which that distinction means anything is
  that **a Reserved code is not allocated.**
- **Reserved rows say so in their own notes:** *"usually redundant with 0x01"*, *"mirror of `key_type`
  experimental slot **if needed**"*. A code whose own row doubts it will ever be used is earmarked, not
  assigned.
- **The format code is part of the address** (§1.2: *the `content_hash` address space is the tuple
  `(format_code, digest)`*). An address minted under a code whose assignment is not final is a permanent
  name whose meaning is not fixed — in a universal address space, where every peer must read it the same
  way. That is why Reserved is a **MUST NOT emit**, not a MAY: the harm is to every other peer's reading
  of the address, not to the emitter.
- **Allocated; validation deferred** was already read as *a peer without support is conformant*
  (`0.8.3.1`). This keeps that and adds the converse: support is permitted, because the assignment is
  final even though cross-implementation agreement is not yet measured.

The `key_type` canonical-form table lists canonical forms for reserved codes `0x04`–`0x0A` under the
heading *"Declared allocations"*. Those forms are fixed in advance so that allocation, when it comes,
needs no second decision; the heading is corrected to say so.

## §3 Census

Read from source, not driven: `entity-core-rust` `69a15f7` — `core/hash` supports `0x00` and `0x01`
only (`digest_len_for_format`). `entity-core-py` `7da380f` — `utils/ecf.py` lists `0x02` in
`DIGEST_SIZES` and computes SHA-512 for it, so it recognizes a reserved code. `entity-core-go`
`6da96a7` — no SHA-512 path in `core/`; its check `put_unsupported_content_hash_format_400` already
expects `0x02` refused.

## §4 The deltas

| # | site | change |
|---|---|---|
| **D1** | §1.2, after the seed table | *The `Status` column has normative force `[MUST]`* — the five statuses, single home for both registries |
| **D2** | §1.5, the unsupported-`key_type` sentence | points at D1 |
| **D3** | §1.5 canonical-form table heading | *"Declared allocations"* → canonical forms for allocated codes, fixed in advance for reserved ones |
| **D4** | §8.1, §8.2 | `Required` → `Production`, the seed tables' word |
| **D5** | §9.3 | the two MAY bullets are the Validated and Allocated rows |

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells).

**No cell:** format and key-type admission are not scope cells.

## §5 Conformance — what a check must discriminate

1. **Reserved refused** — an entity under `0x02`: `400 unsupported_content_hash_format`. A hello whose
   `peer_id` key type is a reserved code: `400 unsupported_key_type`.
2. **Production accepted** — the same request under `0x00` (the control).
3. **Allocated is not required** — a peer refusing `0x03` with the unsupported code is conformant; a peer
   accepting it is also conformant. A check MUST NOT require either.

## §6 Impact

- **Wire:** a reserved code is refused everywhere.
- **Implementations:** `entity-core-py` stops recognizing `0x02`. Rust and go already refuse it.
- **Breaking:** for a peer that accepted a reserved code; no conformant peer could rely on one being
  accepted.

---

## §7 Revision 2 — the sites revision 1 did not reach, and one census line

Reviewed adversarially before routing. The rule stands — it is consistent with MUST-ignore, which governs
unknown **fields and extensions** and not a format code inside an address; §1.2 already refused an
unsupported code, and a reserved one is a code no peer supports. Four homes still contradicted it.

1. **`ENTITY-CBOR-ENCODING` §4's construction-vs-verification asymmetry** says the encoder serialises any
   caller-supplied code and can *"serialise and forward"* an unallocated one, and its encode-side vector
   `content_hash.4` uses `128` — inside §1.2's *Reserved (future)* range. Revision 1 re-read that
   document's table and not this paragraph. **Resolution: serialising is not emitting.** A codec's
   construction path is a library function and stays registry-blind, which is what the vector tests; the
   obligation falls on the **peer** that mints or transmits content under a code. *"and forward"* is
   removed — forwarding is transmitting.
2. **Scope of *"refuse one it receives."*** Revision 1 did not say where. A hello's `hash_formats` or
   `key_types` list naming a reserved algorithm could be read as requiring a `400`. It does not: what is
   emitted and refused is a **code in an address** (a hash, a key, a `peer_id`). An identifier in an
   offer list is a value the responder does not support, so it does not intersect (§4.5) — the ordinary
   negotiation outcome. Advertising one is advertising support no peer has, and is forbidden.
3. **§1.5's `0xFE` row** carried the status *"Path-exercise stub"*, which is none of the five statuses
   revision 1 declared to be the single home. §1.5's own text already treats it as experimental
   (*"for `0xFE` (or any other experimental allocation), refusal is conformant"*); the row now says
   **Experimental**.
4. **`ENTITY-NATIVE-TYPE-SYSTEM` §4.5's size table** lists `0x02` with no status, which reads as usable.
   It now names §1.2's `Status` column as the authority for what may be emitted.

**`EXTENSION-ENCRYPTION` §3** adopts this registry discipline for its own three registries and labels
AES-256-GCM *"reserved"* while allowing it in peer mode. That extension is corrected under its own
proposal in the extension corpus.

**Census correction (§6).** *"`entity-core-py` stops recognizing `0x02`"* was imprecise. Its **verify**
path already refuses `0x02` (`SUPPORTED_CONTENT_HASH_FORMATS` is `{0x00, 0x01}`). Its **construction**
path still mints a `0x02` hash on request, and its hash-reference predicate treats `0x02` as valid — that
is emitting, and that is what changes.

### §7.1 Conformance — added to §5

4. **An offer list is not refused** — a hello whose `hash_formats` lists a reserved algorithm's
   identifier alongside one the responder supports is accepted, and the reserved one is not selected.

---

## §8 Revision 3 — "address" is defined, and a `peer_id`'s code has one answer

`entity-core-keystone` reviewed revision 2 against `0.8.3.13`
(`ROUTING-2026-10-01-a-entity-system-architecture-the-review-you-asked-for-two-rulings-pushed-back-the-connect-order-is-not-total-yet-and-gos-worklist-is-half-done`
§2.3). Offer lists are consistent, as revision 2 claimed. Two gaps reproduced. Folded as `0.8.3.16`.

### §8.1 An address is what the protocol dispatches on

Revision 2 said *"a hash, a key, a `peer_id`"* and did not say whether a `system/hash` held as a **value**
inside data is one. **First principles:** the reserved-code obligation exists because a name minted under
an unfixed code becomes permanent and every other peer must read it. *Every other peer must read it* is the
operative condition. A peer reads, and must interpret, the values the protocol itself dispatches on or
dereferences:

- the root's `content_hash` and `included` keys;
- the hashes protocol algorithms resolve: `parent`, `target`, `signer`, `grantee`, `granter`;
- `key_type`;
- `peer_id`.

A hash in application `data` is opaque bytes until something resolves it.

- **Emitting is forbidden everywhere.** A peer does not mint a hash under a reserved code, wherever it then
  puts it. This is unchanged.
- **Refusing happens at dispatch.** A receiver refuses an address carrying the code where it dispatches on
  it. An opaque `data` value is refused when, and if, something resolves it, with the same unsupported code.
  Requiring a receiver to scan application data for hash-shaped values would make every typed `system/hash`
  field a protocol obligation, and would make MUST-ignore-unknown (§2.10) unsatisfiable for any field whose
  type the receiver does not know.

### §8.2 A `peer_id`'s `hash_type` refuses as a key-type fact

`peer_id`'s `hash_type` is its own registry (§1.5: `0x00` identity-multihash, `0x01` SHA-256-form), not
§1.2's table, and it has no status column. So a hello whose `peer_id` has an unknown or reserved `hash_type`
had three answers:

- `400 invalid_request`, step 4: *"does not decode as a peer-id"*;
- `unsupported_key_type`, step 7;
- `unsupported_content_hash_format`, step 1.

**The ruling uses the rule `0.8.3.10` already wrote for step 4:** *a field that decodes but names a value the
version does not allocate is not structure.* A `peer_id` with an unallocated `hash_type` decodes. It names a
value the version does not allocate, in the identity's construction, and §1.5 ties `hash_type` to `key_type`
in one table. So it is **`400 unsupported_key_type`**, ordered with the key types. The same code covers an
allocated `hash_type` this peer does not implement for that `key_type`, which is `0.8.2.29`'s existing
form-refusal code. `invalid_request` is kept for a `peer_id` that does not decode at all.
`unsupported_content_hash_format` never applies: a `peer_id` is not a content hash.

| # | site | change |
|---|---|---|
| **D4** | §1.2, the Reserved bullet | *address* defined as a value the protocol dispatches on or dereferences; emitting is forbidden everywhere, and refusing happens at dispatch; a `peer_id`'s code is `key_type` + `hash_type`, an unallocated or unimplemented `hash_type` is `400 unsupported_key_type`, and `invalid_request` is kept for one that does not decode |

### §8.3 Conformance — added to §5

- A hello whose `peer_id` carries `hash_type` `0x02` (unallocated), with every other field acceptable →
  **`400 unsupported_key_type`**.
- An entity carrying a reserved-format `system/hash` as an opaque `data` value is **admitted**. A request
  that makes the peer resolve it → **`400 unsupported_content_hash_format`**.

**Impact:** a seat answering `invalid_request` for an unallocated `hash_type` changes its code. A seat that
scans data for hash values stops refusing on receipt. **Census not taken**; the checks above take it.
**Cell disclosure:** no cell. This is code dispatch, not scope matching.
