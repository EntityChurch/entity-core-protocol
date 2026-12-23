# PROPOSAL — post-0.8.4 -E: `renew` is signed, each floor type has one definition, and the live tree is type-blind

**Status:** **IMPLEMENTED — E2–E8 folded at `ENTITY-CORE-PROTOCOL` 0.8.4.11 (2026-12-08; §15), as DRAFT 2 with Amendments 2 and 3 (§14).** Was: DRAFT 2 — 2026-12-06. ⛔ **Amendment 2 — 2026-12-07 (§13): E1 and Amendment 1 are WITHDRAWN** by `PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY`; `renew` stays unsigned. E2–E8 stand. *Was:* **Amendment 1 — 2026-12-06 (§12): `renew` always mints, is authored under the
active format, and its params are judged at §4.7 step 4.** **For build.** DRAFT 1 (2026-12-06) was reviewed against five implementations'
published types and conformance reports; §10 lists what the review changed. Items marked **behaviour** fold when two
implementations have built them and agree. Items marked **correction** move no answer at a peer that follows the
home, and fold with the round.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.9` (§1.2, §2.1, §2.2, §2.5–§2.8, §3.1, §3.1.1, §3.2, §3.3, §3.8, §3.12,
§4.0, §4.2a, §4.4, §4.6, §5.2 step 4, §5.4, §5.5, §6.2, §6.10, §9.5) · `ENTITY-NATIVE-TYPE-SYSTEM` (§4.1, §4.2,
§8.3, §9.1, §9.9–§9.13, §10.3–§10.5, §10.9, Appendix B) · `ENTITY-CORE-CONFORMANCE-SUITE` (`CORE-TREE-DELETE-1`,
`CORE-PARAMS-PATH-TOTAL-1`, §8's issuance-record row) · `ENTITY-CHANNEL-ECS` §7.
**Requirement:** an operation with an effect beyond its own session is signed by the identity it acts for · one type
name, one definition, and that definition determines the published bytes · the tree layer reads no entity's type · one
input, one `(status, code)` · a binding a newcomer can check without a second implementation.
**Rests on:** §4.6 (the session proof: `role`, `binding`, `declarations`, proof of possession) · §4.2 (*a token a fresh
mint replaces is revoked*; one live handshake token per remote identity) · §5.1 (revocation markers; issuance records,
which a peer MAY drop) · §6.2 *Withdrawal* (*"an implementation MUST be able to name the capability delivered to a
given remote identity"*) · §3.1 (the closed wire wrapper: every entity directly in it is `{type, data,
content_hash}`) · `ENTITY-NATIVE-TYPE-SYSTEM` §8.1 (`core/entity` is that three-field shape) · §6.3 (`put` with
`entity` absent or null removes the binding) · `ENTITY-NATIVE-TYPE-SYSTEM` §4.9 (*"the tree layer does not interpret
entity types"*) · §5.5 *Validity* · §3.3 (`malformed_resource`: *a resource target present and not a usable path for
this operation*) · §1.4 (a trailing `/` names a listing).
**Origin:** an independent read of the `0.8.4` text by a generated-peer project before porting it to its peers, an
independent check set, and the core audit of 2026-11-06, each read against `0.8.4.9`; DRAFT 1's review, measured at
five implementations.
**Model:** none run. E1 reuses §4.6's session proof unchanged and adds one `role` value; it touches P-1 and P-4 through
§4.6 and P-6 through §5.1 and narrows nothing either row claims. A model of §4.6 that distinguishes `role` (reflection)
and `binding` (another session) is the check; it does not gate the fold, which is two implementations. E2–E8 touch no
row.
**Term:** none new. *Handshake token* and *session proof* are the landed text's (§4.2, §4.6).

---

## §0 The verdict

| id | change | what moves at a peer | kind |
|---|---|---|---|
| **E1** | **`renew` is signed.** It carries a session proof, `role: "renew"`, over params naming the token it replaces; an expired token is renewable, a revoked one is not | the sender signs `renew`; the granter checks it | **behaviour** |
| **E2a** | **One definition per floor type, and the definition determines the bytes.** The six meta-types' home is `ENTITY-NATIVE-TYPE-SYSTEM`; every other floor type's is the core. One sentence says how a core block becomes its published entity. Two members peers already publish are named in their home blocks. §9.5 says which types beyond the floor a peer publishes | nothing, for a peer that publishes what is measured today | correction |
| **E2b** | **The three envelope types are one shape:** `core/envelope` types `root` and `included` as `core/entity`, `included` optional; `system/envelope` and `system/protocol/envelope` extend it. `unregister`'s manifest names `primitive/any` | a peer that publishes an envelope type as `primitive/any`, or in another shape, re-publishes it; `unregister`'s `input_type` changes everywhere | **behaviour** |
| **E3** | **The live tree is type-blind.** A deletion marker put at a path is an ordinary binding; live deletion is `put(path, null)` | a peer that filters markers out of listings stops | **behaviour** |
| **E4** | **§5.4's `is_peer_id` loses *"MAY raise the minimum"*** | nothing | correction |
| **E5** | **`CORE-PARAMS-PATH-TOTAL-1` moves to `EXTENSION-TREE`'s checks.** The multi-signature accept arm stays a wire check, and its satisfaction mode is named | nothing; one row moves | correction |
| **E6** | **The validity order.** The `created_at` test, then an empty interval (`capability_expired`), then `start − S`, then `end + S` | a peer that answers an empty interval starting in the future `capability_not_yet_valid` | **behaviour** |
| **E7** | **A trailing `/` is not a concrete path.** A resource-requiring operation answers it `400 malformed_resource` | a peer that answers it otherwise | **behaviour** |
| **E8** | **`ecs` has a known-answer vector set.** `ENTITY-CHANNEL-ECS` §7 cites it | nothing; a newcomer can check its handshake alone | correction |

---

## §1 E1 — `renew` is signed

### The defect

`connect:renew` is a connect operation: it carries no `author`, no `capability` and no signature (§4.2a). Its mint is a
fresh handshake token, and *"when the granter records a freshly minted handshake token for a remote identity (at
`authenticate` or `renew`), it revokes … every handshake token it has recorded for that identity that is unexpired and
unrevoked"* (§4.2). The token is the identity's, not the session's, so an unsigned operation on one session revokes
what the identity holds on every other. §4.0 states the opposite: *"a `connect` operation has no effect beyond its own
session."*

The two cannot both stand, and the one-live-token rule is the one to keep: it is what lets a withdrawal name the token it
ends. `authenticate` already does the same revocation and is already signed, by its session proof. **The fix is in the
operation, not in the channel:** `renew` is signed the way `authenticate` is, so what it revokes is the identity's own
act on every binding. No rule reads which binding a session runs.

### The edits

**§3.8 — one type, beside `authenticate`'s:**

```
system/protocol/connect/renew := {
  fields: {
    replaces: {type_ref: "system/hash"}   ; the handshake token this renew replaces: the one the granter
                                          ; last delivered to this identity, or ZERO_HASH (§1.2) when
                                          ; it has delivered none (§4.6)
  }
}
```

and the comment *"connect:renew (§4.4) takes empty params"* becomes *"connect:renew (§4.4) takes a
`system/protocol/connect/renew` and returns a `system/capability/grant`."*

**§3.8 `session-proof`, the `role` comment:** `"initiator"`, `"responder"` or `"renew"`.

**§4.6, after `authenticate`'s steps — a new paragraph:**

> **`renew` is proved as `authenticate` is `[MUST]`.** Its params are a `system/protocol/connect/renew` entity and its
> `included` carries the sender's `system/peer`, one `session-proof` with `role: "renew"`, and the signature over it.
> The granter checks, in order: **1. Session binding** — exactly one `session-proof`; its `role` is `"renew"`, its
> `peer_id` is the session's peer, its `binding` is this session's binding value, its `channel` names the binding this
> session runs on, and its `declarations` is the content hash of the params; else **401 `authentication_failed`**.
> **2. Proof of possession** — as `authenticate`'s step 2, against the session's peer's key; else **401
> `authentication_failed`**. **3. The token replaced** — `replaces` is the handshake token the granter last delivered
> to that identity, or `ZERO_HASH` when it has delivered none, and no marker revokes it (§5.1); else **403
> `capability_revoked`**. **An expired `replaces` passes step 3:** expiry is what `renew` is for, and revocation is the
> only thing the step refuses. A refused `renew` changes nothing and leaves the session established. The numbering is a
> normative order, as for `authenticate`. **Before step 1, its params are judged at §4.7 step 4 (Structure):** params
> whose entity `type` is not `system/protocol/connect/renew`, or whose `replaces` is absent or not a `system/hash`, are
> **400 `invalid_request`**. **`renew` always mints `[MUST]`:** it delivers a freshly minted handshake token, never one
> already delivered (§4.2's *MAY return a previously minted token* is `authenticate`'s only). **Its params, proof and
> signature are authored under the session's active format** (§4.5a item 1), and `declarations` is the params' content
> hash under it; the `system/peer` it carries is the floor's (§4.5a item 1a).
>
> **The granter keeps, for each remote identity, the content hash of the handshake token it last delivered, until a
> fresh mint for that identity replaces it `[MUST]`.** It is the record §6.2 *Withdrawal* already obliges, and it is
> one hash per identity. It is not the issuance record: that one a peer MAY drop at any time and SHOULD drop after
> expiry (§5.1), and step 3 does not read it.

**§4.2, the delivery bullet:** *"`connect:renew` (§4.4) delivers the same on a live session"* becomes *"`connect:renew`
(§4.4) delivers the same grant on a live session, always freshly minted (§4.6)"*; the *MAY return a previously minted
token* sentence names `authenticate`.

**§4.4, the `connect:renew` paragraph:** *"On an established session only, with no `author` and no `capability`"* is
kept, and gains *"and proved by a session proof (§4.6)"*.

**§4.2a, the first `[MUST]`:** *"A connect EXECUTE is sent with none of `author`, `capability`, `audience` and
`expires_at`"* stands; `renew`'s proof travels in `included`, as `authenticate`'s does.

**§3.1, the closed wrapper's last sentence:** *"requests with no author — the session's own connect operations,
`renew` among them — are the common case"* becomes *"requests with no author and no proof — the session's own
keepalive operations — are the common case."* A `renew` carries `included`.

**§4.0, the second invariant:** *"a `connect` operation has no effect beyond its own session"* becomes:

> **an unsigned `connect` operation has no effect beyond its own session.** The connect operations that mint, and so
> revoke an identity's earlier handshake token (§4.2), are `authenticate` and `renew`, and each mint follows a proof on
> this session by the identity it is minted for: the responder's mint for the initiator follows the initiator's proof
> (§4.6); the initiator's mint for the responder, carried in `authenticate`'s `grant` (§4.4), follows the responder's
> proof in its first frame (§4.4) and is the initiator's own act, signed by its own proof; and a `renew`'s mint follows
> the renewer's proof.

### Why each part is there

- **The proof's `binding`** makes a `renew` valid on its own session only. A captured `renew` cannot be presented on
  another session.
- **`replaces`** makes a `renew` single-use: once it is served, the token it names is no longer the last delivered, and
  the same bytes presented again fail step 3. Two concurrent renewals naming the same token resolve to one mint and one
  `403`. A session whose token another session's `authenticate` replaced gets `403` and re-establishes.
- **`ZERO_HASH`** keeps the member required and the type closed: a sender holding no token from this granter names the
  one spelling of *none*, and once the first `renew` mints, a replayed `ZERO_HASH` renewal fails step 3.
- **Expiry passes, revocation does not.** A token is usually renewed because it has expired or is about to; a granter
  that refused an expired `replaces` would refuse the normal renewal, and its sender could not tell that refusal from a
  withdrawal.
- **The last-delivered record, not the issuance record.** Step 3 must be decidable after the token has expired, and
  §5.1 lets the issuance record go at expiry. §6.2 already obliges a per-identity record of the delivered token; E1
  says how long it lasts.
- **`role: "renew"`** keeps a `renew` proof from being read as an `authenticate` proof, and the reverse.
- **No channel read.** Every value checked is in the frame and verifies by its signature; the binding value is C-0,
  which every binding provides.
- **A floor type, not `primitive/any` params.** Every other core operation with params has a typed params entity.

### Rejected

- **Refusing `renew` on a binding that is not secure.** It makes a core rule read the channel; the channel is the
  deployment's to choose, and the core does not inspect it.
- **Dropping `renew` and refreshing by a new session.** A reconnect to change a token, or its permissions, is a key
  exchange for nothing.
- **Dropping the one-live-token rule.** It is what lets a withdrawal name what it ends.
- **Keeping the issuance record until replaced.** It contradicts §5.1's *MAY drop at any time*, which bounds a peer's
  records, to serve a check that needs one hash per identity.

---

## §2 E2 — one definition per floor type

### The measurement (`0.8.4.9`)

Of the 54 floor types (§9.5), **34 are defined in both** the core and `ENTITY-NATIVE-TYPE-SYSTEM`, 8 only in the core,
12 only in `ENTITY-NATIVE-TYPE-SYSTEM`. None is defined nowhere. **Six of the 34 differ** in the text:

| type | core | `ENTITY-NATIVE-TYPE-SYSTEM` | published at five implementations |
|---|---|---|---|
| `system/handler` | `interface`, `max_scope`, `internal_scope`, `constraint_keys`, `expression_path` (§3.7) | `pattern`, `name`, `operations`, `max_scope`, `internal_scope` (§10.3) | the core's shape, missing `constraint_keys` |
| `system/capability/grant-entry` | `constraints` a `map_of`, plus `allowances` | `constraints` `primitive/any`, no `allowances` (§9.9) | the core's |
| `system/capability/token` | `granter` a union with `multi-granter`; a `nonce` | `granter` a `system/hash`; no `nonce` (§9.11) | the core's |
| `system/capability/revocation` | the persisted marker: `token`, `reason`, `revoked_at` | `revoke`'s params: `token`, `reason` (§9.13) | the core's |
| `system/tree/put-request` | `entity` a `core/entity`; `expected_hash` | `entity` `primitive/any`; no `expected_hash` (§10.9) | the core's |
| the envelopes | `system/protocol/envelope`, `system/envelope`: `root`, `included` `core/entity` (§3.1, §3.1.1) | `core/envelope`: `primitive/any` (§8.3); the other two extend it (§9.1) | inconsistent: `core/envelope` as `core/entity`, the other two as `primitive/any` |

Of the floor rows the five measure, 30 match the core's block and 16 the type-system document's. Two more are published
with a member neither home block has, and every implementation measured publishes it: `system/protocol/execute` with
`deliver_token` (`EXTENSION-INBOX`), and `system/type/field-spec` with `constraints` (`EXTENSION-TYPE`).

And `unregister`'s manifest entry (§6.2) names `input_type: "system/handler/unregister-request"`, a type defined
nowhere, while §3.12 says *"unregister has no params content — the pattern is carried in EXECUTE.resource"* and callers
send `primitive/any`.

### The ruling

**E2a — the homes, and what a home block publishes.**

- **The six meta-types — `system/type`, `system/type/field-spec`, `system/type/name`, `system/hash`,
  `system/peer-id`, `system/tree/path` — are defined in `ENTITY-NATIVE-TYPE-SYSTEM` §4.1–§4.8.** The core's blocks
  for them are notation (`system/hash := bytes`, `system/type/name := primitive/string`); the published entity, with
  `extends`, `fields` and `layout`, is written out only in the type-system document, and that is what every
  implementation measured publishes. A core home would leave four floor types with no form a peer can hash.
- **Every other floor type is defined in the core**, by its block in the section §9.5 cites. Where the type-system
  document holds a copy, the copy becomes a reference.
- **A core block determines its published entity `[MUST]`.** One sentence in §9.5: *"A block `T := { extends: P,
  fields: { m: S, … } }` is published at `system/type/T` as `{type: "system/type", data: {name: "T", extends: "P",
  fields: {m: S, …}}}`, with `extends` only where the block has it; each `S` is the field-spec map as written, its
  member names and values as spelled; comments are not part of it."* With the meta-types' notation gone from the core,
  every core block is in this one form.
- **The two members peers publish are named in their home blocks**, as optional members whose meaning is the
  extension's: §3.2's `system/protocol/execute` gains `deliver_token: {type_ref: "system/hash", optional: true}`
  beside `deliver_to` (*meaning: `EXTENSION-INBOX`*), as `deliver_to` is already there; and §4.2's
  `system/type/field-spec` gains `constraints` as `EXTENSION-TYPE` declares it (*meaning: `EXTENSION-TYPE`; a peer
  without it preserves the member, §2.10*). How an extension's member enters a floor type in general is a larger
  question, and is not settled here.
- **§9.5 says which other types a peer publishes.** `-38-D`'s Amendment 1 gives §9.5 a conditional class for the
  types handler: its types are required where it is registered and matched if present where it is not. The signature
  handler is the same case (§6.2: *"A peer that hosts the handler at `system/signature` registers
  `system/signature/keep-request` and `system/signature/keep-result`"*), so the class is stated once for both: *"each
  handler this document defines beyond the four a peer must provide — `system/type` (§3.10) and `system/signature`
  (§6.2) — adds its request and result types where it is registered."* *"SHOULD NOT publish any others"* then means
  others than these. The unconditional floor is 55 with E1's type.

**E2b — the envelopes are one shape, and `unregister` names its params type.**

- **`core/envelope`** `:= { fields: { root: {type_ref: "core/entity"}, included: {map_of: {type_ref: "core/entity"},
  key_type: "system/hash", optional: true} } }`, in the core's §3.1. **`system/protocol/envelope`** and
  **`system/envelope`** `:= { extends: "core/envelope" }`, §3.1 and §3.1.1. `ENTITY-NATIVE-TYPE-SYSTEM` §8.3 and §9.1
  become references.
- **Why `core/entity`:** §3.1's closed wrapper already requires every entity directly in an envelope to be a map of
  `type`, `data` and `content_hash`, which is `core/entity`'s shape (`ENTITY-NATIVE-TYPE-SYSTEM` §8.1);
  `primitive/any` would type the wrapper looser than its own `[MUST]`. A `system/envelope` held in `data` stays open
  as content (§3.1), as every type is (§2.10).
- **Why `extends`:** the two differ from `core/envelope` only in what their root means (§3.1.1), so one shape is stated
  once. `system/envelope`'s `included` becomes optional with it, as its section already says.
- **`unregister`:** §6.2's manifest entry becomes `unregister: {input_type: "primitive/any"}`, matching §3.12.
  §3.12's *"`pattern` — For unregister, the pattern of the handler to remove"* describes `register-result`'s member
  wrongly and becomes *"`pattern` — the pattern the handler was installed at."*

### The edits

- **Core §1.2, §2.1, §2.2, §2.5–§2.8:** each block for a meta-type is replaced by a reference to
  `ENTITY-NATIVE-TYPE-SYSTEM` §4.x, which defines the published entity. The prose about each stays.
- **Core §3.1, §3.1.1:** E2b's three blocks.
- **Core §3.2:** `deliver_token`.
- **Core §6.2, §3.12:** E2b's `unregister` edits.
- **Core §9.5:** each category cites the section that holds its blocks; the meta-types and the 12 types only the
  type-system document defines cite it; the published-entity sentence; the other-types sentence; the count 55.
- **`ENTITY-NATIVE-TYPE-SYSTEM`:** each of the 28 dual definitions whose home is the core becomes a one-line reference
  to the core block, at every place it is defined (§11); §4.2 gains `constraints`; §8.3 and §9.1 become references.

---

## §3 E3 — the live tree is type-blind

**The ruling stands from 2026-11-06 and was never landed.** A live deletion is `tree:put(path, null)` (§6.3). The tree
layer interprets no entity type: a `system/deletion-marker` put at a path is an ordinary binding, so `get` returns it,
listings show it, and emit fires `created` or `modified`. Deletion markers live in version tries, where a merge must
tell *deleted* from *no opinion*, and the operations that apply a version translate a marker to an unbind.
`ENTITY-NATIVE-TYPE-SYSTEM` §4.9 already says all of this.

**Why:** the tree maps a path to a hash. A listing filter keyed on one type makes `get` and `list` disagree about the
same path. It keeps one live entry per deleted path forever. And it gives the writer and a remote peer different views
of the same delete, because the remote's apply unbinds the marker. Nothing needs it: absence-vs-deletion is needed where
merge reads, and the version tries have it. The listing filter has no normative home: its citations (§6.3, §1.2a) name
nothing about markers.

**The edits:**

- **Suite `CORE-TREE-DELETE-1`:** *"`system/tree:put` with `entity` absent or null at a bound path → `200`; a
  subsequent `get` → `404`; a listing omits the path; emit fires `deleted`. The same `put` at an unbound path → `404
  not_found`."* Home: §6.3.
- **Core §6.10:** the paragraph *"Bind to a `system/deletion-marker` entity fires `modified`, NOT `deleted`…"* is
  deleted. The rule above it already derives `created`/`modified`/`deleted` from what the binding was and becomes.
- **Core §9.5:** *"`system/deletion-marker` is CORE — deletion is core"* becomes *"deletion is core (`put` with `entity`
  null, §6.3); the marker type is declared in `ENTITY-NATIVE-TYPE-SYSTEM` §4.9 for version tries."* The type stays in
  the floor.

**What moves:** an implementation that filters marker-bound paths out of listings removes the filter. At the five
measured, that is the whole change: each binds the marker, none unbinds on it, and null deletion already works.

---

## §4 E4 — `is_peer_id` loses its MAY

§5.4's pseudocode: *"Implementations MAY raise the minimum based on their supported algorithm set."* A peer cannot rely
on a minimum another peer may raise, so the MAY gives no peer anything and lets two conformant readers disagree on
whether a segment names a peer. The line is deleted; the minimum is §1.5's.

---

## §5 E5 — one row moves, one satisfaction mode is named

- **`CORE-PARAMS-PATH-TOTAL-1` moves to `EXTENSION-TREE`'s checks.** It sends `system/tree:extract`, which a core peer
  answers `501`, and the suite already says it has no subject under `--profile core`. Two core operations carry paths
  in `params`: the capability operations' grant entries (`path-scope` patterns) and `register`'s `manifest.pattern`.
  Neither reaches the tree at a core peer: a pattern is matched later, and `manifest.pattern` is descriptive, the
  install path coming from `EXECUTE.resource` (§3.12). §6.2's *not readable* is a shape test (a scope is an array of
  text strings) and does not cover a pattern holding a control character. **No core row replaces it, and no rule is
  written here**; whether a mint refuses such a pattern is a separate question.
- **§5.5's multi-signature accept arm stays a wire check.** DRAFT 1 said no core operation lets it be driven. It is
  driven: §5.1 names the act that makes it reachable — a root the peer's key signs outside any operation of the peer,
  a multi-signature co-signature among them, *"is recorded by the act that signs it, through a tree write to its record
  path."* A harness that holds the peer's identity key performs that act, then presents the root over the wire. **The
  suite's issuance-record row names this satisfaction mode:** *"driven by a harness holding the peer's identity key: it
  co-signs the root outside any operation of the peer, writes its record (§5.1), and presents it."* The row's arm for a
  root signed outside any operation is driven the same way.

---

## §6 E6 — the validity order

**The rule.** §5.5 *Validity* decides a link in this order `[MUST]`: a `created_at` later than `now + S` is
`capability_not_yet_valid`, whatever its `not_before`; then an empty interval (`start ≥ end`) is `capability_expired`;
then below `start − S` is `capability_not_yet_valid`; then at or past `end + S` is `capability_expired`. §5.2 step 4
states the four tests in that order and the two undefined helper names go.

**Why.** An empty interval is a property of the signed bytes, so every verifier agrees on it, and it never becomes
valid: *expired* names the right remedy. The `created_at` test is already `[MUST]` before the interval test (§5.7's
rule). §5.5's walker already runs the four in this order; step 4's prose called two undefined tests in the other order,
so on the request path an empty interval starting in the future answered `capability_not_yet_valid`.

**The edit** is the four-test order in §5.5 *Validity* and §5.2 step 4, as written above. The five measured
implementations already answer an empty interval `capability_expired`.

---

## §7 E7 — a trailing `/` is not a concrete path

**The rule.** §3.3's concrete-path clause: *"where the effective list holds a single entry and that entry `is_pattern`,
or ends in `/`, which names a listing and never a binding (§1.4), the operation answers **`400 malformed_resource`**."*
`keep`'s resource arm refers to it.

**Why.** §3.3 defines `malformed_resource` as *a resource target present and not a usable path for this operation*. An
operation that requires a resource targets a binding, and a trailing `/` names a listing (§1.4). The text named only the
pattern case, so the trailing `/` was undecided at every resource-requiring operation.

---

## §8 E8 — `ecs` has a known-answer vector set

**The defect.** `ENTITY-CHANNEL-ECS` §7 gives no known-answer vector. It is the only registered binding without one, so
a newcomer can show its `ecs` handshake correct only against a second implementation.

**The edit.** A session known-answer set — fixed inputs for the one registered suite, the handshake's messages, its
hash after each message and its two keys, the retry prologue, and seven transport messages — enters
`specs/test-vectors/channel-bindings/` with its own changelog, and §7 gains: *"A known-answer set for §2 and §3 is
`test-vectors/channel-bindings/`'s `ecs` set: an implementation replays it from both ends and compares every value."*
**Kind of vector:** known-answer, satisfied by replay; it carries no refusal behaviour, which §2 and §3 state.

**Where it comes from.** Three implementations written independently produced the same values, with three
cryptographic libraries. That is evidence the text was read the same way three times, not proof the reading is right.
It is adopted at the fold after two implementations replay it against the text as it then stands.

---

## §9 What moves, per peer

| | E1 | E2a | E2b | E3 | E6 | E7 |
|---|---|---|---|---|---|---|
| sends `renew` | signs it, names `replaces` | — | — | — | — | — |
| serves `renew` | checks §4.6's three steps; keeps the last-delivered hash | — | — | — | — | — |
| publishes types | one more floor type | nothing, if it publishes what is measured today | the three envelopes; `unregister`'s `input_type` | — | — | — |
| filters markers from listings | — | — | — | removes the filter | — | — |
| answers validity | — | — | — | — | the four-test order | — |
| serves a resource-requiring op | — | — | — | — | — | trailing `/` → `400 malformed_resource` |
| a check set | E1's rows | one block per type | three descriptors, one input type | `CORE-TREE-DELETE-1` re-targeted | an empty future interval → `capability_expired` | a trailing-`/` row |

E4, E5 and E8 move no peer. **The rows owed** (authored with the build, exercised by it): `renew` signed and accepted;
`renew` naming an expired, unrevoked `replaces` accepted; a second presentation refused `403 capability_revoked`; a
`ZERO_HASH` renewal accepted once, then refused; a proof with `role: "authenticate"` refused `401`; a proof for another
session's binding refused `401`; `CORE-TREE-DELETE-1` as re-targeted; E6's and E7's inputs.

## §10 DRAFT 2 — what the review changed

| | DRAFT 1 | DRAFT 2 |
|---|---|---|
| E1 step 3 | silent on an expired `replaces`; *"the latest handshake token the granter has recorded"* | an expired, unrevoked `replaces` passes; `ZERO_HASH` for none; the last-delivered record is kept until replaced, and is not the issuance record |
| E1, §3.1 | — | the closed wrapper's sentence no longer counts `renew` among operations with no `included` |
| E1, §4.0 | the two minting operations named | the initiator's reciprocal mint shown covered by the responder's proof |
| E2 | the core the home of all 34; *nothing moves* | split: E2a (homes; meta-types in the type-system document; the published-entity sentence; the two members; the other-types rule) moves nothing; E2b (the envelopes, `unregister`) moves descriptors and is behaviour |
| E2, §3.12 | the `pattern` line deleted | corrected, since `register-result` has the member |
| E5 | the multi-signature accept arm a source audit | a wire check, by §5.1's signing outside any operation |
| E6, E7 | held rows of another proposal | here, each with its own section |
| E8 | not listed | added |

## §11 The 34 floor types defined in both documents (`0.8.4.9`), and their home

| type | core § | `ENTITY-NATIVE-TYPE-SYSTEM` | home |
|---|---|---|---|
| `system/bounds` | 3.11 | 10.6; Appendix B | core |
| `system/capability/delegation-caveats` | 3.6 | 9.10; Appendix B | core |
| `system/capability/grant` | 3.6 | 9.7; Appendix B | core |
| `system/capability/grant-entry` | 3.6 | 9.9; Appendix B | core |
| `system/capability/id-scope` | 3.6 | 9.8a; Appendix B | core |
| `system/capability/path-scope` | 3.6 | 9.8; Appendix B | core |
| `system/capability/request` | 3.6 | 9.12 | core |
| `system/capability/revocation` | 3.6 | 9.13 | core |
| `system/capability/token` | 3.6 | 9.11; Appendix B | core |
| `system/delivery-spec` | 3.11 | 10.7; Appendix B | core |
| `system/handler` | 3.7 | 10.3; Appendix B | core |
| `system/handler/interface` | 3.7 | 10.5; Appendix B | core |
| `system/handler/operation-spec` | 3.7 | 10.4; Appendix B | core |
| `system/hash` | 1.2, 2.5 | 4.5; §5.5.3; Appendix A.2 | **type system** |
| `system/peer` | 3.5 | 10.1; Appendix B | core |
| `system/peer-id` | 2.8 | 4.8; Appendix A.2 | **type system** |
| `system/protocol/connect/authenticate` | 3.8 | 9.3; Appendix B | core |
| `system/protocol/connect/hello` | 3.8 | §5.5.1; 9.2; Appendix B | core |
| `system/protocol/connect/session-proof` | 3.8 | Appendix B | core |
| `system/protocol/envelope` | 3.1 | §5.1; §5.4; 9.1; Appendix B | core (E2b) |
| `system/protocol/error` | 3.3 | 9.6; Appendix B | core |
| `system/protocol/execute` | 3.2 | 9.4; Appendix B | core |
| `system/protocol/execute/response` | 3.3 | 9.5; Appendix B | core |
| `system/protocol/resource-target` | 3.2 | 9.4a; Appendix B | core |
| `system/resource-limits` | 3.11 | 10.8; Appendix B | core |
| `system/signature` | 3.5 | 10.2; Appendix B | core |
| `system/tree/get-request` | 3.9 | 10.9.3; Appendix B | core |
| `system/tree/listing` | 3.9 | 10.9.2; Appendix B | core |
| `system/tree/listing-entry` | 3.9 | 10.9.1; Appendix B | core |
| `system/tree/path` | 2.6 | 4.6; Appendix A.2 | **type system** |
| `system/tree/put-request` | 3.9 | 10.9.4; Appendix B | core |
| `system/type` | 2.1 | 4.1; Appendix A.2 | **type system** |
| `system/type/field-spec` | 2.2 | 4.2; Appendix A.2 | **type system** |
| `system/type/name` | 2.7 | 4.7; Appendix A.2 | **type system** |

`core/envelope`, defined today only in the type-system document (§8.3), moves to the core with E2b.

## §12 Amendment 1 — 2026-12-06: three things E1 left unstated

Raised by the first implementation to build DRAFT 2. Each is ruled from the landed text; none changes E1's shape.

| | question | ruling | why |
|---|---|---|---|
| 1 | §4.2 lets a granter return a token it already delivered; a `renew` that does so leaves `replaces` the last-delivered token, so the same `renew` passes step 3 again | **`renew` always mints `[MUST]`.** The *MAY return* is `authenticate`'s only | Otherwise two conformant granters answer a second presentation `200` and `403`, and E1's single-use row decides nothing. A `renew` asks for a fresh token; handing back the current one does not answer it. The cost is one mint and one marker per `renew`, which §4.10(h) already bounds |
| 2 | which format a `renew`'s params, proof and `declarations` are authored under | **the session's active format** (§4.5a item 1); the carried `system/peer` is the floor's (item 1a) | §4.5a item 1 already governs every wire-surface entity authored on an established connection; only the first frame and `authenticate` cross before negotiation (item 1b) |
| 3 | the code for params that are not a `renew` entity | **`400 invalid_request` at §4.7 step 4, before the proof steps** | §4.7's refusal order already decides it: step 4 (Structure) judges the params type's declared fields for every connect operation, and §4.6's proof steps run after steps 4–7. `invalid_params` after the signature checks answers the same input with another code, in another place |

## §13 Amendment 2 — 2026-12-07: E1 and Amendment 1 are withdrawn

**E1 existed to contain one consequence of §4.2's replace-revoke** (`0.8.3.38`): an unsigned `renew` revoking the
identity's token on every session. `PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY`
withdraws the replace-revoke, so a `renew` revokes nothing and has no effect beyond its session, and the reason for a
proof on it is gone. §1's *Rejected* entry *"Dropping the one-live-token rule. It is what lets a withdrawal name what it
ends"* is answered there (§3): the issuance records name what a withdrawal ends, `request`'s roots included, which the
rule never did.

| withdrawn | so |
|---|---|
| E1 (§1), all of it | `renew` is as `0.8.4.9` states it: no `author`, no `capability`, no proof, empty params; §3.8, §3.1, §4.0, §4.2, §4.2a, §4.4 and §4.6 are not edited by this proposal |
| E1's floor type `system/protocol/connect/renew` | not a floor type; the type count is `0.8.4.9`'s |
| Amendment 1 (§12), rulings 1–3 | moot: a granter MAY return a token it already delivered at `renew` as at `authenticate` (§4.2); there is no proof whose format to rule; empty params are judged as at `0.8.4.9` |
| §9's E1 column and E1's owed rows | retired; `-F` §6 lists the rows that replace them |
| the `ZERO_HASH` accept row with no wire state that reaches it | moot with E1 |

**What stands: E2a, E2b, E3, E4, E5, E6, E7, E8, unchanged.** **E8's set** is the `ecs` known-answer set three
implementations produced independently, sha256 `9039a18e24a9e549966259c2d77cefcb524b0782b0427bb8c3f8a20d028bf3a6`. It
enters `specs/test-vectors/channel-bindings/` at the fold, after two implementations replay that file against the text
as it then stands; until then it is replayed from where it is published, named by that digest.

## §14 Amendment 3 — 2026-12-08: what folding into `0.8.4.10`'s text needed

DRAFT 2 was written against `0.8.4.9`. Folding it into `0.8.4.10` needed six things, none of which changes an answer a
built peer gives.

1. **E6 is stated of every link, the root included.** §5.5 already judged *every link of a chain* by one predicate, and
   the `created_at` test is stated of *a link*. §5.7, which states the same test, is headed *A delegate cannot choose its
   own lifetime*, and generated implementations split on it: two apply the test to every link, three to delegated links
   only. The three ground-up kernels apply it to every link (go `CapabilityValidity`, `core/capability/expiry.go`; rust
   `chain_validity`, `core/protocol/src/verify.rs`; py `verify_capability_chain`,
   `entity_core/capability/delegation.py`). The fold's sentence in §5.5 names the root, and the four tests' order, so no
   reader takes §5.7's heading for a scope.
2. **E7 is stated of an operation that targets a binding**, not of *a resource-requiring operation*: a listing's subject
   ends in `/` by design. One kernel asked for this wording and built a listing exemption; the others answer the same
   either way.
3. **The suite moved.** `PROPOSAL-POST-0.8.4-D-THE-CORE-SUITE-HAS-ITS-OWN-DOCUMENT-AND-THE-CORE-KEEPS-WHAT-A-PEER-MUST-DO`
   moved §9's scoring to `ENTITY-CORE-CONFORMANCE-SUITE.md`. E3's row is its §7; E5's satisfaction mode is its §8; E5's
   row leaves its §7; E7's row is a sixth arm of `CORE-RESOURCE-EFFECTIVE-1`; the conditional class is named in its §5.
4. **The count stays 54.** E2a's *"55 with E1's type"* fell with E1. The conditional class (`system/type`'s three
   types, `system/signature`'s two) is beside the 54, never in them.
5. **One home in `ENTITY-NATIVE-TYPE-SYSTEM` too.** Each of the 28 sections whose home is the core keeps its prose and
   loses both its definition block and the field table that restated the block: a table is a second definition, and
   six of them already disagreed with the core. Appendix B's entry for each core-home type, `core/envelope` and
   `-38-D`'s validate types included, becomes a one-line reference. §4.2's `constraints` is added in Appendix A.2 as
   well, so the published-entity vector matches its definition.
6. **E8's file** is `ecs-session-vectors.json`, byte-identical to the set named by its digest.

## §15 Folded — 2026-12-08

**E2a, E2b, E3, E4, E5, E6, E7 and E8 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.11**, with `ENTITY-NATIVE-TYPE-SYSTEM` 4.15,
`ENTITY-CORE-CONFORMANCE-SUITE` 1.3 and `ENTITY-CHANNEL-ECS` 1.3, in one revision with
`PROPOSAL-POST-0.8.4-A-NINE-AUTHZ-READINGS-THE-ORDER-DECIDES-AND-EVERY-MINT-REFUSES-AN-EMPTY-GRANT` and
`PROPOSAL-POST-0.8.3.38-D-VALIDATE-HAS-ONE-REQUEST-AND-ONE-RESULT-AND-BOTH-ARE-THE-CORE-S`. E1 stays withdrawn.
`EXTENSION-TREE` takes E5's row, in `entity-system-architecture`'s companion.

**The fold condition, as met** (go
`ROUTING-2026-12-08-b-entity-system-architecture-GO-IS-AT-0-8-4-10-EXIT-0-BOTH-FORMATS-THE-THREE-ROWS-ARE-BUILT-HERE-AND-ROWS-2-TO-10-ARE-BUILT-AT-ALL-THREE-KERNELS-FOLD-THEM`
§3, each commit an ancestor of its kernel's `dev`):

| item | go | rust | py |
|---|---|---|---|
| E2a | nothing to build | nothing to build | nothing to build |
| E2b | already the shape | `0d9cf050` | already the shape |
| E3 | `841dd826` | `0d9cf050` | `22ca863` |
| E6 | `841dd826` | already so; rows `0d9cf050` | `0761e0f` |
| E7 | `841dd826` | `0d9cf050` | `394d51f` |
| E8 | replays the set (it produced it) | `1213795b`, digest asserted, both ends | both ends; digest asserted `4c85ae1` |

Each kernel's gate ran exit 0 after these (go oracle `86efe8e0`; rust `8e6cee28`, py `86ca278`). **Generated
implementations:** five peers from one generator built E2–E7 and replay E8 from both ends, matching go's set on all 48
value fields (their build report, 2026-12-08); three of them applied the `created_at` test to delegated links only, which §14 item 1 settles. One lineage.
**Rust's 19 `type_system` WARNs** are its hand-written descriptors against `0.8.4.9`'s blocks; two are `-38-D`'s, which
this fold changes. Whether any of the rest is E2a's is the re-measure against 0.8.4.11's blocks.

## Cell disclosure

**Read from:** `entity-core-keystone` `78ce9994` `2026-12-08` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** E2–E8 cross no cell of the scope table. E2 is type publication, E3 the tree's listing, E4 a path segment's length,
E5 suite rows, E6 the validity step's order, E7 the shape a resource target must have, and E8 a
known-answer set. **No cell's relation or answer moves.**

