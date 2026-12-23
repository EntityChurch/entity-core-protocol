# PROPOSAL — a handshake refuses in the order it can know, and the protocol is read first

**Proposes:** an input that fails more than one row of §4.7 is refused by the first failure in a
fixed order — pre-admission · operation · connection state · hello structure · `protocols` · the
remaining negotiation fields — with **no** order fixed among the last group, and a conformance check
that asserts one of them obliged to fail that dimension alone. `authenticate`'s state failures stay
`401 invalid_nonce`, as landed.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.5`** · revision 1. **Revision 3 FOLDED 2026-10-01 as `0.8.3.14`** — §8; read it first. **Revision 2 FOLDED
2026-10-01 as `0.8.3.10`** — §7 corrects four defects in revision 1; read it before §1 step 6 and §4.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §4.5, §4.6, §4.7, §4.11.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements the connect handler or a check against it.

**Answers:** `entity-core-keystone` `KS-56` (`HANDOFF-TO-ARCH-2026-09-07-repin-scoping-two-items-and-one-withdrawal`
§2, re-confirmed in `HANDOFF-TO-ARCH-2026-09-08-repin-ready-f57-closed-and-two-new-items` §5) and `KS-58`
(`HANDOFF-TO-ARCH-2026-09-08-repin-ready-f57-closed-and-two-new-items` §2). Both asked for a precedence
**or** an explicit statement that none is fixed — *"either is fine, but not silence."*

---

## §0 Summary

| | |
|---|---|
| **The gap** | §4.7 fixes the `(status, code)` for each failure and says nothing about an input that fails two. Its only precedence rule (*"the row citing the §4.6 step is controlling"*) does not reach rows 1–3 or 8–9, which cite §4.5 and nothing. |
| **Why it is wire-visible** | A doubly-wrong input gets `409` from one peer and `400` from another, or `incompatible_protocol` from one and `unsupported_key_type` from another. Clients key handling off `code` (§4.7's own premise). |
| **The ruling** | Refuse in the order the responder can **know** each fact — §1. Pin it where a dependency makes one answer wrong; leave it free where nothing does. |

## §1 First principles — the order is a dependency order, not a preference

A refusal is a claim about the input. **A claim is only available once the facts it rests on are
established**, so the order is the order of dependence:

1. **Pre-admission.** Bytes that are not a request (§4.11) have no operation, no state transition and
   no fields. Nothing else can be said about them.
2. **Operation.** An operation name the responder does not implement exists in no state, so its state
   cannot be wrong (§4.7 row 10, already *"in any state"*).
3. **Connection state.** Whether an implemented operation may run now is a property of the
   connection, decided before the operation's handler runs. **Evaluating a hello's negotiation fields
   is running the hello handler**; doing so on a connection where hello is refused means executing an
   operation the state forbids and then reporting a fact about its parameters that cannot matter —
   no value of those fields makes the hello acceptable. This is the dispatch order the rest of the
   protocol already has: resolve (§6.6) → admit/authorize → execute. The two landed precedents agree:
   *address before authentication* (`0.8.2.6`) and *unknown operation before state* (row 10) both put a
   property the request carries independently of the handler before the handler's own evaluation.
4. **Hello structure.** `protocols` absent or empty is a malformed hello (§4.5), decidable without
   comparing anything.
5. **`protocols`.** **Every other hello field is defined by the protocol version** — the key-type
   registry that decodes `peer_id`, the `hash_formats` identifiers, the `key_types` vocabulary. A
   refusal naming one of them is a statement made under a protocol the two peers do not share, and it
   sends the initiator to fix a field whose meaning is not yet agreed. `incompatible_protocol` selects
   the remedy that may change everything else (*change the version*), so it comes first.
6. **The remaining negotiation fields** (`hash_formats`; `key_types`, including the key type the
   hello's `peer_id` encodes). Each is evaluated under the agreed protocol and **neither's meaning
   depends on the other.** A hello failing both is refused truthfully by either code, and the initiator
   must fix both regardless. **No mechanism fails if they are taken in either order**, so no order is
   fixed — making the reference implementations' shared habit a rule would be a convention written as
   a necessity (`AP-24`). What a check may not do is depend on one: it presents a hello failing that
   dimension only.

**`authenticate` is not step 3.** Its connection state **is** its nonce: §4.6 step 1 and the Hardening
block already pin a pre-hello, second, or replayed `authenticate` to `401 invalid_nonce`, and say a
`409` there under-signals a replay. That is a deliberate exception for an authentication-boundary
operation and is unchanged.

## §2 Census — what the ground-up seats do

Read from source, not driven, at `entity-core-go` `6da96a7`, `entity-core-rust` `69a15f7`,
`entity-core-py` `7da380f`.

| seat | state vs content | within hello |
|---|---|---|
| go | state at dispatch (`ValidateConnectionSequence`) before `handleHello` | peer_id key type → protocols (absent, disjoint) → hash formats → key types |
| rust | out-of-order refusal before hello processing | peer_id key type → protocols → hash formats → key types; its comment: *"Nothing pins it"* |
| py | phase check first in `handlers/connect.py` | peer_id key type → protocols → hash formats → key types |

**Steps 1–3 and 6 hold in all three today.** Steps 4–5 do not: all three check the `peer_id`'s key type
**before** `protocols`, including before the absent/empty arm. Under this ruling that check moves below
step 5. Observable only on a hello that fails both, which is exactly the input that made two `go`
checks incompatible (`connect_incompatible_protocol` and `agility_unknown_1`, whose hello sends
`entity-core/v7`, a protocol no responder speaks, and passes only because the key-type check runs
first).

## §3 The deltas

| # | site | change |
|---|---|---|
| **D1** | §4.7, new paragraph after *Precedence (0.8.2.1, FM-1)* | *Refusal order across rows `[MUST]`* — the six steps of §1, the `authenticate` exception, and the check obligation for step 6 |
| **D2** | §4.5, `AGILITY-UNKNOWN-1` sentence | the vector's hello is otherwise acceptable — its `protocols` intersects — so the refusal it observes is the key-type one |

## §4 What this does NOT do

- **It does not reorder §4.6.** The proof-of-possession steps 0–3 keep their landed order; the existing
  *"the row citing the §4.6 step is controlling"* rule stands.
- **It does not change any `(status, code)` pair.** It decides which applicable row answers.
- **It does not fix an order among `hash_formats` and `key_types`** (§1 step 6).

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells).

**No cell:** the fold orders refusals at the connect handler. The cell table models scope matching
(L1/L2 capability cells), and no connect-handler refusal is a cell.

## §5 Conformance — what a check must discriminate

1. **State before content** — a second `hello` after `hello_done` whose `hash_formats` are disjoint:
   **`409 connection_sequence_error`**.
2. **Protocol before key type** — a hello with a disjoint non-empty `protocols` **and** a `peer_id`
   whose key type the responder does not support: **`400 incompatible_protocol`**.
3. **Structure before key type** — absent `protocols` and an unsupported `peer_id` key type:
   **`400 invalid_request`**.
4. **Single-dimension inputs** — every check asserting `incompatible_hash_format` or
   `unsupported_key_type` presents a hello that is acceptable in every other dimension, **including a
   `protocols` set that intersects.**
5. **Control** — the same responder accepts a hello correct in every dimension (a check with no
   control reports an inconclusive measurement as a divergence).

## §6 Impact

- **Wire:** which code answers a multiply-failing connect input. No new code.
- **Implementations:** go, rust and py move the `peer_id` key-type check below the `protocols` arms
  (§2). State-first already holds in all three. A generated peer that evaluates negotiation content
  before connection state changes its order.
- **Checks:** `entity-core-go`'s `agility_unknown_1` hello sends `entity-core/1.0` (§5 case 4) — the
  correction `entity-core-keystone` asked for in `KS-56`.
- **Breaking:** for a doubly-wrong hello only; every single-failure input is unchanged.

---

## §7 Revision 2 — four defects in revision 1, found on review before routing

Revision 1 was reviewed adversarially against the landed text and the three ground-up trees before any
of it was routed. Four things in it were wrong. Each is corrected here and folded as `0.8.3.10`.

### §7.1 Step 6 is ordered: `hash_formats`, then key types `[MUST]`

Revision 1 left `incompatible_hash_format` and `unsupported_key_type` unordered and cited `AP-24`. **That
was the wrong instrument.** `AP-24` forbids writing an *organizational* habit as a necessity; it does not
reach a wire contract. §4.7 declares itself a MUST-emit table because clients key handling off `code`,
and §4.6 pinned its own proof-of-possession steps — which are equally independent of one another — for
exactly this reason: *"the same input yields `401 authentication_failed` from one conformant responder
and `401 identity_mismatch` from another."* Leaving step 6 free re-creates that divergence one table
down. The mechanism that fails when the order is broken is the one §4.6 names: a client, or a check,
that keys off the code.

**Which order** has no dependency argument — neither field's meaning depends on the other — so it is
chosen on cost and on the table: all three ground-up seats already evaluate `hash_formats` before the
`key_types` accept-set (§2), and §4.7's rows list them in that order. **The key type a hello's
`peer_id` encodes is a key-type fact and is evaluated with the key types**, after `hash_formats`. Every
seat is already moving that check below `protocols` under revision 1; under revision 2 it moves one
further step, below `hash_formats`.

### §7.2 A pre-hello or spent-nonce `authenticate` is refused by state, before §4.6 step 0 `[MUST]`

Revision 1 said `authenticate`'s state failures stay `401 invalid_nonce`, *"unchanged."* They were not
unchanged-and-consistent: §4.6's step order puts **step 0** (`400 unsupported_key_type`) before **step 1**
(`401 invalid_nonce`) and says the lowest-numbered failing step MUST win. So a pre-hello `authenticate`
carrying an unsupported key type had two answers in the same document — `400` by §4.6, `401` by §4.7.

**The ruling is the one revision 1's own principle gives.** *"Its connection state is its nonce"* — an
`authenticate` on a connection with **no live issued nonce** (none issued yet, or the issued one already
consumed) is an operation the connection's state forbids, and state precedes content (§1 step 3): no value
of its fields makes it runnable. So that arm of step 1 is evaluated **before step 0** and answers `401
invalid_nonce` whatever else the input carries. A nonce **mismatch** — a live nonce exists and the
presented one differs — is a comparison of content, and keeps its place after step 0. All three ground-up
seats already answer this way (state checked at dispatch, before the key-type gate); the text is what moves.

### §7.3 An operation the connect handler does not implement is `501 unsupported_operation`

Step 2 restated §4.7's row *"Unknown connect operation … `400 invalid_request`."* That row contradicts
`0.8.2.30`, which ruled — for `ping`, on an argument that does not depend on `ping` — that *"a well-formed
call to an unimplemented operation is not a malformed request"*: the connect handler **is** registered at
this path, the named operation is not implemented, and that is §3.3's 501 row exactly, with `400
invalid_request` named non-conformant. The responder cannot tell an operation some extension defines from
one no document defines — *"an operation name the responder does not implement"* is one predicate — so
`0.8.2.30` and the row gave two codes for one input. **`0.8.2.30` carries the argument and §3.3 is the
authority; the row, step 2, the `invalid_request` population list and the 0.8.2.4 *"an unknown operation
is 400"* paragraph are brought into line.** A connect EXECUTE whose operation is absent or not a text
string is malformed and stays `400 invalid_request`, at step 4.

### §7.4 Step 1 and step 4 were too narrow to place every row

- **Step 1** named only §4.11. `non_canonical_ecf` is a §4.11 member already; `unsupported_content_hash_format`
  is not in §4.11's table and was placed nowhere. It is pre-admission **by necessity**: §1.8 item 1 and
  §4.11 refuse a root whose `content_hash` is not the hash of its content before admission (`0.8.2.28`),
  and a peer cannot recompute a hash in a format it does not support — so the format is dispatched before
  the request exists.
- **Step 4** named only `protocols` absent or empty. It now names the class: **a required field of the
  operation's params absent, or not of its declared type** — `protocols` absent or empty (§4.5), an absent
  `peer_id` or `nonce`, a `peer_id` that does not decode as a peer-id, an absent or non-text operation name.
  A field that **decodes** but names a value the version does not allocate (a key type, a hash-format
  identifier) is not structure; it is step 5 or 6.

### §7.5 Hygiene carried with it

Every citation of a §4.7 row **by number** was off by one — rows were renumbered when `incompatible_key_type`
was retired and the citations were not (six sites across both corpora, including `EXTENSION-TREE` Appendix
A). They now name the row by its code, which a future row cannot move.

### §7.6 Census correction

§2's census holds. Two of revision 1's consequences were understated:

- **`entity-core-keystone`'s generated peers**, not only prolog: their `HANDOFF-TO-ARCH-2026-09-08-repin-ready-f57-closed-and-two-new-items`
  §5 records that *every* generated peer orders `protocols` last. All of them reorder.
- **A check that may land on a half-open connection** — keystone's `format_disjoint_reject` is the case
  they named — asserts a content code on a connection whose state now answers first. Such a check MUST
  run on a fresh connection.

### §7.7 Conformance — added to §5

6. **Hash before key** — a hello with `protocols` intersecting, `hash_formats` disjoint, and an
   unsupported `peer_id` key type: **`400 incompatible_hash_format`**.
7. **State before key type at `authenticate`** — a pre-hello `authenticate` whose `key_type` is
   unsupported: **`401 invalid_nonce`**.
8. **Unimplemented connect operation** — a well-formed connect EXECUTE naming an operation the responder
   does not implement, in any state: **`501 unsupported_operation`**.

### §7.8 Impact of revision 2

- **go, rust, py:** the `peer_id` key-type check sits after `hash_formats` (one further move than
  revision 1 asked); an unimplemented connect operation answers `501 unsupported_operation` where any
  seat answers `400`.
- **Checks:** cases 6–8 above.
- **Breaking:** for doubly-wrong inputs and for the unimplemented-connect-operation code.

---

## §8 Revision 3 — the order was not total as landed, and four homes still answered one input twice

`entity-core-keystone` reviewed revision 2 against the text at `0.8.3.13`
(`ROUTING-2026-10-01-a-entity-system-architecture-the-review-you-asked-for-two-rulings-pushed-back-the-connect-order-is-not-total-yet-and-gos-worklist-is-half-done`
§2.1). Every item reproduced against the landed text. Each is corrected below and folded as `0.8.3.14`.
**No `(status, code)` pair is added or retired.** What moves is which applicable row answers, and three
homes that still gave an input two answers.

### §8.1 Step 1 does not include the proof-of-possession row `[MUST]`

Revision 2's step 1 reads *"every §4.11 cause"*. §4.11's cause table includes *"connect-auth
proof-of-possession failure (nonce, signature, identity binding)"*, so every §4.6 failure became a
step-1 refusal that outranks steps 2–7. That undid §4.6's own order: an `authenticate` with an
unsupported `key_type` **and** a bad signature answered `401 authentication_failed` by step 1 and
`400 unsupported_key_type` by §4.6 step 0.

**First principles.** That row is in §4.11 because it carries the frame obligation (answer before
closing), not because a responder knows the fact early. Proof of possession is evaluated over the
**params** of an operation the responder has identified, in a state that permits it. It cannot be known
before the operation, the state or the structure. So **step 1 is every §4.11 cause except that row**,
and the §4.6 steps come after step 4, in §4.6's own order. Steps 5–7 apply only to `hello` and the §4.6
steps apply only to `authenticate`, so the two sequences never compete for one input.

**A strict peer's refusal of a non-canonical `peer_id` form** (§4.6 step 3, *"a connect-auth
pre-admission refusal (§4.11)"*) is a fact about the key type's canonical `hash_type`, which the
protocol version defines. At `hello` it is ordered with the key types (step 7). At `authenticate` it
takes §4.6 step 3's place. Its codes are unchanged.

### §8.2 Connect is pre-authorized in every state, in every home `[MUST]`

Three homes disagreed with §4.2's `0.8.2.6` ruling, or with each other:

- **§6.5's dispatch chart** sends a connect request to the connection handler only *"AND connection not
  established"*. Everything else goes through `verify_request`. That gave an unsigned post-establishment
  `ping` `401` where §4.2 says it MUST be served, and gave a second `hello` `401` where §4.7 says `409`.
  **The guard drops its state clause.** §4.2 has been the authority since `0.8.2.6`, and the chart was
  never brought in line.
- **§4.2's last bullet** says every post-establishment connect request is `409`. That contradicts the
  keepalive sentence two bullets above it, and §4.6 Hardening, which pins a second `authenticate` to
  `401 invalid_nonce` and calls `409` non-conformant there. **It becomes a pointer to §4.7 step 3**, and
  each operation's answer is named.
- **A second `hello`** matched both `409` rows, and the out-of-order row's own example was *"a second
  `hello` after `hello_done`"*. **The rows partition by state.** On an **established** connection it is
  `connection_already_established`. On a connection that is **not established** (half-open, or one whose
  nonce has been consumed by a refused `authenticate`, §8.4) it is `connection_sequence_error`.

**Consequence for §9.1:** the handler-grant row says the rule *"applies to every handler"*, while the chart
pre-authorizes connect and runs neither `check_permission` nor grant resolution for it. **The row excepts
the pre-authorized connect path.** The connect handler's grant is still installed at initialization (§6.9).
Dispatch does not consult it.

### §8.3 An absent `nonce` field is structure

Step 4 listed *"an absent `peer_id` or `nonce`"* → `400 invalid_request`. The `invalid_nonce` row read
*"Nonce mismatch / absent / pre-hello"* → `401`. **The remedy decides.** A request missing a required field
is fixed by sending the field, so it is `400` at step 4. A replay carries a nonce, so the authentication
reading of *"absent"* protects nothing. The row's *"absent"* meant *no nonce issued*, and it now says so:
**a nonce mismatch, or no live issued nonce**. The order still settles the combined case: an `authenticate`
with no `nonce` field on a connection with no live nonce is refused by state at step 3, `401 invalid_nonce`.

### §8.4 An admitted `authenticate` consumes the live nonce, whatever its outcome `[MUST]`

Hardening required single use and invalidation on a state transition. It did not say whether a
**refused** `authenticate` consumes the nonce. So *attempt 1 fails at step 0, attempt 2 carries a bad
signature* answered `authentication_failed` on one responder and `invalid_nonce` on another. Nonces have no
expiry anywhere, so a local TTL moved inputs across the line silently.

**The ruling:** **every admitted `authenticate` on a connection holding a live nonce consumes it**, whether
it is accepted or refused at any later step. A connection whose nonce is consumed without establishing is
dead to the handshake: a second `authenticate` is `401 invalid_nonce` (state), and a second `hello` is `409
connection_sequence_error`. The caller reconnects (*"a new connection requires a new handshake"*, §4.2).
This is the shape that keeps the nonce what it exists to be: one proof attempt per issued challenge. A
responder that allowed retries against one nonce would let a caller probe the step order against a single
challenge.

**A nonce does not expire by time.** A responder that bounds how long a half-open connection may live does
so by **closing the connection** (§4.10), never by invalidating the nonce on a connection it keeps open. A
closed connection takes no further input, so no input crosses the state line.

### §8.5 The `hello` is authored under the floor format `[MUST]`

§4.7 placed `unsupported_content_hash_format` at step 1 and said *"no connect-path step dispatches on
`content_hash_format`"*. But nothing said what format a `hello` is authored in before there is an active
one. An initiator that prefers SHA-384, whose `hash_formats` are disjoint from the responder's, got step 1
or step 6 depending on how it hashed its own envelope. So two conformant initiators sending the same
negotiation got different answers.

**The ruling follows §4.5a item 1a's precedent:** the value that every party must be able to read before
anything is negotiated is pinned to the floor. **Both legs of `hello`** (the EXECUTE and its
EXECUTE_RESPONSE) are authored under **ECFv1-SHA-256 (`0x00`)**. `authenticate` and everything after it is
authored under the active format (§4.5a item 1), with item 1a unchanged.

A responder refuses a `hello` authored otherwise:

- **in a format it does not support:** step 1, `400 unsupported_content_hash_format` (the root cannot be
  checked; unchanged);
- **in a format it supports that is not the floor:** step 4, `400 invalid_request`. A required property of
  the operation is wrong, and the remedy is *re-author at the floor*.

### §8.6 Hygiene

Step 4's *"it is step 5 or 6"* was carried over from revision 1's numbering, which is the defect revision 2
existed to remove. It now reads **step 6 or 7**.

### §8.7 What revision 3 does NOT do

- **It does not reorder §4.6 steps 0–3**, or move the no-live-nonce arm. It places the §4.6 sequence
  relative to §4.7's steps.
- **It does not bind the `hello` lists into the signature.** That is
  `PROPOSAL-A-NEGOTIATED-VALUE-THAT-BEARS-ON-SECURITY-IS-SIGNED-BEFORE-IT-IS-SPECIFIED`'s subject.
- **It does not say whether the responder closes after a refused `authenticate`.** §4.6's
  emit-before-close stands. Closing is still the responder's choice, and §8.4 makes the connection's
  handshake state dead either way.

### §8.8 Census

Read at `entity-core-go` `6da96a7`, `entity-core-rust` `69a15f7` and `entity-core-py` `7da380f`.
**This is a dispatch-order and code census only, nothing driven.** It leaves revision 2's census
unchanged, and none of the three seats has done the revision-2 reorder yet. **§8.4's consumption rule
and §8.5's floor pin were not measured in any seat.** The checks below are how they get measured, and
until then a census claim is not made.

### §8.9 Conformance — added to §5

9. **PoP after structure, in §4.6's order:** a live-nonce `authenticate` with an unsupported `key_type`
   and an invalid signature → **`400 unsupported_key_type`**.
10. **Consumed by refusal:** `authenticate` #1 refused at §4.6 step 0. `authenticate` #2 on the same
    connection, otherwise valid → **`401 invalid_nonce`**.
11. **Second `hello` by state:** on an established connection → **`409 connection_already_established`**.
    On a half-open connection → **`409 connection_sequence_error`**.
12. **Absent `nonce` field:** on a half-open connection → **`400 invalid_request`**.
13. **Unsigned post-establishment connect:** a `ping` on an established connection with no author,
    capability or signature is served by a peer that implements it, and answered `501
    unsupported_operation` by one that does not. **Never `401`.**
14. **Floor `hello`:** a `hello` authored under a format the responder supports that is not `0x00` →
    **`400 invalid_request`**.

### §8.10 Impact of revision 3

- **go, rust, py, and every generated peer:** the revision-2 reorder is now unblocked. In addition: a
  refused `authenticate` consumes the nonce, a second `hello` is coded by state, an absent `nonce` field
  is `400`, the post-establishment connect path never runs `verify_request`, and a `hello` is authored at
  the floor.
- **Checks:** cases 9–14. `format_agility.go`'s `entity-core/v7` hello still has to land in the same
  change as the reorder.
- **Breaking:** for multiply-failing inputs, a retried `authenticate`, and a non-floor `hello`.
  Single-failure inputs are unchanged.
