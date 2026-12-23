# PROPOSAL — post-`0.8.3.24`: the address is read before the signature in every state, and an identity key is always the floor

**Proposes:** the one core proposal after the hold at `0.8.3.24`. It covers every text question the cohort raised
building `0.8.3.24`, `ENTITY-CBOR-ENCODING` 1.11 and `EXTENSION-NETWORK` 1.16. There are four normative changes
(X-1 … X-4), three that pin a reading the pseudocode already gives but the prose lets a builder miss (X-5 … X-7),
one that names the default code four status rows lack (X-10), and editorial items (X-8, X-9, E-1, E-2). **None closes a fail-open in the text.** Every input below fails closed under every
reading, and every seat says so. There is also a list of questions answered by landed text, which change nothing (§3).
Revision 2 records what building it found (§5).

**Status:** **FOLDED 2026-10-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.25` + `ENTITY-CBOR-ENCODING` 1.12, at revision 2.** Revision 1 (2026-10-05) was built by all three ground-up seats and
keystone's five M1 peers: `0 F` everywhere, every plant caught. Revision 2 takes in what building it found (§5): the
*who changes code* column was wrong on four rows, X-6 missed its normative home (§1.2), X-6 and X-4 must land together,
and two check-set rows needed a sharper shape. **No item's ruling changed.** The questions raised that need new rulings
go to the next proposal, not this one (§5.2), because nothing here has been built against them. Folded once (§2).
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.2, §1.4, §1.5, §1.8, §3.3, §3.6, §4.2, §4.7, §5.1, §5.2, §5.2a, §5.4, §6.2, §6.5, §6.9a.1, §7.4, §9.1 ·
`ENTITY-CBOR-ENCODING.md` §3.5, §9.2.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier (`entity-core-{go,rust,py}`), keystone's generated tier, and the check-set owners.

**Intake (read in full, from each filing seat's own document, at the tip named):**
`ROUTING-2026-10-05-b-entity-system-architecture-go-built-0-8-3-24-g2-was-live-at-go-i1-held-and-the-three-seat-g2-i1-answer` ·
`ROUTING-2026-10-05-c-entity-system-architecture-cp-16-input-d-all-36-l4-cells-driven-go-had-a-never-match-gap-and-the-census-is-stale-on-peers` ·
`ROUTING-2026-10-05-d-entity-system-architecture-the-cohort-is-green-on-0-8-3-24-four-readings-to-rule-and-what-rust-and-py-found-at-go`
(go, read at `4d8c8fd`) ·
`ROUTING-2026-10-05-a-entity-system-architecture-0-8-3-24-is-vendored-and-built-on-m1-but-rev-2-was-not-a-no-op-four-fail-opens-closed-and-nine-questions`
(keystone, read at `4bb5e3d0`) ·
`ROUTING-2026-10-05-a-entity-core-go-rust-built-0-8-3-24-both-gates-green-and-your-ten-reds-were-six-defects-one-of-them-a-process-abort`
§6 (rust, read at `888c57c`; addressed to go, read for the text questions it raises).

**Revision 2 intake (the build reports on revision 1):**
`ROUTING-2026-10-06-a-entity-system-architecture-the-cohort-built-post-24-rev-1-all-three-seats-0f-and-fourteen-things-for-the-amendment`
(go, consolidating rust and py; read at `73d50d7`) ·
`ROUTING-2026-10-05-b-entity-system-architecture-m1-built-post-24-rev-1-x-2-was-red-on-all-five-and-six-findings`
(keystone, read at `0230f0c5`) ·
`ROUTING-2026-10-05-b-entity-core-go-rust-built-the-post-0-8-3-24-proposal-six-items-both-gates-exit-0-and-three-corrections-to-your-x-10-list`
(rust, read at `1129d42`) ·
`ROUTING-2026-10-05-b-entity-core-go-py-built-the-post-0-8-3-24-proposal-your-four-reds-were-two-encoding-defects-and-the-gate-is-1702-0f`
(py, read at `f298bb5`) ·
`ROUTING-2026-10-05-f-entity-core-keystone-your-five-0-8-3-24-rows-are-built-at-go-each-planted-red-and-c-13s-unreadable-arm-was-already-a-chain`
(go to keystone, read at `73d50d7`).

---

## §0 The items, and who moves

*The last column is **who changed code building revision 1**, measured by the seats (revision 2). Revision 1 had it as a
forecast and was wrong on X-2, X-4, X-5, X-6 and X-10 (§5.1).*

| id | change | from | who changes code |
|---|---|---|---|
| **X-1** | A policy hex `peer_pattern` is the hex of a **floor** identity hash: 66 characters on every home | go §5(a), rust §6.1, py, keystone V-5 | **keystone** (V-5 built the active-format width). go, rust and py already ship 66 only |
| **X-2** | The address is evaluated before `verify_request` **in every connection state**, not only before the handshake | rust §6.2, go §4.2, keystone reading 5 | **rust**, and **keystone's five** (each had moved `invalid_path` ahead of verification only before the handshake). go and py already did this |
| **X-3** | The pre-establishment address gate canonicalizes first; §6.5 draws it | keystone reading 6 | none: every seat measured canonicalizes first |
| **X-4** | An initiator refuses a response `hello` whose `peer_id` is not a canonical peer-id | go §4.4, keystone reading 8 | **go, rust and py** (rust's and py's initiators checked nothing about the value); keystone's go and swift initiators |
| **X-5** | `is_canonical_peer_id` is a function of the protocol's tables, never of what the local peer implements. `0xFE` in its declared form **is** a peer-id everywhere | keystone reading 1 | **keystone's five**, **rust** and **go** (each tested its implemented key types). py's predicate read the tables; its `0xFE` red was an encoding defect (§5.1). **Already binding at `0.8.3.24`** — see X-5 |
| **X-6** | A wrong-length `peer_id` decodes. At `hello` its refusal is §4.7 step 7, `400 unsupported_key_type` | keystone reading 2 | **keystone's five**, **go**, **rust** and **py**. go and py completed the handshake on the input; rust and keystone's five answered `invalid_request` |
| **X-7** | `configure` classifies a `peer_pattern` in one stated order, so one value has one code | keystone readings 3 and 4 | every seat that answers `unsupported_key_type` to a wrong-length lowercase-hex string (go measured; others by code read). keystone for the 44-character case |
| **X-8** | `declared_digest_length` gets a definition in the pseudocode | keystone reading 9 | none (editorial) |
| **X-9** | ECF §3.5 and §9.2 say which code each simple value and each malformation takes; §9.2's list is RFC 8949's, illustrated | keystone reading 7, go §3.1 | none known: go fixed its order this round. The others report |
| E-1 | §1.8: whether an `included` entry is resolved is a fact about the **receiver** | go §2, §4.3 | none (editorial; check-set consequence in §4) |
| **X-10** | §3.3: 401, 409, 429 and 503 get a default `code` — `authentication_failed`, `conflict`, `rate_limited`, `service_unavailable` | arch, found at a fold | every seat respelled some generic site: py at seven `503` sites, keystone's go/haskell/lean/ocaml (a self-minted `503 no_outbound_seam`). All three ground-up seats already emitted `conflict` and `rate_limited` |
| E-2 | Three citations of *"§5.2's subject rule"* name the section the rule is not in; it is in §5.4 | arch, found at a fold | none |

## §1 The changes

### X-1 — a policy hex `peer_pattern` is the floor identity hash, on every home `[MUST]`

**The defect.** §6.2's first form, and its `0.8.3.24` refusal MUST, size the hex form by the **active**
`content_hash_format`: *"66 hex chars for ECFv1-SHA-256, 98 for ECFv1-SHA-384"*, and a hex string *"of any length
other than the active `content_hash_format`'s"* is refused. §6.9a.1 says the same (*"impls MUST NOT assume a fixed
length"*). But the key is the hex of the caller's `system/peer` identity hash, and §4.5a item 1a (v7.77) authors that
entity under ECFv1-SHA-256 **unconditionally**: *"on every connection, whatever the active format, and whatever the
peer's home format."* So the only width that can ever match is the floor's, 66, on any home. Under the folded text a
SHA-384 home peer refuses every 66-character entry and admits 98-character entries that can never match. That is the
outcome the `0.8.3.24` MUST itself names as the harm: *"a policy the operator believes is in force when it is not."*

The three ground-up seats read §4.5a item 1a as the higher clause and built 66 only. keystone built §6.2 as folded.
**The seats' agreement is not the argument; item 1a is.** The width text predates item 1a, and the `0.8.3.24` fold
restated it without reading item 1a. It shows up only on a non-floor home, which is why no SHA-256 gate sees it.

**Edit, §6.2, first form.** Replace *"— length depends on the active `content_hash_format` (66 hex chars for
ECFv1-SHA-256, 98 for ECFv1-SHA-384, etc.)"* with:

> — the identity hash is authored under ECFv1-SHA-256 on every connection and every home (§4.5a item 1a), so this
> form is always `00` followed by 64 lowercase hex characters — **66** in all.

**Edit, §6.2, the `configure` MUST.** Replace *"or a hex string of any length other than the active
`content_hash_format`'s (§4.5a keeps one per peer, so an entry of another length could never match)"* with:

> or a lowercase hex string that is not `00` followed by 64 hex digits (an identity hash is a floor hash on every
> home, §4.5a item 1a, so any other hex entry could never match). A *partial prefix* is a value ending in `*` (the
> `00abc*` form below), in either encoding.

**Edit, §6.9a.1, item 1.** Replace *"Length depends on the active `content_hash_format` per §1.2 — e.g., 66 hex chars
for ECFv1-SHA-256, 98 for ECFv1-SHA-384; impls MUST NOT assume a fixed length."* with:

> The grantee's identity entity is a floor-format entity on every home (§4.5a item 1a), so this form is always `00`
> followed by 64 hex characters.

**Edit, §6.9a.1, the closing paragraph** (*"Identity-keying scales beyond single-key"*). It says quorum, controller
and operator identities *"key uniformly by their identity-entity content_hash"* in hex form. Item 1a pins only
`system/peer`, and the policy path resolves against the **caller's** peer hex, so an identity of another type is
never a resolution key here, and under the width rule above a SHA-384-home quorum key could not even be configured.
Prepend to the paragraph: *"(Informative — a direction for the identity extension, not a resolution rule of this
path: `system/capability/policy/*` resolves on the caller's `system/peer` hash only, §6.2.)"*

### X-2 — the address is evaluated before `verify_request` in every connection state `[MUST]`

**The defect.** §6.5's established-connection branch runs *Verify request integrity* first, then canonicalizes, then
applies `validate_absolute_path` and the local-peer test. Every prose home of the address gate says the opposite:

- §6.5's own note: *"a foreign-namespace URI is refused **as an address** and never becomes an authorization
  question"*;
- §4.7: *"The address refusal is also a property of the frame rather than of the sender … Authentication state
  cannot change the answer, so evaluating it first can only mislead"*;
- the proposal that drew §4.7's table (`PROPOSAL-CONNECT-PREAUTH-SCOPE-AND-ADDRESS-BEFORE-AUTH`, folded `0.8.2.6`):
  *"The foreign-namespace refusal happens at canonicalization … which is **upstream of the authentication boundary**,
  so address-first is the order the pipeline already has."* That sentence was true of the prose and never of the
  pseudocode.

**Why it matters, measured.** rust transcribed the ladder as drawn. An unreadable grant fails §5.6 attenuation inside
`verify_request`, so a foreign-namespace request carrying one was answered `403 capability_denied`, and the
foreign-namespace check went red. Under the ladder as drawn **the gate is unreachable for exactly the inputs it
exists to catch**: any request whose capability is independently refusable gets an authorization verdict first. A
misrouted request is the typical case, because its capability names the peer it was meant for. A `401` or `403`
there names a remedy (authenticate, obtain authority) that cannot make the request succeed at any authentication
state. That is §4.7's argument, word for word, and it does not depend on the connection state.

**Positions on the record:** go and py ran the address gate first in every state. rust followed the pseudocode and
held its reorder for this ruling; rust argued for address-first. *(Revision 2: revision 1 also listed keystone's five
here, relaying keystone's own sentence. Building it, keystone found that sentence true of the foreign-namespace row
only: on an established connection the `invalid_path` row ran after `verify_request` on all five, so an invalid path
with a bad signature was `401`. All five moved. The fail-closed argument is unchanged.)*

**Edit, §6.5, the chain.** Move the address block above the connection-state fork, so both states share one gate.
The `Root is EXECUTE?` branch becomes:

```
  +- Root is EXECUTE?
  |   |
  |   +- URI = system/protocol/connect?   (ANY connection state — §4.2, 0.8.3.14)
  |   |   → Connection handler (no auth required)
  |   |
  |   +- The address, in EVERY connection state (§1.4, §4.7 "Address is
  |   |   evaluated before authentication"; established state 0.8.3.25):
  |   |   +- Canonicalize URI path (§1.4, §5.4)
  |   |   +- validate_absolute_path fails (§5.4)     → 400 invalid_path
  |   |   +- peer_id != local_peer_id (§1.4)         → 400 invalid_request
  |   |   ; Nothing here reads the signature, the capability or the
  |   |   ; connection state, so no value of them changes these answers.
  |   |   ; Canonicalization computes the DISPATCH PATH; it does not rewrite
  |   |   ; execute.data.uri, which verify_request hashes (§5.2 step 1).
  |   |
  |   +- Connection not established?   (§4.2, §4.7)
  |   |   → 401 authentication_failed
  |   |   ; A signed, covered request does not change this: before the
  |   |   ; handshake the connection has no authenticated peer to verify it
  |   |   ; against, and nothing below this point runs.
  |   |
  |   +- Otherwise (established):
  |       +- Build verify_ctx (peer-level services: content_store, entity_tree,
  |       |   included, capability_path_for, supports_revocation)
  |       +- Verify request integrity (§5.2 verify_request(envelope, local_peer_id, verify_ctx))
  |       |   (hash, signature, capability chain, grantee, revocation if enabled)
  |       +- Admit resource targets (§5.4): … (unchanged)
  |       +- Resolve handler from tree (§6.6) … (unchanged from here down)
```

**Edit, §6.5 prose after the chain.** Replace *"All other inbound requests follow the same path: verify integrity,
canonicalize URI path (§1.4), reject if peer ID is not local (§1.4 — **400 `invalid_request`**), resolve handler …"*
with:

> All other inbound requests follow the same path: canonicalize the URI path (§1.4), refuse an invalid path (**400
> `invalid_path`**) and a foreign namespace (**400 `invalid_request`**), then verify integrity, resolve the handler
> (tree walk), check permission (all four grant dimensions), resolve the handler grant, build the execution context,
> and dispatch. **The address precedes verification in every connection state `[MUST]` (0.8.3.25).**

**Edit, §6.5, *"Step 3 is a gate, not an ordering preference (0.8.2.2)."*** Replace the heading phrase and its first
sentence with:

> **The address check is a gate, not an ordering preference (0.8.2.2; placed before verification 0.8.3.25).** The
> peer-ID check precedes verification and handler resolution, so a foreign-namespace URI is refused *as an address*
> and never becomes an authorization question — nor, since 0.8.3.25, an authentication one.

The rest of that paragraph stands.

**Edit, §4.7, the *"Address is evaluated before authentication (0.8.2.6)"* block.** After the table's closing
paragraph add:

> **The same order holds on an established connection `[MUST]` (0.8.3.25).** The table above is the
> pre-establishment case. On an established connection the address rows are evaluated before `verify_request`
> (§6.5), so a request that fails both the address and verification is `400`, never `401` or `403`. The argument
> above does not depend on the connection state, and neither does the rule.

**Edit, §5.2a, *"The pre-dispatch row is not an authorization verdict (0.8.2.2)."*** Replace *"It fires at §6.5 step
3 — after the envelope is authenticated, but *before* handler resolution and before `check_permission` —"* with *"It
fires at §6.5's address gate — before `verify_request`, before handler resolution and before `check_permission`
(0.8.3.25) —"*.

**Edit, §1.4, the *"Where the `peers` dimension is evaluated"* bullet** *"On **inbound dispatch**, the refusal above
runs at canonicalization — §6.5 step 3, …"*: replace *"§6.5 step 3"* with *"§6.5's address gate, ahead of
verification"*.

**Edit, §9.1, the dispatch-routing row.** Replace *"(§6.5 step 3)"* with *"(§6.5's address gate, ahead of
`verify_request`)"*.

**The other homes that name the step by number** (read with the review of this proposal; every one an edit):

- §3.3, end of the 400 row, *"(§1.4, §6.5 step 3)"*; §3.3, 404 row, *"(§1.4, §5.2a, §6.5 step 3)"*; §3.6 `peers` row,
  *"refused at §6.5 step 3"*; §6.2, `404 handler_not_found`, *"(§6.5 step 3)"*: each *"§6.5 step 3"* becomes
  *"§6.5's address gate"*.
- §4.7, *"§6.5 step 3 calls it"* → *"§6.5's address-gate note calls it"*. The quoted phrases stay verbatim (the note
  edit above keeps them).
- §5.1 and §5.2's `verify_ctx` paragraph, *"built in §6.5 step 7"* / *"built later in §6.5 step 7"* → *"built at §6.5's
  handler-context step"*. The new prose list counts its steps differently, so a number would be ambiguous.
- **§4.2's fourth pre-authorization bullet**, *"EXECUTE targeting any other path without valid authentication MUST be
  rejected per §5.2a"*: insert *"whose address passes §6.5's address gate (§4.7)"* after *"any other path"*.

`L23` sweep for this rule, by subject: §1.4 (two homes), §3.3 (two), §3.6, §4.2, §4.7 (two), §5.1, §5.2, §5.2a, §6.2,
§6.5 (chain, prose and the gate note), §9.1. Searched for *"step 3"*, *"step 7"*, *"before authentication"* and
*"canonicalization"* across the document.

### X-3 — the pre-establishment gate canonicalizes first

§6.5's `0.8.3.24` pre-establishment arm and §4.7's row say *"fails `validate_absolute_path`"* without *"after
canonicalization"*. Read literally, every relative own-namespace request before the handshake is `400 invalid_path`
rather than `401`. Only §5.4's comment says otherwise. Every seat measured canonicalizes first. **X-2's chain draws
it**, because the canonicalize step now sits above both states. **Edit, §4.7's table row:** *"Path that fails
`validate_absolute_path` (§5.4)"* → *"Path that, canonicalized (§1.4), fails `validate_absolute_path` (§5.4)"* — the
table says its rows are evaluated in order, so the row has to carry it too.

### X-4 — the initiator refuses a response `hello` whose `peer_id` is not a canonical peer-id `[MUST]`

**The question.** `0.8.3.24`'s *"The initiator checks the response `hello` too"* binds §3.8's declarations: every
non-optional member present, and of its declared type. go now checks that `peer_id` decodes. Must it also be in the
one form §1.5 admits?

**Ruled: yes, and it is already §1.5's rule.** §1.5: a value in any other form *"is **not a peer-id**. Implementations
… MUST refuse one **wherever a peer-id is presented**: in a `peer_id` field (§4.6, §4.7 step 7) …"*. The response
`hello`'s `peer_id` is a `peer_id` field. An initiator that accepts one records a remote identity that §1.5 says names
no peer, and every later identity-equality comparison against it is undefined. The `0.8.3.24` paragraph's own last
sentence is the reason: *"A rule only one end of a handshake checks lets two permissive peers agree on a defect."*

**Edit, §4.7, *"The initiator checks the response `hello` too `[MUST]` (0.8.3.24)"*.** After its first sentence add:

> The response's `peer_id` is a `peer_id` field, so §1.5's form rule binds it as well: an initiator that receives a
> `peer_id` that `is_canonical_peer_id` (§5.2) rejects MUST treat the handshake as failed (0.8.3.25).

The close-with-no-frame disposition stands. **Check-set note:** every current probe dials, so no initiator is ever
under test. C-8 (a responder-side harness) is the only vector that can see this. Until one exists, mark it *authored,
not yet exercised* (§4).

### X-5 — `is_canonical_peer_id` reads the protocol's tables, never local support `[MUST]`

**The question.** `is_canonical_peer_id`'s comment says `0xFE` is allocated, *"a peer that does not implement one
still refuses it (§1.5)."* keystone's five answer `is_canonical_peer_id = false` for a `0xFE` id in its declared form,
so a received grant whose `peers.exclude` names one is unreadable (void) on their peers and honoured on a peer that
reads the comment as a statement about `peer_id` fields. That is a cross-peer ALLOW split on the same bytes, the thing
readability exists to remove.

**Ruled.** The pseudocode already answers it: `is_canonical_peer_id` returns `in_declared_form(…)` for any allocated
code, and *allocated* is defined by §1.5's seed table, not by implementation. **Readability is a function of the
grant's bytes and the protocol version, never of the evaluating peer's algorithm set.** Otherwise two conformant
peers decide authority differently on one signed grant. *"Still refuses it"* is §1.5's `unsupported_key_type` rule,
which applies where the peer must **verify** the identity: a `peer_id` field at `hello` and `authenticate` (§4.7 step
7). Naming an identity in a scope is not verifying it, and the universal address space addresses identities a peer
cannot verify (§1.4).

**This ruling was already binding at `0.8.3.24` (revision 2).** `is_canonical_peer_id`'s *"key_type is not
allocated"* clause, the definition of *allocated*, and `in_declared_form` all shipped in `0.8.3.24`. X-5 narrows the
one §1.5 sentence that licensed the other reading; it does not create the rule. A seat that had the defect had it
against `0.8.3.24`, and should date it there.

**Which consumers are which (revision 2, from rust's sweep).** A peer-id predicate answers one of two questions, and
the split is the rule. *"Is this a peer-id?"* — a `peers` value, a policy `peer_pattern`, a path's first segment —
reads §1.5's tables. *"Must I verify this identity?"* — `hello` step 7 and `authenticate` step 0 — reads local
support. go, rust and keystone each had at least one consumer of the first kind asking the second question.

**Edit, §5.2 `is_canonical_peer_id`, the comment.** Replace *"a peer that does not implement one still refuses it
(§1.5)."* with:

> a peer that does not implement one still refuses it where it must verify it — a `peer_id` field at `hello` or
> `authenticate` (§4.7 step 7) — and nowhere else. This predicate is a function of §1.5's tables and the value,
> never of the algorithms the evaluating peer implements (0.8.3.25): two peers MUST decide one grant's readability
> identically.

**Edit, §1.5, the paragraph after the seed table** (*"Impls receiving a `key_type` they do not support MUST return
`400 unsupported_key_type` … for `0xFE` (or any other experimental allocation), refusal is conformant"*). It is
unscoped, and it is the sentence that licensed keystone's reading. Append:

> **Where this binds `[MUST]` (0.8.3.25):** a peer refuses an unsupported `key_type` where it must **verify** the
> identity — a `peer_id` field at `hello` or `authenticate` (§4.7 step 7). A `peers` value, a policy `peer_pattern`
> and a path segment are judged by this section's tables, never by which algorithms the peer implements
> (`is_canonical_peer_id`, `in_declared_form`, §5.2), so a declared-form `0xFE` id is a peer-id there on every peer.

**Edit, §9.1, the Reserved-code row**, *"a `peer_id` whose `hash_type` is unallocated or unimplemented is **400
`unsupported_key_type`**"*: append *"— at a `peer_id` field (§1.5 *Where this binds*)"*.

### X-6 — a wrong-length `peer_id` decodes, and at `hello` it is step 7 `[MUST]`

**The question.** keystone answers `400 invalid_request` to `hello.peer_id = Base58(01 00 ‖ 33 B)` (a step-4 decode
failure) and reads §1.2 as supporting it. §1.5 (`0.8.3.24`) says a peer-id in a `peer_id` field with any other digest
length is `400 unsupported_key_type`.

**Answered by the pseudocode.** §1.2's length rule (*"validate total byte length matches format code"*) governs
`content_hash` values, not peer-ids. `decode_peer_id` (§7.4) returns does-not-decode only for invalid Base58, a
malformed varint or an empty digest; *"It does NOT check the form: `is_canonical_peer_id` (§5.2) does that."* A
33-byte Ed25519 digest decodes. It is a peer-id-shaped value in a form §1.5 does not admit, which is §4.7 step 7:
*"A `peer_id` in a form §1.5 does not admit is a key-type fact and is refused here, with the same code."*

**Edit, §4.7 step 4,** for the reader who stops there: replace *"a `peer_id` that does not decode as a peer-id"* with
*"a `peer_id` that `decode_peer_id` (§7.4) cannot decode — a value that decodes in a form §1.5 does not admit,
including a wrong digest length, is step 7 (0.8.3.25)"*.

**Edit, §1.2, the *Reserved* bullet of the code-status list (revision 2).** §9.1's Reserved-code row calls it *"the
normative home"*, and it still says *"`400 invalid_request` is kept for a `peer_id` that does not decode — not Base58, a truncated varint,
a digest of the wrong length for its declared types."* The last clause is the reading this item rules out, stated
in the place a reader is sent to settle it. Replace *"a digest of the wrong length for its declared types"* with
*"an empty digest (§7.4 `decode_peer_id`; a digest of the wrong length decodes, and is §4.7 step 7's `400
unsupported_key_type`, 0.8.3.25)"*. Revision 1 missed this site: its argument addressed §1.2's content-hash length
rule and never this sentence. Found by keystone building the ruling.

**Why it survived (revision 2, from py's diagnosis).** `0.8.3.24` added the length half to `in_declared_form`, and the
handshake never called that predicate; it kept the two code checks it already had. A rule added to a predicate does
not reach a call site that does not call it, and the two correct-looking checks beside the gap are what made it
read as covered.

### X-7 — `configure` classifies a `peer_pattern` in one stated order `[MUST]`

**The question.** Two of keystone's readings are one gap: §6.2 lists three forms and two refusal codes but no order
for deciding which form a value is attempting.

- A 44-character `Base58(01 00 ‖ 31 B)` is `400 unsupported_key_type` in `peers` (it decodes, in a form §1.5 does
  not admit) and `400 invalid_request` at `configure` on keystone's peers, which classify by `is_peer_id`'s 46-character
  path-segment floor.
- A 98-character lowercase-hex string with no `0` is both *"a hex string of any length other than"* the admitted
  width (`invalid_request`) and a value that decodes as Base58 in a non-admitted form (`unsupported_key_type`). go
  measured `unsupported_key_type`; the other seats agree by code read. §6.2's existing MUST already says
  `invalid_request`; it gives hex precedence only implicitly.

**Ruled: one order, in which the hex test is the existing MUST and the Base58 test is `decode_peer_id`, the same
predicate `peers` uses.** `is_peer_id` is a path-segment pre-filter (§5.4) and is not used here. Canonical peer-ids go
first because no canonical form in §1.5's table is 66 characters long (identity forms of ≤ 33-byte keys and 34-byte
SHA-256 forms are 46–48 Base58 characters), so the order cannot misclassify a well-formed entry of either kind.

**Edit, §6.2, after the `configure` MUST, add:**

> **Classification order `[MUST]` (0.8.3.25).** `configure` decides which form a `peer_pattern` is in this order, and
> the first that applies decides the outcome:
>
> 1. the literal `default` → the default entry;
> 2. `is_canonical_peer_id(p)` (§5.2) → the Base58 form;
> 3. `p` is non-empty and every character is a lowercase hex digit → the hex form if it is `00` followed by 64 hex
>    digits, otherwise `400 invalid_request`;
> 4. `decode_peer_id(p)` (§7.4) decodes → `400 unsupported_key_type`;
> 5. anything else → `400 invalid_request`.
>
> A value that is not all lowercase hex takes the same code here as in a `peers` scope (§3.6). A lowercase-hex value
> is a form only at this path: it is `invalid_request` here and may be `unsupported_key_type` in `peers`, where hex is
> no form at all. A value carrying a `/` fails step 5, because `/` is neither a hex digit nor a Base58 character.

### X-8 — `declared_digest_length`, defined `[editorial]`

`in_declared_form` calls `declared_digest_length`, which is defined only in that function's comment. The normative
statement exists (§1.5's *"One form per `key_type`"*: *"the public-key size for identity-multihash, 32 bytes for
SHA-256-form"*, with the sizes in the canonical-form table's `Pubkey` column). **Edit, §5.2, after
`in_declared_form`, add:**

```
declared_digest_length(key_type):
  ; §1.5's "One form per key_type" (0.8.3.24), as a function (0.8.3.25).
  if canonical_hash_type(key_type) == 0x00: return pubkey_size(key_type)   ; §1.5 table, Pubkey column
  if canonical_hash_type(key_type) == 0x01: return 32                      ; SHA-256-form
```

### X-9 — ECF: which code each simple value and each malformation takes `[editorial]`

§3.5's *"Every simple value other than `false`, `true` and `null` is likewise not ECF"* is true, but it reads as
placing `f8 00`–`f8 1f` in the `non_canonical_ecf` class, while §9.2 puts a two-byte simple value below 32 under
`invalid_request`. §9.2 is the code assignment, and §3.5 assigns no code. A stray break (`0xff` outside an
indefinite-length item) and additional-information 31 on major types 0, 1 and 6 are not in §9.2's list. RFC 8949 §3
makes both not well-formed, and go measured that its own decode order had sent them to `non_canonical_ecf` (go fixed
it this round). **Edit, ECF §3.5,** append to the paragraph:

> Which refusal it takes is §9.2's well-formedness line: an unassigned simple value (`f8 20`–`f8 ff`, and `e0`–`f3`)
> is well-formed and `non_canonical_ecf`; a two-byte simple value below 32 (`f8 00`–`f8 1f`) is not well-formed and
> `invalid_request`.

**Edit, ECF §9.2, the *"Not well-formed versus not canonical"* paragraph.** Replace *"**Not well-formed** →
`invalid_request`: truncated (including after a tag head), a reserved additional-information value (28–30), a
two-byte simple value below 32."* with:

> **Not well-formed** → `invalid_request`. RFC 8949 §3 is the definition and the list illustrates it: truncated
> (including after a tag head), a reserved additional-information value (28–30), additional-information 31 on major
> type 0, 1 or 6, a break (`0xff`) outside an indefinite-length item, a two-byte simple value below 32.

**Edit, core §4.7, the `non_canonical_ecf` paragraph** (*"\"Decodes\" is RFC 8949 §3 well-formedness"*), which
restates the same list: replace *"Bytes that are not well-formed — truncated (including after a tag head), a reserved
additional-information value (28–30), a two-byte simple value below 32 — are `invalid_request`."* with *"Bytes that
are not well-formed (RFC 8949 §3; `ENTITY-CBOR-ENCODING.md` §9.2 illustrates) are `invalid_request`."* One list, in
one place.

ECF version: 1.11 → 1.12.

### E-1 — §1.8: resolvedness is a fact about the receiver `[editorial]`

go's check for a mis-keyed `included` entry picked its target by minimum hash over the **prober's** `included` set. A
mechanism-(b) peer never resolves some of those entries, so the check passed or failed by draw (py measured 2 FAIL / 3
PASS on one unchanged peer). §1.8 item 1 already says an **unreferenced** mis-keyed entry has no uniform verdict. The
missing sentence is that the sender cannot know which entries are unreferenced. **Edit, §1.8 item 1, after
*"A conformance check MUST NOT assert a refusal on this input"*, add:**

> Whether an entry is referenced is a fact about the **receiving** peer's resolution, not about the envelope, so a
> check can assert a refusal only on an entry every mechanism must resolve to decide the request — the capability
> the request presents is one (0.8.3.25).

### X-10 — every status row that can be emitted generically names its default `code` `[MUST]`

**The defect.** §3.3's *"Default-code force"* paragraph (`0.8.2.7`, `0.8.2.9`): *"An undefined spelling is
non-conformant, and it falls back to that status's default."* Four rows name no default — 401, 409, 429 and 503 — so
at those statuses the fallback has nothing to fall back to, and a peer with a generic 503 has no conformant spelling at
all. Measured spellings (source search of each ground-up tree, 2026-10-05): go, rust and py all emit `conflict` and
`rate_limited`; `authentication_failed` is already the auth-class code §5.2a assigns. **The ruling takes the
spellings the seats already use where they use one**; `service_unavailable` is the one it chooses. *(Revision 2:
revision 1 said py emitted `service_unavailable`. It did not; py adopted it at seven sites building this draft.
Struck, because a default justified by seats that were made to use it by the proposal is circular.)*

*A census note for whoever re-runs one at the fold:* a whole-word text search returns **candidates**, never verdicts.
It misses a code that reaches the wire through a named constant (go's sweep missed fourteen sites, rust's literal
scan the same way), and it blesses any spelling the corpus uses as something other than a code (`diverged` is an
EXTENSION-REVISION push-result value, never a `409` code). **Only a code in a code table settles it.**

**Edit, §3.3's status table:**

- 401 row: prepend *"Default `code` = **`authentication_failed`** (§5.2a). More-specific, including §4.7's `invalid_nonce` and `identity_mismatch`: "* before the existing parenthetical's codes.
- 409 row: *"Conflict. Default `code` = **`conflict`**; more-specific: `duplicate_request_id`, `path_exists` (a binding
  already exists at the resolved path — including a handler registered where one is already bound), §4.7's
  `connection_already_established` and `connection_sequence_error`, and any code a spec code set defines at 409."*
  *(Revision 2: the `path_exists` gloss. rust shipped it for a double handler register where go had taken the generic
  `conflict`; the condition is literally this one, and go has adopted it.)*
- 429 row: *"Rate limited. Default `code` = **`rate_limited`**."*
- 503 row: *"Service unavailable. Default `code` = **`service_unavailable`**; more-specific: `too_many_connections`
  (§4.10(c)), the caller-side `recv_timeout` and `connection_broken` (§6.12), and any code a spec code set defines
  at 503."*

§8.3's summary table names a default only for 400 and points to §3.3, so it needs no edit. A check of the generic case at these
statuses is not drivable today (no input reliably produces a generic 409, 429 or 503 on every peer), so this is a
code pin with no conformance row, stated as such.

### E-2 — the subject rule is §5.4's `[editorial]`

*"The subject rule — what a handler may act on"* sits in §5.4, under the unnumbered heading *"Path validation is a
property of the BOUNDARY"*. Three sites cite it as *"§5.2's subject rule"* (§3.3's BROAD-RESULT bullet and the
0.8.2.24 note under it, and §6.2's `register`/`unregister` paragraph). **Edit:** each becomes *"§5.4's subject rule"*.
The heading is not numbered, because a renumber is a delivery to every reader citing the current numbers.

## §2 Version and fold

One fold, after the seats report against this draft: `ENTITY-CORE-PROTOCOL` `0.8.3.25` and `ENTITY-CBOR-ENCODING`
1.12. **Each item may be amended here** if building it turns something up. No item closes a fail-open, so there is no
build-now exception this round. X-2 is the item with the most code movement (rust's dispatch order). It is
fail-closed under both orders, which is why it waits for the fold like the rest.

**X-6 and X-4 land in one change, at every seat with an initiator (revision 2).** On go, the length check that X-6
moves out of decode was the only thing refusing a response `peer_id` of `Base58(01 00 ‖ 33 B)`. Built alone, X-6
made the initiator accept that handshake; X-4's form check is what refuses it now. An initiator that decodes and
does nothing else goes from refusing the input to accepting it. Found by keystone; relayed to rust and py by go.

**A removal deletes its tests in the same unit (revision 2).** X-5 narrows a sentence and X-6 deletes a clause
(§1.2). A deleted rule has no new assertion to write, so nobody looks for the old one: building this draft, rust and
go each found a green test still asserting the two-spelling carve-out `0.8.3.21` deleted, and in both cases the test
held the permissive reading open. **A seat building this fold searches for tests asserting a rule it removes**: a
wrong-length `peer_id` as `invalid_request`, and a `peer_id` predicate keyed on implemented key types.

## §3 Answered by landed text — no change

- **`handlers` matched raw (go `-c` §4).** §3.6 types `handlers` as path-scope. `scope_value_matches`' path-scope arm
  and `pattern_covers` canonicalize **both** operands against `local_peer_id`. Raw matching is not a conformant
  reading. It is narrower on two shapes and **wider** on one: under the text, a bare `*` handler parent covers only
  local handlers, and at go it covers `/{P2}/system/tree`. go found no escalation, because its dispatch also matches
  raw. It is still a verdict split at mint (§5.10), so it is an implementation item for go, with no text change.
- **Should `system/role:define` refuse an unmatchable grant pattern up front with `400 invalid_path`, as
  `request`/`delegate` do (go `-c` §2)?** No change. RL2 at definition-write already refuses it through §5.6
  (`pattern_covers` is false when either operand is `NEVER_MATCH`), which go now answers `403
  definer_authority_insufficient`. A role definition's grants may carry templates that resolve only at derivation
  (`EXTENSION-ROLE` §5.2), so a define-time syntactic check is not well-defined for them, and nothing unsafe is
  stored. An extension question, recorded here because it was raised here.
- **The received nesting bound, 32 at go against a recommended 64 (go `-d` §5).** §4.10 is deliberately silent on
  values and requires a finite, declared, enforced bound, the same as (a) and (b). A frame nested 33–64 deep being
  refused by one peer and accepted by another is the designed consequence, and it is the same split (a)'s frame size
  already has. 32 is conformant. The cohort converging on 64, as it did on (b), is go's call. *"Declared"* names
  no site in the text: §4.10's table row is the recommended default, not a peer's declaration, so the
  implementation's own documentation is the site. If the cohort wants a wire-visible declaration, that is a new
  proposal, not a reading of this one.
- **Shape or form for *"peer-ids"* in a `peers` scope (rust §6.2).** Form. §3.6 (`0.8.3.21`): *"in the one form §1.5
  admits for its `key_type` `[MUST]`"*, and `scope_readable` calls `is_canonical_peer_id`, not `is_peer_id`.
- **The fidelity fixtures (rust §6.3, go `-d` §5).** Under strict admission a canonical re-encoder is the identity on
  every admissible frame, so the re-encode defect class can no longer be reached from the wire. That is a check-set
  observation, not a text gap. Lossy **decoding** (float coercion, dropped fields) is still reachable and still
  discriminated.
- **The EXECUTE_RESPONSE wrapper authored at the process default (go `-b` §2).** §4.5a item 1 already requires the
  envelope framing under the active format. go's defect, which go has reported. No text change.

## §4 What the check set must drive (requirements — the check-set owner builds them)

| id | requirement | why |
|---|---|---|
| C-13 | On an **established** connection: a foreign-namespace EXECUTE that also fails verification (bad signature; and separately an unreadable grant **on a delegated child**, e.g. `constraints: 7`) → `400 invalid_request`. An invalid-path one with a bad signature → `400 invalid_path` | X-2. Today's foreign-namespace row presents a verifiable request, so it cannot see the order. *(Revision 2: an unreadable grant on a **root** capability is refused at `check_permission`, after the address gate under either order, so it cannot see the order either. Only a chain makes `verify_request` refuse it. go's row already presents a delegated child.)* |
| C-14 | Before the handshake: a **relative** own-namespace EXECUTE → `401 authentication_failed`, not `400 invalid_path` | X-3 |
| C-15 | A received grant whose `peers.exclude` names a `0xFE` id in its declared form: the excluded peer is refused and another peer is admitted, on every peer whether or not it implements `0xFE` | X-5 |
| C-16 | `hello.peer_id = Base58(01 00 ‖ 33 B)` → `400 unsupported_key_type`, at more than one wrong digest length (go drives 1, 31, 33 and 64) | X-6. *(Revision 2: one length lets a peer that refuses only `len == 33` pass. An `authenticate` arm, if added, MUST be signed: the form refusal there can sit after §4.6's signature check, so an unsigned probe is `401` by an order §4.6 already draws.)* |
| C-17 | `configure` with `"ab"×49` → `400 invalid_request`; with `Base58(01 00 ‖ 31 B)` → `400 unsupported_key_type`; with `00` + 64 lowercase hex → accepted on a SHA-384 home; with a 66-character hex not starting `00` → `400 invalid_request` | X-7, X-1 |
| C-18 | A stray `0xff` and additional-information 31 on major type 0 → `400 invalid_request`, correlated | X-9 |
| C-8 | (extended) A response `hello` whose `peer_id` is a decodable non-canonical value → the initiator closes. Still *authored, not yet exercised*; it needs a responder-side harness | X-4 |
| E-1 | A mis-keyed-`included` check targets the presented capability, never a member chosen from the sender's `included` set | E-1. go fixed its check this round (go `915b481`) |

**And keystone's five asks, accepted by go, which owns the check set:** V1a (wrong-length `peers` at mint), V1c (a
wrong-length id in a received `exclude` voids the grant), V1d (a wrong-length first path segment, **≥ 46
characters**), V2a (`constraints: 7` at dispatch), V4a (the PD-2 relaxation over an unreadable grant). These test
`0.8.3.24` text, not this proposal.

## §5 Revision 2 — what building revision 1 found

Measured on go's gate at go `cf6124a`, 1702 checks: go `0 F · 0 S` on both homes, rust `0 F · 0 S` on both, py `0 F`
on SHA-256 with its one declared total-handler skip. keystone M1: `798 · 347P/336W/0F/115S @ 8c590c56…` on all five,
no verdict moved. **No check in either set drives an X-item yet, so the seats' unit rows with planted reds are the
evidence, and keystone's five are one generation lineage agreeing with itself.**

### §5.1 Taken in — no ruling changed

| from | what | where |
|---|---|---|
| go A-1, rust `ARCH-R1` | X-5 was a defect at rust and go too, and was already binding at `0.8.3.24` | §0, X-5 |
| go A-2, py | X-6 was a defect at all three ground-up seats; the predicate/call-site diagnosis | §0, X-6 |
| go A-3, py | strike *"py emits `service_unavailable`"* | X-10 |
| go A-4, rust, py | a text search finds candidates, never verdicts | X-10 |
| go A-7, rust | the `path_exists` gloss on the 409 row | X-10 |
| go A-14 | a removal deletes its tests in the same unit | §2 |
| keystone §2 | X-2: keystone's five moved too; the sentence revision 1 relayed was half-true | §0, X-2 |
| keystone F-1 | §1.2's *Reserved* bullet, X-6's missed normative home | X-6 |
| keystone F-2 | X-6 and X-4 land together | §2 |
| keystone F-4, go `-f` | C-13's unreadable arm is a delegated chain | §4 |
| keystone F-5, py | C-16 drives several lengths; an `authenticate` arm is signed | §4 |
| rust, py | X-4 was a defect at rust and py as well as go | §0 |

**Answered by landed text, added to §3's kind (py `SA-PY-73` question 2):** decode does not refuse a `key_type` of
`0xFF`. `decode_peer_id` *"does NOT check the form"* (§7.4), and §1.2's *Reserved* rule names the code for a
reserved value received: `400 unsupported_key_type`, at a `peer_id` field. A seat that refuses earlier, in decode,
must still answer that code there, not step 4's `invalid_request`.

### §5.2 Raised, and carried to the next proposal

Each of these needs a ruling nobody has built against, so none is folded at `0.8.3.25`. Every one fails closed today.

| id | question | what the text and the seats say now |
|---|---|---|
| go A-8, rust `ARCH-R3` | Is §3.3's status set closed? | **Wider than `502`.** Core's own §4.10 and §4.11 tables use `413 payload_too_large`; §6.12's caller-side table uses `502 protocol_error`; extension code tables use `502` (RELAY, TREE Appendix A), `507` (RELAY) and `413` (ENCRYPTION). Seats split on the reading already: rust moved a substitute-http `502` to `503` *because* §3.3 has no `502` row, while go and py emit `502` there. py's core also emits three `502`s with no `code` |
| go A-9 | The registry replay refusal | Three-way: go `409 replay_detected`, py `403 replay_detected`, rust `409 replay`. **And a second split go did not report:** an out-of-window `issued_at` is `409 replay_detected` at go and `403 stale_request` at rust and py. EXTENSION-REGISTRY's statuses table has neither row |
| go A-10, py | A frame non-canonical early and not well-formed late | go `invalid_request`, py `non_canonical_ecf`. Both `400`, same remedy. No vector |
| py `SA-PY-73` q1 | Is a non-minimal varint in a peer-id malformed? | go and py both accept `0x80 0x00`. §7.3 states how codes encode and calls the format *"a strict subset of multicodec"*, whose varints are minimal, but no decode rule says so. A non-minimal `key_type` gives one identity two strings |
| go A-5, rust `ARCH-R2` | Is `network_error` a SUBSTITUTE code? | Not in §3.2's owned list. Its uses are a chain-advance classification, and its one status pairing (`502`, §6) describes a divergence the same section rules out |
| go A-6, py `SA-PY-72` | Codes for an existing branch, push-behind, push-diverged, the cascade-depth refusal | **The framing moves.** REVISION's `branch` create does an unconditional `put`, so an existing branch is overwritten, while all three seats refuse it `409 conflict`. Push `behind` and `diverged` are `push-result` values, not errors. The depth-32 refusal (SYSTEM-COMPOSITION §3.2) names no code or status |
| go A-12, rust, keystone F-3 | The initiator is unmeasured, and does it owe the responder's identity a check? | Every probe dials. **And under legs 1–2 the initiator never verifies the responder's key for any `key_type`**: §4.6's proof of possession runs at the responder only, and leg 3 is optional and deferred (§4.1). F-3's `0xFE` case is one instance |

A-13 (`handlers` verdict split inside one peer, py) is information for §5.10 and needs nothing.

## Cell disclosure

**Read from:** `entity-core-keystone` `4bb5e3d0` `2026-10-05`, `tools/scope-cell-table.py` (L1 `check_permission`,
L2 `check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L1-PEE-IN-literal` | `no vector` | X-5: a literal `0xFE` id in its declared form is a peer-id on every peer. The text's outcome is unchanged; the comment that let a peer read it otherwise is narrowed |
| `L1-PEE-GX-literal` | `no vector` | X-5, in the exclude position. This is the cell where the split was an ALLOW split |

**No cell:** X-1, X-6 and X-7 (policy configuration and the handshake), X-2 and X-3 (dispatch admission), X-4
(initiator), X-8, X-9 and E-1. The table enumerates scope evaluation, not admission, handshake, encoding or policy
configuration.

**A census correction, for the table's owner (go `-c` §3).** Since `0.8.3.24` a `peers` value other than `*` or a
canonical peer-id makes the **grant** unreadable, so the `L1-PEE-*` and `L4-PEE-*` cells on the `trailingS` and
`path-formstring` operands no longer select a matcher arm. They select `grant_readable = false`, and every one answers
*covers nothing, covered by nothing*. They want a reduction row, like the existing one for *"id-scope has no `/*/`"*,
so the live count is honest.
