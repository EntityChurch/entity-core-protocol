# PROPOSAL — post-0.8.4 -M: what a reader verifies with travels to it, and two results are named

**Status:** **Folded 2026-12-21 at `ENTITY-CORE-PROTOCOL` 0.8.4.19 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.16 (§14), M1–M4 with Amendments 1–5.** DRAFT 1 — 2026-12-08. **For build.** M1 and M2 add what a reader needs to verify a grant or a response it
cannot verify today. M3 and M4 name two results the text leaves unnamed. It folds when two implementations have built
M1, M2 and M4 and §6's rows agree at them; M3 folds when its rows (§6, §9.7) agree at two kernels. M3 moves `valid`
and `field` at measured kernels (§9.6).
**Amendment 1 — 2026-12-09** (§9): a response is accepted under the key `audience` names, never the key of the session
it arrived on (a security correction to DRAFT 1's M2); M2 binds every response that carries `request` to a carried
request, and a `deliver_to` delivery is not a response; the carried entry is the identity entity, and §4.5a item 1a's
recoverability claim is corrected; an empty assembly is an empty grant; `validate` descends to every depth and fails
closed.
**Amendment 2 — 2026-12-10** (§10): Amendment 1's readings ruled — the drain's `503 session_closing` is outside M2;
an unresolved or cyclic parent in a narrowing walk names `extends`, and three other `field` edges are stated;
`validate` descends at most 64 levels and fails closed (provisional); `map_of` keys are descended; RESP-IDENT-2 gains an
arm, RENEW-DIALER-1's control can be INCONCLUSIVE, VIOLATION-FIELD-5 to -8 added.
**Amendment 3 — 2026-12-10** (§11): VIOLATION-FIELD-6 is driven on the wire through `extends`. Its `array_of` input
is refused at the receive boundary first, at the recommended frame depth.
**Amendment 4 — 2026-12-10** (§12): `validate`'s levels are counted along one path from the entity's own type,
its own `extends` chain included. VIOLATION-FIELD-9 added. No kernel moves.
**Amendment 5 — 2026-12-10** (§13): §10.3's depth is one protocol number, 64, not a bound each peer declares: `valid`
is a verdict and must not vary with a reader's configuration. VIOLATION-FIELD-6 and -6b move to 64 and 65 levels.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one bullet in §4.4 and one sentence after its `renew` paragraph; one sentence in §3.3 *The responder's
identity* and one in its acceptance rule; one sentence in §3.10 after `system/type/violation`; one sentence in §6.3
`put`; one cell of `EXTENSION-TREE` §2.2's table. Amendment 1: §3.3 *The responder's identity* rewritten; §3.10's
structural sentence and its *Two validators agree* sentence; §4.5a item 1a; `ENTITY-NATIVE-TYPE-SYSTEM` §7.3.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.12` (Amendment 1: `0.8.4.13`) · `ENTITY-NATIVE-TYPE-SYSTEM` 4.15 ·
`EXTENSION-TREE` 4.18.
**Counterparty:** an author verifies what it could not before: the initiator's grant, carried with its signature, and a
forwarded or delivered answer, carried with its responder's identity; a caller receives a named result from `tree:put`,
and one `valid` and one `field` from `validate`, at every peer.
**Contract:** DC-4 holds — M1 and M2 carry what a reader verifies with, so a grant or a response verifies by its own
bytes whatever carried it · DC-8 holds — `validate` fails closed on what it cannot resolve or descend · DC-10 holds —
every rule is something a counterparty receives and checks · DC-13 holds — no type, field or code is added · every other
principle holds.
**Landed:** §4.4 says where the token, granter identity and signature travel for the `authenticate` *response*, and nothing for the request's `grant`; `renew` *"returns what the `authenticate` exchange would deliver now"* and never says the dialer serves it. §3.3 accepts a response *"under the identity key of the peer the request was sent to"*, which a SHA-256-form `audience` does not carry. §3.10's `field` is *"the field where the check failed"*, with no form for a nested failure, and `ENTITY-NATIVE-TYPE-SYSTEM` §7.3 makes descent a MAY. §6.3 says `put` answers `200` and names no result. Each leaves one input with two conformant answers (§1), so landed core does not decide these cases, and they are core's: the handshake, the response rule, the core `validate` and the tree handler.
**Requirement:** a party that must verify something receives what it verifies with, and a result a caller receives
has one shape at every peer.
- the initiator's `authenticate.grant` arrives with its signature, and either end renews the grant it issued;
- a response whose responder is not the session's peer carries the responder's identity;
- `violation.field` has one meaning, and what is compared of a `validate` result is stated;
- `tree:put` answers with a named result.
**Rests on:**
- §3.2 (*"All referenced entities MUST be in the envelope's `included` map"*); §4.4's response bullet (*"The token
  entity, granter identity, and capability signature are in the envelope's `included` map"*); §4.4 *Both ends grant
  by one rule*; §4.4 `renew` (*"returns what the `authenticate` exchange would deliver now"*); §6.5 (*"a request's
  chain is verified from what the request carries"*).
- §3.3 (*"its signature verifies under the identity key of the peer the request was sent to"*; *The responder's
  identity*); §1.5's SHA-256-form identities; §7.4 (*"A `system/peer`'s `peer_id` is derived, never read"*).
- §3.10 (`system/type/violation`; *"Two validators agree on `valid`"*; *"`reason` is for a person and is never
  compared"*; *"The core's `validate` reports `structural` only"*).
- §6.3 `get` `mode: "hash"` (*"an entity of type `system/hash` whose `data` is the bound hash, a byte string, never a
  map that carries it"*); §3.9 `expected_hash`; §3.3's `result` (required).
**Model:** P-7, P-8, P-9 (§1.12). M1 and M2 carry entities the text already defines to the reader that needs them;
M3 and M4 name a value the text already produces. **P-8:** M2 keeps it on the forwarded path: a response is accepted
only under a key whose derived `peer_id` is the request's `audience`, and the carried `system/peer` proves itself by
derivation, so carrying it adds no trust. **P-9:** M1's `renew` makes both ends renew by one rule, so which end dialed
decides nothing about whose grant can be renewed. **P-7:** unchanged; no row touches `audience` or `expires_at`.
**State:** no new type, field, code or operation. `[MUST]`s: +3 (M1, M2, M4).
**Origin:** a blind read of the `0.8.2.31` → `0.8.4.11` text, crossed against seven generated implementations
(findings F347, F349, F350, F351), verified against `0.8.4.12`.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **M1** | **An `authenticate` that carries `grant` carries, in its `included`, the token and the signature over it `[MUST]`**, beside the `system/peer` it already carries. **Either end serves `connect:renew` for the grant it issued**: at the dialer it returns the grant its `authenticate` would carry now | §4.4 | an initiator that sends `grant` without the token's signature; a dialer that does not serve `renew` | adds an obligation |
| **M2** | **A response whose responder is not the session's peer carries the responder's `system/peer` in `included` `[MUST]`**: when the request's `author` is not the session's peer, or `deliver_to` is present *(that disjunct is dropped: §9.2)*. The caller verifies under the carried `system/peer` whose derived `peer_id` (§7.4) is the request's `audience` | §3.3 | no implementation builds this path today *(stale: §9.6)* | adds an obligation |
| **M3** | **`violation.field` is the name of the member of the entity's `data` whose check failed**, the top-level member for a failure inside it. **Only `valid` is compared across validators**: which violations are reported, their order, and their `reason` are not | §3.10 | an implementation that reports a dotted path for a nested failure *(incomplete: §9.6)* | names a value |
| **M4** | **`put` answers `200` with an entity of type `system/hash` whose `data` is the hash bound at the path after the `put` `[MUST]`**: the written entity's `content_hash`, or `ZERO_HASH` (§1.2) after a removal. That is the value a following conditional `put` names in `expected_hash` (§3.9) | §6.3 | an implementation answering a map `{hash: h}`, or answering a removal with anything but `ZERO_HASH` | names a result |

---

## §1 The defects

**M1.** §4.4 says where the token, the granter's identity and the signature travel for the `authenticate`
*response*. For the *request's* `grant` it says nothing. §3.2 requires every referenced entity in `included`, so the
token (referenced by `grant.token`) and the initiator's `system/peer` (required for the session proof, §4.6) are
already there. The signature over the token is found by target, not referenced, and no sentence requires it. Without
it the responder holds a grant it cannot present: §6.5 verifies a chain *"from what the request carries"*. And §4.4's
`renew` is *"the session's own operation"* and *"returns what the `authenticate` exchange would deliver now"*, which
at the dialer is its `grant`, but nothing says the dialer serves it. The responder's authority over the dialer then
expires with nothing to renew it.

**M2.** §3.3's acceptance rule verifies a response *"under the identity key of the peer the request was sent to"*, and
*The responder's identity* is *"the request's `audience`, for a response forwarded, or delivered by `deliver_to`"*.
`audience` is a `peer_id`. For an Ed25519 identity the key is in it; for a SHA-256-form identity (§1.5: Ed448, the
ML-DSA keys) it is not, and nothing puts the responder's `system/peer` where the author can read it. Whether such a
response is accepted then depends on whether the author happened to have met the responder.

**M3.** `system/type/violation.field` is *"the field where the check failed"*. Nothing gives its form for a failure
inside a nested record, and §3.10 says `reason` is never compared without saying whether `field` is. Measured
implementations report a dotted path; a check set may assert either.

**M4.** No result is named for `put`. §3.3 makes `result` required, §6.2's manifest names no output type, and §6.3
says only that `put` *"answers `200`"*. Three measured implementations answer a map `{hash: h}`, four a bare
`system/hash` entity. `EXTENSION-TREE` §2.2 gives `put` the signature `(path, entity?) → ()`.

---

## §2 From first principles

1. **A party verifies only what it holds.** A grant is authority only where its chain verifies (§5.5), and a response
   is accepted only where its signature verifies (§3.3). If the verifying input does not travel with the thing, the
   verdict depends on what the reader happened to collect before. That is the failure `keep` was redesigned to remove
   (a signature kept at a peer that had met the signer and refused at one that had not).
2. **What travels proves itself.** A signature is checked against its target and signer; a `system/peer` is checked by
   deriving its `peer_id` and comparing it with `audience` (§7.4). Neither M1 nor M2 asks a reader to trust a carried
   entity: an extra entry that does not verify decides nothing, as on any envelope.
3. **Both ends grant by one rule (§4.4)**, so both ends renew by one rule. A grant that one end can renew and the other
   cannot makes the session's authority asymmetric in time, which nothing in the design asks for.
4. **A compared value needs one form; an uncompared one needs saying so.** A tool that locates a failing field must
   read one form at every peer. The core's `validate` reports `structural` only: a required member absent, or a member
   not of its declared type. A nested defect makes its top-level member not of its declared type, so the top-level
   name is the core's whole answer and is unambiguous. A dotted path is not: a `map_of` key may contain `.`. Which
   violations a validator lists, and in what order, varies with how it walks; comparing them would pin a walk order
   for no reader that needs it. So `valid` is compared, and the form of `field` is fixed.
5. **A result is what the caller does next.** After a `put`, a caller that writes again conditionally needs the hash
   now bound. `get` with `mode: "hash"` already answers that shape. A removal leaves the path unbound, which §3.9
   names `ZERO_HASH`.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| **M1-a** | the signature in the `authenticate` envelope's `included`; either end renews | **adopted**: the response does exactly this, and §6.5 verifies from what is carried |
| M1-b | the signature delivered later, by `keep` or a fetch | rejected: a second round trip for something the handshake can carry, and no core path names one |
| **M2-a** | the responder carries its `system/peer` when it is not the session's peer | **adopted**: the responder knows the condition from its own state |
| M2-b | the author must already hold the responder's key | rejected (§2 item 1) |
| M2-c | every response carries the responder's `system/peer` | rejected: on a session the caller already verified the key at `authenticate` |
| **M3-a** | top-level member; only `valid` compared | **adopted** |
| M3-b | a dotted path from the top | rejected (§2 item 4): ambiguous under `map_of`, and finer than the core's structural check reports |
| M3-c | `field` uncompared, form free | rejected: a reader that locates a field would read a different form at each peer |
| **M4-a** | `system/hash`: the hash bound after the `put` | **adopted** |
| M4-b | `{hash: h}` | rejected: an unnamed map, and §6.3 already says a hash result is *"never a map that carries it"* |
| M4-c | an empty result | rejected: `result` is a required entity (§3.3), and the caller's next conditional write needs the hash |

---

## §4 Proposed text

**M1 — §4.4.**

- After the response's bullet *"The token entity, granter identity, and capability signature are in the envelope's
  `included` map"*, add a paragraph after the list:

  > **An `authenticate` that carries `grant` carries what verifies it `[MUST]`:** its `included` holds the token
  > `grant.token` names, the signature over that token, and the initiator's `system/peer`, which the session proof
  > already requires (§4.6). The responder presents the grant from what it was given, as any holder does (§6.5).

- After the `renew` paragraph, add:

  > **Either end serves `renew` for the grant it issued.** At the responder it returns the grant its `authenticate`
  > response would carry now; at the initiator, the grant its `authenticate` would carry now. Each counts against that
  > end's §4.10(h) bound. A peer whose floor and policy give the other end nothing returns a grant whose token covers nothing, as its
  > `authenticate` would.

**M2 — §3.3.**

- *The responder's identity* gains: *"**A response whose responder is not the session's peer carries the responder's
  `system/peer` in `included` `[MUST]`** — when the request's `author` is not the session's peer, or `deliver_to` is
  present. The responder decides this from its own state."*
- The acceptance rule, after *"under the identity key of the peer the request was sent to"*, add: *"— on a session, the
  key the session established; otherwise the key of a carried `system/peer` whose derived `peer_id` (§7.4) is the
  request's `audience`"*.

**M3 — §3.10**, after *"`reason` is for a person and is never compared."*, add:

> **`field` names the member of the entity's `data` whose check failed `[MUST]`** — for a failure inside a member, that
> member. **Only `valid` is compared across validators:** which violations a validator reports, their order and their
> `reason` are not. A validator that runs constraints (`EXTENSION-TYPE`) MAY locate a failure more finely in a member
> of its own, never in `field`.

**M4 — §6.3 `put`**, after *"When `entity` is absent or null: removes the binding at the path."*, add:

> **`put`'s result `[MUST]`.** A `put` that succeeds answers `200` with an entity of type `system/hash` whose `data` is
> the hash bound at the path after the `put`: the written entity's `content_hash`, or `ZERO_HASH` (§1.2) after a
> removal. It is a byte string (`ENTITY-NATIVE-TYPE-SYSTEM` §4.5), never a map that carries it, and it is the value a
> following conditional `put` names in `expected_hash` (§3.9).

**M4 — `EXTENSION-TREE` §2.2**, `put`'s signature `(path, entity?) → ()` becomes `(path, entity?) → hash`, and its
description gains *"Answers the hash now bound at the path, `ZERO_HASH` after a removal (`ENTITY-CORE-PROTOCOL` §6.3)."*

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §3.3 *A request is its envelope*, the name | `request` covers the request's `included` keys | unchanged; M2's entry is in the **response's** `included` |
| §3.3 *The one signature covers the whole response* | entries the response does not reach are covered by their own hashes or nothing | unchanged; M2's `system/peer` proves itself by derivation |
| §4.6 the authenticate's `included` | the initiator's `system/peer`, the session proof and its signature | unchanged; M1 adds the grant's token and signature beside them |
| §4.10(h) | the handshake-rate bound | unchanged; it applies at each end that serves `renew` |
| §3.10 `kind` | a closed set; the core reports `structural` only | unchanged |
| §6.3 `get` `mode: "hash"` | the `system/hash` result shape | unchanged; M4 uses it |

---

## §6 Conformance — requirements a check set must meet

| row | input | expected | control |
|---|---|---|---|
| **AUTH-GRANT-1** | a serving peer under test dials the harness | its `authenticate` carries `grant`, and `included` holds the token and a signature over it by the initiator that verifies | the harness presents that grant back in a request to the peer → admitted per its scope |
| **RENEW-DIALER-1** | after AUTH-GRANT-1, the harness sends `connect:renew` to the dialing peer | `200`, a `system/capability/grant` verifiable from the response's `included` | past §4.10(h) → `429 rate_limited` |
| **RESP-IDENT-1** | a request authored by an identity other than the session's peer, `audience` the peer under test | the response's `included` holds a `system/peer` whose derived `peer_id` is `audience`, and the response verifies under it | the same request authored by the session's peer → no requirement on `included` |
| **VIOLATION-FIELD-1** | `validate` of an entity whose top-level record member has a nested member of the wrong type | `valid: false`; a violation with `field` = the top-level member's name | the top-level member itself of the wrong type → the same `field` |
| **PUT-RESULT-1** | a `put` of an entity | `200`; `result` is a `system/hash` entity whose `data` is the entity's `content_hash` | a following `put` with that value as `expected_hash` → `200` |
| **PUT-RESULT-2** | a `put` removal of a bound path | `200`; `result` `data` is `ZERO_HASH` | a following `put` with `expected_hash: ZERO_HASH` → `200` (CAS-create) |

**Satisfaction mode:** on the wire. AUTH-GRANT-1 and RENEW-DIALER-1 need a peer that dials and serves; a peer that
serves nothing is **not applicable**, with that named. RESP-IDENT-1 needs a harness that can author as a second
identity on one session.

---

## §7 What moves, per peer

- **M1.** Of the seven generated implementations surveyed, one carries the token and its signature today, and none
  uses a received grant. An initiator adds the signature; a dialer serves `renew`.
- **M2.** No implementation builds the forwarded or `deliver_to` acceptance path for a SHA-256-form responder today.
  *Stale as of 2026-12-09: all three kernels built the caller half (§9.6).*
- **M3.** An implementation reporting a dotted path for a nested failure reports the top-level name. A check that
  asserts a violation list's order or completeness is no longer a conformance assertion. *Incomplete: M3 also moves
  `valid` and `field` at measured kernels (§9.6).*
- **M4.** Three implementations move from `{hash: h}` to the `system/hash` entity; each implementation's removal answer
  is checked against PUT-RESULT-2.

---

## §8 Review — the seven questions

1. **Rules added and removed.** Three obligations added (M1's carriage, M2's carriage, M4's result); M1's `renew` and
   M3 state what the text implies.
2. **Remove-one.**
   - Without M1, a dialer's grant cannot be presented, and lapses with nothing to renew it.
   - Without M2, a forwarded response from a SHA-256-form responder is accepted only by authors that met it.
   - Without M3, one input gives two `field` values, and a check set may compare what no reader needs.
   - Without M4, one `put` gives two result shapes.
3. **Derivation.** §6.5's *verified from what the request carries*; §3.3's acceptance rule; §3.10's structural
   check; §6.3 `get`'s hash shape and §3.9's `expected_hash`.
4. **Defect first.** §1: four places where a reader is handed less than it verifies with, or a result with no name.
5. **The ledger.** `[MUST]`: +3 (M1, M2, M4); M3's `[MUST]` fixes a value a field already carries. Normative
   sentences: six added, one signature cell rewritten.
6. **Reduction verdict.** Each row carries or names something the text already defines; no new type, field or code.
7. **Band and regime.** Band A for M1 and M2 (what a verifier is given); band B for M3 and M4 (a result's form).

---

## §9 Amendment 1 — 2026-12-09: whose key a response is accepted under, which responses carry it, an empty grant, and `validate` descends

Origin: the three kernels built DRAFT 1 against `0.8.4.13` and the reference oracle at `3871582d`, and sent the
readings it left open: go `-09-f` §3–§4 (G-09f-3, G-09f-5); rust `-09-d` §3 (A-M2-1, A-M2-2, A-M2-3, A-M1-1,
A-M3-1); py `-09-b` §3 (SA-PY-158, SA-PY-159). Each was read against `ENTITY-CORE-PROTOCOL` 0.8.4.13 and
`ENTITY-NATIVE-TYPE-SYSTEM` 4.15. §9.1 corrects a security defect in DRAFT 1's own text.

### §9.1 A response is accepted under the key `audience` names (A-M2-1; a security correction to DRAFT 1)

DRAFT 1's M2 adds to the acceptance rule *"— on a session, the key the session established; otherwise the key of a
carried `system/peer` whose derived `peer_id` (§7.4) is the request's `audience`"*. A forwarded answer reaches its
author on the author's session with the **carrier**. Read literally, *"on a session"* then selects the carrier's key,
and the carrier's own signature is accepted as another peer's answer. That breaks P-8 as this proposal's **Model** line
states it: a response is accepted only under a key whose derived `peer_id` is the request's `audience`. What selects
the key is `audience`. The session the response arrived on selects nothing.

**M2, the acceptance rule.** The addition after *"under the identity key of the peer the request was sent to"* becomes:

> — the key whose derived `peer_id` (§7.4) is the request's `audience`: the key the session established when
> `audience` is the session's peer, and otherwise the key of a carried `system/peer` (*The responder's identity*). A
> request with no `audience`, the session's own connect operations (§4.2a), is answered under the session's peer's key.

§4.2a is the home of the last sentence's premise: *"A connect EXECUTE is sent with none of `author`, `capability`,
`audience` and `expires_at` `[MUST]`"*.

**What moves: nothing.** The three kernels already verify this way: rust `verify_response_for_audience`
(`core/protocol/src/response.rs`, rust `ceb259fc`); go `VerifyResponseForAudience` (`core/protocol/signed_response.go`,
added at go `3a58f064`; the session peer's own answer to a request for another peer is discarded); py in process
(`protocol/signed_response.py`, py `a338624`). Each was read in its tree on 2026-12-09.

### §9.2 Which responses carry the identity; a delivery is not a response (A-M2-2)

**M2 binds every signed EXECUTE_RESPONSE that carries `request` and answers a request whose `author` is not the
session's peer**: the `202`, and every refusal from member types on (§5.2: *"Every refusal from **member types** on
names its envelope (§3.3)"*). DRAFT 1's second condition, *"or `deliver_to` is present"*, is dropped. A delivery to
`deliver_to` is not a response. It is an EXECUTE the responder authors and signs (`EXTENSION-INBOX` §4.1
`construct_delivery`: `author: local_identity.content_hash`, with `local_identity` in its `included`), and its receiver
judges it by `verify_request` (§5.2), never by §3.3's acceptance rule. A request the session's peer authored that names
`deliver_to` gets its synchronous answer on that session, under the session's key (§9.1).

**M2, *The responder's identity*.** The sentence DRAFT 1 adds becomes:

> **A response that carries `request` and answers a request whose `author` is not the session's peer carries the
> responder's identity entity in `included` `[MUST]`**: the `202`, and every refusal from member types on (§5.2). The
> responder decides this from its own state.

**Core §3.3 *The responder's identity* (the same rule's other home).** *"The session's peer, for a response on a
session; the request's `audience`, for a response forwarded, or delivered by `deliver_to`."* names `deliver_to`, and
its first arm has §9.1's defect: a forwarded answer is also on a session. It becomes:

> **The responder's identity.** The peer whose derived `peer_id` (§7.4) is the request's `audience`: the session's
> peer, for a request the session's peer authored; for a carried request, the peer it was carried to, whose answer the
> carrier forwards. A connect operation names no `audience` (§4.2a) and is answered by the session's peer. A delivery
> to `deliver_to` is not a response: it is an EXECUTE its sender authors and signs, verified as a request (§5.2).

**Disclosure.** Go and rust also carry the identity when `deliver_to` is present on a request the session's peer
authored. That stays harmless: an `included` entry the response does not reach decides nothing (§5's first two rows).
Nothing moves unless a row asserts its absence, and none here does. Go reports a refusal before dispatch as unmeasured
(go `-09-f` §4); RESP-IDENT-2 (§9.7) drives it.

### §9.3 The carried entry is the identity entity (A-M2-3), and §4.5a item 1a is corrected

The carried entry is the identity entity (§4.7: *"The candidate is the identity entity"*) whose content hash is the
response signature's `signer`, and whose derived `peer_id` is `audience`. All three hold of one candidate, as at §4.7
(*"Two clauses each satisfied by a different candidate do not pass"*). §9.2's sentence already names *the responder's
identity entity*. The acceptance rule's addition (§9.1) gains:

> The carried `system/peer` is the identity entity (§4.7) whose content hash is the response signature's `signer` and
> whose derived `peer_id` is `audience`. The three hold of one candidate, and any candidate that satisfies them
> suffices (§4.7; §5.2, *A check by a named signer*).

**§4.5a item 1a is false for a SHA-256-form key type.** It says the identity entity's data `{public_key, key_type}` is
*"wholly recoverable from the public peer-id, so every consumer *derives* its hash rather than fetching it"*. For an
identity-form `key_type` the digest is the public key (§1.5). For a SHA-256-form `key_type` (Ed448, ML-DSA-65) the
digest is SHA-256 of the key (§1.5, §7.4 `derive_peer_id`), and the key cannot be recovered from it. §3.13 already says
so: *"recoverable from an identity-form peer-id directly and from a SHA-256-form one only after prior contact"*. M2's
own defect (§1) is this case. The pin's reason survives the correction: the entity carries no author-chosen content,
so its hash is a function of the key, and whoever holds the key computes the same floor hash.

- **§4.5a item 1a**, *"wholly recoverable from the public peer-id, so every consumer *derives* its hash rather than
  fetching it"* becomes:

  > a function of the key alone, so whoever holds the key computes the same hash. For an identity-form `key_type` the
  > key is in the public peer-id (§1.5), and every consumer can derive the hash from it; for a SHA-256-form `key_type`
  > the peer-id carries only a digest of the key, and a consumer that has not met the identity reads the entity where
  > it travels (`included`, §3.3, §4.6) and checks it by deriving its `peer_id` (§7.4)

- **The same item's next paragraph**, *"**"Every consumer derives its hash" is a property, NOT a prohibition on
  fetching `[MUST]`.** The clause states why this entity is `[derive-to-meet]` — its content is recoverable, so pinning
  its format costs nothing —"* becomes *"**Deriving its hash is a property, NOT a prohibition on fetching `[MUST]`.**
  The clause states why this entity is `[derive-to-meet]` — its content is a function of the key, so pinning its format
  costs nothing —"*. The rest of the paragraph is unchanged.

**What moves: nothing.** Both edits state why, and no peer's bytes change. A consumer could never derive a
SHA-256-form identity from its peer-id, so none relies on doing so.

### §9.4 An empty assembly is an empty grant (A-M1-1, SA-PY-159)

The kernels split. Rust's `renew` answers a grant with an empty scope; py's answers `403`. At `authenticate`, rust and
py send no `grant`. DRAFT 1's M1 already decides `renew`: *"A peer whose floor and policy give the other end nothing
returns a grant whose token covers nothing"*. That is `200` with a grant whose token's `grants` is `[]`, recorded as
any root is (§4.2: *"The token it mints, at `authenticate` or `renew`, is recorded before the response is sent
(§5.1)"*). It is never `403`: nothing was refused, the granter's posture is empty (§4.4: *"a peer that serves nothing
grants a peer it dials nothing because its floor is empty, not because it dialed"*). It is never absent: `result` is
required (§3.3). At the initiator's `authenticate`, `grant` stays a MAY (§4.4: *"`authenticate` MAY carry `grant`
(§3.8)"*) for a peer that serves nothing. An absent grant and one whose token covers nothing admit the same: nothing.

- **M1, the `renew` paragraph's last sentence**, *"A peer whose floor and policy give the other end nothing returns a
  grant whose token covers nothing, as its `authenticate` would."* becomes:

  > A peer whose floor and policy give the other end nothing returns `200` with a grant whose token covers nothing
  > (`grants: []`), recorded as any root is (§5.1), as its `authenticate` response does; never a refusal, and never no
  > grant. At the initiator's `authenticate`, `grant` stays optional for a peer that serves nothing: an absent grant and
  > one whose token covers nothing admit the same, nothing.

- **§4.10(h)'s per-source limb at the dialing end.** M1's *"Each counts against that end's §4.10(h) bound."* gains
  *"; at the dialing end, the per-source limb's source is the session's peer"*.

**What moves:** py (`renew` `403` → `200` and an empty grant). Rust: nothing. Go: an empty assembly's `renew` is
unmeasured; RENEW-EMPTY-1 (§9.7) drives it, and RENEW-DIALER-1, held at go on this item (go `-09-f` §5), is no longer
held.

### §9.5 `validate` descends, and fails closed (M3; G-09f-3, rust A-M3-1, py SA-PY-158)

M3 makes `valid` the one compared value. `ENTITY-NATIVE-TYPE-SYSTEM` §7.3 makes descent a MAY (*"Implementations MAY
recursively validate nested objects against their declared types"*). The three kernels answer three inputs three ways
(go `-09-f` §3's table): a member whose declared type the peer does not resolve, a member whose type only extends a
primitive, and a member whose type is a named type with no fields.

| item | ruling | rests on |
|---|---|---|
| **(a)** | **`validate` descends `[MUST]`.** §3.10's *"a field not of its declared type"* covers a member whose declared type is a named type that its value does not satisfy at any depth: through `extends`, `array_of`, `map_of` and `union_of`, bounded by NTS §15.3's depth and cycle rules. NTS §7.3's MAY becomes a MUST | M3 compares `valid`; a validator that does not descend answers `valid: true` where one that does answers `false`, on one input |
| **(b)** | **A member whose declared type names no type the validating peer resolves is `valid: false`**: a `structural` violation, `field` the top-level member. `valid` is comparable between validators that hold the same type graph | fail closed: `valid: true` there claims a check nobody ran. Whether the member is also listed in `unevaluated_fields` is not compared (M3: only `valid` is) |
| **(c)** | **A type that only extends a primitive validates as that primitive** | NTS §5.5.2 already says so: *"**Validation:** Validate as the primitive type."* |
| **(d)** | **A named type with no fields: its slot holds a bare record**, so a value that is not a map is a violation | NTS §2.8's row: *"`type_ref: <named type>` … **Bare value record** … The slot holds a flat record matching the named type's `fields` shape"* |
| **(e)** | **When no member failed** (the failure is not inside any member, for example `data` is not a map), **`field` is the empty string** | only `valid` is compared, so no schema change is needed |
| **(f)** | **A narrowing violation (`EXTENSION-TYPE` §6.4) on a `system/type` entity: `field` is `fields`**, the top-level member; a finer location goes in a member of the validator's own | M3's last sentence |
| **(g)** | **§3.10's *"for every check both evaluate"* no longer lets a validator that does not descend stand** | (a) |

**Proposed text.**

- **Core §3.10**, after *"The core's `validate` reports `structural` only: a required field absent, or a field not of
  its declared type."*, add:

  > **A field not of its declared type includes one whose declared type is a named type its value does not satisfy at
  > any depth `[MUST]`**: through `extends`, `array_of`, `map_of` and `union_of`, bounded by
  > `ENTITY-NATIVE-TYPE-SYSTEM` §15.3's depth and cycle rules (§7.3 there). A field whose declared type names a type the
  > validating peer does not resolve is a `structural` violation, and `valid` is `false`: `valid: true` there would
  > claim a check nobody ran.

- **Core §3.10**, *"**Two validators agree on `valid`** for every check both evaluate."* becomes:

  > **Two validators that hold the same type graph agree on `valid` `[MUST]`** over the structural checks, which every
  > validator runs in full; two that also run constraints (`EXTENSION-TYPE`) agree over the constraints both run.

- **M3's sentence (§4)** gains, after *"never in `field`"*: *"When no member failed (for example, `data` is not a map),
  `field` is the empty string. A narrowing violation (`EXTENSION-TYPE` §6.4) on a `system/type` entity names `fields`."*
- **`ENTITY-NATIVE-TYPE-SYSTEM` §7.3**, the pseudocode's first arm, *"`validate_primitive(value, field_spec.type_ref)`"*,
  becomes `validate_type_ref(value, field_spec.type_ref)   ; a primitive, an extended primitive (§5.5.2), or a named
  type's record (§2.8): below`. The paragraph after the pseudocode, from *"For non-primitive type references"* to its
  end, becomes:

  > For a non-primitive `type_ref` the value is validated against the referenced type, to every depth `[MUST]`. A type
  > that extends a primitive validates as that primitive (§5.5.2). Any other named type's slot holds a bare record
  > (§2.8), so a value that is not a map does not satisfy it, whether or not the type declares fields, and each of its
  > members is validated by this algorithm. A `type_ref` naming a type the validator does not resolve is not satisfied.
  > Descent is bounded by §15.3: resolution depth, and cycle detection (§6.2).

**Read, and unchanged.** NTS §7.6 (*"Each error SHOULD include: Field name where the error occurred"*) describes a
validator's errors to its caller; the compared wire value is core §3.10's `violation.field`, which M3 fixes. NTS §5.5.2
and §2.8 already decide (c) and (d).

### §9.6 §0, §7 and the Status line, corrected

- **DRAFT 1's Status line said M3 *"moves nothing a check set may assert today"*, and §0 and §7 said it moves only *"an
  implementation that reports a dotted path"*.** Both were wrong. M3 with §9.5 moves `valid` at go (no descent; (a),
  (b)); `valid` at rust and go on (c) and (d); and `field` at py and go on (f). The Status line is corrected in place,
  and §0 and §7 point here.
- **§7's *"No implementation builds the forwarded or `deliver_to` acceptance path … today"* is stale.** Go built the
  caller half at `3a58f064` (§9.1), and rust and py built it too. §0's M2 cell is stale for the same reason.

### §9.7 Rows

| row | input | expected | control |
|---|---|---|---|
| **RESP-IDENT-2** | as RESP-IDENT-1, the carried request's chain failing (a link signature tampered) | `403 capability_denied` carrying `request`; its `included` holds the identity entity whose derived `peer_id` is `audience` and whose content hash is the signature's `signer`, and the response verifies under it | RESP-IDENT-1's control |
| **RENEW-EMPTY-1** | the harness sends `connect:renew` to a peer whose floor and policy give the harness nothing (a dialing peer that serves nothing) | `200`; a grant whose token's `grants` is `[]`, verifiable from the response's `included` | the peer's policy entry for the harness grants one path → `renew` returns that grant |
| **VIOLATION-FIELD-2** | `validate` of an entity whose type declares a member `m` with `type_ref` naming a type the peer under test does not hold | `valid: false`; a `structural` violation with `field` = `m` | `m` declared with a type the peer holds, and a value that satisfies it → `valid: true` |
| **VIOLATION-FIELD-3** | `validate` of an entity whose member `m` is declared with a type that only extends `primitive/uint`, and holds a text string | `valid: false`; `field` = `m` | `m` holds an unsigned integer → `valid: true` |
| **VIOLATION-FIELD-4** | `validate` of an entity whose member `m` is declared with a named type with no fields, and holds `5` | `valid: false`; `field` = `m` | `m` holds `{}` → `valid: true` |

**Satisfaction mode:** on the wire. RESP-IDENT-2 needs RESP-IDENT-1's harness. RENEW-EMPTY-1 needs a peer that dials;
at a serving peer it needs a policy that gives the harness nothing, which the floor's SHOULD may not allow, so a peer
that cannot be put in that state is **not applicable**, with that named. The VIOLATION-FIELD rows need a peer that
serves `system/type:validate` (core §9.2's SHOULD), and the harness registers the declaring type.

### §9.8 What moves, per kernel, and the fold condition

| item | go | rust | py |
|---|---|---|---|
| §9.1 acceptance by `audience` | nothing (`3a58f064`) | nothing | nothing |
| §9.2 which responses carry the identity | a refusal before dispatch, unmeasured (RESP-IDENT-2) | nothing | — |
| §9.3 the identity entity; §4.5a 1a | nothing | nothing | nothing |
| §9.4 empty `renew` | unmeasured (RENEW-EMPTY-1) | nothing | **moves**: `403` → `200`, `grants: []` |
| §9.5 (a), (b) descent, unresolved type | **moves**: `valid: true` → `false` | nothing | nothing |
| §9.5 (c), (d) extended primitive, fieldless type | **moves** | **moves** | nothing |
| §9.5 (f) narrowing `field` | **moves** | — | **moves** |

Rust's and py's cells come from their packets; go's from go `-09-f` §3. None was measured here.

**Fold condition.** DRAFT 1's stands: M1, M2 and M4 fold when two implementations have built them and §6's and §9.7's
rows for them agree. **M3 folds with its rows (VIOLATION-FIELD-1 to -4) agreeing at two kernels.** The `EXTENSION-TYPE`
§6.4 item (f) touches no text there.

---

## §10 Amendment 2 — 2026-12-10: Amendment 1's readings, ruled

Three kernels built Amendment 1 and read it where it named one case and was silent on its neighbours: go `-09-h` §4
(R-M1…R-M8), rust `-09-e` §6 item 6, py `-09-c` §3 items 9, 10. Each was ruled once. **Where §10 replaces §9's or
DRAFT 1's text, §10 governs.**

### §10.1 The drain's `503 session_closing` is outside M2 (R-M1)

Go asks whether M2 binds the drain's `503 session_closing`, which names the envelope and sits before member types in
§5.2's order. **It does not.** It is the session's peer refusing because its own session is closing. No peer that
`audience` names judged anything, so there is no responder's identity for M2 to carry. Carrying it stays harmless
(§9.2's disclosure). §9.2's sentence gains, after *"every refusal from member types on (§5.2)"*:

> A refusal judged before member types, the drain's `503 session_closing` among them, is the session's peer's own,
> and M2 does not bind it.

### §10.2 Which `field`, at each edge (R-M2, R-M3, rust item 6, py item 10)

| case | `valid` | `field` | rests on |
|---|---|---|---|
| the entity's own type (`type_name`) names no type the peer resolves (R-M2) | `false` | `""` | §9.5 (b) with (e): no member failed |
| data validated against a type whose `extends` chain does not resolve (py) | `false` | `""` | (e): the failure is the type, not a member |
| a `system/type` entity whose `extends` names a parent that does not resolve, or whose chain cycles, met in the narrowing walk (R-M3; rust names `""`, go `extends`) | `false` | **`extends`** | the failure is located at the top-level member `extends`. (f)'s `fields` is for a narrowing violation, which needs a parent that resolves |
| the entity's own type has no fields, and `data` is not a map (rust item 6) | `false` | `""` | (d), with (e)'s own example: *"`data` is not a map"* |

M3's sentence (§9.5's third bullet) gains, after *"names `fields`"*: *"A `system/type` entity whose `extends` does not
resolve, or cycles, names `extends`."* **Rust moves** on R-M3 (`""` → `extends`).

### §10.3 `validate` descends at most 64 levels, and fails closed (R-M4) — provisional

§9.5 (a) bounds descent by `ENTITY-NATIVE-TYPE-SYSTEM` §15.3, whose bound is a SHOULD: *"SHOULD limit resolution depth
to a RECOMMENDED maximum of 64 levels"*. Under §9.5's own MUST, *"two validators that hold the same type graph agree on
`valid`"*, that cannot hold: two validators with different bounds answer one input two ways. **So the bound becomes one
number for `validate`, and past it `validate` fails closed.** Go already does both.

- **`ENTITY-NATIVE-TYPE-SYSTEM` §15.3** gains:

  > **`validate` (`ENTITY-CORE-PROTOCOL.md` §3.10) uses exactly 64 `[MUST]`.** A level is one step of resolution or
  > descent: an `extends` link followed, or a `type_ref` followed into a nested value. A value whose validation needs
  > more is not satisfied: `valid` is `false`, and `field` is the top-level member it was under.

- **Core §3.10's added paragraph (§9.5)**, *"bounded by `ENTITY-NATIVE-TYPE-SYSTEM` §15.3's depth and cycle rules"*,
  gains: *"; past that depth the value is not satisfied"*.

**Provisional.** Whether this depth is one protocol number or a bound each peer declares is open, and is decided before
this amendment folds. Build 64.

### §10.4 `map_of` keys are descended into (R-M8)

Go asks whether §9.5 (a)'s descent covers a `map_of`'s keys; NTS §7.3 has a key arm, and go did not build it. **It
does:** the key type is part of the declared type. §9.5's core §3.10 paragraph, *"through `extends`, `array_of`,
`map_of` and `union_of`"*, becomes *"through `extends`, `array_of`, `map_of` (its keys and its values) and
`union_of`"*. **Go moves.** Go's first half (`-L` §9.2's own-set control drivable only when the target advertises a
format beyond its active one) is accepted, and the row reads so.

### §10.5 Rows

| row | change |
|---|---|
| **RESP-IDENT-2** | **Gains arm b (R-M5):** the carried request with a member that does not have its declared type, so the target refuses it at member types, the earliest refusal M2 binds: `400 invalid_request` carrying `request`, with the identity entity as RESP-IDENT-2 says. Arm a (a tampered link) stays |
| **RENEW-DIALER-1** | **Its control can fail to fire (R-M6).** If the harness's `renew`s produce no `429` within the bound it can drive, the control is **INCONCLUSIVE**, never a pass: the peer's §4.10(h) bound is its own (§4.10's *finite, declared*) |
| **RENEW-EMPTY-1**, and every row §9.7 calls not applicable | **not applicable** is the class `ENTITY-CORE-CONFORMANCE-SUITE` §5 states for a conditional handler (R-M7): *not-applicable, with the condition named*, not a pass and not counted in the figure. Its general form, *a row whose input the peer cannot be put into*, is stated in the suite by `-D` |
| **VIOLATION-FIELD-5** (new; §10.2) | `validate` of a `system/type` entity whose `extends` names a type the peer does not hold → `valid: false`, `field` = `extends`. Control: `extends` naming a held type the narrowing satisfies → `valid: true` |
| **VIOLATION-FIELD-6** (new; §10.3) | `validate` of an entity whose member `m` is declared with a type that nests itself through `array_of`, holding a value nested 65 levels deep → `valid: false`, `field` = `m`. Control: 63 levels → `valid: true` |
| **VIOLATION-FIELD-7** (new; §10.4) | `validate` of an entity whose member `m` is declared `map_of` with key type `primitive/uint`, holding a map with a text key → `valid: false`, `field` = `m`. Control: an unsigned-integer key → `valid: true` |
| **VIOLATION-FIELD-8** (new; §10.2) | `validate` of an entity whose own type has no fields, and whose `data` is `5` → `valid: false`, `field` = `""`. Control: `data` = `{}` → `valid: true` |

### §10.6 What moves, per kernel, and the fold condition

| item | go | rust | py |
|---|---|---|---|
| §10.1 | nothing | nothing | nothing |
| §10.2 `extends` | nothing | **moves** (`""` → `extends`) | not yet checked (py's own words) |
| §10.3 depth 64, fail closed | nothing | as built at 64, unmeasured | as built at 64, unmeasured |
| §10.4 `map_of` keys | **moves** | unmeasured | unmeasured |

Cells come from the three packets; none was measured here. **Fold condition:** §9.8's stands, with VIOLATION-FIELD-5 to
-8 among M3's rows, and §10.3's provisional question decided.

### §10.7 Review — the seven questions, for the delta

1. **Rules added and removed.** Added: `validate`'s depth is 64 and fails closed (provisional); `map_of` keys are
   descended. Stated: four `field` edges, and `session_closing` outside M2. Removed: nothing.
2. **Remove-one.** Without the depth MUST, two conforming validators answer one deep value two ways. Without the key
   arm, a map with keys of the wrong type is `valid` at one peer and not at another. Without the `field` edges, the one
   compared member answers three ways on one input (rust, go and py did).
3. **Derivation.** §9.5's own *agree on `valid`* MUST, which a SHOULD bound cannot meet.
4. **Defect first.** Each change answers a reading a kernel built.
5. **The ledger.** `[MUST]` +1 (the depth, in NTS §15.3). Rows +4.
6. **Reduction verdict.** A SHOULD made exact where a MUST already depended on it.
7. **Band and regime.** Band B, interoperability: one input, one answer.

## §11 Amendment 3 — 2026-12-10: VIOLATION-FIELD-6 reaches `validate`'s bound on the wire through `extends`

Origin: go `-10-b` §3 item 3 (arch B-513 ③). **§10 stands; §11 rewords one row.**

**Go is right.** A value nested 65 levels through `array_of` is a frame nested at least 65 levels deep. The envelope and
the entity wrapper add more. Core §4.10(d) bounds a received frame's nesting depth, with a recommended value of 64,
and judges it at the receive boundary, before any handler runs. So at a peer at the recommended bound the row's input
is refused `400 invalid_request` before `validate` sees it, and so is the 63-level control. The row tests the frame
bound, not `validate`'s. **An `extends` link is a separate type entity**, so a chain of them is deep for `validate` and
flat in the frame. It is the level §10.3 names that the wire can carry to the bound.

**VIOLATION-FIELD-6** becomes:

| row | input | expected | control |
|---|---|---|---|
| **VIOLATION-FIELD-6** | `validate` of an entity whose member `m` is declared with a type 65 `extends` links above `primitive/uint`, holding `7` | `valid: false`, `field` = `m` | 63 links → `valid: true` |
| **VIOLATION-FIELD-6b** | the `array_of` input DRAFT's row named: a value nested 65 levels through a self-nesting `array_of` type | `valid: false`, `field` = `m` | 63 levels → `valid: true` |

**Satisfaction mode:** VIOLATION-FIELD-6 on the wire. VIOLATION-FIELD-6b **in process**, or on the wire only at a peer
whose declared §4.10(d) bound admits the frame. At a peer at the recommended bound the wire answer is §4.10(d)'s, and
that is not this row. **VIOLATION-FIELD-6 is the M3 row the fold counts.** 6b is for build and does not hold the fold.

**Owed when §10.3's provisional question is decided.** 63 and 65 leave the boundary unspanned. A validator that accepts
at most 63 levels and one that accepts 64 both pass, though §10.3 says exactly 64. When the depth is settled, the row and
its control move to the two counts either side of it, with the count stated for this input: whether following `m`'s
own `type_ref` is a level.

## §12 Amendment 4 — 2026-12-10: the levels are counted along one path, from the entity's own type

Origin: py `-10-a` §4 item 3 (SA-PY-176). **§10.3 stays provisional on its number. This settles what is counted.**

**The question.** §10.3 defines a level as *"an `extends` link followed, or a `type_ref` followed into a nested
value"*. Does the entity's own type's `extends` chain share the bound with its members' descent, or does each walk get
its own 64? The two answer one input differently, and §9.5's MUST is that two validators holding one type graph agree
on `valid`. Every VIOLATION-FIELD row's outer type has no chain, so no row tells them apart.

**Ruled: one count, along one path, from the entity's own type.** The bound exists so that the work one `validate`
does is bounded by one number, whatever the input. With a count per walk, a value bounds each walk and not their sum.
Go and py both count this way as built. §10.3's text for `ENTITY-NATIVE-TYPE-SYSTEM` §15.3 gains, after *"into a nested
value"*:

> Levels are counted along one path, from the entity's own type: its own `extends` links, then each `type_ref`
> descended and each `extends` link of the type it reaches, in the order the walk takes them.

| row | input | expected | control |
|---|---|---|---|
| **VIOLATION-FIELD-9** (new) | `validate` of an entity whose own type is 40 `extends` links above a type declaring member `m`, and `m`'s type is 40 `extends` links above `primitive/uint`; `m` holds `7` | `valid: false`, `field` = `m` | 20 and 20 links → `valid: true` |

A validator that counts per walk answers `valid: true` to the row, at any bound from 41 to 79. **Satisfaction mode:**
on the wire. It is an M3 row the fold counts.

## §13 Amendment 5 — 2026-12-10: the depth is one protocol number, 64, and VIOLATION-FIELD-6 spans it

Origin: §10.3's provisional question (*"one protocol number or a bound each peer declares"*), left open to be decided
before the fold, and §11's row, owed when it was. **§10.3 is no longer provisional. §13 removes that paragraph and
rewords two rows.**

**Landed:** §9.5, read whole: *"two validators that hold the same type graph agree on `valid`"* decides it, and
§4.10's declared bounds are refusals at the boundary, never verdicts. The open question was this draft's own §10.3
paragraph. Nothing in the landed text needs to change for it.

**Ruled: one protocol number, 64.**

- **`valid` is a verdict, not a refusal.** It is a property of a value and a type graph, and §9.5's MUST is that *"two
  validators that hold the same type graph agree on `valid`"*. A bound each peer declares makes a type 70 levels deep
  satisfiable at one peer and unsatisfiable at another. That is §9.5's MUST broken by configuration.
- **What a reader verifies with travels to it** (M1, M2). A reader that validates a value at its own peer must reach the
  verdict the issuer reached. A per-peer depth makes the verdict a fact about the reader's configuration, and that
  difference shows only at a cross-peer seam.
- **A declared bound is right for a resource, and this is not one.** Core §4.10's bounds are *"finite, declared"*, and
  what exceeds one is *refused* at the boundary (§4.10(d): `400 invalid_request`) before any handler runs. A refusal
  says nothing about the value, so two peers with different bounds never disagree on a verdict. `validate`'s depth is
  part of what `valid` means. The two stay separate: a peer whose declared frame bound is below what a 64-level value
  needs on the wire answers §4.10(d)'s refusal, never a verdict (§11).
- **The number.** 64 is `ENTITY-NATIVE-TYPE-SYSTEM` §15.3's recommended maximum and §4.10(d)'s recommended frame depth.
  The work it permits is bounded by the same number, so no peer needs a smaller one. All three kernels build 64 today.

**Proposed text.** §10.3's paragraph *"**Provisional.** Whether this depth is one protocol number or a bound each peer
declares is open, and is decided before this amendment folds. Build 64."* is removed. §10.3's `[MUST]` sentence for
`ENTITY-NATIVE-TYPE-SYSTEM` §15.3 stands as written (*"uses exactly 64"*). §15.3's existing SHOULD keeps binding every
other resolution, which this amendment does not touch.

**The rows span the boundary.** By §12's count, VIOLATION-FIELD-6's input takes `1 + N` levels: `m`'s own `type_ref`,
then `N` `extends` links. So 63 links is exactly 64 levels, and 64 links is one past.

| row | input | expected | control |
|---|---|---|---|
| **VIOLATION-FIELD-6** (reworded) | `validate` of an entity whose member `m` is declared with a type 64 `extends` links above `primitive/uint`, holding `7` (65 levels) | `valid: false`, `field` = `m` | 63 links (64 levels) → `valid: true` |
| **VIOLATION-FIELD-6b** (reworded) | a value nested through a self-nesting `array_of` type, 65 levels by §12's count | `valid: false`, `field` = `m` | 64 levels → `valid: true` |

A validator that accepts at most 63 levels fails the control, and one that accepts 65 fails the row. A validator that
does not count `m`'s own `type_ref` answers `valid: true` to the row, so the row also tests §12's count. Satisfaction
modes are §11's.

**What moves.** No kernel's bound moves: all three build 64 (read 2026-12-10: go's validate row and type narrowing,
rust's type-system `MAX_DEPTH`, py's `MAX_VALIDATE_LEVELS`). **Go's oracle moves its row**: it drives
VIOLATION-FIELD-6 at 65 links with a 63-link control, which leaves 64 levels and 65 levels unspanned. Whether each
kernel counts `m`'s own `type_ref` is what the reworded row measures, and is not asserted here.

**Fold condition:** §10.6's, with §10.3 decided. This amendment discharges that clause.

## §14 Fold record — 2026-12-21, at `ENTITY-CORE-PROTOCOL` 0.8.4.19 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.16

- **Folded, core:** M1 at §4.4, the paragraph after the authenticate response's list, and the `renew` paragraph as
  §9.4 restates its last sentence, with §9.4's per-source limb; M2 at §3.3, the acceptance rule as §9.1 and §9.3 read
  and *The responder's identity* as §9.2 rewrites it, with §9.2's carriage sentence and §10.1's drain sentence; M3 at
  §3.10, §9.5's two paragraphs with §10.3's *past that depth* and §10.4's key arm, and M3's sentence with §9.5's and
  §10.2's additions; §9.3's two edits to §4.5a item 1a; M4 at §6.3 `put`. `CHANGELOG.md` carries the entry.
- **Folded, `ENTITY-NATIVE-TYPE-SYSTEM`:** §7.3's first pseudocode arm and the paragraph after it (§9.5); §15.3's
  `validate` sentence (§10.3) with §12's count. §13 removed §10.3's provisional paragraph, so none is carried.
- **Folded separately:** `EXTENSION-TREE` §2.2's `put` row, in `entity-system-architecture`, naming this proposal.
- **One wording change from the proposed text:** §10.1's *"M2 does not bind it"* reads *"this rule does not bind it"*,
  since the specification does not name this proposal's items. The acceptance rule's pointer reads *(The responder's
  identity, below)*, as that bullet follows it.
- **The fold condition** (§9.8, §10.6, §11, §13): M1, M2 and M4's rows **pass at go, rust and py** on one check set,
  `check_set_digest` `sha256:9341f2ea124692ba2dc29664323977b3903b9c3a7e2d7af708d833b5128c2f09` (validate-peer at go
  `5a00297b`, `--profile core`, `--posture signoff`, channel `ecs`; conformance run y, 2026-12-21): AUTH-GRANT-1,
  RENEW-DIALER-1, RESP-IDENT-1, RESP-IDENT-2, PUT-RESULT-1 and PUT-RESULT-2 P at all three, 0 F; RENEW-EMPTY-1
  not-applicable at all three, as §9.7 and §10.5 class it. M3's VIOLATION-FIELD-1 to -9 are go's oracle rows (the
  type category, outside `--profile core`): rust 0 F, 0 S in go's full gate pass 1 (go `-21-g` §2), py green at go's
  oracle (py `-10-a` §0, `-11-a`, `-11-b`). §10.3's question is decided (§13).
- **Counterparty:** as the header says.

## Cell disclosure

**Read from:** `entity-core-keystone` `5444dbf4` `2026-12-21` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are the relations of `check_permission`, `check_path_permission` and `scope_subset` over
the four scope dimensions. M1 and M2 change what an `authenticate` and a response carry in `included`, and whose key a
response is accepted under; M3 changes `validate`'s verdict and `field`; M4 names `put`'s result. None changes a scope
relation. Their answers are driven by AUTH-GRANT-1, RENEW-DIALER-1, RENEW-EMPTY-1, RESP-IDENT-1/-2, PUT-RESULT-1/-2 and
VIOLATION-FIELD-1 to -9, which are outside the table.
