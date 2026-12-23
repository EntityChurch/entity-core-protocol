# PROPOSAL — the negotiation floor carries one of three fields, and §4.5a is absent entirely

**Status:** **FOLDED 2026-11-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.31`, as carried into the stabilization fold 2026-10-22** by `PROPOSAL-POST-0.8.3.30-B-ONE-FLOOR-PEER-REACHES-EVERY-OTHER-AND-THE-CORE-STABILIZES-ON-IT` §4: its §9.1 rows and §9.2 row; its vector-naming delta does not ride (its precedent no longer exists).  DRAFT
**Tier:** core
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §9.1, §9.2, §4.5
**Provenance:** surfaced by `entity-system-conformance`
`ROUTING-2026-09-11-b-entity-system-architecture-the-floor-row-and-the-tested-rules-are-disjoint`
§1 (`F4`) and §6 (`F7`), authoring `resource_bounds` + `negotiation` against `core-0.8.2.21`.
Diagnosis and scope extended here.

---

## 1. Motivation

### 1.1 The measured inversion

The conformance seat authored requirement files for the reference oracle's `negotiation` category
and found the floor and the tested rules to be **disjoint sets**:

| | |
|---|---|
| §9.1 rows covering §4.5 | **1** — `protocols`, and nothing else |
| Reference checks measuring that row | **0** of 1239 register rows |
| Reference checks in the core-profile `negotiation` category | **4** — all four measure §4.5 MUSTs with **no floor row** |

The one rule the inventory names, nothing tests. The rules that are tested are in no inventory.
**Neither instrument can see this**: the check register derives from the oracle's declarations, the
conformance inventory from §9, and the gap is exactly the space between them.

### 1.2 The gap is wider than the packet reported

The packet named two unrowed MUSTs. Re-measured here at `entity-core-protocol` `78b883d`, reading
§4.5 and §4.5a in full rather than the two obligations the four checks happened to exercise:

| Obligation | Level | §9 |
|---|---|---|
| `hash_formats` empty intersection → `400 incompatible_hash_format` (§4.5) | MUST | **no row** |
| responder's own `key_type` ∉ initiator's `key_types` → `400 unsupported_key_type` (§4.5) | MUST | **no row** |
| §4.5a(1) wire/identity-surface entities authored under the active format | MUST | **no row** |
| §4.5a(2) MUST NOT author a wire/identity-surface entity outside the active value | MUST NOT | **no row** |
| §4.5a(4) MUST NOT re-derive a *received* identity's `content_hash` under another format | MUST NOT | **no row** |
| §4.5a(5) cap chains do not cross format boundaries; mint fresh under the active format | MUST | **no row** |
| `protocols` non-intersecting / absent / empty (§4.5) | MUST | ✅ one row |

**§4.5a is headed *"Authoring under the active `content_hash_format` (normative)"* and contributes
zero rows to the floor.** §4.5a(4) is the prohibition that the entire v7.69 revision was written to
state — it names the precise violation a reference connect handler shipped — and a peer can violate
it today and clear §9.1.

### 1.3 Root cause, and it is a reasoning error rather than an oversight

The v7.69 fold that created §4.5's two-shape model and all of §4.5a recorded, in its own summary:

> **Conformance floor (§9.1) UNCHANGED** — a base Ed25519+SHA-256-only peer stays conformant.

That sentence is **correct about the question it asks and silently answers a different one.** The
floor was rightly not *raised*: no peer is obliged to support SHA-384 or Ed448. But the obligations
above do not bind only multi-format peers —

- a SHA-256-only peer still MUST reject a disjoint `hash_formats` hello with
  `400 incompatible_hash_format`;
- an Ed25519-only peer still MUST reject an initiator whose set omits `ed25519` with
  `400 unsupported_key_type`;
- **every** peer, single-format included, MUST NOT re-derive a received identity's `content_hash`
  under its own format (§4.5a(4)) — and a single-format peer is *exactly* the one that will do it,
  because locally the two derivations agree.

**"Do not raise the floor" was applied as "do not touch §9.1", and the rules that bind at the
existing floor went unrowed.** That is the mechanism to name, because it is repeatable: any fold
whose summary says *floor unchanged* should be read as a claim about the floor's **height**, never
about its **membership**.

### 1.4 The vectors exist, and their home was an unresolved fold question

`F7` reported that the four checks cite `NEGOTIATE-FORMAT-1` and `NEGOTIATE-KEYTYPE-1` as authority
and that **nothing defines them**. The negative was scoped to `entity-core-protocol/specs/**` and
`entity-system-architecture/specs/**`. Widened to both regions of the search path, **the ids exist
and are fully defined**, with arms, in the pre-split archive:

`PROPOSAL-V7-V7.69-CONTENT-HASH-FORMAT-NEGOTIATION-SEMANTICS.md` (archive,
`v7.0-core-revision/proposals/implemented/`):

> **New vector — `NEGOTIATE-FORMAT-1`.** Peer A advertises `["ecfv1-sha384","ecfv1-sha256"]`, peer
> B advertises `["ecfv1-sha256"]`. Connection MUST negotiate active = `ecfv1-sha256`; both author
> SHA-256; a full EXECUTE-with-cap round-trips ALLOW. Variant: A=`["ecfv1-sha384"]`,
> B=`["ecfv1-sha256"]` (disjoint) MUST reject `400 incompatible_hash_format` at hello.
>
> **New vector — `NEGOTIATE-KEYTYPE-1`** (codifies locked M2 semantics): A is Ed448, B is Ed25519,
> both advertise `key_types ⊇ {ed25519, ed448}`; mutual verifiability holds; each signs with its
> own key; round-trip ALLOW. Variant: B advertises only `["ed25519"]` while A's identity is Ed448 →
> B MUST reject `400 unsupported_key_type`.

And the same proposal's open-questions section records why they have no normative home:

> **`NEGOTIATE-FORMAT-1` placement.** New core vector vs folded into `GUIDE-CONFORMANCE`. Lean:
> core vector (it pins a §4.5a MUST).

**The placement question was never answered, so the fold never placed them.** The definitions were
implemented anyway — 21 generated peers in `entity-core-keystone` run both today, and the cohort's
own reports cite them as `V7 v7.69 §4.5` — while every consumer's citation resolves to a section
that does not mention them.

This is a **fourth species** beside the three already on the ledger, and its fix is different from
all of them:

| Species | Content | Pointer | Fix |
|---|---|---|---|
| `CQ-8` stale citation | present | wrong coordinate system | re-point (free) |
| `CQ-3` unperformed action | landed | correct | **perform the action**; re-pointing resets the clock |
| pointer to nothing | absent | resolves to a real section saying something else | author the requirement |
| **this one — orphaned definition** | **present, precise, implemented** | **resolves nowhere** | **fold the definition into a normative home** |

The distinguishing tell: **the implementations agree with each other.** A definition that twenty-one
peers implement identically is not missing content — it is content that was ratified socially and
never filed.

---

## 2. Design

### 2.1 §9.1 gains four rows (MUST tier)

Appended in §9 document order per §8.5a's reorder-and-append rule; existing ids do not move.

```
- **`hash_formats` negotiation (§4.5)** — an empty `hash_formats` intersection MUST be rejected
  with **`400 incompatible_hash_format`**. Binds every peer, single-format included: the rejection
  is required, the multi-format *support* is not.
- **`key_types` mutual verifiability (§4.5)** — the responder MUST reject with
  **`400 unsupported_key_type`** when its own identity `key_type` is absent from the initiator's
  advertised `key_types` set. The responder-side gate is the MUST; the symmetric earliest-reject
  guarantee rests on the §4.5 SHOULD to advertise the full accept-set and is not part of this row.
- **Authoring under the active `content_hash_format` (§4.5a items 1, 2)** — wire/identity-surface
  entities (envelope framing, capabilities minted for the connection, signatures) MUST be
  content-hashed under the connection's active format, and MUST NOT be authored outside it. Content
  entities travel self-describing under their home format and are excluded (§4.5a item 2).
- **Received-identity references are not re-derived (§4.5a item 4)** — a peer MUST NOT re-derive a
  received identity's `content_hash` under a different format to construct a reference to that
  identity. One derivation function, not two (§1.8, §5.2, §5.3).
```

**§4.5a(5) is deliberately not a floor row** — it is unobservable on a single-format deployment and
its failure mode is subsumed by items 1 and 2 at the moment a chain is transmitted. Recorded here so
the omission is a decision rather than a gap, per §8.5a's retired-row reasoning.

**Each row cites §4.5/§4.5a as the authority and restates nothing.** Per the three existing §9.1
rows that carry the warning explicitly, the body section wins on any disagreement and the row is the
defect.

### 2.2 §9.2 gains one row (SHOULD tier)

§4.10(c) connection admission is named and **excluded** by §9.1's resource-bounds row and appears
nowhere in §9.2, so it is a SHOULD that the inventory removes from one tier without adding it to the
other:

```
- **Connection / handshake admission (§4.10(c))** — a peer SHOULD bound concurrent connections and
  refuse over-bound connections cleanly (`503 too_many_connections` or a connection close). A peer
  MAY rely on an external admission layer rather than self-limiting; the `resource_bounds` gate
  scores this as a non-failing WARN.
```

### 2.3 §4.5 names its two vectors, as §4.5 already does for `AGILITY-UNKNOWN-1`

The precedent is in the section already: §4.5's unsupported-`key_type` paragraph names
`AGILITY-UNKNOWN-1` and states its satisfaction mode. `NEGOTIATE-FORMAT-1` and
`NEGOTIATE-KEYTYPE-1` get the same treatment, with the arms from §1.4 verbatim and a declared class
(`validate-peer` check, per `SPECIFICATION-FORMAT` §8.5).

**This answers the v7.69 placement question as *core vector*, which is the lean the proposal
recorded and the outcome the cohort implemented.** No behavior changes; twenty-one peers already
pass these arms.

---

## 3. Alternatives considered

**Leave §9.1 alone and let the checks cite §4.5 directly.** Rejected: it makes the floor's silence
load-bearing. A seat reading §9.1 to learn what a `core` peer owes would conclude that re-deriving a
received identity is conformant, and §1.8 says it is the bug that produced this section.

**Add every §4.5/§4.5a MUST as a row.** Rejected: §4.5a(5) is not cross-peer observable at the floor
and a row no check can reach is the defect §8.5a names. Excluded deliberately and recorded in §2.1.

**Fold the vector definitions into `GUIDE-CONFORMANCE` instead.** This was the v7.69 alternative.
Rejected for the reason that proposal itself gave — the vectors pin a §4.5a MUST, and a normative
obligation's exercise belongs with the obligation. The guide keeps the class taxonomy; the spec
keeps the arms.

---

## 4. Impact on implementations

**None expected, and that is the claim to check rather than assume.** All four new rows state
obligations already in normative body text; the cohort's own conformance reports show the two
negotiation vectors passing on twenty-one generated peers. The proposal's job is to make the floor
say what the body already binds.

**What changes is measurement**, and in the direction that costs work: four obligations move from
*binding but unrowed* to *binding and addressable*, so the conformance seat's `unallocated` count
for `negotiation` drops to zero and the reference oracle's four `negotiation` checks acquire a
floor row to declare.

**Two falsifiable predictions are carried from the filing seat and are settled by the first
differential, not by this document** — both assert that a check requires a field §3.8 and §4.5 make
optional:

- `negotiation/format_advertised` asserts the responder's hello carries a **present, non-empty**
  `hash_formats` list. §4.5's table: `hash_formats` **Required: No**, default `["ecfv1-sha256"]`.
- `negotiation/keytype_advertised`, the same against `key_types` (**Required: No**, default
  `["ed25519"]`).

**Read against the §1.4 definitions, both predictions hold on the text.** `NEGOTIATE-FORMAT-1`'s
advertisement is the vector's **setup** — *"Peer A advertises …, peer B advertises …"* — and the
assertion is on the negotiated outcome. The checks promoted a precondition to an obligation. A peer
omitting `hash_formats` and taking the default is conformant under §4.5 and fails
`format_advertised` today. **Routed to `entity-core-go` as check-design, not a spec gap.**

---

## 5. Conformance-corpus demonstration

Owed, and it is a differential rather than an argument: the four `negotiation` checks re-run against
a peer that omits `hash_formats` from its hello and takes the §4.5 default. Under this proposal that
peer is conformant on all four rows. **This proposal does not author the check set** — per
`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 4, the arms are canonicalized from what the peers surface,
and here they were surfaced in 2026-06 and never canonicalized.

## Cell disclosure

**Read from:** `entity-core-keystone` `785ef691` `2026-11-06`, `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134 live). The vector column is the table's own source read of check names, not an execution.

**No cell:** the §9.1 rows and the §9.2 row this fold carries are negotiation and connection admission, which the table does not enumerate.
