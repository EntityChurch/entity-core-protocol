# Changelog

All notable changes to this project are documented here.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project aims to follow [Semantic Versioning](https://semver.org/spec/v2.0.0.html), with one
exception while it is in the `0.8` series: a patch release can break an existing implementation, and
each release says so in its own notes.

## [Unreleased]

Development lands on `dev`; `master` carries the last release.

## [0.8.5] — 2026-12-21

### Changed in ways that can break an existing caller

**Every entry marked ⚠ below can break an existing implementation at the wire**: a request it answered is now
refused, a code moved, or a field or mark it relied on is gone. Each entry says what changed and where. Read each one
against your implementation, never the size of the version step.

### `ENTITY-CORE-PROTOCOL` 0.8.4.20 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.17 — the peer's own act ends at the dispatch it makes, and fourteen places where a copy disagreed with its home

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ The peer's own act is the dispatch the peer makes, and no other** (§6.8 row 3, §6.2). A sub-dispatch a handler
  makes beneath it, a handler the peer started included, runs under that handler's authority: the capability it
  supplied, else its grant. Code a handler runs, a hook, a sweep, a timer or a recovery, is that handler's whether or
  not it dispatches, and its writes are *Autonomous writes* under its grant (§6.8 *Peer-level writes*). Read the other
  way, every handler the peer starts would act with no check.
- **⚠ At an in-process sub-dispatch, the capability handler's path check reads the sub-dispatch's authority**, never
  the propagated caller capability (§6.2), and the peer's own `revoke` passes it as its `configure` does.
- **⚠ `revoke` of `ZERO_HASH` is `400 invalid_params`** (§3.6): it names no token.
- **⚠ A link whose `expires_at`, `not_before` or `created_at` is not a `primitive/uint` is refused at the chain step's
  structural pass** (§5.2, §5.6), so a chain with a second fault at collection answers collection's code first.
- **⚠ An identity entity that names no `key_type` verifies nothing** (§1.5, §5.2 step 2, §5.5): `401` as an `author`,
  `403 capability_denied` as a single-sig granter, never `400 unsupported_key_type`.
- **⚠ The serve bound is matched on its grants in the local frame and is never type-tested** (§6.3
  `check_caller_path`, `grants_allow`). Read literally, every handler that declares `max_scope` refused every caller
  path. An entity-native handler's caller-behalf act is ceilinged by that bound, `max_scope` when declared (§6.1).
- **⚠ `deliver_token` is typed at member types** (§3.2, §5.2): `deliver_token: 5` is `400 invalid_request`. A peer
  refuses no extension member §3.2 does not declare.
- **A `revocation_propagation_bound` is a commitment a peer MAY make** (§5.10), declared and honored when made. Without
  one, revocation exposure is bounded by each capability's TTL. The bound was a floor no core peer could meet.
- An ambient sub-dispatch still carries a `capability` on the wire (§1.4 PD-2); a core type block's published entity
  writes `fields` as the block does (§9.5); the chain walker's `validity` comment names §1.4's arm, and the chain step's
  pass 4 says validity is step 4's on the request path. `ENTITY-NATIVE-TYPE-SYSTEM` §5.4's `core/envelope` example is
  its published form.

### `ENTITY-CORE-PROTOCOL` 0.8.4.19 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.16 — what a reader verifies with travels to it, and `put` and `validate` each have one answer

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ An `authenticate` that carries `grant` carries what verifies it** (§4.4): the token `grant.token` names and the
  signature over it travel in `included`, beside the initiator's `system/peer`. Before, the responder could not
  verify or present the grant it was handed.
- **⚠ Either end serves `connect:renew` for the grant it issued** (§4.4), the dialing end included, each under its
  own §4.10(h) bound. A peer that gives the other end nothing answers `200` with a grant whose token covers nothing
  (`grants: []`), never a refusal.
- **⚠ A response to a request whose `author` is not the session's peer carries the responder's identity entity in
  `included`** (§3.3): the `202`, and every refusal from member types on. A caller accepts a response under the key
  whose derived `peer_id` is the request's `audience`, never the key of the session it arrived on, so a carrier's
  signature is never accepted as another peer's answer. *The responder's identity* is restated on that rule, and a
  delivery to `deliver_to` is a request, never a response.
- **⚠ `validate` descends** (§3.10; `ENTITY-NATIVE-TYPE-SYSTEM` §7.3): a field whose declared type is a named type is
  checked against that type at every depth, `map_of` keys included, and a type the validating peer does not resolve
  is `valid: false`. `ENTITY-NATIVE-TYPE-SYSTEM` §7.3's *MAY recursively validate* becomes a MUST.
- **⚠ `validate`'s depth is exactly 64 levels, counted along one path** (`ENTITY-NATIVE-TYPE-SYSTEM` §15.3), and
  past it the value is not satisfied. Two validators that hold the same type graph agree on `valid`.
- **⚠ `violation.field` is the top-level member of `data` whose check failed** (§3.10), the empty string when no
  member failed, `fields` for a narrowing violation and `extends` for an unresolved or cyclic parent. Only `valid` is
  compared across validators.
- **⚠ `put` answers `200` with a `system/hash`** (§6.3): the hash now bound at the path, `ZERO_HASH` after a removal.
  It is the value a following conditional `put` names in `expected_hash`. Before, the result had no stated shape.
- §4.5a item 1a no longer says a `system/peer` entity is recoverable from every peer-id: for a SHA-256-form key type
  the peer-id carries only a digest, and the entity is read where it travels.

### `ENTITY-CORE-PROTOCOL` 0.8.4.18 — a mint at a caller's request passes on no more than the capability could

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ A capability's delegation caveats bind what a peer mints because its holder asked** (§6.2 *Mints at a caller's
  request*, rule 4). `request`, `configure`, `register` and every extension mint at a caller's request are judged as a
  delegation from the presented capability. Under `no_delegation`, an exhausted `max_delegation_depth` or a caveat the
  peer cannot read, the mint is refused `403 capability_denied`, before the scope check and before the operation's
  first write. Before, these caveats bound only a delegation link, so any holder of a mint operation could pass the
  authority on through the peer.
- **⚠ What is minted carries what remains.** A minted token carries `max_delegation_depth` reduced by the hops from
  each link to it, and its lifetime is clamped within the least `max_delegation_ttl` in force (§5.7 `mint_caveats`). A
  handshake or `renew` token is bounded the same way by the chain its policy entry was minted under (§4.4). A mint the
  clamp leaves with no lifetime is refused `403 capability_expired`, as rule 2 already refuses one.
- **A mint whose `grants` is empty passes nothing on and is not refused**, so a holder under `no_delegation` can still
  write a peer's withdrawal entry. Where the chain denies, the token such a mint creates carries
  `max_delegation_depth: 0`.

### `ENTITY-CORE-PROTOCOL` 0.8.4.17 — a key pair is its key type's, and the floor's identity sentence is a reach guarantee

**Wording only: no answer on the wire and nothing a peer must do changes.**

- A key pair's form is its `key_type`'s (§1.5): `KeyPair` names its `key_type`, and Ed25519's 32-byte seed and key are
  shown as the floor's form, not the only one. §8.1 gives each active key type's private-key size, and §3.5's
  `public_key` comment points at it. A large public key still has a short peer-id: ML-DSA-65's is 34 bytes.
- §1.2a says what *a floor peer's identity key is Ed25519* is for: any two floor peers verify each other's identity. A
  peer may run its identity on another key type, still verifying Ed25519, and is conformant and not floor-conformant;
  a counterpart that does not verify that type refuses it (`400 unsupported_key_type`).
- §1.4's peer-namespacing example is shown from Alice's peer, with each row marked authoritative or cached. *Local*
  is a role, never a separate identity.

### `ENTITY-CORE-PROTOCOL` 0.8.4.16 — a grant grants what each of its entries grants, and delegation cannot widen a term

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ The entry that authorizes an access is the first that admits it, not the first that passes** (§5.2). An entry
  *admits* an access when it passes the authorizing check and its `allowances` and `constraints` admit everything the
  request asks for. An access some entry admits is answered as asked, whatever other entries the grant holds and in
  whatever order. When none admits it and the handler narrows rather than refuses, the first entry that admits
  everything else narrows it. **An earlier entry written to cap a later one no longer caps an access the later entry
  admits.** It never did under delegation, where the holder could already delegate the later entry alone. A cap meant
  for an entry is written on that entry.
- **⚠ A request asks for what it names, or the handler's default where it names nothing, and its ask for a narrowing
  term is read at most at what that term's absence reads as** (§5.2). An ask above every entry's ceiling no longer lets
  entry order pick the answer.
- **⚠ A handler reads a grant entry's terms so that delegation cannot widen them** (§3.6). A `constraints` key present
  admits only what the entry admits without it; an `allowances` key absent admits only what the entry admits with it.
  So an absent limit reads as the largest value a present one may take, and **a present limit above what the absent
  key reads as is read as that value: a grant that set a limit above the handler's default now gets the default.** A
  value a handler accepts under §5.6's relaxation admits only what the parent's value admits.
- **⚠ An `allowances` value a handler cannot read is read as absent** for that key, and the entry's other terms still
  grant what they grant (§3.6). An unreadable `constraints` value still makes the entry unreadable.
- The order in which a peer places the floor's entries and a policy entry's in an initial grant is not significant
  (§4.4).
- `EXTENSION-QUERY` 1.13, `EXTENSION-COMPUTE` 3.42 and `EXTENSION-SUBSTITUTE` 1.6 state, for each term they read, what a
  request asks for and whether the term refuses or narrows. They are published with the optional extensions.

### `ENTITY-CORE-PROTOCOL` 0.8.4.15 — when a host dials is the host's: `open_connection_only` leaves the core

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ `open_connection_only` is removed from the execution context** (§6.8). 0.8.4.12 added it. The core no longer
  says which of a peer's own dispatches may begin a session: that is a choice about how a host schedules its own work,
  the field was never on the wire, and no peer could observe another honouring it. A peer that built it may keep it as
  a local mode of its own dispatcher.
- **⚠ `no_open_connection` is removed** (§6.12, §3.3's 503 row). It is no longer a core code.

### `ENTITY-CORE-PROTOCOL` 0.8.4.14 — the code names what the peer cannot do: a `params` it cannot hash, and a key it cannot verify

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ A `params` whose `content_hash` is under a format the peer does not run is `400 unsupported_content_hash_format`**,
  never `400 invalid_request` (§5.2 *How deep member types goes*, §1.8, §3.4, §4.7 step 1a, §5.2a). It is judged at member
  types, after every member is well-typed, so a mistyped member still answers `400 invalid_request` first. A format the
  peer runs is one in its own set, never one a session advertised.
- **⚠ An identity whose `key_type` the peer does not verify is `400 unsupported_key_type` wherever a verdict rests on
  verifying it alone** (§1.5 *Where this binds*, §5.2, §5.5, §5.2a): a request's `author` and a single-sig `granter` in a
  chain join `hello`/`authenticate`'s `peer_id` and `keep`'s `signer`. A `key_type` string the table does not list is
  refused the same. In a multi-granter, such a signer is not counted, and nothing is refused for it. A chain root is
  the exception: root trust denies first, `403 capability_denied`.
- The receive boundary's hash-format cause reads the root's and every `included` value's `content_hash` and every
  `included` key (§4.11, §4.7 step 1, `verify_request`'s precondition). A hash inside a `data` is judged where its reader
  reads it.

### `ENTITY-CORE-PROTOCOL` 0.8.4.13 and `ENTITY-CORE-CONFORMANCE-SUITE` 1.4 — an entity-native handler runs the expression `register` recorded, a caveat binds delegation from its carrier, and the chain step runs its passes in one order

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ An entity-native handler runs only the expression `register` recorded `[MUST]`** (§3.7, §6.1, §6.2, §6.8).
  `system/handler` gains an optional `expression`, the content hash bound at `expression_path` when `register` ran.
  Dispatch refuses a binding with another hash, or one where `register` recorded none, `403 permission_denied`,
  without invoking the evaluator. A party that can write the path and cannot `register` can no longer change what runs
  under the handler's grant. A handler's body is changed by `register`.
- **⚠ An unknown, unreadable or mistyped delegation caveat denies every link delegated from its carrier, never the
  carrier itself** (§5.7). A presented link is no longer refused for its own caveats.
- **⚠ The chain step runs §5.5's passes, in order** (§5.2 *The order*): the structural tests over every link, then the
  format of every address over every link, then the root's trust, then link by link from the leaf. On an input that
  faults in two passes, the earlier pass's code is emitted.
- **A bignum never reaches a token on the wire** (§5.6 *Ingest*): it is a CBOR tag, refused at the frame,
  `400 non_canonical_ecf`. The ingest rule is reached there by a negative integer or a value of another type.
- **The signature handler is required only of a peer that hosts a handler whose operations keep a signature for a
  caller** (§6.2). A peer's own keeping is a peer-level write under `keep`'s contract.
- **A tree-as-trust-root seed entry has no issuance record** (§6.9a item 4); each token minted from it is recorded at
  its mint.
- **⚠ Suite §2:** a row that drives a conditional handler's operation, at a peer that does not register that handler,
  is not-applicable with the handler named, established by `404 handler_not_found`. It is not a pass and is not
  counted in the figure.

### `ENTITY-CORE-PROTOCOL` 0.8.4.12 — a dispatch that may not dial passes the mark to every sub-dispatch, and never to the wire

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ The execution context may carry `open_connection_only` `[MUST]`** (§6.8). Under it an outbound dispatch begins
  no session and dials no transport: it is carried by a session already established with its target, in either
  direction, or it fails `503 no_open_connection`. Every sub-request a handler dispatches under the context inherits
  the mark, and so does the delivery of the dispatch's own result to its `deliver_to`; no handler removes it. It is
  never on the wire, so a remote peer serving the request opens its own sessions under its own policy. A send over an
  established session that fails answers `connection_broken` or `recv_timeout`, as any send does, and the mark adds
  no resend.
- **⚠ `no_open_connection`, 503** (§6.12, §3.3): no session was established with the target, no frame was sent and
  none was begun. Distinct from `connection_broken` and from any code meaning the target could not be reached.

### `ENTITY-CORE-PROTOCOL` 0.8.4.11, `ENTITY-NATIVE-TYPE-SYSTEM` 4.15, `ENTITY-CORE-CONFORMANCE-SUITE` 1.3 and `ENTITY-CHANNEL-ECS` 1.3 — the order decides, each type has one definition, the live tree is type-blind, and `ecs` has a known-answer set

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ A capability that covers the resolved handler is answered `403 capability_denied` `[MUST]`** (§6.7), whether
  it fails on the operation or on the resource. The `404` mask stays a MAY for a capability that does not name the
  handler or excludes this peer.
- **⚠ `request` refuses an empty validity interval** (§6.2 step 4): `expires_at` not later than `created_at`, a
  `ttl_ms` of `0` among them, is `403 capability_expired`, as at every other mint.
- **⚠ Validity is four tests in one order, at every link, the root included `[MUST]`** (§5.5, §5.2 step 4): a
  `created_at` later than `now + S` is `capability_not_yet_valid`; then an empty interval is `capability_expired`
  whatever its start; then below `start − S` is `capability_not_yet_valid`; then at or past `end + S` is
  `capability_expired`.
- **⚠ The chain step tests link by link from the leaf** (§5.2), each link's tests in §5.5's order; the first failing
  test decides.
- **⚠ A single target ending in `/` at an operation that targets a binding is `400 malformed_resource`** (§3.3): it
  names a listing, never a binding.
- **⚠ The live tree is type-blind** (§6.3, §6.10, §9.5). A deletion is `put` with `entity` null; a
  `system/deletion-marker` put at a path is an ordinary binding, listed and emitted like any other. The marker type
  stays in the floor for version tries.
- **⚠ Each floor type has one definition** (§9.5). Every core block determines its published entity by one rule. The
  six meta-types are defined in `ENTITY-NATIVE-TYPE-SYSTEM` §4, and the core's notation for them is a reference; every
  other floor type is defined by its core block, and `ENTITY-NATIVE-TYPE-SYSTEM`'s copies are references.
  `core/envelope` is a core block, and `system/protocol/envelope` and `system/envelope` extend it, `included` optional
  in each. `system/protocol/execute` names `deliver_token` (its meaning is `EXTENSION-INBOX`'s);
  `system/type/field-spec` names `constraints` (its meaning is `EXTENSION-TYPE`'s). `unregister`'s input type is
  `primitive/any`.
- **⚠ `validate` has one request and one result type, both the core's** (§3.10): `type_name`, optional (absent: the
  entity's own type; both absent: `400 invalid_request`); the result is `{valid, violations?, unevaluated_fields?}`
  with `system/type/violation`. A peer that registers `system/type` or `system/signature` publishes that handler's
  request and result types beside the 54 (§9.5).
- **`ecs` has a known-answer set** (`ENTITY-CHANNEL-ECS` §7): `test-vectors/channel-bindings/ecs-session-vectors.json`,
  sha256 `9039a18e…f3a6`, replayed from both ends.
- **Corrections, no answer moves:** key type `0xFE` is the varint `0xFE 0x01` (§1.2, §1.5, §7.3); a revoked root out
  of scope answers scope's code (suite §8); `is_peer_id` has no MAY to raise its minimum (§5.4); the suite's
  issuance-record row names its satisfaction mode; the malformed-`params`-path row moves to `EXTENSION-TREE`.

### `ENTITY-CORE-PROTOCOL` 0.8.4.10 and `ENTITY-CHANNEL-PLAIN` 1.7 — a mint revokes nothing, a withdrawal names every root, a path check reads `peers`, and every link is a capability token

**Each item marked ⚠ changes an answer on the wire or what a peer must do.**

- **⚠ A mint revokes nothing `[MUST]`** (§4.2). A token minted at `authenticate` or `renew` leaves every earlier token
  of the identity live and drops no record. The rule that a fresh mint revokes the token it replaces is withdrawn, with
  its statements in §5.1. So a `renew` on one session reaches no other, a reconnect ends nothing built under the
  earlier token, and §4.0's invariant that a `connect` operation has no effect beyond its own session holds on every
  binding (§4.0 now says what it covers). `ENTITY-CHANNEL-PLAIN` 1.7, §5: an injected `renew` revokes nothing and costs
  one mint and one record. (1.6 named a refusal of `renew` that was withdrawn before release, and is not reused.)
- **⚠ A withdrawal names every root of the identity** (§6.2 *Withdrawal reaches live connections*). An implementation
  MUST be able to name every unrevoked root, expired or not, whose grantee is the identity, through its issuance record
  or as a link of a chain stored authority rests on. The stored authority it reads is an entry a reader honors by its
  `minted_under` without the root's record. An entry it cannot judge does not stop it: it names every root it can and
  reports itself incomplete. A withdrawal is complete when a naming that reports itself complete has been followed by
  the `revoke` of every root it names. What another identity delegated to the withdrawn one ends with a withdrawal of
  the delegator or a `revoke` of the delegating link.
- **⚠ A peer does not drop a marker while anything it ends is held `[MUST]`** (§5.1). Expiry is a reading of a clock,
  and no marker is dropped on it.
- **⚠ A stored entry carrying `minted_under` does not re-read its root's issuance record** (§6.8 item 5), as §5.1
  already said; dropping a record ends the token only, and `revoke` ends it and what was minted under it (§6.2).
  Every link of a `minted_under` chain is judged for validity and revocation (§6.2 rule 3, `configure`).
- **⚠ A policy entry is dead when it does not decode or its bound entity is not held** (§6.2 `configure`, §4.4): it
  matches, grants nothing and suppresses `default`. A `ttl_ms` that does not decode is absent.
- **⚠ `register` mints under the authority its access runs under** (§6.2): the caller's capability, or the executing
  handler's own grant when a handler registers on its own behalf. The peer's own act is an explicit state, never a null
  capability; a `register` at no authority is `403 capability_denied`. A null caller capability is no authority at
  `revoke` and `configure` either. `unregister` revokes nothing; what a removed handler minted ends with a `revoke` of
  its grant.
- **⚠ `check_path_permission` matches `peers` against the local peer, in the same grant** (§6.3, §5.4, §1.4, §3.6). A
  grant scoped to another peer authorizes none of this peer's paths, including where the path check is the only check.
- **⚠ A handler applies the terms of the grant entry that authorized the access `[MUST]`** (§5.2): the first entry, in
  `grants` order, that passes the check that authorized that access, and to that access only.
- **⚠ Every entity a chain collects is a `system/capability/token` `[MUST]`, exactly** (§5.5). A link of another type,
  or of a type that `extends` the token type, is refused `403 capability_denied` before any signature, at every reader
  of a chain, `check_creator_authority` included.

### `ENTITY-CORE-PROTOCOL` 0.8.4.9 and `ENTITY-CORE-CONFORMANCE-SUITE` 1.2 — §9.1 says what the floor is and lists nothing

**§9.1 is one paragraph:** the floor is every requirement stated at MUST or MUST NOT, under both profiles, each in
its own section. The list is gone. Its one statement found nowhere else, that refusing `system/*` registrations is
deployment policy and conformant, is now in §6.2. Three restating rows of §9.2 and §9.3 are pointers. **No
obligation moves and nothing is tested differently.**

### `ENTITY-CORE-PROTOCOL` 0.8.4.8 and `ENTITY-CORE-CONFORMANCE-SUITE` 1.1 — §9.1 lists the floor and restates none of it

**§9.1's rows name a requirement and the section that states it, and state no rule.** Rows that restated their
section in full are now one line each, and a row that cited the wrong section cites the right one (the type index:
§2.1 and §6.9). What a check set drives for a row moved unchanged to the suite's new §8. **No obligation moves and
nothing is tested differently.**

### `ENTITY-CORE-PROTOCOL` 0.8.4.7 — the validity order and the trailing `/` are as they were at `0.8.4.3`

**`0.8.4.4`'s other two answer changes are withdrawn**, so no answer on the wire has moved since `0.8.4.3`. §5.5
*Validity* and §5.2 step 4 read as they did at `0.8.4.3`, and §3.3's concrete-path clause names a pattern only.
`keep`'s resource arm reads as it did at `0.8.4`: its codes are the ones §3.3 assigns. The order of an empty interval
against the clock tests, and the code for a target ending in `/`, are open questions, and each will be settled by
its own proposal.

### `ENTITY-CORE-PROTOCOL` 0.8.4.6 — `renew` is served on every binding again

**`0.8.4.4`'s refusal of `renew` on a binding that is not secure is withdrawn.** `renew` is served on every
binding, as at `0.8.4.3`, and §4.0, §4.1, §4.4, §4.7 and §9.1 read as they did then. `ENTITY-CHANNEL-PLAIN` is 1.5
again, unchanged. What the protocol does does not depend on the channel it runs over. The cross-session revocation
an unsigned `renew` can cause is still open, and it will be fixed in the operation itself.

### `ENTITY-CORE-PROTOCOL` 0.8.4.5 and `ENTITY-CORE-CONFORMANCE-SUITE` 1.0 — the suite has its own document

**A new document, `ENTITY-CORE-CONFORMANCE-SUITE`, holds how a conformance oracle judges a peer against §9**: the
categories it runs under each profile and how it scores them, how it learns which profile a peer claims, how it
exercises the non-functional floor, the type floor's scoring, the extensibility-hook checks, and the core
tree-operations vector set. The text moved unchanged from §9.0, §9.5, §9.5a and §6.13, each of which now points to it,
and §9.5a keeps its heading. What a peer must do stays in this document, which governs on any disagreement. **No
obligation moves and nothing is tested differently.**

### `ENTITY-CORE-PROTOCOL` 0.8.4.4 — `renew` is served only on a secure binding, and an empty interval is expired after the `created_at` test

**Each item changes an answer on the wire.**

- **⚠ Security: `renew` is not served on a binding that is not secure** (§4.0, §4.4, §4.7 step 2). Anyone on the
  path of such a session can write a `connect` operation, and `renew`'s mint revokes the identity's handshake token
  on every session that holds it, secure sessions included. It is refused there with `501 unsupported_operation`,
  as by a responder that does not implement it, and mints and revokes nothing. A peer on such a binding obtains a
  fresh grant by a fresh exchange. `ENTITY-CHANNEL-PLAIN` 1.6 and `EXTENSION-NETWORK` 1.24 follow.
- **A link's validity is decided in one order** (§5.5, §5.2 step 4): a `created_at` later than `now + S` is
  `capability_not_yet_valid`; then an empty interval (`start ≥ end`) is `capability_expired`; then below `start −
  S`, then at or past `end + S`. On the request path step 4 now states the four tests in that order. Before this, it
  answered an empty interval whose start was still ahead of the clock `capability_not_yet_valid`.
- **A resource-requiring operation answers a target ending in `/` with `400 malformed_resource`** (§3.3). The
  target names a listing, never a binding. `keep` refers to this rule.

**Missed from `0.8.4.3`'s list, which changed these answers too:**

- **A delegated request carries every granter, signer and grantee identity of its chain, and every signature**
  (§5.1). §5.8 had said one granter identity and one signature per link, and a request built that way is refused.
- **The responder binds each entity's content hash at the receive boundary at `authenticate` as a MUST** (§1.8
  item 1). §4.6 had said SHOULD.

**Wording, no answer moves:** `invalid_signature` is retired on the connect path in the form of its siblings
(§4.7); `invalid_request`'s population of frames that are not requests excludes the responder's first frame (§4.7,
as §3.3 and §4.11 say); a child capability's excludes keep every parent exclude covered (§5.6); and §4.6's
*Hardening* label sits on its one SHOULD.

### `ENTITY-CORE-PROTOCOL` 0.8.4.3 — where two statements of a rule disagreed, the one that governs now stands alone

**Where a restatement disagreed with the section that states the rule, the restatement now agrees with it.** A peer
that followed the section is unaffected. **A peer built from the restatement can answer differently** at these
places, each visible on the wire:

- **A capability's peer-relative resource pattern resolves in its granter's namespace**, not the verifier's (§1.4's
  summary table, §5.5a).
- **An unsupported `key_type` is refused where a signature under it must be verified**, never when a `peer_id`
  under it is decoded (§4.5, §1.2, §7.3).
- **A child capability's exclude may be wider than its parent's**: each parent exclude must be covered, not copied
  (§5.6).
- **On the request path, a capability that is out of its validity window answers `capability_not_yet_valid` or
  `capability_expired`**, after scope, and the chain step answers with its own code (`400`, `401
  unresolvable_grantee` or `403`) (§5.2, §5.5).
- **An expired or dead policy entry contributes no grants at `authenticate`** (§6.9a, §4.4).
- **A handler-level check on a caller's path is `check_caller_path`** (§6.5, §6.3).
- **An unreadable `peers` value satisfies no authority check, listings included** (§3.6).
- **`unregister` on a path with no handler is `404 not_registered`** (§6.13, §6.2).
- **`request` resolves the policy entry by the hex form, then the Base58 form, then `default`** (§6.2).
- **The shape-branch prohibition carries the absent-grant exception for a compiled handler with an empty grant
  scope** (§6.6, §6.8).
- **In the conformance section's rows:** an unmatchable exclude reaches neither `operations` nor `peers`; a
  request-time authentication failure is `401`.

**Two rulings, neither moving a peer:** the verifier's declared skew is a Layer-1 input beside the evaluation time
(§5.10); and a built-in's write that its operation authorizes against the caller's capability on the written path
is bounded by the operation's text and that check, not by the built-in's own grant (§6.2).

**Corrected citations and counts:** `renew` is §4.4's; the `{include: []}` construction and "not a secondary check"
are §5.4's; the install-pattern derivation is §6.2's; three bootstrap handlers MUST exist and the types handler
SHOULD (§6.9); several sections that named one code for a class now point to the order that lists the class.

**The last notes on earlier revisions are removed** from `ENTITY-CORE-PROTOCOL` and `ENTITY-NATIVE-TYPE-SYSTEM`,
including a comment that described chains under an identity shape the specification no longer admits.

### `ENTITY-CORE-PROTOCOL` 0.8.4.2 — sixteen more restatements refer to their section; no answer moves

- **One statement per rule, continued.** Sixteen more passages that restated a rule stated elsewhere now
  refer to the section that states it, in §1.2, §2, §3.1, §3.3, §3.6, §3.13, §4.0a, §4.2, §4.11, §5.1,
  §5.2a, §5.4, §5.5, §6.5 and §7.4. Each agreed with its section, so a peer built from either answers
  the same.
- **Three sections now carry the rule word their restatement carried.** The reserved code `0xFF` "SHALL
  NOT be allocated" on both the `content_hash_format` axis (§1.2) and the `key_type` axis (§1.5), and
  §7.3 says implementations MUST decode a multi-byte varint even when no allocated code exceeds `0x7F`.
  Each rule was already in force through its restatement; it is now stated in its section.
- **Two more notes on earlier revisions are removed**, in §3.1 (`included`) and §4.7. No rule changes
  with them.
- **Line numbers did not move** from `0.8.4.1`.

### `ENTITY-CORE-PROTOCOL` 0.8.4.1 — the text moved; seven answers follow the section that states them

**The fourth component marks moved text.** It is not a release number: `0.8.4.1` is the `0.8.4` text
cleaned, and it carries no new rule.

- **History out of the normative text.** Version stamps, superseded wordings and notes on what an earlier
  revision said are removed from `ENTITY-CORE-PROTOCOL`, `ENTITY-CBOR-ENCODING` and
  `ENTITY-NATIVE-TYPE-SYSTEM`. No rule changes with them. `ENTITY-CBOR-ENCODING` and
  `ENTITY-NATIVE-TYPE-SYSTEM` keep their version numbers.
- **One statement per rule.** Thirty passages that restated a rule stated elsewhere now refer to the
  section that states it.
- **⚠ Seven of those restatements disagreed with the section they restated, and the section's rule now
  applies.** A peer built from the restatement can answer differently. Three are visible on the wire:
  - **`403 scope_exceeds_authority` is not limited to `request`, `configure` and `delegate`.** It is the
    refusal for every mint at a caller's request, including a handler's grant at `register` (§6.2,
    *Mints at a caller's request*).
  - **A handler never substitutes its own grant on a caller-specified path, for a read as well as a
    write** (§6.8, *Caller-specified paths*).
  - **A `capability:request` is bounded by the matched policy entry as well as by the caller's presented
    capability** (§6.2, *Evaluation contract for `request`*).

  The other four: what a caller learns at a `CLOSE` (§4.0, §4.2a), the codes for an unauthenticated or
  uncovered request off the connect path (§5.1, §5.2a), the two-level authorization model's dimensions
  (§5.4), and the serve bound as the ceiling on handler-level scoping (§6.8, §6.3).
- **Line numbers moved.** Lines left empty by the removals are dropped, so a `0.8.4` line number does not
  address `0.8.4.1`. Cite by section.

## [0.8.4] — 2026-12-02

**Six documents, six version lines.** Each specification's `**Version**:` header is a claim about
*that document's* content and moves when that document's obligations do. `ENTITY-CORE-PROTOCOL`
carries this repository's release number. `ENTITY-CBOR-ENCODING` and `ENTITY-NATIVE-TYPE-SYSTEM` are
on independent ladders and have never tracked it. **Three channel-binding specifications are
published for the first time** under `specs/channels/` — `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13`
and `ENTITY-CHANNEL-PLAIN` — and each is on its own ladder too, versioned by its own header and
registered by its row in `ENTITY-CORE-PROTOCOL` §4.0a. Read each header rather than inferring one
from another.

**How to read the number in the `0.8` series.** Releases stay in the `0.8` series for now, and a
patch-level release can break an existing implementation: this one does, at the wire. Read the
*Changed in ways that can break an existing caller* section of each release, never the size of the
version step.

**Why the entries below carry a fourth component.** Development between releases runs under a
trailing component on `ENTITY-CORE-PROTOCOL`'s version — `0.8.3.1` through `0.8.3.42` — whose only
job is to tell implementers that core text moved without inventing a release number between
releases. Each marks one landed change. **The component is stripped when a release is cut**, the
same way `0.8.2.x` was stripped at `0.8.3`; the per-revision marks stay in these notes because
implementations cite them. Where an entry describes a rule that a later entry in the same cycle
replaced or withdrew, the later entry is the one this release publishes.

**The public surface these notes are measured against** is the normative text of the specifications
in `specs/`, now including `specs/channels/`, and the conformance corpora in `specs/test-vectors/`:
`ecf-conformance`, `crypto-agility`, and **`channel-bindings`, new in this release** (known-answer
vectors for the `tls13` and `plain` binding values and a signed session proof). `ecf-conformance`
gains `envelope-name-vectors`, three rows for the name a response gives the request it answers
(§3.3). Its main artifact has not moved; its changelog records that `peer_id.1` and `peer_id.2`
encode the second peer-id spelling this release refuses (0.8.3.21), and gives the corrected values.

**The locked wire core is not untouched in this release, and a peer built to `0.8.3` cannot connect
to one built to this text.** What did not move: the frame (§1.6) is still a 4-byte big-endian length
followed by the CBOR envelope; `system/protocol/execute` and `system/protocol/execute/response` are
still the two message types, with no field removed or renumbered; and no `content_hash_format` or
`key_type` code is renumbered or newly allocated (`0x20`–`0x7E` of the format table moves from
*Reserved* to *Never allocated*) ([ADR-0002]). What did: **every connection now runs inside a channel
binding**, and frames travel in the binding's transport messages, whose one-byte `DATA` and `CLOSE`
types (§4.0) sit below the frame. **The handshake is replaced:** the `hello` exchange and its nonce
are gone, the responder's first frame carries its `hello` and a signed session proof, and
`authenticate` carries the initiator's (§4.1, §4.6, §4.7). EXECUTE gains `audience` and
`expires_at`; EXECUTE_RESPONSE gains `request` and a mandatory signature (§3.2, §3.3). The core type
floor gains `system/protocol/connect/session-proof` (§9.5).

### Changed in ways that can break an existing caller

**A peer conformant to the last published text can be non-conformant under this one.** Each item
below is a thing an implementation must now emit, accept, refuse or compute differently; the sections
further down carry the full reasoning and the section numbers. The first four change the wire itself;
the next five close holes through which a caller could reach authority it was not given.

- **Every connection is one mutually authenticated, encrypted session over a named channel
  binding.** `ecs` — a hybrid post-quantum Noise exchange (X25519 with ML-KEM-768) and
  ChaCha20-Poly1305 transport messages — is the binding every peer implements; `tls13` and `plain` are
  optional. A binding is chosen by the address (`system/transport.channel`, absent meaning `ecs`),
  never negotiated, and `plain` is never a default or a fallback. Each peer proves its key in a
  session proof that signs the binding value, the binding's name and its declarations; `encryption`
  and `compression` leave negotiation, and `invalid_nonce` and `connection_sequence_error` leave the
  protocol. Before establishment, a frame that is not an `authenticate` ends the session with no byte
  sent, and a dialer's establishment is bounded by a declared deadline. *(0.8.3.26, 0.8.3.27,
  0.8.3.42)*
- **Every response is signed and names the request it answers, and a caller discards one that is
  not.** `request` is SHA-256 over the request's root hash and its `included` keys (ECF §5.3). An
  unsigned response, or one whose `request` names nothing outstanding, is discarded, and the request
  fails at its deadline as `recv_timeout` rather than `502 protocol_error`. A response carries the
  `request_id` it answers, or `""` when it read none. *(0.8.3.27, 0.8.3.29, 0.8.3.42)*
- **The wire wrapper is closed.** An envelope holds `root` and, only when it has entries,
  `included`; every entity in it holds exactly `type`, `data` and `content_hash`. Anything else is
  `400 invalid_request`, and that covers an `included` that is null or empty, so a sender writes
  `{root}`, never `{root, included: {}}`. Every `included` key is bound at the receive boundary, and a mis-keyed entry,
  referenced or not, is `400 hash_mismatch`. The boundary judges its causes in one order, enforces a
  declared nesting-depth bound (`400 invalid_request`), and refuses a CBOR tag anywhere in the frame
  `400 non_canonical_ecf`. *(0.8.3.23, 0.8.3.24, 0.8.3.27, 0.8.3.29, 0.8.3.42)*
- **An authored request names its `audience`, and a request the channel cannot protect carries a
  signed `expires_at`.** `audience` is required with `author`, and one that is not the local peer is
  `400 invalid_request`. A request carried for another author, or any authored request over a binding
  that is not secure, needs `expires_at` (`400 invalid_request` without it, `403 request_expired`
  after it) and runs under its own capability only, never the carrying session's grant. A resend is a
  new request under a new, unpredictable `request_id`, and a core peer MUST NOT refuse a request
  because it repeats one already answered. *(0.8.3.26, 0.8.3.27, 0.8.3.42)*
- **A request's capability chain is verified from what the request carries, and from nothing
  else.** A link the peer's store happens to hold admits it for no request. Collecting the chain over
  the store told a caller whether the peer held a chain under a hash the caller named. *(0.8.3.42)*
- **`revoke` and `configure` are authorized on the path they write.** `revoke` on the revocation
  marker for that token, `configure` on the policy entry for that pattern, whatever `EXECUTE.resource`
  says; a refusal is `403 capability_denied`. A caller allowed to revoke one token could revoke any,
  and one allowed to configure one entry could replace any peer's. *(0.8.3.26, 0.8.3.42)*
- **Losing state never widens authority.** Every presentable root the local key signs is recorded
  at `system/capability/issued/{hex(h)}` before it leaves the peer, and a root whose record is not held
  answers `403 capability_denied` where it answered `200`. Runtime-minted tokens carry a 16-byte random
  `nonce`; across a restart, markers survive or records do not; a store failure is `500 storage_error`,
  never an absent marker or a shorter listing. *(0.8.3.34)*
- **Revocation is checked at every link, and a remote holds at most one live handshake token.**
  Markers are the only revocation authority and `supports_revocation` is removed. Recording a freshly
  minted handshake token revokes, in the same step, every unexpired, unrevoked handshake token recorded
  for that remote identity, at both ends; a session still using the replaced token is refused
  `403 capability_revoked` and re-authenticates. *(0.8.3.26, 0.8.3.38, 0.8.3.41)*
- **A grant or restriction the verifier cannot read grants nothing.** A grant missing `handlers`,
  `resources` or `operations` was read as an empty scope, which failed open; it now satisfies nothing
  in any dimension. An unknown `delegation_caveats` key, a caveat block that is not a map, or a caveat
  of the wrong type denies the link; a grant entry whose `constraints` carry a key the target handler
  does not declare (`constraint_keys`) is skipped by every check that reads it. *(0.8.3.24, 0.8.3.26,
  0.8.3.41, 0.8.3.42)*
- **Scope patterns compare the way they match.** `patterns_overlap` treats a peer wildcard (`/*/…`)
  as overlapping the peer it stands for, so a target inside a grant's wildcard exclude is now
  `403 capability_denied`. `operations` and `peers` match by the id-scope grammar, an absent field
  never skips a comparison against another link, and a link with an unmatchable `handlers` or
  `resources` pattern is refused at chain verification. An `exclude` entry that breaks the path rules
  or cannot match is `400 invalid_path` at admission. *(0.8.3.29, 0.8.3.36, 0.8.3.42)*
- **What a peer mints because a caller asked is bounded by the caller's own token, each side read
  in the frame of the party that signed it.** `request`, `configure`, `register` and every extension
  mint at a caller's request answer `403 scope_exceeds_authority` where a local reading answered
  `200`. A remote `keep` names one path the caller may read and answers *held* only there. A grant
  carrying `minted_under` is checked at dispatch against the chain it was minted under; a presented
  capability carrying it is refused. *(0.8.3.26, 0.8.3.27, 0.8.3.32, 0.8.3.42)*
- **No handler receives a grant it did not declare.** The default self-grant is deleted. A handler
  with a declared grant scope and no grant is `403 permission_denied`, the code now defined for the
  handler's own grant, validated after the caller's check; a handler with no runnable body is `501`,
  never `404`. `register` installs at the resource's pattern, and a `manifest.pattern` that differs is
  `400 manifest_pattern_mismatch`. *(0.8.3.6, 0.8.3.13, 0.8.3.26, 0.8.3.29, 0.8.3.42)*
- **Capability validity is one predicate on the verifier's clock, and its clock checks belong to the
  peer that verifies.** Expiry and not-yet-valid are `403 capability_expired` and
  `403 capability_not_yet_valid`, and a link whose `created_at` is past `now + S` is not yet valid. A
  sender presenting a credential its target minted checks only what the credential's bytes fix, and
  MUST NOT refuse it on its scope, expiry, revocation or any clock check; the target decides.
  *(0.8.3.26, 0.8.3.37, 0.8.3.39, 0.8.3.42)*
- **A signature is judged by verifying its bytes, and carrying one persists nothing.** Any candidate
  by the named signer that verifies suffices, so a third party adding a bad signature to `included` can
  no longer get an honest request denied. A peer no longer binds the signatures an envelope carries;
  one that needs a signature later keeps it, through `system/signature:keep` where it hosts a handler
  that does. `system/signature` loses `algorithm`, and `signature_path_conflict` is removed.
  Ed25519 and Ed448 verification is strict as §7.3 states it. *(0.8.3.18, 0.8.3.26, 0.8.3.29,
  0.8.3.30, 0.8.3.31)*
- **The zero hash has one spelling, and a present `expected_hash` is always a condition.**
  `ZERO_HASH` is `0x00` followed by 32 zero bytes, and no other byte string. A present null or
  `ZERO_HASH` `expected_hash` is create-only (`409 hash_mismatch` if the path is bound), where a null
  used to overwrite unconditionally. A received null equals absent as a MUST, and a zero value (`0`,
  `""`, `[]`, `false`) is present. `put` checks the path first, and removing an unbound path is
  `404 not_found`. *(0.8.3.31, 0.8.3.42)*
- **A path is absolute if and only if it begins with `/`, and the address is read before the
  signature.** `{X}/a` is under the local peer even when `X` is a peer-id. A control character in a
  path is `400 invalid_path`; `entity://{p}/x` normalizes to `/{p}/x`, and an authority that is not a
  peer-id targets no peer. A request that fails both its address and its verification is `400`,
  never `401` or `403`, in every connection state. *(0.8.3.25, 0.8.3.30, 0.8.3.31, 0.8.3.32)*
- **One key has one peer-id, and a code a peer does not run is named.** The SHA-256 form of an
  Ed25519 key is not a peer-id and is refused (`400 unsupported_key_type`, or `400 invalid_path` as a
  path's first segment). A Reserved format or key-type code is never emitted and is refused. An
  address under a `content_hash_format` the peer does not run is `400 unsupported_content_hash_format`
  wherever it is resolved, never a miss. SHA-256 and Ed25519 are the floor a floor-conformant peer
  supports. *(0.8.3.8, 0.8.3.12, 0.8.3.16, 0.8.3.21, 0.8.3.25, 0.8.3.27, 0.8.3.31, 0.8.3.42)*
- **One refusal order runs from the boundary to the handler.** Member types, address, structure,
  signature, the author's deadline, the chain, resource admission, handler resolution, scope,
  validity, revocation, the handler's grant, operation existence, then the handler (§5.2, §6.5).
  `targets: []` and `request_id: ""` are `400 invalid_request`. Under a capability covering the handler
  for another operation, a denied operation is `403 capability_denied`, never `404`. *(0.8.3.27,
  0.8.3.29, 0.8.3.40, 0.8.3.42)*
- **Before establishment a responder answers one frame, the session's first `authenticate`.** Every other frame,
  and a `CLOSE` before the `authenticate`, ends the session with no byte. What is pipelined behind the
  `authenticate` is judged after it is decided: a size or depth refusal behind an accepted one is now coded on the
  session, and a refused one is closed `CLOSE` first, within a declared deadline that covers its writes (§4.2).

**Introduced and withdrawn within this cycle, so a peer built to `0.8.3` has nothing to change:**
the per-request `once` field, the `once_max_ms` declaration and their three codes (added at
0.8.3.27; at-most-once is now the optional `EXTENSION-ONCE`, at 0.8.3.40), and
`401 not_session_author` (0.8.3.26, retired at 0.8.3.27). A peer built against an intermediate
revision that implemented either removes it.

### Changed — before establishment, only an `authenticate` the responder can read is answered (0.8.4)

`PROPOSAL-POST-0.8.3.42-A-BEFORE-ESTABLISHMENT-ONLY-AN-AUTHENTICATE-THE-RESPONDER-CAN-READ-IS-ANSWERED`, DRAFT 9.
`ENTITY-CHANNEL-ECS` 1.2, `ENTITY-CHANNEL-TLS13` 1.3, `ENTITY-CHANNEL-PLAIN` 1.5.

- **§4.2 is the one statement of what a responder answers before establishment**, and §3.3, §4.0, §4.7, §4.10,
  §4.11, §5.2a, §6.5 and §9 refer to it. It answers one frame: the session's first `authenticate`, received after the
  responder's first frame and within the size and nesting-depth bounds. Every other frame, and a `CLOSE` received
  before the `authenticate`, ends the session with no byte.
- **Can break an existing implementation:** a frame pipelined behind an `authenticate` is judged after the
  `authenticate` is decided: on the established session if it is accepted, a size or depth refusal included (coded
  `413` or `400` where `0.8.3.42` ended the session with no byte), and discarded unanswered if it is refused. The responder
  acts on no byte past the `authenticate` before deciding it, and holds no input past the unit its binding reads whole.
- **A refused `authenticate` is closed as §4.0 closes a session:** the coded refusal, then `CLOSE`, then a drain that
  discards what it reads. **The responder MUST end that session within a finite time it declares**, the refusal's and
  the `CLOSE`'s writes included, counted from no later than its decision.
- **§4.0:** each binding declares the unit it reads whole and which of its bytes are protection; *no byte* means no
  transport message. §4.10(g) counts through the `authenticate`'s last byte and that unit's protection, and nothing the
  unit carries after it. Each channel binding gains its *Read whole* row.
- **§4.10(f)** is the time to the session's first `authenticate`, no longer a *verified* one.
- **§9.1 (4d)** is scoped to the hashes the receive boundary reads; a hash in `params` is judged, and named, where its
  operation reads it. `CORE-PREADMISSION-REFUSAL-1` arm (e) is driven before establishment, and (f) does not bind it.

### Fixed — a restriction no reading drops, and the second review's rows follow their homes (0.8.3.42)

`PROPOSAL-POST-0.8.3.41-C-A-RESTRICTION-NO-READING-DROPS-AND-THE-SECOND-REVIEWS-ROWS-FOLLOW-THEIR-HOMES`, DRAFT 7:
F1–F10, G9–G13 and R12–R27. `ENTITY-CHANNEL-TLS13` 1.2.

- **§6.2 (security, F2):** `revoke` and `configure` are authorized on the path they write — the marker
  `system/capability/revocations/{hex(token)}` and the entry `system/capability/policy/{peer_pattern}` — whatever
  `EXECUTE.resource` carries; a refusal is `403 capability_denied`, after `configure`'s classification refusals.
  Before this a caller allowed to revoke one token could revoke any, and a caller allowed to configure one entry could
  replace any peer's. The `configure` half is a new requirement.
- **§5.2, §5.6, §6.3 (security, F8):** a grant entry whose `constraints` carry a key the target handler does not
  declare is skipped by every function that decides from a grant entry for a handler — `check_permission`,
  `check_path_permission` and every listing, and `check_grant_covers`, whose target is the handler `handler_path`
  names. A handler on another peer declares none, so a constrained pre-flight against it denies.
- **§5.7 (security, F1):** a `delegation_caveats` that is not a map, or a defined caveat not of its declared type,
  denies the link `403 capability_denied`, as an unknown key does: `no_delegation: 1` no longer reads as permission.
- **§6.2, §3.3, §3.7, §3.12 (F3, F4):** `register` reads `requested_scope` from the request and installs at the
  resource's pattern; a `manifest.pattern` that differs from it, byte for byte, is `400 manifest_pattern_mismatch`,
  and nothing is installed. The manifest's `pattern` is optional.
- **§6.1, §6.8 (F9):** dispatch-time grant validation gains item 5: a grant carrying `minted_under` is checked against
  the chain the minting peer kept — still held, every link unrevoked and in its interval, the root's issuance record
  held — and fails `403 permission_denied`.
- **§5.4, §5.5 (F10):** chain verification refuses a link with an unmatchable `handlers` or `resources` pattern
  `403 capability_denied`, with the M3 checks and before any signature.
- **§5.2, §5.2a, §5.5 (G10, G11):** the chain step has one order. The leaf `grantee` — absent, not decoding or
  `ZERO_HASH` `401 unresolvable_grantee`; under an unrun format `400`; the wrong width `401`; not the author `403` —
  then the chain collected once (`400 chain_depth_exceeded`, a `parent` under an unrun format `400`, an unreachable
  one `403`), then `minted_under`, then the rest. A `ZERO_HASH` leaf `grantee` is `401`, never `403`.
- **§5.5, §5.7 (G12):** a link whose `created_at` is later than `now + S` is `403 capability_not_yet_valid` whatever
  its `not_before`, emitted at validity's step, after the chain step and after scope.
- **§6.3, §9.1 (G9):** a `system/hash` that does not decode is `400 invalid_request` at `put` whatever its format code.
- **`ENTITY-CHANNEL-TLS13` §1, §2 (G13):** the key exchange group is `X25519MLKEM768` and no other is offered or
  accepted; a second hybrid group is a revision of the binding. No conformant peer moves.
- **§3.6, §5.4, §6.3 (F5, F6, F7):** `operations` and `peers` match by the id-scope grammar and an `exclude` by its
  dimension's rule; an absent field never skips a comparison against another link; the listing filter is
  `check_caller_path`.
- **§1.4, §1.7, §3.6, §6.2, §6.10, §6.12, §7, §9.0, §9.1, §9.5, §9.5a (R12–R27):** rows, references and counts follow
  their homes — among them the capability handler's four status codes, the registration example's install path,
  section citations in place of line numbers, the type floor's 54 everywhere, §7's pseudocode dispatching on the
  format code and the `key_type`, and §7's CONFORMANCE class asking for the same `(status, code)`.

**Peers:** authorize `revoke` and `configure` on the path written; apply the `constraints` skip at every reader of a
grant entry; refuse a mistyped caveat, an unmatchable pattern at verification, and a future `created_at`; answer the
leaf `grantee` in the chain step's order; check a stored grant's `minted_under` at dispatch; take the install path
from the resource.

### Fixed — the rows follow their homes, and six inputs get one answer (0.8.3.42)

`PROPOSAL-POST-0.8.3.41-B-THE-ROWS-FOLLOW-THEIR-HOMES-AND-SIX-INPUTS-GET-ONE-ANSWER`, DRAFT 11: R1–R11, R28, G1–G5, G7
and G14. G6 (a peer with no trustworthy clock) is not in this release. `ENTITY-CHANNEL-PLAIN` 1.4.

- **§5.1, §5.2, §5.5, §5.8, §6.5 (security, G7):** a request's capability chain — its links, the identities of its
  granters, signers and grantees, and the signatures over its links — is verified from what the request carries and
  from nowhere else. That the peer's store holds a link admits it for no request. `verify_request` collects the chain
  once, over `included`, and `check_creator_authority` no longer reads the store. Before this, collecting the chain
  over the store told a caller whether the peer held a deep chain under a hash it named.
- **§1.2, §4.11, §5.1, §5.2, §5.2a, §5.5 (G4):** an `author`, a `capability`, or an address inside the chain under a
  format the peer does not run is refused `400 unsupported_content_hash_format`, named, where it is resolved, never
  read as a miss. Every listed signer of a multi-granter is tested. A candidate signature's `signer` is only compared,
  and is ignored, not refused. The boundary's format test covers every `content_hash` and `included` key.
- **§4.2, §4.7, §4.10, §4.11, §6.5 (G1):** *ends the session with no frame* means no byte: no `CLOSE`, the transport
  ends. Before establishment only an `authenticate`, by its `uri` and `operation`, is answered; every other frame,
  and any frame past the size or nesting-depth bound, ends the session with no byte.
- **§4.10 (i) (G14):** a dialer's establishment, every transport profile it tries and resolving the counterpart's
  address included, is finite and declared (RECOMMENDED 10 s). Past it every dispatch waiting on it fails, answering
  as its own dial would have.
- **§3.3, §4.11 (G2):** a response that names its request carries that request's `request_id`; a refusal that names
  none carries the `request_id` it read if that is text, otherwise `""`.
- **§4.2a, §9.4 (G3):** a core peer does not refuse a request because it repeats one it has answered.
- **§6.7 (R10):** the masking option is normative. Under a presented capability that covers the handler for another
  operation, a denied operation is `403 capability_denied`, never `404`; consistency is per caller and capability.
- **§6.3 (R28):** `get` in hash mode returns a `system/hash` entity whose `data` is the hash, a byte string.
- **§4.0a, §4.4, §4.7, §9.1, §9.3, §9.5a, `ENTITY-CHANNEL-PLAIN` §4, §7 (R1–R9, G5):** rows and references follow
  their homes: the `key_types` row states both halves of §4.5's MUST; the broken copy's chain-signature arm is
  `403 capability_denied`; *"no leading slash"* leaves path validation; §4.7 step 4 judges the operation's params
  type; a refusal on an established session ends nothing; a frame cut by a `CLOSE` is not a truncated frame; and
  each drive names how it is reached.
- **R11:** normative text no longer records which implementations did what. Each rule those sentences sat beside is
  unchanged. `ENTITY-CBOR-ENCODING` 1.18 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.14 carry the same removal.

**Peers:** read a request's chain from `included` alone; refuse an unrun-format address by name; send no byte when
refusing before establishment outside an `authenticate`; bound every dial; copy `request_id`.

### Fixed — the zero hash has one spelling, and a present `expected_hash` never writes unconditionally (0.8.3.42)

`PROPOSAL-POST-0.8.3.41-A-THE-ZERO-HASH-HAS-ONE-SPELLING-AND-A-PRESENT-EXPECTED-HASH-NEVER-WRITES-UNCONDITIONALLY`,
DRAFT 6: Z1–Z4 and Z6. Z5 and Z7 are changes to `EXTENSION-SUBSCRIPTION` and `EXTENSION-TREE`, published separately.

- **§1.2 (security):** `ZERO_HASH` is the 33-byte value `0x00` followed by 32 zero bytes, recognized by value before
  any format test. No other byte string is the zero hash. Before this, nothing defined its bytes, and *"empty/all-zero"*
  admitted several spellings that peers read differently.
- **§3.9 (security):** a present `expected_hash` is always a condition. `ZERO_HASH` or a present null is CAS-create:
  the put succeeds only if the path is unbound, else `409 hash_mismatch`. A value that is not a well-formed
  `system/hash` is `400 invalid_params`, or `400 unsupported_content_hash_format` under a format the peer does not run.
  Before this, a null read as absent made a request to create an unconditional overwrite.
- **§1.3:** a received null is equivalent to absent as a **MUST** (was SHOULD), except where a field's definition says
  what null means. A zero value (`0`, `""`, `[]`, `{}`, `false`) is a present value, never read as absent, and an
  enumerated field given a value outside its set is `400 invalid_params` in a request's `params`.
  `ENTITY-NATIVE-TYPE-SYSTEM` 4.14 §2.4 says the same.
- **Pinned values:** `get` with `limit: 0` returns no entries; `system/transport.channel: ""` names no binding and is
  not dialed.
- **§3.1, §4.11, §9.1:** an `included` that is null is refused as an empty one is, `400 invalid_request` with no
  `request`. `ENTITY-CBOR-ENCODING` 1.18 §5.3 says the same.
- **§3.6, §5.2, §5.5, §6.3, §9.5a:** "the zero hash" reads `ZERO_HASH` (§1.2). No rule at those sites changes.

**Peers:** recognize exactly one zero-hash spelling; treat a present null `expected_hash` as CAS-create, and refuse a
malformed one. A peer that read a zero value, or a null `included`, as absent moves.

### Fixed — one live handshake token is keyed on the record (0.8.3.41)

`PROPOSAL-POST-0.8.3.39-B-ONE-LIVE-HANDSHAKE-TOKEN-IS-KEYED-ON-THE-RECORD-AND-ONCE-SURVIVES-A-CLOCK-THAT-STEPS-BACK`,
DRAFT 4: B1, B3 and B4. B2 is withdrawn. No wire form changes.

- **§4.2 (security):** recording a freshly minted handshake token revokes, in the same step, every unexpired,
  unrevoked handshake token recorded for that remote identity, whether or not its response was delivered. Before this,
  the revoke named only a token *previously delivered*, so two concurrent `authenticate`s could leave two live tokens
  and a withdrawal could miss one. *"At most one live handshake token per remote identity"* now follows from the rule.
- **§5.7:** the sentence saying unknown `delegation_caveats` fields are preserved and not enforced is deleted. It
  contradicted the section's `[MUST]`: an unknown key denies the link. `ENTITY-NATIVE-TYPE-SYSTEM` 4.13 §9.10 said the
  same thing and now says the block is restriction-bearing.
- **`ENTITY-CHANNEL-PLAIN` 1.3 §5:** an injected `connect` operation is *availability only*, not *harmless*. At a
  granter that mints fresh, an injected `renew` revokes the victim's current token.

**Peers:** serialize the span from reading the per-remote record to writing the new token, so record and revoke are one
step. A peer that reuses an unexpired token for the same scope is unaffected.

### Removed — `once` leaves the core; at-most-once is `EXTENSION-ONCE`'s (0.8.3.40)

`PROPOSAL-ONCE-LEAVES-THE-CORE-AND-AT-MOST-ONCE-IS-AN-EXTENSION-IF-A-USE-IS-NAMED`, DRAFT 2.
Removes a request field, a handshake member, a security property and three refusal codes' core uses. Adds nothing.

`once` asked a peer to run a request at most once. Every peer could decline it, it was the core's only per-request
state, and no operation needed it. It is now an optional extension, `EXTENSION-ONCE`, required by nothing.

- **§4.2b** is removed, and its number is not reused. **P-11** is retired.
- **EXECUTE** loses `once`; **`hello`** and **`authenticate`** lose `once_max_ms` (§3.2, §3.8, `ENTITY-NATIVE-TYPE-SYSTEM`
  4.12). Both are unknown members from this version, and are ignored (§2.10).
- **Codes:** `501 once_unsupported` is withdrawn; `409 duplicate_request_id` and `503 once_record_full` are no longer
  core codes.
- **§5.2**'s structure step and order, **§4.7** step 4, **§6.5**, **§4.0**, **§4.2a**, **§6.11** and **§9** no longer
  name `once`. A resend is a new request, always.

**Peers:** a peer that offered `once` stops declaring `once_max_ms`; a peer that refused it deletes the refusal. A
connect EXECUTE carrying `once: true` is no longer refused for it.

### Changed — at the sender, a chain check that reads the clock is the target's (0.8.3.39)

`PROPOSAL-POST-0.8.3.37-A-AT-THE-SENDER-A-CHAIN-CHECK-THAT-READS-THE-CLOCK-IS-THE-TARGET-S`, DRAFT 1 with Amendment 1.
No type, field, status code or encoding changes. Removes refusals at the sender; adds none anywhere.

0.8.3.37 said a sender verifies a target-minted credential's chain (§5.5) and does not refuse it on its expiry, but did
not say which of the chain's other checks read a clock. Implementations read it differently, and one refused at the
sender a forward-dated link the target would judge for itself.

- **§1.4 `[MUST]`** — the sender keeps the chain checks the credential's bytes fix (signatures, linkage, attenuation,
  depth, a link's `expires_at` against its parent's, `max_delegation_ttl` measured from the link's own `created_at`)
  and does not refuse on one that reads its clock: `expires_at` or `not_before` against now, a `created_at` later than
  `now + S`, or the `now + S` bound on `child_ttl`.
- **§5.7** — the clock-reading halves of *a delegate cannot choose its own lifetime* are the target's at such a sender;
  the pseudocode says so.
- **§6 *Capability validity*** and **§9.1** — restate it.

**Peers:** a credential the sender used to refuse for a future `not_before` or a forward-dated link is now sent, and
the target refuses it `403 capability_not_yet_valid`.

### Changed — a token a new mint replaces is revoked, so withdrawal can name what is outstanding (0.8.3.38)

`PROPOSAL-POST-0.8.3.33-P-A-TOKEN-A-NEW-MINT-REPLACES-IS-REVOKED-SO-WITHDRAWAL-CAN-NAME-WHAT-IS-OUTSTANDING`, DRAFT 2.
No type, field, status code or encoding changes. One requirement added.

A granter that minted a fresh handshake token, because the policy entry changed, the old token passed half its
lifetime, or the session's format differed, left the old token live, with no `expires_at` when the entry set no
`ttl_ms`. CAP-4's withdrawal names the token delivered to a remote, so it missed every token a fresh mint had replaced,
and a withdrawn remote could reconnect with the wider one.

- **§4.2 `[MUST]`** — a token a fresh mint replaces is revoked when the new one is recorded, at both ends of a
  handshake. A granter holds at most one live handshake token per remote identity.
- **§5.1** — a handshake mint that replaces a token is among the operations that write a marker; a renewal still
  implies no revocation, and the replaced token's marker is the one §4.2 obliges.
- **§6.2 CAP-4** — the token named for a remote is the only live one.
- **§9.1** — the revocation row.

**Peers:** a replaced token is refused `403 capability_revoked`. A second live session to the same remote that was
using the replaced token is refused on its next request and re-authenticates.

### Changed — the sender checks that the target minted a presented credential, and the target decides what it covers (0.8.3.37)

`PROPOSAL-POST-0.8.3.33-I-THE-SENDER-CHECKS-THAT-THE-TARGET-MINTED-A-PRESENTED-CREDENTIAL-AND-THE-TARGET-DECIDES-WHAT-IT-COVERS`,
DRAFT 1 with its first amendment. No type, field, status code or encoding changes. One requirement removed.

On an outbound sub-dispatch the sender was required to authorize a credential the target minted on that credential's
own four dimensions. Dimension 1 is resolved against the target's handler table, which the sender cannot see, so for a
uri carrying a suffix past the handler's location (`system/inbox/{name}`) no credential passed both the sender's reading
and the target's.

- **§1.4 `[MUST]`** — a credential the target minted for this peer relaxes Dimension 4 to the target when its chain
  verifies, its root is a single-signature root whose `granter` is the target, and its leaf `grantee` is this peer. The
  sender MUST NOT refuse it on its own dimensions, its expiry or its revocation: those are the target's, on arrival.
- **§1.4** — the rules on the credential's frame bind the chain's verification, which is all the sender still reads.
- **§6.2 *Capability validity*** — a credential presented to another peer is the exception.
- **§9.1** — the row.

**Peers:** a request under a target-minted credential that is expired, revoked or does not cover it now leaves the
sender and is refused at the target. Which chain checks that read the clock the sender keeps is open in
`PROPOSAL-POST-0.8.3.37-A-AT-THE-SENDER-A-CHAIN-CHECK-THAT-READS-THE-CLOCK-IS-THE-TARGET-S`.

### Changed — a peer wildcard overlaps the peer it stands for (0.8.3.36)

`PROPOSAL-POST-0.8.3.33-M-A-PEER-WILDCARD-OVERLAPS-THE-PEER-IT-STANDS-FOR`, DRAFT 2 with Amendment 1. One function
corrected; no type, field, status code or encoding changes.

`patterns_overlap` compared `*` in the peer position as a character, so a grant exclude written with the peer wildcard
(`/*/secret/*`) was found disjoint from a pattern target naming one peer's subtree (`/{P}/secret/*`), and the reverse.
`check_resource_scope`'s pattern arm skips an exclude it finds disjoint, so the target was admitted over the excluded
paths. A subscription with `include_payload` was the worked case: every entity later bound under the excluded subtree
was delivered with its bytes.

- **§5.2 `[MUST]`** — `patterns_overlap` answers a concrete operand with `matches_pattern`, which is exact; where either
  operand begins `/*/`, it compares what follows the first segment of both, and `after_peer("/*")` is `*`. Its error
  direction is stated: an implementation MAY answer *overlaps* more often, never *disjoint*.
- **§6.3** *A pattern subject* inherits the fix; its text does not change.
- **§9.1** — the row.

**Peers:** a pattern target, or a pattern subject, that a grant's peer-wildcard exclude carves into is now refused
`403 capability_denied` unless the caller excludes what the grant excludes. Delegation is unchanged: `scope_subset`
already compares excludes with `matches_pattern`.

### Changed — a hash the caller names is authority to nothing (0.8.3.35)

`PROPOSAL-POST-0.8.3.33-L-A-HASH-THE-CALLER-NAMES-IS-AUTHORITY-TO-NOTHING`, DRAFT 1 with Amendments 1–5. With the
extension instances that are built, in `entity-system-architecture`. No type, field, status code or encoding changes.

A content hash is a name, and names are public. An extension that took a hash in a request and acted on what the store
held under it gave any caller a read of everything the peer holds.

- **§1.12 P-13** — knowing an entity's hash grants nothing.
- **§6.8 `[MUST]`** — when a handler binds, serves, follows or answers about an entity it reaches by a hash the request
  names, the entity is admitted only if the principal **supplied** it in this operation or **may already read** it,
  from a path the operation names; the peer never searches for one, and holding admits nothing. Every node is admitted
  like a leaf. An inadmissible hash is answered exactly as a hash not held, at the same step, and the operation does no
  work off the peer for it. A handler's own-behalf access judges *readable* under its own grant.
- **§6.8 `[MUST]`** — write authority over a handler's managed namespace is authority over what that handler follows
  from it.
- **§6.2, §6.5** — `keep`'s held rule and *a capability named only by hash is not presented* are instances.
- **§9.1** — the row.

**Peers:** nothing in the core's own operations changes; `put` follows no reference and no core operation fetches by
hash. The obligation is on every extension operation that takes a hash.

### Changed — losing state never widens authority: a root is honored only while its issuer holds its record (0.8.3.34)

`PROPOSAL-POST-0.8.3.33-K-LOSING-STATE-NEVER-WIDENS-AUTHORITY-A-ROOT-IS-HONORED-ONLY-WHILE-ITS-ISSUER-HOLDS-ITS-RECORD`.
With `EXTENSION-ROLE`, `EXTENSION-IDENTITY`, `EXTENSION-NETWORK`, `APP-CONVENTION-SHARE` and five guides in
`entity-system-architecture`. **One optional field is added** (`nonce` on `system/capability/token`); no type, status code
or encoding changes. Responses do.

A peer that kept its key and lost its tree admitted every token it had issued again, revoked ones included, because root
trust read nothing the peer stores. Now it reads the issuance record.

- **§1.12 P-12** — losing state never widens what a peer honors. `once` and revocation are its two instances.
- **§5.1 issuance records `[MUST]`** — every presentable root the local key signs, handler grants the peer mints on its
  own act included, is recorded at `system/capability/issued/{hex(h)}` before it leaves the peer; a failed write fails the
  mint. A record is not authority, a peer MAY drop one at any time, and a record never un-revokes. A capability's storage
  path is evidence of nothing **as to revocation** only.
- **§5.1 across a restart `[MUST]`** — either every marker the peer wrote survives, or no record and no stored
  `minted_under` entry does. A restore from an earlier state is a restart. Every token minted at runtime carries a
  16-byte random `nonce` chosen by the minter, so a root minted after a restart is never one minted before.
- **§5.1** — a revoking operation writes its marker before it removes any index of the token `[MUST]`; a store failure
  reading a marker is `500 storage_error`, never an absent marker.
- **§5.2, §5.5, §6.5** — the record is its own step, after revocation of every link: `403 capability_denied`. §5.2a gains
  the row. **Peers:** a root whose record is not held answers `403 capability_denied` where it answered `200`.
- **§3.3** — `storage_error` covers unbind, and a store failure is never an absence or a shortened listing.
- **§4.2, §4.2b, §6.2, §6.9a** — `authenticate`, `renew`, `request` and the seed entries write their record; `request`
  tokens can be revoked (CAP-4); write authority over `issued/` is administration; `once`'s *survives* means every
  admitted record.
- **§6.10, §6.13(c)** — a registered Phase 1 consumer can signal a halt, answered `207` with the binding present.
- **§9.1** — the issuance-record and restart rows.
- **Hygiene** — §1.10's pointer is §6.7; §3.5, §5.10 and the v7.45 discovery paragraph no longer describe a revocation
  reverse index or a revocation-support tier; the chain precondition comment cites §1.4 PD-2.

### Fixed — §9 carries the three rules 0.8.3.32 added (0.8.3.33)

0.8.3.32 changed three normative rules and the §9 floor restated none of them. A seat building a check set from §9 would
not drive the mint frame, and the one arm that catches a caller-frame reading would go undriven. No rule moves; §9 now
restates what §1.4 and §6.2 already say, and names them as home.

- **§9 *Mints at a caller's request*** names `request` and reads scope with each side in its own frame (§5.5a surface 4).
- **§9 *`keep` answers held only at a path the caller may read*** — new row, restating §6.2's remote-caller order.
- **§9 *A path is absolute iff it begins with `/`*** — new row, restating §1.4.

### Changed — a mint is judged in the frame its grant was written in, `keep` answers only what the caller could read, and a path is absolute iff it begins with `/` (0.8.3.32)

`PROPOSAL-POST-0.8.3.31-A-A-MINT-IS-JUDGED-IN-THE-FRAME-ITS-GRANT-WAS-WRITTEN-IN-AND-KEEP-ANSWERS-ONLY-WHAT-THE-CALLER-COULD-READ`
and `PROPOSAL-POST-0.8.3.31-B-A-PATH-IS-ABSOLUTE-IFF-IT-BEGINS-WITH-A-SLASH-AND-NO-SEGMENT-IS-DECODED-TO-DECIDE`. With
`EXTENSION-ROLE` 2.6, `EXTENSION-ATTESTATION` 1.7 and `EXTENSION-QUORUM` 1.4 in `entity-system-architecture`. No type,
field, code or encoding changes; responses do.

- **§5.5a surface 4, §5.4, §5.2, §5.6, §6.2 — a mint at a caller's request reads each side in the frame of the party that
  signs it:** what is minted in the minting peer's frame, the presented capability in its granter's (resources only;
  handlers and the `peers` default stay local; a multi-sig root's frame is the evaluating peer's). Reading both sides
  locally, or both in the caller's frame, admits a mint wider than anything in the caller's chain. **Peers:** `request`,
  `configure`, `register` and every extension mint at a caller's request answer `403 scope_exceeds_authority` where they
  answered 200, and 200 where a local-frame check falsely refused. `check_resource_scope` and `is_attenuated` read grant
  patterns in their granter's frame before any subset arithmetic; `frame_of` and `granter_peer_id` are defined.
- **§6.2 — `keep` from a remote caller names one path P the caller may `get`, and answers *held* only there.** The signer
  is the author, and a signature pointer is never a held location, so a kept signature is never kept again. The peer's
  own `keep` is unchanged. **Peers:** new `400`/`403` refusals at a remote `keep`; `keep` is not in the §4.4 floor, and a
  recommended `default` entry does not grant it.
- **§1.4 — a path is absolute iff it begins with `/`, whatever its first segment.** `{X}/a` is `/{local}/{X}/a` even when
  `X` is a peer_id; nothing decodes a segment to decide. This is what §5.4 `canonicalize` already did. §3.5's invariant
  pointer and every peer-first path template now carry their leading `/`. **Peers:** a peer that classified by the first
  segment checked a permission at one address and wrote at another.
- **Extensions:** ATTESTATION's chain-walk depth bound and work bound are MUSTs (32 attestations, the start included).
  QUORUM judges a statement by an own event's set only when it is that event's successor or revocation, and the update
  walk filters by kind at every link. ROLE's RL2 is a mint at a caller's request, and its refusal is
  `403 scope_exceeds_authority`.

### Changed — the core stabilizes on one floor, a signature means what its math says, and an address names a peer or is refused (0.8.3.31)

`PROPOSAL-POST-0.8.3.30-B-ONE-FLOOR-PEER-REACHES-EVERY-OTHER-AND-THE-CORE-STABILIZES-ON-IT`,
`PROPOSAL-POST-0.8.3.30-C-A-SIGNATURE-MEANS-WHAT-ITS-MATH-SAYS-AND-THE-INVARIANT-POINTER-IS-WHERE-YOU-LOOK` and
`PROPOSAL-POST-0.8.3.30-D-AN-ADDRESS-NAMES-A-PEER-OR-IS-REFUSED-AND-A-REMOVAL-OF-NOTHING-IS-NOT-FOUND`, with the parts
of `PROPOSAL-THE-NEGOTIATION-FLOOR-CARRIES-ONE-OF-THREE-FIELDS-AND-4.5A-IS-ABSENT-ENTIRELY` and
`PROPOSAL-THE-V7.75-CLOCK-SCHEDULES-A-RETIREMENT-THAT-ALREADY-HAPPENED-UNDER-ANOTHER-NAME` that the first carries. With
`ENTITY-NATIVE-TYPE-SYSTEM` 4.11.

- **§9 — three kinds of requirement:** correctness, security and reach. A conformant peer meets the first two; a
  floor-conformant peer also meets every reach requirement, marked `[MUST · reach]`.
- **§1.2a, §1.2 — SHA-256 and Ed25519 are the floor `[MUST · reach]`.** **Peers:** support SHA-256 on the wire and list
  `ecfv1-sha256` in `hash_formats`; verify Ed25519 and list `ed25519` in `key_types`; a floor identity key is Ed25519.
  A peer that omits either is conformant and not floor-conformant. The home content format may still differ.
- **§4.0a — a listening peer accepts `ecs` over TCP `[MUST · reach]`.** A peer that only dials needs no listener. A peer
  that wants browser dialers SHOULD accept `ecs` over a WebSocket, which is not the TCP listener; a published
  `websocket` profile lives at `system/peer/transport/{peer_id_hex}/{profile-id}` and never names an unspecified host.
- **§3.5 — a signature is judged by verifying its bytes, never by where it is stored or what its unsigned fields say.**
  At an invariant pointer no field is compared; in `included` a candidate is located by `target` and `signer`, and
  nothing else carried is one. A signature not found is not a finding that its signer did not sign. **Nothing is
  permanent at a pointer:** a write under `system/signature/` is governed by capability like any other path.
  `400 signature_path_conflict` is removed. The key is always the expected signer's.
- **§3.5, §4.6 — `system/signature` has no `algorithm` field.** **Peers:** stop writing it; a received one is ignored.
- **§6.5 — carrying a signature persists nothing, without exception.** **Peers:** an operation no longer binds the
  signatures `included` carries. A party that needs a signature later keeps it as its own effect.
- **§6.2 — the signature handler, `system/signature:keep`,** required of a peer that hosts a handler that keeps a
  signature. It stores at the invariant pointer only what verifies under the identity the request carries, answers in
  a fixed order (`400 invalid_params`, `400 signature_unverified`, `400 unsupported_key_type`, `400
  signature_unverified`, `404 target_not_held`), and keeps a signature as long as the peer holds its target. A
  retention ends when the authority it serves is no longer bound; §6.9a.1's canonicalization ends none.
  `signature_unverified` joins §3.3's 400 codes.
- **§7.3 — verification is strict and exact.** **Peers:** Ed25519 per RFC 8032 §5.1.7 and Ed448 (pure, empty context)
  per §5.2.7, each refusing exactly `S ≥ L`, a non-canonical or off-curve `A` or `R`, a small-order `A` or `R`, and a
  failing cofactorless equation; a mixed-order point is not refused for its order. Sign Ed25519 deterministically.
  A `key_type` is verified only once §7.3 states its verification, so ML-DSA-65 is not yet verifiable.
- **§5.2, §3.6 — `extract_peer` is the first segment of `dispatch_path`.** An `entity://` authority that is not a
  peer_id targets no peer and is never read as the local peer.
- **§6.3 — `put` checks the path first,** then a write's admission, then `expected_hash`, then a removal's binding
  test. **Peers:** a removal of an unbound path answers `404 not_found`; a caller that may not write the path gets
  `403` whatever it sent.
- **§6.9a — a declared wide seed policy (`default → *`) is conformant; a hardcoded fork is not.** The scheduled
  retirement is removed.
- **§9.1, §9.2 — the floor rows the negotiation already bound:** an empty `hash_formats` intersection, `key_types`
  mutual verifiability, authoring under the active format, and never re-deriving a received identity's hash; and the
  §4.10(c) connection-admission SHOULD.
- **§3.13 — the `protocol` and `system/connection.transport` comments** list the transports `EXTENSION-NETWORK`
  defines, and a binding runs inside the ordered byte stream its transport provides.
- `ENTITY-NATIVE-TYPE-SYSTEM` 4.11: `system/signature` drops `algorithm`.
- `ENTITY-CBOR-ENCODING` 1.17: the registry restatement names SHA-256 as the floor (`[MUST · reach]`, §1.2a), not as required.
- §3.13: a remote peer's published transports are profiles at `system/peer/transport/{peer_id_hex}/{profile-id}` (`EXTENSION-NETWORK` §6.5.1a), the one path §4.0a names.

### Changed — a signature check accepts any candidate that verifies, and a scheme is not a segment (0.8.3.30)

`PROPOSAL-POST-0.8.3.29-A-SIGNATURE-CHECK-ACCEPTS-ANY-CANDIDATE-THAT-VERIFIES-AND-A-SCHEME-IS-NOT-A-SEGMENT`. With
`ENTITY-NATIVE-TYPE-SYSTEM` 4.10. No design changes. Three choices, where two careful peers answered one input two ways.

- **§5.2 — every check that a named signer signed a target is `signature_verifies`.** It holds when any candidate with
  that target and signer verifies. A check that selects one candidate and then judges it is non-conformant. The
  listed sites are examples, not the boundary, and the session proof, a response's signature and any count of
  constituents are among them. **A reader downstream of the check takes the candidate that satisfied it** and does
  not select again. `find_signature_by_signer` is removed from §5.2: it had no caller.
- **§4.7 — the initiator's check of the responder's identity and proof is one condition on one candidate**, and the
  candidate is the identity entity: a `system/peer` whose content hash is the floor hash of its own
  `{public_key, key_type}`. A same-key `system/peer` with a further member is not it. **Initiators:** a decoy placed
  first in `included` no longer ends the handshake or becomes the recorded identity. §4.6 step 2 and §6.5's response
  arm name `signature_verifies`.
- **§1.4, §5.4 — a path must not contain a control character** (U+0000–U+001F, U+007F), not only the null byte. The
  rules have one site, `path_rules_hold`, which `validate_absolute_path` calls first. **Peers:** `a\x01b` is
  `400 invalid_path` at admission and at a tree write.
- **§5.4, §6.5 — `canonicalize` normalizes first**, so `entity://{p}/x` is `/{p}/x`, and admission tests the
  normalized entry. `entity://{p}//x` and `entity:///x` are still `400 invalid_path`. **Admission does not test the
  first segment:** a concrete entry whose first segment is not a peer-id is `403 capability_denied` by scope.
- **§3.5, §3.3 — a write at a signature slot that cannot bind there is `400 signature_path_conflict`,** and binds
  nothing at any path: a different signer or target, a signature that does not verify, a non-signature, or a slot
  already holding a different signature that verifies at that slot. The occupant is judged at its slot. **Peers:**
  such a write is never relocated to the slot its signer derives.
- **§6.5 — ingestion of a carried signature refuses nothing.** A carried signature whose slot is held is not bound,
  and the operation proceeds.
- `ENTITY-NATIVE-TYPE-SYSTEM` 4.10: `system/tree/path` states the control-character rule.

### Changed — the fold is corrected where it contradicts itself (0.8.3.29)

`PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF`. With `ENTITY-NATIVE-TYPE-SYSTEM` 4.9,
`ENTITY-CBOR-ENCODING` 1.16 and the channel bindings `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13` and
`ENTITY-CHANNEL-PLAIN` 1.1. No design changes. Each item below is a place where `0.8.3.28` answered one input two ways,
or stated an answer it did not mean.

- **§6.8, §6.1, §6.2 — a compiled handler with a grant scope and no grant is `403 permission_denied` again.**
  Dispatch with no grant is only for a compiled handler whose `requested_scope` and `internal_scope` are each absent
  or empty. A grant that is present and fails a check is `403 permission_denied` for every handler. §6.2 states the
  grant scope without truthiness.
- **§5.2 — the refusal order is §6.5's, in full:** member types → address → structure → signature → the author's
  deadline → the chain → **resource admission** (`400 invalid_path`) → **handler resolution** (`404`) → scope →
  validity → revocation → the handler's grant → operation-existence → the `once` step → the handler.
- **§5.2 — member types is the EXECUTE's declared types in full.** It types `resource` down to each path, and
  `params` is an entity whose `content_hash` binds it (`400 invalid_request`; §1.8 and §3.4 change with it). It
  judges presence and the two stated minimums: **`targets: []` and `request_id: ""` are `400 invalid_request`**. It
  judges only the members §3.2 declares. A member an extension adds is the extension's to judge, never a core `400`.
- **§5.2, §5.5 — any verifying signature by the named signer suffices.** Other signatures over the same target,
  including ones naming that signer that do not verify, are ignored. This holds for the request's own signature,
  every single-signer chain link and every multi-signature constituent. **Senders and receivers:** a third party
  that adds a signature to `included` can no longer get an honest request denied.
- **§4.11, §6.5 — the receive boundary is judged cause by cause:** size → framing → depth → non-canonical ECF → the
  wrapper → the entity test → hash format → the root's binding → the `included` key bindings. **Within hash format,
  a malformed hash wins** over an unsupported one, so a frame gets one code whatever its map order.
- **§4.7 — a connect EXECUTE is typed at a new step 1a,** after pre-admission and before `501`. **It carries none of
  `author`, `capability`, `audience`, `expires_at` or `once: true`**: each is `400 invalid_request` at step 4, after
  `501` and `409`. **Senders:** §4.2a says a connect EXECUTE is sent with none of the four.
- **§6.5, §5.4 — resource admission covers `exclude` as well as `targets`:** an entry that breaks §1.4's path rules
  (a null byte, an empty segment) or canonicalizes to `NEVER_MATCH` is `400 invalid_path`. `CORE-TREE-PATH-FLEX-1`
  and §5.4 no longer allow admitting such a request. In §5.2, **`effective_targets` treats an unmatchable caller
  exclude as covering every target.**
- **§6.3 — a `get` with no `resource` is checked on its prefix** (the root, for the empty target) by row 1's
  algorithm. A denial is `403 capability_denied`.
- **§3.3 — a refusal that read no `request_id` carries the empty string.**
- **Wording, nothing changes for a peer that followed the design:** §5.2's `once` pseudocode and its grantee
  clause; §4.6 step 1's `declarations`; §3.1's no-author example; §3.3's 400 code list; §8.3 and §4.6 on `401`;
  §3.13 `parameters`, `suite` and the session record's lifetime; §1.6; §1.2's *Never allocated* status; §1.11;
  §1.12 P-1; §4.2; §4.10's MUSTs and `429 rate_limited`; §6.7; §9.1's pre-admission and connect rows.
  `ENTITY-NATIVE-TYPE-SYSTEM` 4.9 types `params` and `result` as `core/entity`, adds `budget_consumed`, and
  declares `system/bounds` with core §3.11's seven fields. `ENTITY-CBOR-ENCODING` 1.16 deletes the retired `nonce`
  from three examples. `ENTITY-CHANNEL-TLS13` 1.1 states exporter correctness as the requirement and allows a
  ClientHello offering early data to be refused or aborted. `ENTITY-CHANNEL-ECS` 1.1 and `ENTITY-CHANNEL-PLAIN` 1.1
  correct one sentence each.

### Fixed — every restatement the last two folds moved is re-read against its authority (0.8.3.28)

With `ENTITY-CBOR-ENCODING` 1.15. No new rule: each line now says what the section it cites says.

- **ECF §4.3's format table** splits `0x0A`–`0xEF` as `ENTITY-CORE-PROTOCOL` §1.2 does: `0x20`–`0x7E` are never
  allocated. **ECF §4.5** states §7.3's one-encoding rule for a varint.
- **§9.1's rows** gain what their sections now say: the responder's first frame is its `hello` (§4.11); a code the
  peer does not run is `unsupported_content_hash_format` at any width (§6.3); `unregister` removes no signature (§6.13); the
  pre-authentication bounds (e)–(h) (§4.10).

### Changed — a request carried by another is verified on its own, every response is signed, and the secure channel is a binding (0.8.3.27)

`PROPOSAL-POST-0.8.3.26-A-REQUEST-CARRIED-BY-ANOTHER-IS-VERIFIED-ON-ITS-OWN-AND-THE-CORE-KEEPS-NO-REQUEST-STATE`,
`PROPOSAL-POST-0.8.3.26-THE-SESSION-IS-A-CORE-CONTRACT-AND-THE-SECURE-CHANNEL-UNDER-IT-IS-A-BINDING` and
`PROPOSAL-POST-0.8.3.25-B-WHAT-THE-SESSION-FOLD-LEFT-OPEN`. With `ENTITY-CBOR-ENCODING` 1.14,
`ENTITY-NATIVE-TYPE-SYSTEM` 4.8, and three new channel binding documents under `specs/channels/`. **A wire break:**
a peer at this revision discards an unsigned response and refuses a session proof without `channel` and
`declarations`, so it does not interoperate with a peer at `0.8.3.26`.

- **§4.0, §4.0a — the secure channel is a contract, and each channel is a binding.** Core states what every
  binding provides and what a secure one adds; §4.0a registers `ecs` (the floor, every peer), `tls13` and `plain`,
  each in its own document: `specs/channels/ENTITY-CHANNEL-ECS.md`, `ENTITY-CHANNEL-TLS13.md`,
  `ENTITY-CHANNEL-PLAIN.md`. An address names its binding (`system/transport.channel`, absent meaning `ecs`);
  nothing is negotiated, and `plain` is never a default or a fallback.
- **§3.8, §4.6 — the session proof signs the binding it ran on and the declarations** (`channel`, `declarations`).
- **§4.2a — a session carries any request that verifies on its own.** `401 not_session_author` is retired. A
  request the channel cannot protect (carried, not its author's own session, or over a binding that is not secure)
  carries a signed `expires_at` and is refused `403 request_expired` after it; a carried request runs under its own
  capability only. A resend is a new request.
- **§4.2b — at-most-once, at the author's request:** `once`, declared by `once_max_ms`; `501 once_unsupported`,
  `409 duplicate_request_id`, `503 once_record_full`.
- **§3.3 — every response is signed and names the envelope it answers** (`request`, SHA-256 over the root's
  `content_hash` and the `included` keys; ECF §5.3). A response that fails either is discarded; a refusal with no
  `request` ends nothing; a response is never answered.
- **§3.1 — the wire wrapper is closed:** `root` and, only with entries, `included`; each entity map `type`, `data`,
  `content_hash`. **Senders:** an envelope with no `included` entries is written `{root}`, never
  `{root, included: {}}`.
- **§5.2 — one refusal order from the boundary to the handler:** member types, address, structure, signature, the
  author's deadline, the chain, scope, validity, revocation, operation-existence, then the `once` step.
- **§1.8 — one resolution-integrity mechanism:** every `included` key is bound at the receive boundary; a mis-keyed
  entry, referenced or not, is `400 hash_mismatch`.
- **§6.3 — a `content_hash` under a format the peer does not run is `400 unsupported_content_hash_format`** at any
  width; one that does not decode is `400 invalid_request`.
- **From the `0.8.3.26` close-out:** one authorization code list (§5.2a); `system/connection` lives as long as its
  session; exactly one session proof; `audience` required with `author`; `minted_under` replaces the mint rule's `parent`, and
  a presented capability carrying it is refused; a compiled own handler with an empty scope receives no grant;
  `session_layer` is in the core profile.
- **Also changed at this revision, listed here so a build against `0.8.3.26` can find them:**
  - §4.4, §6.2: a token minted under a dead policy entry carries `ttl_ms` and is no longer capped by the entry's
    `expires_at`.
  - §6.8, §6.1, §6.5: a compiled handler the peer installs with an empty grant scope and no grant is dispatched
    with no authority (was `403 permission_denied`). One with no body and no grant answers `501` (was `403`).
    `0.8.3.29` narrows this to an empty grant scope.
  - §4.0 *Close* (2): after sending `CLOSE`, a peer still delivers responses to its own requests.
  - §3.2, §4.2b item 8, §6.11: `request_id` is unique **and unpredictable**. A per-connection counter is not
    enough for `once`.
  - §3.13: `"udp"` is dropped from `protocol`.
  - §4.10 (g): the pre-establishment byte bound counts the binding's own exchange (for `tls13`, the certificate
    flight).
  - §4.7 row 2: an unimplemented connect operation before establishment ends the session with no frame (was
    `501` in any state). `501` is answered on an established session only.
  - §6.12: a response that fails §3.3's tests is discarded, and the request ends as `recv_timeout` if nothing
    valid arrives (was `502 protocol_error`). `protocol_error` remains only for a response §3.3 accepts that is
    malformed.

### Changed — a connection is one mutually authenticated, encrypted session, and every status is declared (0.8.3.26)

`PROPOSAL-POST-0.8.3.25-A-CONNECTION-IS-ONE-MUTUALLY-AUTHENTICATED-ENCRYPTED-SESSION-AND-EVERY-STATUS-IS-DECLARED`
(revision 15). With `ENTITY-CBOR-ENCODING` 1.13 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.7. **A wire break:** a peer
at this revision and one before cannot connect.

- **§1.12 — the threat model.** Six adversaries, ten security properties, what is not provided, and the rule
  that a specification relying on a property cites its row.
- **§4.0, §4.1, §4.6, §4.7 — every connection is a hybrid post-quantum Noise session**
  (`Noise_NNhfs_25519+MLKEM768_ChaChaPoly_SHA256`); nothing crosses in the clear. Each peer proves its key
  over the session's handshake hash, the responder first; one round trip to an authenticated session. The
  nonce, `invalid_nonce`, `connection_sequence_error`, leg 3 and `hello` as an exchange are removed;
  `encryption` and `compression` are removed from negotiation.
- **§4.2a — a session carries only frames its peer authored** (`401 not_session_author`); **§3.2 — a request
  names its `audience`.** The session is symmetric; which end dialed confers no authority.
- **§4.4 — `connect:renew`** delivers the granter's current grant on a live session; a handshake mint's
  lifetime is its policy entry's.
- **§5.1 — revocation is checked at every link**, and markers are the only revocation authority;
  `supports_revocation` is removed.
- **§5.5 — one validity predicate** on the verifier's clock with a declared skew; `403 capability_expired`
  and `403 capability_not_yet_valid` are their own codes; a delegate cannot choose its own lifetime.
- **§2.10, §5.6, §5.7 — a restriction a verifier does not understand denies.** Handlers declare
  `constraint_keys`.
- **§6.2 — what a peer mints because a caller asked is bounded by the caller's token** in scope, time and
  revocation; **no handler receives a grant it did not declare** (the default self-grant is deleted); an
  expired configured entry still suppresses `default`; `unregister` never removes a marker or a signature;
  `revoke` writes only the marker and is refused `403 capability_denied`.
- **§6.5 — carrying persists nothing;** a signature binds only after it verifies.
- **§7.3 — an identity key signs only what its holder decided;** one encoding per varint.
- **§3.3 — the status table is complete:** 202, 303, 413, 502 and 507 gain rows.
- **§9.5 — the core type floor is 54 types** (`system/protocol/connect/session-proof`).

### Fixed — the address is read before the signature in every state, and an identity key is always the floor (0.8.3.25)

`PROPOSAL-POST-0.8.3.24-THE-ADDRESS-IS-READ-BEFORE-THE-SIGNATURE-IN-EVERY-STATE-AND-AN-IDENTITY-KEY-IS-ALWAYS-THE-FLOOR`
(revision 2). With `ENTITY-CBOR-ENCODING` 1.12.

- **§6.5, §4.7, §4.2, §5.2a — the address precedes `verify_request` in every connection state `[MUST]`.**
  Canonicalization, `validate_absolute_path` (`400 invalid_path`) and the local-peer test
  (`400 invalid_request`) form one gate above the connection-state fork, so a request that fails both the
  address and verification is `400`, never `401` or `403`. Canonicalization computes the dispatch path and
  does not rewrite the hashed URI. Every citation of the step by number now names the address gate.
- **§4.7 — the pre-establishment invalid-path row is evaluated after canonicalization**, so a relative
  own-namespace request before the handshake is `401`.
- **§6.2, §6.9a.1 — a policy hex `peer_pattern` is the floor identity hash `[MUST]`**: `00` followed by 64
  lowercase hex characters on every home, because the identity entity is authored under ECFv1-SHA-256
  unconditionally (§4.5a item 1a). `configure` classifies a `peer_pattern` in one stated order, so one value
  has one code. §6.9a.1's quorum/controller paragraph is marked informative.
- **§4.7 — the initiator refuses a response `hello` whose `peer_id` is not a canonical peer-id `[MUST]`.**
- **§1.5, §5.2, §9.1 — peer-id form is a function of the protocol's tables, never of local support.** An
  unsupported `key_type` is refused where the identity must be verified (a `peer_id` field at `hello` or
  `authenticate`); in a `peers` value, a policy `peer_pattern` or a path segment, a declared-form `0xFE` id
  is a peer-id on every peer.
- **§1.2, §4.7 step 4 — a wrong-length `peer_id` decodes**, and at `hello` is step 7's
  `400 unsupported_key_type`. `400 invalid_request` is kept for a `peer_id` that `decode_peer_id` cannot
  decode.
- **§3.3 — 401, 409, 429 and 503 name a default `code`**: `authentication_failed`, `conflict`,
  `rate_limited`, `service_unavailable`. The 409 row glosses `path_exists`.
- **§4.7, ECF §3.5, §9.2 — the not-well-formed list is RFC 8949 §3's, illustrated**; it now names
  additional-information 31 on major types 0, 1 and 6 and a stray break. Core §4.7 points to ECF §9.2
  instead of restating it.
- Editorial: `declared_digest_length` is defined in §5.2; §1.8 item 1 says whether an `included` entry is
  referenced is a fact about the receiver; three citations of the subject rule now name §5.4.

### Fixed — a grant the verifier cannot read grants nothing, and the path guard reads the declared form (0.8.3.24)

`PROPOSAL-POST-0.8.3.23-AN-UNREADABLE-SCOPE-SATISFIES-NOTHING-IN-ANY-DIMENSION-AND-THE-PATH-GUARD-READS-THE-DECLARED-FORM`
(revision 2). With `ENTITY-CBOR-ENCODING` 1.11.

- **§3.6, §5.2, §5.6, §6.3 — grant readability `[MUST]`.** `grant_readable` replaces `peers_scope_readable`
  and is checked before any dimension at `check_permission`, `check_grant_covers`, `check_path_permission`
  (and so every listing) and `grant_subset`. An unreadable grant satisfies nothing, in every dimension and
  either position. A **missing** `handlers`, `resources` or `operations` is unreadable. It had been read as
  an empty scope, which fails open on a request carrying no resource. A present `null` on an optional field
  is absent. A non-map `constraints`/`allowances` makes the grant unreadable. Attenuation is per grant pair.
- **§3.6 — at mint**, a request whose `grants` is not an array or carries an unreadable grant is
  `400 invalid_request`, before the subset bound; a grant whose only defect is a non-canonical `peers`
  value is `400 unsupported_key_type`.
- **§1.5, §5.2, §5.4 — the declared form.** `in_declared_form` checks the digest length as well as the
  `hash_type`. The `0.8.3.21` path guard fires only for a key type with a declared form in §1.5's table, so a
  path rooted at an undeclared key type stays addressable. "Allocated" means non-Reserved in the seed table.
- **§4.7 — the initiator checks the response `hello`** against §3.8 and closes on a failure.
- **§4.7, §6.5 — an invalid path before establishment is `400 invalid_path`**, ahead of the foreign-namespace
  and `401` rows. §6.5 now draws the connection-state gate (§4.2's `401`, unchanged since 0.8.1) and the
  established-path `invalid_path` arm.
- **§4.7, §4.11, ECF §3.5, §9.2 — the `invalid_request` / `non_canonical_ecf` line is RFC 8949
  well-formedness.** Duplicate keys, invalid UTF-8, `undefined` and unassigned simple values are
  `non_canonical_ecf`. `undefined` is not an ECF value.
- **§4.10(d), ECF §10.2 — received nesting depth `[MUST]`**: a finite declared bound, enforced at or before
  every walk of the received bytes, refused `400 invalid_request`. Recommended default 64.
- **§6.2 — `configure` refuses a `peer_pattern`** that is none of the three forms (`400 invalid_request`,
  including a hex string not of the active format's length) and a non-canonical Base58 form
  (`400 unsupported_key_type`). No other code is defined for these refusals.
- Editorial: §3.6's id-scope prohibitions do not describe §5.4's path matcher.

### Fixed — a tag is not ECF at any position, and the admission side was already a MUST (0.8.3.23)

`PROPOSAL-A-TAG-IS-NOT-ECF-AT-ANY-POSITION-AND-THE-ADMISSION-SIDE-WAS-ALREADY-A-MUST`.

- `ENTITY-CBOR-ENCODING` 1.10 (§6.3, §9.2): a CBOR tag in the envelope, an entity wrapper, or wrapping
  the whole frame is refused `400 non_canonical_ecf`, as one in `data` is. §6.3 had said only "rejected
  by ordinary decoder validation", with no code.
- §4.7 tag member and §4.11 cause row: the scope is the whole frame.
- §5.2a corollary: `non_canonical_ecf` is the class, not "tag-policy violations".
- §9 `CORE-PREADMISSION-REFUSAL-1` (a1): "un-parseable **or non-canonical** → `invalid_request`" contradicted
  §4.11 since 0.8.2.26; non-canonical contents are `non_canonical_ecf`.
- No new admission rule: non-canonical `data` (a non-minimal integer, an indefinite length, keys out of
  order) has been refused `400 non_canonical_ecf` since 0.8.2.27. A check asserting `200` on it is withdrawn.

### Fixed — the `hello` declares what it requires, and a `ping` nobody implements is not 409 (0.8.3.22)

`PROPOSAL-THE-HELLO-DECLARES-WHAT-IT-REQUIRES-AND-A-PING-NOBODY-IMPLEMENTS-IS-NOT-409`.

- **§4.7 step 4:** §3.8's declarations define membership; the list is illustrative; the connect handler
  owes the step at every §2.11 level. `timestamp` absent or not an unsigned integer is named.
- **§4.6:** `hello.timestamp` is required; its value is informational — a responder MUST NOT refuse a
  `hello` for it, including for clock skew.
- **§4.7 half-open:** `409` is for a responder that implements `ping`; one that does not answers `501` at
  step 2. A build-state sentence is removed.

### Changed — one key, one peer-id: the second spelling is not a peer-id (0.8.3.21)

`PROPOSAL-ONE-KEY-ONE-PEER-ID-AND-THE-SECOND-SPELLING-IS-NOT-A-PEER-ID`. **Breaking.**

- **§1.5: the wire-acceptance carve-out is removed `[MUST]`.** For each `key_type` the canonical
  `hash_type` is the only one a peer-id may carry; any other — the SHA-256 form of an Ed25519 key — is not
  a peer-id, is never constructed, and is refused: `400 unsupported_key_type` in a `peer_id` field or a
  `peers` value, `400 invalid_path` as a path's first segment. The correlation prohibition and the
  multi-form scope note it required are removed with it.
- **§3.6: two rules replace four.** At mint, a `peers` value that is not `*` or a peer-id is refused. At
  comparison, matching is literal; a grant whose `peers` scope holds an unreadable value satisfies no
  dispatch, in either scope position, and a target that is not a peer-id satisfies no grant.
  `pending-canonicalization` and lazy canonicalization are gone.
- **§5.2: `canonical_peer_id` and `resolve_peer_scope` are replaced by `is_canonical_peer_id` and
  `peers_scope_readable`.** `recorded_public_key`, which `canonical_peer_id` called and nothing defined,
  is gone with them. `decode_peer_id`, called since 0.8.2.29, is defined (§7.4).
- **§4.6 step 3 / §4.7 step 7:** a non-canonical `peer_id` is a key-type refusal before the binding
  step; `identity_mismatch` means different key material only.
- **§5.4 `validate_absolute_path`** refuses a first segment that decodes as a peer-id in another form.
- `ENTITY-NATIVE-TYPE-SYSTEM` 4.6: absolute-path validation names the one-form rule; the minimum length
  is an Ed25519 identity-form peer-id.
- ECF corpus: `peer_id.1`/`.2` encode the removed form and are marked known-divergent; re-key owed.

### Fixed — the `peers` match canonicalizes the target, not only the grant (0.8.3.20)

`PROPOSAL-THE-PEERS-MATCH-CANONICALIZES-ONE-OPERAND-AND-THE-COMMENT-ABOVE-IT-SAYS-BOTH`.

- **§5.2 `check_permission` and `check_grant_covers` canonicalize the target peer before the `peers` match
  `[MUST]`.** §3.6 rule 4 already required both operands. The pseudocode resolved only the grant, so an
  `exclude` of a peer did not exclude a dispatch addressed to that peer's SHA-256 form.
- **`canonical_peer_id` is defined** (§5.2). A public key is on hand when this peer recorded it, or when an
  identity-form value of the scope under evaluation embeds it.
- **A target that cannot be canonicalized does not satisfy the grant** (§3.6 rule 4). §3.6 rule 2 no
  longer says the target is already canonical.

### Fixed — `check_grant_covers` denies on a null capability, as `check_path_permission` already did (0.8.3.19)

`PROPOSAL-THE-HANDLERS-OWN-GRANT-HAS-A-CODE-AND-A-HANDLER-WITH-NO-BODY-IS-NOT-IMPLEMENTED` revision 4.

- **§5.2 `check_grant_covers` returns `DENY` on a null or undecodable capability.** `0.8.3.17` guarded
  `check_path_permission` and left this sibling, which extensions call with a capability that may be absent.
  An extension's pre-flight check now fails closed on it, as every row-1 check already did.

### Fixed — an envelope's own signature is not ingested (0.8.3.18)

`PROPOSAL-THE-REQUEST-SIGNS-ITSELF-AND-INGESTION-BOUND-IT-FOREVER`.

- **§6.5 ingestion skips a signature whose `target` is the envelope's root entity `[MUST]`**, in the content
  store and the tree alike. `verify_request` reads it from `included`, nothing dereferences the binding, and
  persisting one per request is the per-request growth §4.10(b) forbids. Every other signature in `included`
  is still bound.

### Fixed — the homes 0.8.3.13 left stale, what a caller observes at Level 2, and a null authority denies (0.8.3.17)

`PROPOSAL-THE-HANDLERS-OWN-GRANT-HAS-A-CODE-AND-A-HANDLER-WITH-NO-BODY-IS-NOT-IMPLEMENTED` revision 3.

- §6.6 item 2 names both codes: `permission_denied` for the handler's own grant, and `capability_denied` for the
  caller. §6.5's "below" now reads "above".
- **Level-2 observation property `[MUST]`:** for a path the caller has no authority over, the response depends
  only on the caller's capability and the handler's state, never on the path's existence or content.
- **`check_path_permission` denies on a null or undecodable authority.** Every row-1 site fails closed on it.

### Fixed — an address is what the protocol dispatches on, and a `peer_id`'s `hash_type` has one code (0.8.3.16)

`PROPOSAL-A-RESERVED-CODE-IS-HELD-NOT-ALLOCATED` revision 3.

- **An address is a value the protocol dispatches on or dereferences.** A reserved code is never emitted
  anywhere. It is refused where the receiver dispatches on it, and an opaque hash in application `data` is
  refused only when something resolves it.
- **A `peer_id` with an unallocated or unimplemented `hash_type` is `400 unsupported_key_type`**, ordered with
  the key types. `invalid_request` is kept for a `peer_id` that does not decode.

### Fixed — the downgrade guard needs both peers' signatures, and the transcript is the two hellos' hashes (0.8.3.15)

`PROPOSAL-A-NEGOTIATED-VALUE-THAT-BEARS-ON-SECURITY-IS-SIGNED-BEFORE-IT-IS-SPECIFIED` revision 3.

- **"The initiator's signature alone covers both directions" is withdrawn.** It lets only the responder detect
  an alteration. A future security-bearing negotiated field MUST also carry the responder's signature over the
  transcript to the initiator.
- **The transcript is the content hashes of the two `hello` entities**, as sent and as received, not a field
  list. Hashes are deterministic about defaults, unknown fields and scope.

### Fixed — the connect refusal order is total, and connect is pre-authorized in every state (0.8.3.14)

`PROPOSAL-A-HANDSHAKE-REFUSES-IN-THE-ORDER-IT-CAN-KNOW-AND-THE-PROTOCOL-IS-READ-FIRST` revision 3.

- **§4.7 step 1 excludes §4.11's proof-of-possession row.** `authenticate` runs pre-admission · operation ·
  state · structure, then §4.6 steps 0–3 in §4.6's order. A strict peer's non-canonical-form refusal is
  ordered with the key types.
- **Connect is pre-authorized in every connection state** in §6.5's dispatch chart, as §4.2 already says. On
  an established connection a second `hello` is `409 connection_already_established`, a second
  `authenticate` is `401 invalid_nonce`, and an implemented keepalive is served. A second `hello` on a
  connection that is not established is `409 connection_sequence_error`.
- **An admitted `authenticate` consumes the live nonce, whether it is accepted or refused `[MUST]`.** A nonce
  does not expire by time.
- **An absent `nonce` field is `400 invalid_request`** (structure). `invalid_nonce` is a mismatch, or no live
  issued nonce.
- **Both legs of `hello` are authored under ECFv1-SHA-256 (`0x00`) `[MUST]`.** A supported non-floor `hello`
  is `400 invalid_request`.
- Step 4's *"step 5 or 6"* now reads 6 or 7. §9.1's handler-grant row excepts the pre-authorized connect path.
  The §9.1 restatement rows are updated.

### Fixed — the handler-grant refusal is ordered after the caller check, and the 403 row says what it is (0.8.3.13)

Completes 0.8.3.6/0.8.3.7 (`PROPOSAL-THE-HANDLERS-OWN-GRANT-HAS-A-CODE-AND-A-HANDLER-WITH-NO-BODY-IS-NOT-IMPLEMENTED`
revision 2).

- **The handler grant is validated after `check_permission` and before the handler step `[MUST]`**
  (§6.5). Validating it first gives a caller with no authority an oracle over the operator's grant
  state. A handler with neither a valid grant nor a runnable body answers `403 permission_denied`.
- §3.3's 403 row lists the §5.2 DENY codes, then `permission_denied` outside that set; the line between
  `capability_denied` and `permission_denied` is **whether a coverage check ran**, not whose remedy it
  is.
- §6.1 names the checks the no-body `501` follows; §9.1's handler-grant row states the order and that it
  reaches language-native handlers.

- **Can break an existing implementation:** one that validates the handler grant before
  `check_permission`, or that dispatches a language-native handler with no grant (already forbidden by
  §6.8).

### Fixed — a reserved code is refused in an address, not in an offer list; three homes agree (0.8.3.12)

Completes 0.8.3.8 (`PROPOSAL-A-RESERVED-CODE-IS-HELD-NOT-ALLOCATED` revision 2).

- §1.2: what is emitted and refused is a **code in an address** (hash, key, `peer_id`). A reserved
  identifier in a received hello's `hash_formats` / `key_types` does not intersect and is not a
  refusal; advertising one is forbidden. Serialising a code is not emitting it.
- §1.5: `0xFE`'s status is **Experimental**, one of the five §1.2 defines.
- `ENTITY-CBOR-ENCODING` 1.9 (§4): the encoder's registry-blind construction path is a codec property;
  minting or transmitting under a reserved code is §1.2's. *"and forward"* removed.
- `ENTITY-NATIVE-TYPE-SYSTEM` 4.5 (§4.5): the size table names §1.2 as the authority for what may be
  emitted.

- **Can break an existing implementation:** a peer whose hash construction mints a reserved code on
  request.

### Fixed — the downgrade guard binds the negotiation transcript, not the value selected (0.8.3.11)

Corrects 0.8.3.9. Binding the *selected* value cannot detect a stripped list: both peers honestly
select the weak value and both sign it. A future security-bearing negotiated field now waits on the
**transcript** — both hellos' negotiated fields, as each peer sent and received them — being bound into
each peer's §4.6 signature. `hash_formats` is stated to be outside the rule, with the reason. No
implementation changes.

### Changed — the connect refusal order is total, and an unimplemented connect operation is 501 (0.8.3.10)

Corrects 0.8.3.5 (`PROPOSAL-A-HANDSHAKE-REFUSES-IN-THE-ORDER-IT-CAN-KNOW-AND-THE-PROTOCOL-IS-READ-FIRST`
revision 2).

- **`hash_formats` before key types** (§4.7). 0.8.3.5 left the two unordered, which lets two conformant
  responders answer one hello with different codes. The key type a hello's `peer_id` encodes is a
  key-type fact and is evaluated with `key_types`, after `hash_formats`.
- **An `authenticate` on a connection with no live issued nonce is `401 invalid_nonce` before §4.6
  step 0** — a state refusal, whatever key type it carries. §4.6's step order and §4.7 had given this
  input two answers. A nonce mismatch keeps its place after step 0.
- **A well-formed connect operation the responder does not implement is `501 unsupported_operation`**
  (§4.7 row, refusal-order step 2, §9.1), as §4.2 has said since 0.8.2.30. `400 invalid_request`
  remains the code for an operation name that is absent or not a text string.
- §4.7's step 1 places `unsupported_content_hash_format` (pre-admission: a hash cannot be checked in a
  format the responder cannot compute); step 4 names the structure class rather than one member.
- Every citation of a §4.7 row by number named the wrong row; they now name the row by its code.

- **Can break an existing implementation:** a peer that checks the `peer_id`'s key type before
  `hash_formats`, that answers `400` to an unimplemented connect operation, or that runs the key-type
  gate before the nonce state on `authenticate`.

### Added — a negotiated value that bears on security is signed before it is specified (0.8.3.9)

§4.5: the `authenticate` signature covers none of the negotiated values, which is harmless only while
none bears on confidentiality or integrity. A future field that does — frame encryption first among
them — MUST be bound into the §4.6 signature before it is specified. No implementation changes today.
§9.3's two new MAY rows (0.8.3.8) now name §1.2 as their home.

### Changed — a reserved format or key-type code is held, not allocated (0.8.3.8)

The `Status` column of §1.2's `content_hash_format` table and §1.5's `key_type` table now has stated
force: Production MUST be supported; Validated and Allocated MAY be; a **Reserved** code MUST NOT be
emitted and MUST be refused with the table's unsupported code; the Experimental range is
deployment-local. §9.3's MAY list is the Validated and Allocated rows. §8.1/§8.2 say Production.

- **Can break an existing implementation:** a peer that accepted a reserved code (for example
  `0x02`, SHA-512) now refuses it.

### Fixed — the authorization-path code set says what `permission_denied` is not (0.8.3.7)

No rule changes. §3.3's authorization-path discipline closes the set of codes for a §5.2 DENY of the caller; it now says `permission_denied`, defined at 0.8.3.6 for the handler's own grant, is not on that path and not a member of that set.

### Changed — the handler's own grant has a defined code, and a handler with no body is not implemented (0.8.3.6)

- **`403 permission_denied` is defined** (§3.3) for one failure: the executing handler's own grant is
  missing or fails §6.8 validation. §6.1 and §6.8 required it and §3.3 never listed it. It is not a
  spelling of `capability_denied`, which names the caller's capability.
- **A handler that resolves with no runnable body answers `501 unsupported_operation`** (§6.1) — no
  bound native body, an `expression_path` naming no entity, or an expression the peer cannot evaluate.
  Never `404`.
- **Can break an existing implementation:** a peer answering `404`, or a minted code, for a resolved
  handler with no body. The extension specifications' compute install refusal for an uncovered caller
  moves from `permission_denied` to `capability_denied` in the same change.

### Changed — a connect input that fails two rows is refused by the first it can know (0.8.3.5)

§4.7 fixed the code for each handshake failure and was silent on an input failing two. It now
orders them: pre-admission, unknown operation, connection state, hello structure, `protocols`, then
the remaining negotiation fields with no order between them. An operation refused by connection state
has its parameters not evaluated; every other hello field is evaluated only once a protocol version is
shared. `authenticate` keeps its landed `401 invalid_nonce` for every out-of-state arrival.

- **Can break an existing implementation:** a hello with a disjoint `protocols` set **and** an
  unsupported `peer_id` key type is now `400 incompatible_protocol`, not `400 unsupported_key_type`.
  Single-failure inputs are unchanged.

### Fixed — five restatements now agree with the rules they restate (0.8.3.4)

No rule changes. Three places still said `register`'s install path is read from
`EXECUTE.resource.targets[0]`; §6.2 and the subject rule require
`effective_targets(EXECUTE.resource, local_peer_id)[0]`, and the three now say so. §3.6's schema
comments said both scope types are matched by §5.4 `matches_pattern`; `id-scope` is matched literally
under its own grammar, as the paragraph below the schema already states.

### Added — the execution-context name for the serve bound (0.8.3.3)

§6.3 names the value `serve_bound` returns for the executing handler `ctx.serve_bound`, the name the
extension specifications' pseudocode uses for it. No rule changes.

### Changed — the caller-path ceiling is the handler's declared reach, and its own grant is the default (0.8.3.2)

A handler has two scopes in its manifest, built against opposite failures: `internal_scope`, the
authority it spends **for itself**, which becomes its grant; and `max_scope`, how far a caller may
**direct** it. `0.8.2.24` made the handler's own grant the ceiling on every access it makes for a
caller. For a handler whose own work is small but which serves callers broadly — an expression
evaluator, a transaction or revision service — that left two defective choices: an own grant wide
enough to serve, which the handler then spends with no caller involved; or a narrow one, under which
it refused everything it exists to do.

- **The ceiling is the serve bound** (§6.3 `serve_bound`): `max_scope` when declared, **the handler's
  own grant when not**. It is never absent, and a handler that forgets to declare a wider reach is
  refused rather than widened.
- **A handler whose caller-serving reach exceeds its own grant MUST declare `max_scope`.** A bound is
  never an authority: it only narrows the caller's capability, and confers nothing on its own.
- **A standing capability a principal armed** — an installation grant, a continuation's
  `dispatch_capability` — is the caller half of the check, exactly as a live caller's is; a propagated
  capability never is.
- §6.1's entity-native paragraph no longer describes checking the caller's capability as voluntary.
- The `system/handler` `max_scope` field's description changes accordingly in both specifications
  (`ENTITY-NATIVE-TYPE-SYSTEM` 4.4).

**Can break a caller:** no. Relative to `0.8.3.1` this is more permissive where a handler declares a
reach, and identical where it does not.

### Fixed — the caller-path check takes two authorities, and the algorithm took one (0.8.3.1)

§6.8's authority table requires that a handler touching a path **in service of a caller's request**
pass **both** the caller's verified capability **and** its own grant, which acts as a ceiling. The
check that carries this out, §6.3's `check_path_permission`, evaluates **one** authority, and the
listing filter built on it made a single call. The prose required a conjunction and the algorithm
under it implemented half of it.

- **New: `check_caller_path` (§6.3)** — the two calls, in one named function, with the same handler
  frame on both. Row 1's verdict is this function's; a peer may reach it by another mechanism, such
  as a view tree scoped to the intersection, if the verdict is identical.
- **`filter_listing` takes both authorities** and calls it.
- **Eight single-authority statements corrected** — §5.4's two-level model, §6.3's pagination
  sentence, §6.7's view-tree note, §6.8's write-authorization bullet (which also still carried the
  *who named the path* discriminator corrected in `0.8.2.22`), and two §9.1 rows.
- **§6.8 states why the ceiling matters beyond the rule itself:** with it, an access filed in the
  wrong row can only be refused; without it, the documented *who initiated the chain* misreading
  becomes a confused-deputy escalation.
- **A caller exclude binds a pattern's expansion (§5.2).** Where a handler expands a pattern or
  prefix subject into paths, a path the request's own `resource.exclude` covers is not acted on.

**Can break a caller:** a peer whose caller-path checks omit the ceiling now refuses accesses it
allowed. That was already non-conformant under `0.8.2.24`.

### Fixed — three algorithms read a `peer_id` field the `system/peer` type does not have (0.8.3.1)

`system/peer` is `{public_key, key_type}`; its `peer_id` is derived (§1.5, §7.4). §5.5's two root
checks and §6.5's signature binding read it as a field. **New: `peer_id_of` (§7.4)**, called at all
three; an unallocated `key_type` yields no `peer_id` and each site treats that as an unresolvable
entity. The §9.1 ingestion row now names the binding path and requires its check to cover a
non-Ed25519 signer, because a derivation narrower than the peer's key-type table does not error — it
binds the signature where no lookup finds it. **No behaviour change for a peer that already derives.**

## [0.8.3] — 2026-09-22

**Three documents, three version lines.** Each specification's `**Version**:` header is a claim
about *that document's* content and moves when that document's obligations do.
`ENTITY-CORE-PROTOCOL` carries this repository's release number; `ENTITY-CBOR-ENCODING` (`1.x`) and
`ENTITY-NATIVE-TYPE-SYSTEM` (`4.x`) are on independent ladders and have never tracked it. Read each
header rather than inferring one from another.

**Why the entries below carry a fourth component.** Development between releases runs under a
trailing component on `ENTITY-CORE-PROTOCOL`'s version — `0.8.2.1`, `0.8.2.2`, and so on — whose
only job is to tell implementers that core text moved without inventing a release number between
releases. Each is a landed fold. **The component is stripped when a release is cut**, the same way
`0.8.0.x` was stripped at `0.8.2`; the per-revision marks stay in these notes because
implementations cite them.

**The public surface these notes are measured against** is the normative text of the three
specifications in `specs/` and the conformance corpora in `specs/test-vectors/`. **The locked wire
core is untouched** — no renumber, no new opcode ([ADR-0002]). Several refusal *codes* are newly
declared in the status vocabulary, which is the point of the entries that do it: the rule already
existed and the code it named appeared nowhere a reader would look. Everything below is a rule
stated where the specification had nowhere for it to live, a rule corrected against a neighbouring
section that contradicted it, or a rule withdrawn.

### Changed in ways that can break an existing caller

**A peer conformant to the last published text can be non-conformant under this one.** Six items,
each a thing an implementation must now do differently; the sections further down carry the full
reasoning and the section numbers. The ordering rule and the authority intersection are the two
that change an answer already on the wire.

- **`501 unsupported_operation` is reachable only after the permission check passes.** A request
  that is both unauthorized and unimplemented now answers **`403`**, not `501`. A peer that tests
  operation-existence first must reorder the two — and until it does, its `501`-versus-`403`
  responses are a two-valued oracle that lets any caller holding *any* grant on a path enumerate
  that handler's whole operation set. The order was drawn in the dispatch chain and asserted in a
  parenthesis, and stated as an obligation in neither; an implementation was measured on the other
  reading. *(0.8.2.30)*
- **A path derived inside a caller's request is authorized by an intersection.** The caller's
  verified capability **and** the executing handler's own grant must **both** pass — derivation is
  not the discriminator; serving a live caller's request is. The conformance floor published the
  handler grant alone as the authority for eight revisions, so a peer built from that list grants
  strictly more than it should: a narrow caller can reach anywhere the tree handler can, and the
  listing filter is vacuous. *(0.8.2.22, swept through the floor at 0.8.2.31)*
- **An unmatchable scope pattern is fail-closed on both sides.** A capability carrying one is
  **invalid** at mint, delegate and verify, and an unmatchable `exclude` excludes **everything**.
  Previously an exclusion that matched nothing silently produced a grant wider than written, with
  no error anywhere. Capabilities that used to verify are now refused. *(0.8.2.21, ordered at
  0.8.2.22)*
- **An inbound request naming another peer's namespace is `400 invalid_request`.** The refusal
  itself is unchanged and always was `400`; what changed is that the `404 handler_not_found` row —
  the only code the specification previously explained at the point an implementer reads — now
  says so explicitly. A peer answering `404` here was never conformant and is now measurably
  non-conformant. *(0.8.2.2)*
- **Preserving content a peer did not model went `SHOULD` → `MUST`**, at the section that declares
  itself the canonical home of the entity-fidelity contract, and at the two unknown-format-code
  lines that are the same rule one noun over. It had said `SHOULD` while three other homes said
  `MUST`, so the conformance floor stated one rule at two strengths at once. Stripping an
  unmodelled field republishes a different content hash for the same entity, which is a
  correctness claim about the network and does not belong under a `SHOULD`. A peer that took the
  `SHOULD` literally is now non-conformant; a peer that implemented what the text meant is
  unaffected. **Deliberately authoring a derived entity is still not a fidelity violation** — the
  section now carries the frame that separates relaying and re-encoding from transforming.
  *(0.8.2.10)*
- **The ECF conformance corpus is de-versioned.** `conformance-vectors-v1.{cbor,diag}` are now
  `conformance-vectors.{cbor,diag}`. **No vector value changed** — the `.cbor` is byte-identical,
  `sha256:9695b1f1d939cfdfdd4297f8ad32122d424b1ec180cfae74c92d509d88f7c6dc`, 71 vectors, measured
  on both sides — but anything pinning the corpus **by filename** stops resolving. Verify a
  vendored copy by digest; a filename mismatch makes a vendor check report *could not look*, which
  is indistinguishable from a pass. The corpus changelog beside the vectors carries both artifacts'
  digests.

**Also withdrawn from the published tree**, each with its own section below:
`ENTITY-CORE-MACHINE-SPEC` (retired — it was a derived restatement and had drifted from the specs
it restated), and the two authoring standards `SPECIFICATION-FORMAT` and
`STYLE-NAMING-CONVENTIONS`, which are now single-homed in `entity-system-architecture` where they
are written. If you hold a link to any of the three, `.release-removals` says where it went.

### Fixed — the conformance floor's restating rows did not name their authorities (0.8.2.32)

`0.8.2.31` added to §9.1 the rule that **a row here that restates a rule stated elsewhere names that
section as its normative home** `[MUST]`, and then applied it only to the two rows it was
investigating. This is the sweep of the rest: **26 rows edited — 25 in §9.1 and one in §1.11 Boundary
Conformance**, which is a second normative floor. Every named home was confirmed by opening the cited
section.

**No rule changes.** The rows keep saying what they said; what they gain is a resolvable authority, so
the next time one drifts from its source the drift is visible from the copy.

The sharpest instance is a pair whose authorities point in **opposite** directions, while both rows
cited both sections and named neither:

- **`501`** — §6.2 declares itself the restatement and **§3.3** the authority.
- **`404`** — §3.3 declares itself the restatement and **§6.2** the authority.

A reader of the floor could not tell which way either pointed.

Two rows were examined and ruled **not** restatements: the `0.8.2.13` `system/*` withdrawal, whose
only home is that list, and §9.2's `SHOULD` row, which is outside the rule's scope. Whether a floor
row restates a rule or **is** its sole statement is decided by opening the cited section, never by the
row's shape — one candidate inverted on reading, because §6.3's listing-filter *pseudocode* is marked
Informative while the normative paragraph above it is the home.

### Fixed — the conformance floor published the authority rule `0.8.2.22` corrected (0.8.2.31)

§9.1's authority-selection row read *"selected by who named the path … handler-derived → the executing
handler's own grant … the propagated `caller_capability` is never the authority for a derived path."*
**§6.8 corrected that exact discriminator at `0.8.2.22`** — *derivation is not the discriminator* —
and requires the caller's capability **and** the handler grant to **both** pass for a path derived
within the caller's request.

**A peer built to the floor row flattens that intersection.** That makes the §6.3 listing filter
vacuous and lets a narrow caller merge anywhere the tree handler can reach: the hole `0.8.2.22`
closed, still published positively for eight revisions, in the MUST-implement list an implementer
builds from.

A second row was stale in the milder direction — the unmatchable-exclude row carried `0.8.2.21`'s
deny without `0.8.2.22`'s bound.

§9.1 now carries a standing `[MUST]`: **a row that restates a rule stated elsewhere names that section
as its normative home.** Its swept application is `0.8.2.32`.

> A section-granularity check does not find this class. Measured across 21 revisions, §9 already cites
> every section that gained a stamped MUST — so a row can cite §6.8 for one obligation while a second
> obligation in the same section is ungated, and the citation makes both look covered.

### Changed — `501` is reachable only after the permission check, and `ping` is an example (0.8.2.30)

**`501 unsupported_operation` is emitted only after `check_permission` passes.** A request that is
both unauthorized and unimplemented is **`403`**. Three homes already drew the order this way —
§6.5's chain, §6.7's assertion, §3.3's code row — and §6.2's *"the caller's authority is irrelevant"*
was the outlier: it was generalized at `0.8.2.6` to fix a **code** defect, and was then readable as an
ordering claim.

**The ordering is a confidentiality property, not a preference.** Testing operation-existence first
makes the response a two-valued oracle over a handler's manifest for any caller holding any grant on
that path, so the operation set becomes enumerable without authorization for it. §6.7 names that
expansion and refutes it **on the strength of this ordering** — a peer that reverses the two re-opens
the leak while every other rule still reads as satisfied. **At least one implementation changes.**

⚠ **A check driving the `501` row MUST use a grant that covers the probed operation**, or it measures
the ordering instead of the row.

**`ping` is an EXAMPLE.** Core defines no ping operation — no params type, no result type, no manifest
entry, no floor row, no code row — and `EXTENSION-NETWORK` is its sole owner; §4.2's `MUST` is
conditional on implementing it. A peer that does not implement it refuses correctly, and the
conformant code for that refusal is **`501`**, not `400 invalid_request`.

§4.7's half-open row keeps its `409` and loses its premise. It justified the status with *"the
pre-authorized-connect exception is scoped to an established connection"*, contradicting §4.2's *"in
any connection state"* at the same level. The `409` is right and the premise was not — **being
pre-authorized is not being in-order** — and the premise is the half a reader carries to the next
case.

### Fixed — the `system/peer` identity entity had eight homes and the last sweep took two (0.8.2.29)

`0.8.2.15` corrected the `system/peer` hashable basis at §4.5a item 1a and §4.6's pseudocode — the two
homes its proposal named — and **six further sites across two documents kept the retired shape**,
declaring three distinct shapes for one entity, including a `{peer_id}` form at §3.13 that no section
ever specified. The worst site is §4.4's block labelled **Normative wire example**: it shares none of
the rule's vocabulary, so neither a search by subject nor a search for the literal reaches it, **and
it is the site an implementer copies.**

Also in this revision:

- **§3.6 `peers:` patterns are canonicalized at comparison** (new rule 4). The prose wrote those
  values path-shaped, predating the id-scope grammar that matches them literally — so an include
  granted nothing and an exclude excluded nobody, **silently**. Dispositions are asymmetric: an
  unresolvable **include is dropped**, an unresolvable **exclude refuses the grant**. The pseudocode
  was already correct and the prose was the drifted half; `resolve_peer_scope` is now its executing
  arm.
- **A per-connection peer-id form cache, and a `MUST NOT` on auto-correlating peer-id forms.** The
  latter had been carried under a heading reading *"six normative SHOULDs"* and was mis-levelled at
  source.
- **§4.6 step 3 and §1.5 gave opposite keyworded outcomes on one hello** — step 3 tests the binding,
  §1.5 governs the spelling. A strict refusal had no conformant code and now has one.
- **`MUST accept the mint` is withdrawn.** It contradicted §1.5's `MAY` refuse and made every strict
  deployment non-conformant.
- **§4.5a item 1a's *"every consumer derives its hash"* is a property, not a prohibition on
  fetching**, and its exemption now reaches §4.5's transmission ban — without which no non-floor
  connection could be established.
- **Every restatement of the tag member carried §6.3's four-word shorthand and none carried the scope
  sentence defining it**, so the narrow reading was available and described no implementation. This is
  `0.8.2.28`'s enumeration defect inverted: there a home omitted a member, here the homes dropped its
  bound.
- **§4.11 calls the close a choice while its own Conformance clause constrains it four paragraphs
  away**, with no cross-reference. Continuing is the only disposition conformant on every connection.

### Fixed — the root-entity-hash refusal had a code in the pseudocode and no row in the table (0.8.2.28)

Which received entities §1.8's validate-on-receipt binds, and the code for a root/`included` mismatch.

`included` got `400 hash_mismatch` at `0.8.2.24`. **The root arm got the same code at `0.8.2.25` — but
only in §6.5's dispatch pseudocode.** §4.11's cause table, which is the prose home a reader consults
for pre-admission refusal codes, carried an `included` row and **no root row**. It does now.

**That gap is measurable rather than untidy, and it produced a confident false absence.** A careful
reader consulted §4.11's table, correctly reported that it assigns no code for the root arm, and
correctly declined to invent one — while §6.5 had assigned it three revisions earlier. **The table is
where that answer belongs**, so the fix is the row, not the reading.

> The known form of this defect is a rule that **executes** in a code block and is missed by a search
> for the words that state it. This is its mirror: the **enumeration of the class omits a member**, so
> a reader consults the *right* home and it answers *wrongly*. **After changing a pseudocode arm,
> check the enumeration of its class.**

`params`/`result` is not a `MUST`/`SHOULD` conflict. §3.4 already states the reason: the outer hash
covers the `params` bytes, so `params` is not a separately received entity. What §3.4 did not say —
and now does, in one sentence, at no change of strength — is that **§1.8's resolution-integrity
`MUST` governs the moment a handler resolves through an embedded hash for an authority decision.**
That rule lives under a different noun, so a reader looking up the field never reached it.

### Fixed — three fossils in one encoding specification, and a refusal class with no code (0.8.2.27)

`ENTITY-CBOR-ENCODING` restates rules whose authority lives elsewhere, and three of those
restatements had outlived the design they restate.

- **The `content_hash_format` registry is pinned to `ENTITY-CORE-PROTOCOL` §1.2 as its single
  normative home.** ECF §4.3/§4.4/§4.6 had `0x03` and `0x04` **transposed** against it, so the corpus
  bound `ecfv1-blake3` to two codes. **Latent, not live** — `0x00` is the only production code.
- **The format code is a varint, not a fixed octet.** §4.5 specified an OCTET; ECF's own Appendix E
  already required the varint reading. The tell that ties the two together is `0xFF`: §4.3 reserved it
  *"for an extension mechanism if >254 formats needed"*, an escape hatch only a one-byte field needs,
  in a registry whose own rule is that **255 is never allocatable, because a `0xFF` byte cannot
  terminate a varint.**
- **ECF §9.2's *"Decoders MUST accept any valid CBOR (not just deterministic)"* and *"preserve unknown
  tags"* are withdrawn.** That is pre-Option-B text contradicting §1.11 at `MUST` level, in the
  section an implementer reads while writing a decoder. Two adjacent sections were checked and do
  **not** conflict — §10.3 is the refusal's detection mechanism — which shrank the fix from three
  sections to one.

**`400 non_canonical_ecf` was over-narrowed, and the class it is named for had no code.** `0.8.2.24`
and `0.8.2.26` correctly ruled the code off the framing arm and off a mis-keyed `included` entry,
arguing that the code selects the caller's remedy — and wrote the scope as *"§6.3 defines that code
for tag-policy violations specifically"*, narrower than that argument supports. **Both exclusions
stand; only the over-narrowing is corrected.** §4.7 had no row for the code at all, and §3.3's
enumeration — which §8.3 declares authoritative — was missing both it and `hash_mismatch`. Verified
strictly additive against independently built implementations.

### Fixed — the signature message had five normative homes and the executable one disagreed (0.8.2.26)

**A signature is computed over the target entity's FULL `content_hash` — format code ‖ digest**
`[MUST]`. §7.3 is the single normative home; every other statement restates it and now names it.

The question was filed against three documents. **There are five homes**, and the two nobody had
enumerated — §4.6's `authenticate` pseudocode and §3.5's invariant-pointer path width — both already
state the hash reading. §10.2 was never a third position: it cites §7.3 as its authority in the same
sentence that drops the format code.

**The sole outlier is a test-vector category, and it declares itself downstream of §7.3 in its own
text.** The artifact contains its own correct input one category above: `content_hash.1` produces
exactly the value §7.3 names as the message, and the signature category three rows down does not use
it. Every live implementation implements §7.3; **the only implementation of the raw-bytes reading was
the fixture.**

Three grounds, and the third is why this is not a coin flip: **a verifier reaching a signature through
the §3.5 invariant pointer holds the hash and may hold no copy of the entity**, and the format code is
the domain separator §7.3 exists to bind.

⚠ **The vectors are NOT regenerated here.** The corpus changelog records the artifact as
known-divergent so nobody reads the current digest as blessed.

The rest of this revision withdraws, demotes, permits or partitions; **none of it adds an obligation
to a conformant peer**:

- **§4.11 arm (a) splits into a1/a2** — the close is a *choice* where the frame was consumed whole and
  is **forced** where the stream is desynchronized. Arm (f) obliged the impossible on the truncated
  half.
- **`non-canonical` is dropped from §4.11's framing row.** The framing arm and §5.4's tag policy now
  **partition** the input, instead of both `MUST`ing opposite codes for one tagged data field.
- **A uniform verdict on an *unreferenced* `included` entry MUST NOT be required.** A list
  representation has no wire key to mis-key, so requiring one verdict would make a conformant
  mechanism illegal.
- **§1.8 item 1's two mechanisms are distinguished by cost**: binding the key is one check at one
  site; discarding the key and addressing by validated `content_hash` is *N* ingresses, and *N−1* of
  *N* is wire-indistinguishable from *N* of *N*.

### Fixed — the pre-admission refusal is one invariant, not five patches (0.8.2.24 → 0.8.2.25)

**One un-parseable frame produced three different caller-observable answers across three independently
built implementations** — a bare close, a silent drop, and a coded `400`.

The same invariant was already stated in **five places at four strengths**, three of them giving the
same reason in nearly the same words and **none cross-referencing another**: §4.6 (connect-auth,
`MUST` emit coded `401`, *"a bare close is non-conformant"*), §5.2a (hash-binding, `MUST` emit; drop
**and** bare close both non-conformant), §4.10a (oversize, `SHOULD` … otherwise `MAY` close), §3.3
(wrong root type, `MUST` close, with no coded frame at all), and the **framing arm, unstated**.

**New §4.11 states it once:** a coded frame is **mandatory**, the close is **optional**, and a silent
drop and a bare close are **two distinct non-conformances**. The frame belongs to the **class**; the
**code** belongs to the **cause** — framing and wrong-root-type are `400 invalid_request`.

Four landed sites contradicted it and **three of the four are not prose**: §6.5's dispatch-chain
pseudocode (*"Other type? → Invalid. Close connection."*, with no failure arm on any of its
decode/validate steps), §9's conformance inventory — **which GATED the bare close** — and §3.3's prose
`MUST`. **The dispatch chain is the block an implementer copies**, which is the likeliest origin of
two of the three divergent behaviours.

Checked and **exempt**, stated rather than skipped: `EXTENSION-SIGNALING` §9.2 (a separate three-verb
mailbox transport) and `EXTENSION-NETWORK` §10 (a deliberate shutdown).

Two further rules, both forced by measurement:

- **A narrowing MUST NOT be lossy about its own emptiness, at every seam.** `0.8.2.20`'s
  dispatch-boundary fix deletes this rule's input, and a guard green on 108 in-tree rows was dead at
  the wire. Ordering is *one* way to satisfy non-lossiness and does not reach the second seam.
- **The empty-result rule binds where the absent case is WIDER than the request.** A broad result
  refuses `400 path_required`; an optional **filter** answers the empty result at `200`, because
  `path_required` means *supply a resource* and this caller supplied one. **Operations must now
  declare which shape they are** — one sentence was censused and bound to 2, 5 and 13 operations by
  three different readers, each inferring a per-operation property no specification declared.

**Cost, recorded before the run rather than after it: 21 of 34 measured peers move PASS → FAIL on the
§4.10(a) strengthening.** That is the only direction the rest of the corpus already points.

Two new conformance requirements. `CORE-PREADMISSION-REFUSAL-1` arm (f) — a refusal on a multiplexed
connection carrying an admitted request — cannot be inferred from the others and has never been
driven. `CORE-RESOURCE-TWO-EMPTIES-1` **must cross a socket**: an in-tree test that builds the handler
context directly is structurally blind to the failure it exists for.

### Fixed — a capability/identity forgery in the envelope `included` map (0.8.2.23)

**Every authority lookup resolved an entity by a wire-supplied address that nothing verified.**
`envelope.included` is keyed by hash, and §5.2/§5.5/§5.5a resolve the author, the capability, the
chain root granter, each link's signer and each grantee **by key** out of it. An attacker who knows a
victim's identity hash — the **public `grantee` field of any capability the victim presents** — could
file their own `system/peer` entity under that key; their own signature then verified against their
own key while the peer attributed it to the victim. An observer of any capability chain could mint a
leaf off it, up to the parent's scope, without the grantee's key.

Self-consistency validation does not catch it, which is why it survived review: the substitute entity
hashes to its own content and is perfectly valid — it is wrong only *under the key it was filed at* —
and `content_hash` rides the wire, so the entity's own claim is attacker-controlled too.

**The obligation is stated as a property, not a mechanism.** §1.8 item 1 now carries *resolution
integrity* — never resolve an entity used for an authority decision through an address not verified
against its content — satisfied by **binding the key** or by **discarding the key and addressing by a
validated `content_hash`**. Both are conformant; the second is safe only where receipt validation runs
at every ingress, and that precondition is stated with it. §3.1 makes the map's keying normative in
both directions; it had stated the shape in the indicative for seven revisions and obliged nothing.

**Dispositions follow the resolution site, not the check** — three new §5.2a rows: author → `401
authentication_failed`, capability and chain granter/signer → `403 capability_denied`, grantee → the
existing `401 unresolvable_grantee` carve-out, and a decode-boundary refusal → `400 hash_mismatch`
without reaching the table. A uniform verdict would have made a key-discarding implementation
non-conformant for answering the row §5.2a already assigns it.

### Added — the handler frame is the handler that owns the operation (0.8.2.23)

§6.3's `handler_pattern` selects which grants are considered **before** their `resources` scope is
read, and the specification never said who supplies it. It is now `[MUST]`: **the handler that owns
the operation being authorized, never the handler performing the check** — generalizing a rule
`EXTENSION-SUBSCRIPTION` §2.3 already states in the imperative for a non-tree handler. Where owner and
runner coincide the frame is that handler's own pattern, so `system/tree` is not the only legal value.
`handler_pattern` is also **REQUIRED and fail-closed**: an absent value MUST NOT be read as *match all
handlers*. Both directions had been measured in shipped implementations — the wrong frame refuses a
conformant caller with no dimension to attribute the refusal to; the absent frame let a grant scoped to
any handler authorize a tree read.

### Fixed — the authority table flattened an intersection, and a sentinel arm was unreachable (0.8.2.22)

- **§6.8** — the handler-level authority is selected by **whether the access serves a live caller's
  request**, not by who derived the path. A path the handler derived is still the caller's access when
  its existence, content or effect reaches the caller: a listing entry, an extract or snapshot binding,
  a merge expansion, a subscription payload. For those, **the caller's capability and the handler's own
  grant MUST both pass**. The previous three-row exclusive table could not express an intersection, so
  it made a handler grant — broad by construction — the authority for listing entries, which makes the
  listing filter vacuous, and for merge expansions, which let a narrow caller merge anywhere the tree
  handler can reach.
- **§6.3** — the listing filter binds **any handler returning a multi-entry result whose entries are
  tree paths**, not only the tree handler; the rule was already general and the sentence was not.
  `filter_listing`'s parameter is renamed `authority`, matching the function it calls.
- **§5.2** — `check_resource_scope`'s pattern arm takes the unmatchable-exclude sentinel **first**. The
  arm's coverage test was correct in isolation and unreachable: `patterns_overlap` `continue`s on a
  sentinel, skipping it. §5.4's consumer table gains the site and states that a sentinel arm is a
  **control-flow obligation**, not a line.
- **§6.3** — a **pattern subject** routed into `check_path_permission` is authorized as §5.2 authorizes
  a pattern target, with an empty caller-exclude set: every overlapping grant exclude is uncovered, so
  the check MUST DENY.
- **§5.2 / §5.6** — the scope type is a property of the **dimension**, supplied by the call site, never
  read from a received entity; a `scope` whose declared `type` contradicts its dimension is refused
  `403 capability_denied`. `matches_scope` and `scope_subset` take it as a parameter, which is the
  signature every conformant implementation already has — this corrects the specification toward the
  implementations rather than the reverse.

> Both revisions landed in one editing pass and no peer observed an intermediate `0.8.2.22` document.
> Each delta carries its own revision marker inline so either number resolves to the rules it named.

### Fixed — an unmatchable scope pattern is fail-closed in an include and fail-OPEN in an exclude (0.8.2.21)

**`0.8.2.20` ruled that `matches_pattern` MUST return false when either operand is the unmatchable
sentinel, and argued its safety from the include side only.** Matches-nothing is fail-closed in an
include and **fail-open in an exclude**: a granter writing `exclude: ["*/secret"]` gets an exclusion
that excludes nothing and a grant **silently wider than written**, with no error anywhere, because the
sentinel is designed not to raise.

Measured, it is **three sites**, not the one reported — `matches_scope`'s exclude loop (every
dimension of every grant), `check_resource_scope`'s concrete arm, and its pattern arm, which was
fail-closed **by accident** via a negated test. Fixed in both directions:

- **A capability carrying an unmatchable scope pattern is INVALID at mint, delegate and verify**
  `[MUST]`, not `MAY` — two conformant peers would otherwise reach different authorization decisions
  on the same bytes.
- **An unmatchable exclude excludes EVERYTHING at evaluation.**

Stated at the scope layer, which already knows the position, so `matches_pattern` stays uniform over
its operands and remains transcribable into any language.

Four further deltas:

- **`effective_targets` returns the RAW survivor and decides the skip canonically.** `0.8.2.20`'s
  formulation contradicted §6.13 **in the same revision** — that section derives the install pattern
  against the `system/handler/` prefix and its own worked example is peer-relative. **Undetectable by
  the existing check**: every arm passes under either reading, so an implementation reading the
  pseudocode literally goes conformance-green and then answers `path_required` where §6.13 expects a
  pattern.
- **Path validation is a property of the BOUNDARY, not of the channel.** `tree:extract` and
  `tree:merge` derive paths from `params`, which no resource-target pre-validator ever sees, and the
  store boundary **asserted** under a comment claiming pre-validation — a wire-reachable remote
  denial of service. §5.4 and §6.7 already named `params`; **a rule stated over an enumeration of
  channels invites an implementation that enumerates channels.**
- **The handler-level check's authority is selected by who NAMED the path, not by who initiated the
  chain.** Caller-named paths take the caller's capability, handler-derived paths take the handler's
  own grant, peer-root takes no check. §6.8's *"voluntarily"* is struck, and §6.3's parameter is
  renamed **`authority`** — two implementations filled a parameter named `capability` from
  attribution. ⚠ **`0.8.2.22` supersedes the discriminator itself**: derivation is not the test, and
  the two authorities can **intersect**.
- **The §6.7 read carve-out is CLOSED**, with the region searched named so the negative is reviewable.
  The listing filter already checks every returned entry individually, so a performance rationale for
  exempting reads would have had to exempt that too.

Two new conformance requirements, both wire-observable and both security vectors:
`CORE-EXCLUDE-UNMATCHABLE-1` — **with** the well-formed-exclude control, without which the row cannot
tell a working exclusion from a peer that denies everything — and `CORE-PARAMS-PATH-TOTAL-1`, which
cannot be a false pass, because a peer that pre-validates only the resource target either answers
`200` or dies.

### Fixed — the authorization subject is the effective set, and a discarded verdict is a class (0.8.2.20)

Six deltas. The first three close an authorization bypass.

- **`effective_targets` is a named function in §5.2**, called by the authorizer and by the handler. It
  was **three** layers, not two — §9.1's conformance floor derived the set a **third** time, in prose.
  That row now cites the function and **MUST NOT restate its derivation**. The subject rule is stated
  generally — **subject ⊆ `effective_targets`** — with `effective[0]` as its single-resource
  specialization, so the first set-valued operation does not meet a half-rule.
- **A pattern target is `400 malformed_resource` for an operation requiring a concrete path.** §2.1's
  two undeclared codes land in §3.3's enumeration.
- **§6.7 goes act-neutral: reads or writes.**
- **The *"defense-in-depth"* characterization is withdrawn at SEVEN sites, not three.** The four
  missed by the first enumeration include **both pseudocode comments inside the block that implements
  the rule**, and §9.1 again. §5.2's own list says *"Both levels MUST pass"* two lines under the
  withdrawn sentence. ⚠ **The causal story is withdrawn with it** — it measures the other way: of five
  backends, the three that transcribe the phrase all wrote the check, and the two that never mention
  it never wrote it.
- **`canonicalize` is total, and its sentinel is `/never-match`.** Chosen over forms that are
  themselves strings the specification says a path cannot be: `/never-match` violates no §1.4 rule at
  all — it is unreachable as a canonical path **structurally**, needing no new prohibition. **All
  three consumers are ruled**, not one: matcher, validator, storage.
- **A discarded validation verdict is a CLASS, not a function.** `validate_absolute_path`'s verdict was
  discarded at **both** its call sites, one of them under a comment reading *"MUST — reject malformed
  `peer_id` segment"*. **Five sites, two functions, one defect** — and the class was never the search,
  because the finding named a function.

### Fixed — a multi-signature root never relaxes Dimension 4 (0.8.2.19)

**A live over-acceptance in all three ground-up implementations**, and the opposite of the
under-acceptance it was first reported as. The single-signature branch requires the root granter to be
the frame peer; **the multi-signature branch accepted a root when the frame peer was merely among the
signers.** That branch is correct for its original purpose — a peer verifying its own group root,
where the frame is **local** — and `0.8.2.18` repurposed the frame to the **target** and silently
re-scoped it, so a K-of-2 credential merely *including* the target relaxed Dimension 4.

**Neither rule is wrong alone; they composed into a hole.** The general form is folded with it:
**changing what a shared parameter MEANS re-scopes every check that reads it, and those readers are
listed nowhere.**

Second correction: the clause named a case that cannot occur — a peer identity is never a
multi-granter entity — so it read as conditional when its only effect is refusal. Every implementation
had built the effect; the text now states it.

**Wire core untouched.**

### Fixed — the handler frame binds a check whose four inputs were undefined (0.8.2.18)

Seven deltas, every one of them raised by having **built** `0.8.2.17` and driven it three ways.

- **The granter is read at the chain ROOT, the grantee at the leaf.** The leaf reading accepts only
  the unattenuated grant and refuses every narrowing of it — backwards from every other attenuation
  rule here, and it refuses every cross-peer continuation advance.
- **Dimension 1's handler pattern on an outbound sub-dispatch is the target URI's peer-relative
  path.** The check was obliged with no defined input.
- **A presented capability is evaluated in the TARGET's frame.** In the dispatcher's frame, the
  absent-`peers` default and §5.5's root-trust rule each refuse every credential the arm exists to
  accept — so the arm looks implemented and denies everything.
- **The check binds any outbound dispatch originated while a handler body executes**, autonomous
  origination included; a top-level self-origination is out of scope for the ambient arm. The ambient
  arm confines a **delegated** authority, and a peer originating as itself is the root of its own.
- **Absent resource is `path_required`; more-than-one is `ambiguous_resource`.** The register
  paragraph predated `0.8.2.14`'s split and still collapsed them, which is why two readers of landed
  text reached opposite codes. The general form is now stated once, so the next handler specification
  need not re-derive it.
- **§3.3's parenthetical named two operations as needing no resource**, where `EXTENSION-IDENTITY` §6
  gives both a resource target under an architecture-side `MUST`, at two tables. One revision old, and
  ours. Replaced with an operation that genuinely takes none, and with the **test** rather than the
  instance.
- **§6.5 signature ingestion is no longer scoped to the dispatch chain.** As written, a capability
  minted in the connect response had its root signature bound at **no path**, and every chain rooted
  at it was unverifiable locally. §5 already required the result; the only mechanism that produces it
  was unreachable there.

**Four of the seven cost a conformant peer nothing; two move one implementation each; one is an audit.
Nothing takes a currently-green check red. Wire core untouched.**

### Added — outbound sub-dispatch authorization, and the authority it runs against (0.8.2.17)

**PD-2 lands.** `check_permission` now MUST run **before a locally-originated sub-dispatch leaves the
peer**, all four dimensions applied, `target_peer = extract_peer(uri, local_peer_id)`. The rule that
took nine months to state is that *which authority the check runs against* depends on what the
sub-dispatch spends, and the two cases are different questions:

- **Ambient authority** — no capability presented; the sub-dispatch rides the executing handler's
  grant. **Dimension 4 binds that grant.** A handler with no `peers` scope cannot reach a foreign
  peer. This is the confused-deputy ceiling the dimension exists for.
- **Presented authority** — a capability that is **not** the propagated `caller_capability` but a
  distinct credential minted **by the target peer** naming **this peer** as `grantee`. **Its own four
  dimensions authorize the sub-dispatch; the dispatching handler's `peers` scope is not consulted.**
  The party that decides what may happen at a peer is that peer, and it already has.

The presented arm MUST verify `granter` is the target, `grantee` is the local peer, validity
(chain-verified, unexpired, unrevoked), and coverage. **A capability failing any of these is not
presented authority and falls back to the ambient arm.** All four checks already existed; this
composes them.

**This is disjoint from §6.2's confused-deputy prohibition, not an exception to it.** That rule
forbids re-spending the *propagated caller capability* at a target the caller chose. Presented
authority is the opposite shape — minted for this purpose, by the party being accessed. A caller can
steer the handler only toward peers that have already granted this peer something.

**Two readings were rejected.** Keying the exemption on *the connection the request arrived on* makes
an authority question turn on a transport predicate, and fails at both edges — a fresh dial back to
the same peer is the same authority question and would be refused, while reusing an inbound
connection to reach a **third** peer would be wrongly exempted. Requiring per-connection `peers`
scopes on handler grants makes a bootstrap-time grant depend on who later connects.

**§9.1 carries the two-arm conformance row**, which is what makes this checkable: the negative arm
(ambient at a foreign peer → refused) is new and drivable today; the positive arm is already driven.

### Changed — `path_required` is raised by the handler, not the dispatcher (0.8.2.17)

`0.8.2.14` declared the code and stated it was raised *"at dispatch, before the handler runs"* for a
*"directly-callable"* operation. **The dispatch-level reading is withdrawn: no conformant
implementation could execute it.** `system/handler/operation-spec` declares `input_type` and
`output_type` and nothing else, so a dispatcher — which holds the resolved manifest and nothing else
— has no field against which to decide whether an operation requires a `resource`. §3.2 states the
complementary rule directly, and the two sections disagreed.

**`path_required` stays a core-declared code** — the condition is core's, since `resource` is a §3.2
EXECUTE field — and **the raising site is the handler**, with each operation's own specification
saying whether it requires a `resource`. `EXTENSION-CONTENT` §6.2/§6.3 are the worked examples;
operations for which no resource is legitimate simply do not carry the requirement. **A manifest
field declaring the requirement is a coherent design and is a separate, wire-visible proposal** — it
should be argued on its merits, not landed as a defect fix.

### Fixed — the id-scope pin never reached the pseudocode (0.8.2.16)

§5.2 has said since `0.8.1` that `matches_scope` matches each dimension **by its scope type** —
`path-scope` (handlers, resources) canonicalized, `id-scope` (operations, peers) compared as literal
identifiers — and that **"an id dimension canonicalized is a conformance defect."** The id-scope
pattern grammar paragraph restates it normatively.

**Both normative code blocks did exactly what that prose forbids.** `matches_scope` wrapped value
and pattern in `canonicalize(…)` unconditionally, in both the include and exclude arms, with no
scope-type branch anywhere — under a comment reading `; Uniform scope check for all grant
dimensions`, which is the defect declaring itself. §5.5a's `scope_subset` did the same. Between them
they are reached by `check_permission`, `check_grant_covers` and `check_path_permission` on
`operations` and `peers`, and by `grant_subset` on `operations` and `peers` during **delegation** —
where a child grant wrongly judged a subset of its parent widens authority down a chain nobody
re-checks.

An implementation reading the prose was conformant; one reading the pseudocode was not, **and the
pseudocode is what gets transcribed.** The measured instance is a generated peer that failed in both
directions at once — an `include` over-granted and an `exclude` over-denied — and neither is visible
while both are present, because they partially mask each other. That is the `ALLOW`-bug class §5.2's
own parenthetical names.

Both functions now dispatch on the scope entity's own `type`, so no call site changes. The literal
arm recognizes exactly the two wildcard forms the grammar paragraph allows — bare `*`, and a
trailing `/*` matching by literal segment-prefix — and applies none of the §5.4 path transforms.
`scope_subset` additionally rejects a child/parent pair whose scope types differ, which is a
malformed grant. **No new conformance row: §9.1's F40 row already states the rule.** No wire change.

Found by the enumeration this class earned: **a rule ruled in prose whose normative pseudocode was
never swept** — the third instance in one week, after `0.8.2.15` and `0.8.2.10`. A code block shares
none of its rule's vocabulary, so neither a subject enumeration nor a term grep reaches it. The
sweep that found this one was bounded and complete: **14 `canonicalize` call sites in this
specification, of which exactly these two were wrong.**

### Fixed — two sections computed a different `system/peer` hash than the type system defines (0.8.2.15)

§3.5 defines `system/peer` as `{public_key, key_type}` and states outright that **`peer_id` MUST NOT
appear in the hashable basis**; §1's envelope example and §3.5's prose both agree, and both cite the
revision that moved the field out. **§4.5a item 1a and §4.6's `peer_entity` pseudocode still carried
the pre-v7.65 shape.**

That is not editorial. `peer_hash` from §4.6 is what goes into `signature.signer`, and the same value
is a capability's `grantee` and `granter` (§3.6) and the `{peer_id_hex}` path segment. **Two
implementers, each conformant to a section they read, computed different bytes for one identity**, so
§5.2's `signer == author` and `grantee == author` equalities — byte-wise by §5.3 — fail across that
pair at connect, on a correct signature with a correct key.

The retired shape also defeated the property the carrying sections were asserting. §4.5a item 1a pins
the entity to the ECFv1-SHA-256 floor so the identity hash is *"the same bytes on every connection in
the network."* A basis containing `peer_id` cannot have that property: §4.5's wire-acceptance
carve-out lets one key be presented in more than one `peer_id` wire form, so the two forms hash to two
identities — the second-form manufacture **item 4 of the same section prohibits**. Item 1a's argument
was sound and its field list contradicted its conclusion; only the field list changed.

**§4.6's `authenticate_entity` is untouched and still carries `{peer_id, public_key, key_type, nonce}`**
— it is a different type, the challenge payload, and `peer_id` there is a signed assertion of the wire
form being presented. A comment now says so, because stripping the field from both blocks is the
obvious wrong sweep.

Also corrected: the crypto-agility `SEEDS.md` restatement. **No wire change and no new requirement** —
§3.5's `MUST NOT` was already landed; four consumers of it stopped contradicting it. Raised by
conformance measurement of the connect handshake across a population of independently built peers.

### Changed — `path_required` is a core code, because the condition is core's (0.8.2.14)

An extension `MUST`-ed **`400 path_required`** at two operations while its own error-code appendix
declared itself the **closed set** for that handler and omitted it — and this row, which the
extension-development guide claimed *"sanctions them by name"*, enumerated five spellings rather than
the category. **So a peer obeying the appendix failed the conformance suite, and a peer passing the
suite emitted a spelling its own extension called non-conformant.** Five implementations and two
conformance checks had already picked the second reading.

**The deciding test is whose condition it is.** `path_required` is raised by the **dispatcher**, before
any handler runs, on §3.2's path-as-resource rule. A code belongs in the set owned by the document
that defines the condition raising it — so this one is core's, and locating it in an extension locates
it where it **cannot be complete**. The alternative, a row in each extension appendix, restates a core
condition once per extension.

The row now states the condition, that it is raised **at dispatch** and is therefore available to every
handler, and that **it is not a synonym for `invalid_request`** — the remedy differs, and the code is
what selects it.

**No behaviour change for any implementation.** This makes the specification agree with what five of
them already emit.

### Removed — the `system/*` installation reservation is withdrawn (0.8.2.13)

**Retracts `0.8.2.12`, which narrowed this rule.** The narrowing asked the wrong question: it argued
about the rule's **scope** when the rule should not have existed. **Withdrawn, not re-scoped.** Three
findings, each disqualifying on its own:

1. **It was never authorized.** It entered as **one row in a design-revision migration table** —
   *"System paths | Not reserved | `system/*` reserved for system handlers"* — with no rationale, then
   or in any revision since. **The same revision introduced the structured grant model, in the row
   below it** — so the reservation and the mechanism that makes it redundant arrived together.
2. **It named a party this specification does not define.** *"User-installed handlers."* There is no
   definition of a user, and none distinguishing one from the party running a deployment, the party
   administering it, an extension author, or an ordinary caller — and implementations returned that
   undefined word to callers in the refusal message.
3. **It was not part of the authorization system.** Every engine enforced it as a hardcoded prefix
   match firing **before** authorization is consulted, while `register` already derives its pattern
   from `resource.targets[0]` and the standard dispatch capability check on `resource` already
   decides, per caller and per path, whether that caller may install there. **The prefix rule
   overrode a decision the deployment had deliberately made.**

**What replaces it is the check that was always underneath: install authorization is the capability
check on the install path.** An informative note records the real consideration — a handler bound over
a bootstrapped one substitutes its behaviour — as something a deployment will **often** refuse, not as
a requirement. Whether to permit installation at a `system/*` path is a deployment's risk decision.

**It constrains nothing cross-peer**: no wire form changes, and a caller sees only a refusal it must
already handle.

### Changed — the `system/*` reservation is scoped to the dispatch path (0.8.2.12)

> ⚠ **Superseded by `0.8.2.13`, which withdraws the rule entirely.** Retained because the reading it
> corrected was live in the text for the file's whole history.

§6.2 reserved `system/*` against *"user-installed handlers"* and stated **no purpose**, in every
revision since the file's first commit. **Every standard extension lives under `system/*`**, so the
widest reading — the one a reader with no rationale to scope against arrives at — described a protocol
in which **no standard extension can be installed on any peer**.

Scoped to the dispatch path: a handler installed via `system/handler:register` `MUST NOT` be installed
at `system/*`, refused `403 forbidden_pattern`, publishing nothing. A peer's own composition —
bootstrap handlers and standard extensions installed in-process by peer-owner code — installs there by
construction and is not constrained.

The purpose is stated with the rule: **a wire caller that could install at `system/*` could register at
`system/tree` and shadow the peer's own store operations for every subsequent dispatch.**

**No conformant peer's behaviour changes.** §9.1's row followed, because it restated the retired
party-based scoping in different words and would otherwise have been left asserting it.

### Fixed — the admission predicate was a type the specification already had (0.8.2.11)

`EXTENSION-TREE` Appendix A mandated `400 invalid_request` when a submitted entity *"does not decode"*
and **never said what decoding is**. It was already written: `put-request.entity` is typed
`core/entity`, and §8.1 declares three fields with **no `optional` marker on any of them**.

- **§6.3 gains the admission ladder** — receipt, not authoring; structure, then hash. **The ordering is
  a data dependency, not a convention**: step two's inputs are exactly what step one establishes.
- **§9.1 gains the row**, naming the discriminating input as the one carrying **both** faults, since
  that is the input a row-scoped author does not write.
- ⛔ **The one home that disagreed is the one that mattered.** `ENTITY-NATIVE-TYPE-SYSTEM` §2.8 — the
  only table in either document describing what is on the wire at a `core/entity` slot — carried
  **`content_hash?`**, optional. Six other homes carry the strong form. Corrected, and the row now
  names §8.1 as its authority, so the next divergence is visible from the copy.

**The receipt-versus-authoring dichotomy is false: both layers exist**, and `SDK-EXTENSION-OPERATIONS`
§3.2 already assigns authoring to the SDK — `put(path, type, data) -> hash` cannot return that hash
without computing it.

### Changed — preserving content a peer did not model is a MUST, not a SHOULD (0.8.2.10)

**One rule, thirteen homes, two strengths — and the canonical home carried the weak one.**
`ENTITY-CORE-PROTOCOL` §2.10 and `ENTITY-NATIVE-TYPE-SYSTEM` §2.4 said `MUST`; §1.8 item 5 and
`ENTITY-CBOR-ENCODING` §5.4 item 5 said `SHOULD` — **and §5.4 is the section that declares itself the
canonical home of the entity-fidelity contract.** §9.1's MUST-implement list carried the rule twice,
once through each side, so the floor stated it **at both strengths at once**.

The argument that settles it is §2.10's own: **content hashing covers all of `{type, data}`, so a peer
that strips a field it did not model publishes a different hash for the same entity and breaks content
addressing for every downstream peer.** That is a correctness claim about the network, and a
correctness claim about the network does not belong under a `SHOULD`. §5.4 also disagreed with itself
four lines apart — the numbered list said `SHOULD` while the governing paragraph made losslessness
precondition (b) of the re-encode mechanism, at `MUST`.

**No implementation changes; this aligns prose with a gate that was already running.**

⭐ **A bare `MUST` would have been the wrong fix, and §5.4 now carries the frame that makes it safe.
There are THREE acts, not two.** *Relaying* an entity and *re-encoding* one are both claims that this
is still the sender's entity, and both must preserve every byte of meaning. ***Transforming* one —
deliberately authoring a derived entity — is neither**: new content hash, publisher signs it as their
own, original intact and independently addressable, and the only loss is dedup against the original,
which is a cost the transformer chose. **A transform is not a fidelity violation. Silently emitting a
transform while claiming a relay is.** Without that paragraph, *"MUST preserve unknown fields"* reads
as *"you may never transform an entity"* — which is false, and worse than the `SHOULD` it replaces.

Two further homes were found at fold time and were **the defect surviving its own fix**:
`ENTITY-CBOR-ENCODING` §4.6 and §9.3 said unknown **format codes** `SHOULD` be preserved when
forwarding — the same rule one noun over.

### Fixed — the code-slot rule stated a permission and a prohibition and never the consequence (0.8.2.9)

**Two implementations independently concluded that the `400` slot had no governing set.** It has one:
§3.3's `400` row names `invalid_request` as the default, enumerates five cross-cutting specifics, and
says in terms that it *"is the generic 400 code an extension handler uses for a structurally invalid
request."* **The `400` row is the most completely specified row in the table** — it is what the `500`
row was brought up to match at `0.8.2.8`, not the reverse.

**When two careful readers reach the same wrong conclusion from a technically correct sentence, the
sentence is the defect.** The cause is visible in the text: `0.8.2.7` stated the **permission** (a
specific code `MAY` be used where defined) and the **prohibition** (an undefined spelling is
non-conformant) and **never the consequence** — what a peer emits when it wanted a specific code and
none is defined. A reader holding an undefined spelling saw a rule that forbids what they have and
does not say what to use instead, so they read it as an unfilled slot.

The consequence is now stated at the point of the prohibition: **an undefined spelling falls back to
that status's default**, the **absence of a table is not an unfilled slot**, and where the condition
genuinely names something a caller would branch on, the peer **holds it as a named divergence and
routes it** rather than minting a site.

Companion fold: `EXTENSION-TREE` v4.4 gains the `put`/`set` Appendix A rows — **the two core data
operations the protocol runs on had no row in the only error-code table their extension has.**

### Fixed — a domain code at a shared status is not a synonym, and the half-open state is named (0.8.2.8)

- ⛔ **§9.1's `501` synonym list wrongly named `unsupported_mode`.** `EXTENSION-REGISTRY` §6a.9.2
  normatively `MUST`s `501 unsupported_mode` for live registration under a stored domain-control
  policy, in a paragraph that says it is pinned deliberately because four codes were plausible.
  **That is not this row**: the registry handler **is** registered and `register` **is** implemented,
  and the refusal is about the mode of a stored policy. **A synonym is a second spelling of the same
  failure; a domain code for a different failure at the same status is not one.** The list now states
  the test — **the failure named, never the status shared.** The `0.8.2.7` list had been built from a
  census of what peers emit, and a census cannot tell you which of those spellings the corpus
  **mandates**.
- **§3.3's `500` row gains an enumerated more-specific set**, symmetric with `400` and `403`.
  `io_error` (an OS I/O operation failed) and `storage_error` (a content-store or tree bind/read
  failed) are **distinct conditions**, and they go in §3.3 rather than a per-extension appendix
  because **nine extensions emit one of them.** Censused by subsystem, the implementations already
  agree on the first condition; the apparent divergence dissolves once the condition boundary is
  drawn.
- **The half-open connection is named in §4.7.** Post-`hello`, pre-`authenticate` is **not
  established**, so the out-of-order row already governs an unauthenticated `ping` there and the
  answer is **`409`**. Stated rather than given a new row, because two adjacent rules each *look* like
  they cover it: the `invalid_nonce` row is scoped to a **pre-`hello`** `authenticate`, and the
  pre-authorized-connect exception is scoped to an **established** connection. All three ground-up
  implementations answer `409` by construction; this pins it by text.

### Changed — the default-code column is mandatory for the generic case (0.8.2.7)

**Ruled `MANDATORY` at every row that names a default**, and the force was already landed one
paragraph below: §3.3's authorization-path code discipline binds exactly this regime for `401`/`403` —
a default for the generic case, a more-specific code only where **defined**, and `MUST NOT` mint a
catch-all. It is now stated for the table it sits under, rather than for the authorization path alone.
**Advisory is refuted**: the generic case is the one with no other information in it, so it is
precisely the case a caller cannot branch on unless the spelling is fixed.

⭐ **The unit is the CODE SLOT, never a spelling.** `0.8.2.6` retired `unknown_operation` from the
`501` slot and reported the class closed; **`not_implemented` survives everywhere, beside
`not_supported`, `unsupported_mode`, `not_available` and `domain_control_unsupported`.** **A
token-scoped sweep reports done while the slot stays divergent.**

⛔ **The `500` row's parenthetical is struck.** It claimed *"three implementations had independently
converged on `internal_error`"*. **Censused by slot, no implementation converged** — one carries 16
spellings at `500`, another 15, another about 18. The evidence had been a count of the expected token
in three trees, published as a distribution, and it was **false about all three**. The default code
stands: it was derived from the table's structure, never from what the cohort emits. *(A build-state
claim inside normative text is what the "specification text is not a log" rule exists to prevent, and
it got past that rule by arriving as rationale.)*

**The `404` row is scoped.** `handler_not_found` was already normative in five homes before `0.8.2.6`
tabulated it. The row now names §6.2 as the defining home and **excludes the in-handler case** — an
absent entity, binding or hash **inside a registered handler** is a domain outcome, so nobody sweeps a
tree handler.

**Satisfaction mode is stated per row, because the `500` row cannot carry one**: a conformant peer
cannot be made to fail internally on demand over the wire, so that row is satisfied by **source
audit**, not by a wire check.

### Fixed — §3.3 named a default code for three statuses and left three bare (0.8.2.6)

Two folds in one revision, so the cohort vendors once.

**The `501` code split.** Implementations divided between `unknown_operation` and
`unsupported_operation` — **and the STATUS differed with it, `400` versus `501`** — so a client keying
on `result.data.code` got a different remedy depending on which peer refused. One implementation's
reachability path already had to accept **both spellings at both statuses**, with a source comment
naming the divergence outright: a measured cross-implementation split, recorded in a comment and never
routed.

**The cause is structural, and it is the half worth fixing.** §3.3 named a default code for
`400`/`401`/`403` and **left `404`/`500`/`501` bare**, so an implementer at a `501` site had nothing to
look up where every other default code lives. They reach for §6.2, read a capability-handler heading,
conclude it is scoped, and **mint**. So: **§3.3's `404`/`500`/`501` rows carry their defaults, §6.2's
sentence is marked general with §3.3 named as its authority, and `unknown_operation` is retired.**
Nothing is invented — `501` and `404` were already in the corpus.

**Two connect-path orderings are pinned:**

1. **A pre-establishment foreign-namespace EXECUTE answers `400 invalid_request`, not `401`.** A `401`
   directs the caller to authenticate and retry, **and that retry cannot succeed at any authentication
   state** — the remedy-selection failure `0.8.2.4`'s own split was made to prevent.
2. **`system/protocol/connect` stays pre-authorized after establishment.** §3.3 excepts the connection
   path from author/capability **with no state qualifier**, and §5.1 is scoped to *"authenticated
   EXECUTE"* — the class that exception defines. §5.1 is **not** the general rule with §4.2 as its
   exception; it is the other way round.

### Fixed — a pre-establishment EXECUTE had a rule nobody could find from the connection vocabulary (0.8.2.5)

**This was reported as an unruled code. It is not unruled.** §4.2's third pre-authorization rule
already governs a non-connect EXECUTE arriving before the handshake completes — *"a missing or
unverifiable author or signature is auth-class `401`"* — and §5.2a gives the code,
**`authentication_failed`**. `0.8.1` put that discriminator there, replacing the bullet's blanket
`403`.

**So the three-way measurement is a conformance gap two releases old, not a design question**: two
implementations emit the blanket `403` that `0.8.1` retired, one emits a `400`, and the two codes
standing in for the rule (`connection_required`, `handshake_failed`) **appear nowhere in either
specification document.**

**The remedy is a note, not a row.** Every row of §4.7 describes a **connect** operation; this input is
not a connection-handshake failure, so a row would put §4.7 and §4.2 into exactly the two-registries
state the precedence clause forbids. **What the note fixes is findability**: §4.7 is the table an
implementer is reading when the input arrives, and §4.2 states the rule in the vocabulary of
**pre-authorization**, which is not searchable from the vocabulary of **connection state**.

**No new obligation and no flag day**: this changes what a peer emits, never what it accepts, and
nothing branches on the code.

### Fixed — the connect surface reconciled, and the absent-`protocols` arm goes the other way (0.8.2.4)

- **Row 3 retired.** `incompatible_key_type` described an intersection model §4.5 no longer uses.
- **Row 1 names its trigger.**
- **Row 5 scoped to §1.2 ingest**, with an explicit *"a conformance check MUST NOT treat this as a
  handshake obligation."*
- **Row 10 split** — a **state** conflict is `409`, matching `connection_already_established` directly
  above it; an **unknown operation** is `400 invalid_request`, now declared at core level with its
  class defined.
- **§4.6's numbering is a normative order**, with the constraint placed on the **emitted pair** rather
  than on the internal sequence, so a peer may still check cheaply first.
- **Four §9.1 rows**, so the new obligations have somewhere a check can read them.
- **§4.5 names §8.4's identifiers inline.** One implementation advertised a stale protocol identifier
  from its first commit, **undetectable for the life of the project because the field was read by
  nothing** — which is the general sentence the edit carries.
- ⛔ **Absent or empty `protocols` is `400 invalid_request`, not unconstrained** — ruled against both
  filing recommendations. **The measurement neither filing had is one tier away**: generated peers
  already require the field before intersecting it, and pass conformance doing it, so the permissive
  reading was never the cohort default and ruling it would have made passing peers **non-conformant**.
  Both filings reached the half that matters on their own — **`incompatible_protocol` cannot be told to
  a caller that named no version.**

### Fixed — the default handler grant spans the whole local store, not just the peer's own prefix (0.8.2.3)

`0.8.2.2` pinned the default per-handler self-grant's `resources` to `["/{local_peer_id}/*"]`, reasoning
that a bootstrap grant should reach only its own peer. **That was wrong, and it would have broken a
common case.**

A peer's store is one local address space keyed by peer id: `/{remote_peer_id}/…` names a **local**
region holding that peer's cached or mirrored data, so writing there is a local write and not a remote
reach. §6.3 already said this in terms — *"a grant with `peers` absent … may include resource paths like
`/{remote_peer_id}/data/*` for cached copies."* The network bound is carried entirely by the `peers`
dimension, which this grant omits and which therefore defaults to the local peer and is still checked.

Narrowing `resources` closed no hole that `peers` did not already close, and it broke handlers that
declare no scope and write a follow-mirror or a cached foreign site into their own store: because the
handler grant is the Dimension 3 ceiling on the in-process sub-dispatch path, those writes returned
`403`. The default is now `["/*/*"]` — the whole local store — and §6.2 states the reasoning so the
narrower reading is not re-derived.

The `peers`-omitted half of `0.8.2.2` stands unchanged, and it is the half that carries the security
property.

### Fixed — a foreign-namespace request had a MUST with no code anyone could find (0.8.2.2)

§1.4 has always required a peer to reject an inbound EXECUTE naming another peer's namespace, with
status **400 `invalid_request`**. But `invalid_request` appeared **exactly once in the entire
specification — inside that MUST itself**. It was not in §3.3's status vocabulary, not in §8.3's
status table, not in §5.2a's verdict enumeration, not in §9.1's conformance list, and no conformance
check read it. Meanwhile §6.2 defined `404 handler_not_found` as *"no handler is registered at the
dispatch path"* — a description a foreign-namespace path satisfies on its face.

So an implementer reading §1.4 met a code used nowhere else in the document, and an implementer
reading §6.2 met a code whose definition fit. They picked the one the specification explained.
**This was not a divergence from a clear rule; the rule had nowhere for the agreement to live.**

`invalid_request` is now declared in §3.3 and §8.3, enumerated as a pre-dispatch row in §5.2a, named
in §6.5's dispatch chain and in §9.1's conformance list, and `handler_not_found`'s definition in §6.2
is scoped so it can no longer absorb this input. §1.4 and §3.6 additionally state **where the `peers`
capability dimension is evaluated** — it is unreachable on the inbound path by construction and does
its work on internal sub-dispatch, a distinction whose absence had led to the reasonable-but-wrong
conclusion that the dimension was inert.

Also pinned: the **default per-handler self-grant**. §6.2's `or []` fallback was under-specified — a
handler that declares no scope still needs its own namespace to do anything impure — so the default is
now `resources: ["/{local_peer_id}/*"]` with `peers` omitted. **This is a default, not a ceiling:** a
handler needing broader authority declares it, and the declaration is what the grant is built from.

Version header moves `0.8.2.1` → **`0.8.2.2`**.

### Fixed — a pre-hello `authenticate` had two answers in one table (0.8.2.1)

`ENTITY-CORE-PROTOCOL` §4.7 answered one input twice: row 6 pinned an `authenticate` arriving before
any hello nonce to **401 `invalid_nonce`**, while row 10's parenthetical claimed the same input as an
out-of-order operation at **400 `connection_sequence_error`**. Two readings, each defensible from the
text, mutually non-conformant — so *"follow §4.7"* was not a well-defined position.

**Ruled 401 `invalid_nonce`**: a captured `authenticate` replayed onto a fresh connection is exactly
this input, so it is an authentication failure and not a malformed request — the same status already
pinned for a replayed `authenticate` on an established connection. Row 10's example was narrowed, §4.2's
ordering MUST was given the status and code it had always lacked, §5.2a's connect-time rows were
completed, the precedence order between §4.6, §4.7 and §9.1 is now stated once, and §9.1's conformance
list names the status.

Version header moves `0.8.2` → **`0.8.2.1`**.

### Changed — the ECF conformance corpus is de-versioned

`conformance-vectors-v1.{cbor,diag}` → **`conformance-vectors.{cbor,diag}`**. A corpus is identified by
its name and its artifact's sha256, never by a version stamp in its filename; the stamp was a second
identity that could disagree with the bytes.

The 0.8.2 entry below records that the `-v1` stamp was deliberately kept, because Appendix E of
`ENTITY-CBOR-ENCODING` stated the corpus-version citation rule normatively and no proposal covered
retiring it. **That amendment has now landed** — Appendix E's five citation sites were rewritten, and
§E.6's MUST no longer demands a citation form that no longer exists.

**The artifact is byte-identical across the rename** — sha256
`9695b1f1d939cfdfdd4297f8ad32122d424b1ec180cfae74c92d509d88f7c6dc`, 71 vectors. Anyone vendoring this
corpus should **verify by digest, never by filename**: a rename does not merely make a vendored copy
stale, it makes a filename-matching vendor check unable to look at all, and that reports as a warning
rather than as a failure.

### Removed — `ENTITY-CORE-MACHINE-SPEC`

Retired. It was a *derived* document — a hand-maintained condensed restatement of the three real specs —
and it had drifted unchecked from 0.8.0 while carrying a canonical declaration. When two of its sections
were finally examined, both were wrong: one was missing an error row entirely, the other still carried a
blanket `403` the real spec had corrected two releases earlier.

A derived document is not repaid by re-synchronizing it. The maintenance burden is unbounded, nothing
mechanically checks one spec against another, and the drift is reachable only by a human reading both
documents side by side. **No replacement is planned, and a new "condensed" or "implementation" edition
of any spec here would be the same defect.** Its §1.8 content lives at `ENTITY-CBOR-ENCODING` §5.4; its
error table was always `ENTITY-CORE-PROTOCOL` §4.7.

### Removed — the two authoring standards are no longer duplicated here

`SPECIFICATION-FORMAT` and `STYLE-NAMING-CONVENTIONS` are now **single-homed in
`entity-system-architecture`**, where they are authored. They are authoring standards — how a normative
spec document is written — so the reader who needs them is a spec author rather than an implementer of
this protocol. Specs here cite them by document name.

Both copies had drifted, in opposite directions, which is why they were consolidated rather than
re-synchronized: this repo's `SPECIFICATION-FORMAT` was a strict stale subset missing an entire
subsection family, and its `STYLE-NAMING-CONVENTIONS` had forked **both** ways, so neither side was a
superset and there was no clean one to sync from.

---

## [0.8.2] — 2026-08-22

> **Not yet tagged.** The version headers were cut on 2026-08-21; the published surface then moved
> again on 2026-08-22 (the corpus de-version below), so this section describes the tree at that
> later point and is dated accordingly. `v0.8.2` does not exist as a tag — a tag is the release
> ([ADR-0015]) — and whatever commit carries it is what these notes must match.

**The research-preview release.** `ENTITY-CORE-PROTOCOL.md` **`Version: 0.8.2`**; the encoding and
type-system companions ship at their own labels, **`ENTITY-CBOR-ENCODING.md` 1.5** and
**`ENTITY-NATIVE-TYPE-SYSTEM.md` 4.2.1**, which are unchanged in normative content since the last
snapshot and differ only by correction and cross-reference repair.

**The locked wire core is untouched** — no renumber, no new opcode, no new status code ([ADR-0002]).
Everything below is either a rule that was always implied and is now stated, or a correction to text
that contradicted a neighbouring section.

**Versioning note, so the sequence reads correctly.** Development after `0.8.0` ran under an
arch-managed fourth component (`0.8.0.1`) whose only job is to signal to the implementation cohort
that core text moved without an agent inventing a release number. **That component is stripped at
release, which is this.** Three normative rules in §5.2's dispatch pseudocode carry inline
`(normative, 0.8.2)` tags — those were written ahead of the version, not left behind by it, and they
are correct as of this release.

- Initial public research-preview release.

### Changed — the `system/peer` identity entity is pinned to the ECFv1-SHA-256 floor (v7.77)

**No wire renumber, no new opcode** — the locked wire core is untouched ([ADR-0002]). Raised by an
implementation (with two green tests) after `SPECIFICATION-FORMAT.md` §8.4.6 pinned `{peer_id_hex}` to the
floor while leaving the identity entity on its author's home format. **Those two halves are unsatisfiable off
the floor**: `{peer_id_hex}` is simultaneously a path segment and an identity-reference equality operand, and
§1.8 / §4.5a ruled the two roles in opposite directions. Pinning only the path segment produces **two
`content_hash`es for one identity** — the state §1.8 exists to prevent — and turns capability-grant
verification into `401` on any non-floor connection.

- **§4.5a item 1a (new, normative).** The `system/peer` entity a peer presents is authored under ECFv1-SHA-256
  unconditionally, whatever the connection's active format and whatever the peer's home format. It is the one
  wire/identity-surface entity with **no author-chosen content** — its data is wholly recoverable from the
  public peer-id — so every consumer derives its hash rather than fetching it.
- **§4.5a item 1** no longer lists the identity entity among entities following the active format; **item 4**
  now states that identity-equality holds *across* connections, not only within one, and that one derivation
  function is the conformant shape.
- **§1.8** — the authored identity hash and the floor-derived hash are now the same bytes by construction, so
  "MUST NOT recompute" stops being a coincidence preserved per-connection and becomes an identity. **The
  prohibition is unchanged and unweakened**; it simply can no longer contradict §8.4.6's derivation.
- **§1.2** — one named exception to "a peer's persistent state is uniformly its home format."

**What this deliberately does not do:** it does not make the floor mandatory for peers. A non-floor **home**
format stays fully runnable — §1.2 still governs all stored content, §4.5a still governs envelope framing,
capabilities and signatures. Exactly one entity type, of three public fields, is pinned. The alternative
(promote §8.4.6's "effectively mandatory" prose to a `[MUST]` on peers) was **rejected**: it retires
`hash_formats` negotiation as a live wire surface and makes any non-floor conformance arm illegal by
construction rather than merely divergent.

### Changed — the test-vector corpus is de-versioned; the crypto-agility corpus has one copy

`specs/test-vectors/v767/` is **deleted**. The crypto-agility corpus had two committed copies — a
working copy stamped for spec revision v7.67 and a de-versioned publish form — and they collapse
into `specs/test-vectors/crypto-agility/`. `agility-SEEDS.md` → `SEEDS.md`;
`agility-vectors-v1.{diag,cbor}` → `agility-vectors.{diag,cbor}`.

**No vector value changed and the artifact did not move** —
`b5484e84dd2cddfa7d3cc8a041deba92cb29615aedb2180e31d8b6910ac5b648`, 10874 B, before and after. A
corpus is now identified by **its name and its artifact's sha256**, never by a version stamp; the
history that a filename integer pretended to carry lives in `crypto-agility/CHANGELOG.md`, added
here. The corpus-process rules that had accumulated in the working copy's `SEEDS.md` land as
`GUIDE-CONFORMANCE` §5.1a–§5.1d, where procedure belongs.

The second copy was the drift surface, not protection against it: the two copies diverged four
separate ways in one week. What replaces the `.cbor` byte-identity invariant is the
source-produces-artifact gate, which is the check that actually catches drift.

**`test-vectors/ecf-conformance/conformance-vectors-v1.*` deliberately keeps its `-v1` stamp** in
this release. Appendix E of `ENTITY-CBOR-ENCODING.md` states the corpus-version citation rule
normatively and independently, so retiring the stamp there is a normative core-spec edit that no
proposal yet covers. Tracked; it does not ship half-done.

### Fixed — the §3.9 type registry carried two superseded type strings

`ENTITY-CORE-MACHINE-SPEC.md` §3.9 still defined `system/protocol/inbox/{delivery,notification}` after both
renames were ratified 2026-08-10 in `EXTENSION-INBOX.md` §2.1 / `EXTENSION-SUBSCRIPTION.md` §2.2. Renamed, and
the block is now marked as a **reproduction** with its canonical home named — nothing gates spec-to-spec, so
this surfaced by reading, in an implementation, and would have kept not-failing.

### Changed — spec amendment 0.8.1 (cross-substrate hardening, before-freeze)

Surfaced by the cross-substrate conformance sweep across the generated-peer cohort (findings F31–F48 and the associated hand-offs).
**No wire renumber, no new opcode, no V8 semantic change** — the wire core stays locked ([ADR-0002]). Applied to
`ENTITY-CORE-PROTOCOL.md` (§4.2, §4.4, §4.6, §4.8, §5.2, §6.11, §6.7, §3.5, §3013) and `ENTITY-NATIVE-TYPE-SYSTEM.md`
(§4.4 table, §10.1 / Appendix B refs). **Per the conformance review, these split by validation requirement**
(HANDOFF-TO-ARCH-2026-07-27-0.8.1-ratify-preconditions):

**Bucket A — spec repair (a conformant peer passes unchanged; the spec contradicted itself, peers were already correct):**

- **F32 (§4.2/§4.4):** missing/unverifiable `author` is auth-class **401**, not a blanket 403 (reconciled with the §5.2a discriminator). Surfaced by two generated peers as a spec self-contradiction — peers already mapped `AUTHN_FAIL`→401.
- **UN-b/F48 (§4.6):** key_type-support validation hoisted to an ordered **step 0**, before identity binding → `400 unsupported_key_type`. Existing vectors (`AGILITY-UNKNOWN-1`, `NEGOTIATE-KEYTYPE-1`) already gate the ordering; `unsupported_key_type` present in 38/41 peers.
- **UN-a/F47 (§3013):** disambiguate the policy-path `{peer_pattern}` (hex-closed) from the capability `peers:` scope patterns (Base58); the proposed "add Base58 to §3013" was rejected.
- **RT-8 (§6.7):** optional MAY — return `404` (not `403`) for authz-denied to mask handler existence (must be consistent).

**Bucket B — new requirements (these change what a conformant peer MUST do; need cohort vectors — the ratify gate cannot certify them until vectors exist):**

- **F40 (§5.2):** scope matching is typed per-dimension (path-scope canonicalized, id-scope literal); the two MUST NOT be interchanged. **The cohort implements the semantics 0.8.1 now forbids** (id-scope dims routed through canonicalization, confirmed structurally in Go + Python) — symmetric-latent today, a live cross-peer ALLOW divergence where the two sides canonicalize asymmetrically. **Needs an accept-path vector.**
- **RT-13b (§6.11 a′):** new MUST — whole-frame write atomicity on a shared connection (no byte interleave). Unverified cohort-wide; a reachable class (Io, `A-IO-002`).
- **RT-6 (§4.6):** connect-handshake nonce single-use / freshness elevated SHOULD→MUST (scoped to the interactive handshake). Behavioral; compliance unverified cohort-wide.
- **RT-13a (§4.8):** store-safety explicitly includes reference counts / shared per-entity metadata. Behavioral **only on manual-memory substrates** (use-after-free class; C fixed, rest unverified); inert on GC/ARC peers.
- **RT-14 (§3.5):** lowercase-hex in **any** tree path segment is a general MUST (path segments case-sensitive). Generalizes a rule that previously bound only chain-participating caps; needs-check cohort-wide.

**F37 (type-system) — RESOLVED 2026-07-27 to the core name `system/peer-id` (spec repair; a conformant peer passes
unchanged).** F37's first pass (the cross-substrate hardening fold) had repointed the two dangling `system/peer.peer_id` refs to
`system/identity/peer-id`, matching the type system's own (mis-placed) definition — but `system/identity/` is the
**EXTENSION-IDENTITY** namespace, and `peer-id` is a **core** protocol primitive (bootstrap type #14, used in the
connect handshake before any extension loads). Placing a core type under an extension's namespace was the error;
the deferred "identity-namespace review" (`STYLE-NAMING-CONVENTIONS.md`) is now resolved. The type system is
reconciled to `system/peer-id` across all 19 sites (definition §4.8, bootstrap table, address-primitive lists,
type_refs); `ENTITY-CORE-PROTOCOL.md`, the cohort (36 peers), and the oracle core-type floor **already used the
core name** — so **no oracle change, no core-gate fingerprint move, no peer regen** (the F32/F48 pattern: the
cohort had converged correctly and the *spec* needed the fix). The 14-title-vs-15-row bootstrap-table mismatch stays
reconciled (bare `entity` un-numbered as the primordial co-arising root).

**Held / deferred:** **W6** (mint-time resource absolutization, §5.5/§5.5a) is a behavioral change gated on its own
§PR-8 conformance demonstration — authored, not folded. Appendix-B systemic regen (F37 `[K]`) and the Group-E
editorial one-liners (F36, format_code=128, F45, F33, F46, RT-10) are tracked follow-ons. Ratifies on the 28-peer
cohort re-run. The determination for findings F31–F46 and the named hand-offs is recorded in the Entity system architecture corpus.

### Added — non-interactive freshness knobs, W7 (0.8.1 — same cohort re-run)

Additive, deployment-elected freshness knobs — the §4.10 "declare and enforce a finite bound; the value is the
deployment's call" pattern applied to freshness. No wire renumber, no new opcode. Applied to `ENTITY-CORE-PROTOCOL.md`:

- **Knob 2 (§2881 / §5.1):** a deployment-declared, honored `revocation_propagation_bound` — makes the revocation exposure window `min(TTL_granularity, B)` reason-about-able (ratifies the "sync-latency-bounded" convention).
- **Knob 3 (§2966 / §5.10):** a declared cross-clock skew-tolerance `δ` — the relayed validity window is `[not_before − δ, expires_at + δ]`, declared not silent (`δ = 0` reproduces today's behavior; a *tolerance*, not clock sync).
- **Knob 1 (§210, security consideration):** the informed-deferral note — a relayed cap is authentic + authorized but not proven fresh; replay is bounded by `min(TTL, revocation_bound) ± δ` and defended primarily by handler idempotency. The strong mechanism (challenge-response over a relayed circuit) is a **deferred future extension** (rides RELAY Mode C).

Design: `EXPLORATION-NON-INTERACTIVE-FRESHNESS-AND-ANTI-REPLAY` + `ANALYSIS-NON-INTERACTIVE-FRESHNESS-CRITICALITY`, in the Entity system architecture corpus.

### Changed — cross-peer continuation bound (0.8.1; folds the built+green-3-way continuation/bounds work)

The continuation/network runtime is built and conformance-green three-way; these core-protocol deltas fold the
spec text up to the shipped wire. `chain_depth` is additive (MUST-ignore-unknown, beside `cascade_depth`) — no
wire renumber. Applied to `ENTITY-CORE-PROTOCOL.md`:

- **§3.11 `system/bounds`:** add the `chain_depth` field (all 3 impls ship it) — the deterministic causal-chain-length brake, inherited across the wire like `cascade_depth`, distinct from ttl/budget. Pin `chain_id` to a **single path segment** (was a UUID default with no format; marker path-safety depends on it).
- **§5.9 (Ruling 1):** pin cross-peer TTL — the resource backstop is decremented **once per dispatch (incl. sub-dispatches), never double-counted** at ingress *and* forward. Fixes the 9-vs-64 cross-impl divergence (Rust seeded no TTL; Python double-counted).
- **§5.9 (Ruling 2):** de-confound the magnitudes — the two MUST be **distinct** with `chain_depth` ceiling ≤ `ttl` seed (equal magnitudes let TTL mask the deterministic depth brake). **8× (seed 512) is the recommended default**, measured three-way 2026-07-27; a deployment MAY retune it for its fan-out. The conformance requirement is the *property* (the depth brake, not TTL, terminates a runaway), not the number — per the §4.10 doctrine.
- **§4.10(b) (Ruling 3):** disambiguate the reason codes — `chain_depth_exceeded` (400) is the **capability**-chain limit; the **continuation** causal-depth brake suspends with `bounds_exceeded` (429). Two mechanisms MUST NOT share a reason string; two implementations were colliding on one.

Governing record: `PROPOSAL-CONTINUATION-BOUNDS-PROPAGATION` (rev.2026-07-19), in the Entity system architecture corpus. The CONTINUATION-extension-side reconciliations (§3.6 step-6 refill→decrement, §3.7 resume-roots-depth-0, §3.9 wired framing, §6.2 monotonic clause) fold in place in `EXTENSION-CONTINUATION.md`.
