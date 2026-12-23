# PROPOSAL — post-0.8.4 -C: where a copy disagrees with its home, the home governs, and four places needed a ruling

**Status:** **Rows 57–70 (Amendments 5–10) folded 2026-12-21 at `ENTITY-CORE-PROTOCOL` 0.8.4.20 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.17 (§17). Row 22 is held (§5 Q2), so the proposal stays in `active/`.** DRAFT 1 — 2026-12-06. **Amendment 1 — 2026-12-06** (§6): rows 6, 37 and 40 ruled in full and landed;
rows 51–54 added; rows 24 and 46 named as moves. **Amendment 2 — 2026-12-06** (§7): row 37 withdrawn to held; the
channel is not where it is fixed. **Amendment 3 — 2026-12-06** (§8): rows 6 and 40 withdrawn to held; this
proposal now lands wording only. **Amendment 4 — 2026-12-08** (§9): rows 55 and 56, two class-B rulings where no
peer moves. **Amendment 4 folded at `ENTITY-CORE-PROTOCOL` 0.8.4.13 — 2026-12-09** (§10). **Amendment 5 — 2026-12-09** (§11): rows 57–60, from the 0.8.4.13 batch's build reports and the anchor's
rendering of the floor. **Amendment 6 — 2026-12-09** (§12): rows 61–64; two walker comments that disagree with their
homes, the peer's own `revoke`, and the authority every check at an in-process sub-dispatch runs on. **Amendment 7 — 2026-12-10** (§13): row 64 as ruled — a
peer's own act ends at the root, and a capability the dispatching handler supplies is the sub-dispatch's authority. **Amendment 8 — 2026-12-10** (§14): row 64 arm (d) — a write a handler's own code makes, with no dispatch, is the handler's, never the peer's own act. **Amendment 9 — 2026-12-10** (§15): rows 65–69, five places a text-only build could not derive: the serve bound is matched on its grants, `deliver_token` is typed, the revocation-propagation bound is a commitment and not a floor, ambient names the sender's gate, and an identity with no `key_type` verifies nothing. **Amendment 10 — 2026-12-10** (§16): row 70, §6.1's entity-native paragraph says `internal_scope` bounds every impure operation, and §6.8 says a caller-behalf act is bounded by the serve bound; the home governs. **Note — 2026-12-06:** rows 6 and 40 are proposed as their own items in
`PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND` (E6, E7).
Row 22 stays held: §5 Q2 is open, and the core's only callers of `check_grant_covers` (§6.2's `revoke` and
`configure`) pass the handler's own pattern, so no core answer waits on it.
**Proposes:** a ruling for every place in the core text where two statements of one rule disagree, or where the text
does not decide. The rulings are listed in one table (§2). Where a declared home already decides the answer, the
disagreeing copy is corrected to agree with it. Where nothing decides it, a ruling is made from the rule's purpose.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Model:** none needed. Each row names the operation or the home it rests on.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.2` · `ENTITY-NATIVE-TYPE-SYSTEM` 4.14. Coordinates in §2 are `0.8.4` lines
(sha256 `79f84bb1b76d3e05dfbba9690b745bda845f9965eab1fa6cb2d9e35157548668`), which are permanent.
**Landed:** each row names a place where two statements of one rule in the landed text disagree, or where it does not decide (§0, §2, and each amendment's table). Where a declared home decides, landed core already holds the answer and the copy is corrected to it; that is core's text, so the fix is core's. Where nothing decides (rows 59, 60, 65, 67, 69 and 70, each amendment's **Landed** or *the question* cell), the ruling is made from the rule's purpose and is core's because the rule is: the capability handler, the chain step, the tree handler's path check, §5.10 and §1.5.
**Requirement:** each rule has one reading, and the copies that remain say what their home says.
**Depends:** `PROPOSAL-POST-0.8.4-B-THE-CORE-TEXT-STATES-EACH-RULE-ONCE-AND-ITS-HISTORY-LIVES-BESIDE-IT` §1, which
deferred these places here: a cleanup that deletes a disagreeing copy silently picks a winner.
**Counterparty:** each row fixes what a caller receives: a code or a verdict at §5.2 and §6.2 (row 63: the peer's own `revoke` succeeds, so a withdrawal it makes reaches the remote; row 64: a sub-dispatch never spends the caller's authority, the confused-deputy harm).
**Contract:** DC-10 holds — every row is a caller-visible answer or a harm to a caller prevented · DC-13 holds — each row rules on existing core text and adds no mechanism · DC-7, DC-19 hold (row 64) · every other principle holds.

## §0 Why

An independent review compared 171 restating passages with their homes. 24 disagree: 11 contradict the home, 6 say
more than it does, and 7 cite the wrong home. Re-reading the copies that were left in place after the one-home pass
found 14 more disagreements and 8 homes that are narrower than the rule they state. Four further places were ruled
earlier and never written into the text. Three of the disagreements give two conforming peers different answers on
the wire.

## §1 The sort

Each row is one of three classes:

| class | what | what lands |
|---|---|---|
| **A — the home decides** | a declared home (a section that says it is the rule's home, a `[MUST]`, or normative pseudocode the prose defers to) states the rule, and a copy disagrees | the copy is corrected, or replaced by a reference. No obligation moves for a peer that follows the home |
| **B — a ruling, no peer moves** | the text does not decide, and the ruling changes nothing a peer emits or accepts | the ruling and its edit |
| **C — a ruling that can move a peer** | the text does not decide, or decides insecurely, and the ruling changes an answer on the wire | the ruling is stated here; the edit waits until implementations confirm or contest it |

A class-A row marked **wire** has a copy whose literal reading would give a different answer from the home. A
peer built from that copy is corrected by the home, as for any defect.

## §2 Rulings

| # | where (`0.8.4`) | the disagreement | ruling | class |
|---|---|---|---|---|
| 1 | §1.4 L394, L415–L426 | a bare `*` in a grant pattern resolves to the local peer | **§5.5a governs:** a capability's peer-relative pattern resolves in its granter's frame. A granter can lend only its own namespace; the local reading would let a foreign granter's bare `*` grant the verifier's tree | A, wire |
| 2 | §2.5 L725 | `system/hash`'s first byte is the format code | **§1.2 governs:** the leading bytes are a varint; a code at or above `0x80` is two bytes. `ENTITY-NATIVE-TYPE-SYSTEM` §4.5 states the same defect in the `system/hash` type definition (`byte_size: 1`); that definition is hashed into the floor, so it moves with the floor's type definitions (§4) | A |
| 3 | §4.5 L2146 | a binding's negotiation is "bound into the binding value", on every binding | **§4.0 C-4 governs:** bound, or otherwise unalterable, on a binding that provides C-4 | A |
| 4 | §4.5 L2148 | a peer MAY reject an unsupported `key_type` at `peer_id` decode | **§1.2 and §7.3 govern:** such a key type addresses and is addressed; it is refused where a signature under it must be verified | A, wire |
| 5 | §5.5 L3598, L3617 | chain depth 64 is a SHOULD in one place and a MUST in another | **§4.10 (b) governs:** a finite declared maximum; 64 is the named default, and a deployment may raise it | A |
| 6 | §5.5 L3753–L3756, §5.2 L2586 | the order of an empty interval and *not yet valid* | **An empty interval is `capability_expired`, decided before the clock comparisons.** It is a property of the signed bytes, so every verifier agrees on it, and "expired" names the right remedy: such a statement never becomes valid. §5.5's walker already orders it so | C |
| 7 | §5.6 L4038 | child scopes "MUST carry the same excludes" | **`scope_subset` governs:** each parent exclude is covered by a child exclude; a wider one grants less | A, wire |
| 8 | §5.10 L4157–L4159, §6.2 L4290 | skew `S` is a Layer-1 input in §6.2 and absent from §5.10's list | **`S` is a Layer-1 input beside `t`.** It is declared (`hello` `skew_ms`) and already applied at MUST, so it meets §5.10's criterion | B |
| 9 | §6.2 L4425, L4427 | `revoke`'s and `configure`'s writes are "under the handler's own grant" | **§6.2's *A handler's own grant* governs:** a built-in's write that its operation authorizes against the caller's capability on the written path is bounded by the operation's text and that check. §6.8 row 2 (the handler's own grant) governs writes made on the handler's own behalf. Bounding `register` by its own grant would need a universal grant, which *No default grant* forbids | B |
| 10 | §6.6 L5038 | an in-process dispatch MUST resolve by tree walk, against §1.11's boundary-only contract | **No conflict:** §1.11 frees internals whose observable results match, and §6.6 requires exactly that. No edit | — |
| 11 | §6.6 L5042 | "MUST NOT branch the dispatch chain on shape", with no exception | **§6.8 item 1 governs:** the absent-grant exception its neighbours already state applies here too | A, wire |
| 12 | §6.8 L5077 | a handler SHOULD receive only the grants it needs; no handler has authority beyond its grants | **§6.2's *No default grant* and *A handler's own grant* govern** | A |
| 13 | §9.1 L5701 | unknown-format-code preservation cited to §1.8, §2.10 | **`ENTITY-CBOR-ENCODING` §5.4 is the home.** No conflict with §1.2's refusal, which applies to a hash the peer decodes, verifies or matches; one it only carries is preserved. §1.2 gains that cross-reference | A |
| 14 | §9.1 L5706 | `renew` cited to §4.1, §4.6, §4.7 | **§4.4 is its home** | A |
| 15 | §9.1 L5726 | an unmatchable exclude "excludes EVERYTHING" | **§5.4 governs:** a path-scope exclude, reaching neither `operations` nor `peers` | A, wire |
| 16 | §9.1 L5736 | the install-pattern derivation and a worked example cited to §6.13 | **§6.2 is the home;** there is no worked example | A |
| 17 | §9.1 L5740, §6.3 L4706–L4710 | the `{include: []}` construction cited to §5.2 | **§5.4 is the home** | A |
| 18 | §6.1 L4183, §6.9a.0 L5234, §9.1 L5749 | four bootstrap handlers, or `system/type` required | **§6.9 governs:** three handlers MUST exist; the types handler SHOULD, where type validation is supported | A |
| 19 | §3.3 L964, §9.1 L5761, §6.2 L4279 | a 404 raised inside a handler for an absent entity is stated only in copies; §6.2 lacks it and §6.7's masking | **§6.2, the home, states it,** and points to §6.7's masking | A |
| 20 | §9.1 L5773 | request-time `DENY` maps to 403 except `unresolvable_grantee` | **§8.3, which the row names as its home, governs:** every request-time authentication failure is 401, as is `unresolvable_grantee`; an authorization `DENY` is 403 | A, wire |
| 21 | §5.2 L2576, §5.5 walker | `verify_request` reduces the walker to a boolean, and the walker reads its own clock | **§5.2's order and §5.10's single sample govern.** The walker takes `t` and `S` from its caller; on the request path its validity tests are step 4's; `verify_request` returns the walker's own refusal code at the chain step. As written, a stale capability answers `capability_denied` at the chain step and step 4's codes are unreachable | A, wire |
| 22 | §5.2 L2866–L2887 | `check_grant_covers` matches the handler dimension against an unresolved URI | **Dimension 1 reads what `check_permission` is given for the same target:** for a target on this peer, the pattern of the handler that resolves it (§6.6); for another peer's, the target's peer-relative path (§1.4, outbound sub-dispatch). The pseudocode that computes this is owed, with the extension pseudocode that calls the helper | B, held |
| 23 | §3.2 L876, §3.5 L1058 | a signature is found by `target` alone | **§7.3 governs:** located by signer and target | A |
| 24 | §4.6 L2225 | the responder SHOULD recompute each entity's content hash | **§1.8 item 1 governs:** every key is bound at the receive boundary | A |
| 25 | §4.11 L2375, L2410 | the receive boundary's causes, listed two ways | **The home's own reason decides:** a frame that does not decode, or exceeds a bound before it does, has no name its responder can establish. The home's list gains size, framing and nesting depth | A |
| 26 | §1.4 L212, L374 | "peer-relative" without the reserved prefixes | **§1.4 *Peer-relative paths* governs:** `./`, `../` and `*/` are not peer-relative | A |
| 27 | §6.9a.0 L5242 | authenticate unions the policy entry's grants whatever its state | **§4.4 governs:** an expired entry, or one whose `minted_under` is dead, matches and grants nothing | A, wire |
| 28 | §6.11 L5381 | "one rule binds" the choice of `request_id` | **§3.2's format rule and §4.2a's resend rule** both bind it | A |
| 29 | §6.5 L4975, §9.1 L5745, §6.3 L4613 | the handler-level path check is `check_path_permission`, "not secondary (§5.2)" | **§6.3 governs:** row 1 has one algorithm, `check_caller_path`; "not secondary" is §5.4's | A, wire |
| 30 | §3.6 L1356 | an unreadable `peers` value "satisfies no dispatch" | **§3.6 rule 2 governs:** it satisfies no check that decides authority, listings included | A, wire |
| 31 | §3.6 L1126, L1133, L1211–L1212 | constraint and allowance values "MUST be byte-equal" | **§5.6 governs:** byte equality is the default, and a handler-verified attenuation may relax it | A |
| 32 | §6.13 L5416 | `unregister` restated without its 404 | **§6.2 governs:** a path with no handler answers `404 not_registered` | A, wire |
| 33 | §6.2 L4344, L4360 | a finding identifier used as a section label | the label is removed; the section is cited by its title | A |
| 34 | §6.9a.1 L5293 | policy paths resolve "on the caller's `system/peer` hash only" | **§6.2's *Resolution* governs:** hex, then Base58, then `default` | A |
| 35 | §6.9a.0 L5220 | a citation to a §10.1 that does not exist | the sentence goes; §9.4 already says why no artifact is tested | A |
| 36 | §3.4 L1019 | `params` sentences follow "What follows is `result`'s rule" | **`params` is bound at MUST at member types;** the sentences after the turn speak of `result`. §1.8's note on `params` and `result` follows | A |
| 37 | §4.0 L1875, §4.2 L1963 | "a `connect` operation has no effect beyond its own session", while a fresh mint revokes the identity's tokens on every session | **Security.** `renew` is an unauthored connect operation. Over a binding without integrity, a party on the path can inject one, and its mint revokes the identity's token on its secure sessions: a repeatable cross-session denial of service from the insecure session, which is what the invariant exists to prevent. **A fresh mint revokes beyond its own session only when the exchange is attributable to the identity:** `authenticate` on any binding (its proof is signed over a fresh binding value), and `renew` on a secure binding. `renew` on a binding that is not secure replaces only its own session's token. §4.0's list of places that read whether a binding is secure gains this one, as the invariant requires | C |
| 38 | §3.5 L1040–L1044, §4.5a L2168, §7.4 L5550; NTS §10 L1486 | sentences that accept an older format by naming its version | **No legacy path.** §3.5 already makes a three-field `system/peer` non-conformant, so the coexistence comment states a path the text forbids, and it goes. A refusal keeps its rule without the version | A |
| 39 | §6.2 `keep` | for a remote caller "the `identity` and `key_type` checks cannot fail" | **The `key_type` check cannot fail once `identity` passes, because that identity is the author's, verified at the handshake; the `identity` check can** | A |
| 40 | §6.2 `keep` | the resource arm's codes "as §3.3 assigns them" | **A trailing `/` names a listing, never a binding (§1.4), so it is `400 malformed_resource`; an empty target is answered at resource admission, `400 invalid_path`** | A |
| 41 | §5.6 `granter_peer_id` | "every caller denies" names no code | **At a mint, `403 scope_exceeds_authority` (the subset cannot be shown); in chain verification, `403 capability_denied` at the chain step** | A |
| 42 | §9.0 oracle carve-outs | written as an example list | **By subject:** a check whose fixture or route needs a handler, operation or tracked root outside the core set is out of profile, gated on the peer's claimed profile, never inferred from a 404 | A |
| 43 | §5.1 L2426 | one code for every authorization failure | **§5.2's order governs;** the chain step's other refusals are named by reference | A |
| 44 | §5.2a L3190 | the discriminator omits its two carve-outs and cites the wrong home for the auth codes | the carve-outs are named; the auth codes' home is §3.3's 401 row | A |
| 45 | §5.2a L3188 | the table claims every `DENY` surface | **§5.2's order is the complete list;** the table lists the surfaces whose code is not the 403 default | A |
| 46 | §5.8 L4105 | the sender includes one granter identity and one signature per link | **§5.1's receiver half governs:** every granter, signer and grantee identity, and every signature | A |
| 47 | §6.5 L4954 | 501 is reached "only where permission passed" | **§5.2's order governs:** after the handler-grant validation too, and for a handler with no runnable body | A |
| 48 | §5.2a, the `scope_exceeds_authority` row | `delegate` is missing | **§6.2's *Mints at a caller's request* governs:** `delegate` is a mint | A |
| 49 | §6.2 `request` step 2 | hex, then `default` | **§6.2's *Resolution* governs:** hex, then Base58, then `default` | A, wire |
| 50 | §7.3 L5491 | §4.6 and §3.5 are said to cite §7.3 as their authority | neither does; the clause goes | A |

## §3 What lands, and how it is checked

- **Class A and class B land now**, as ordinary edits under this proposal. No obligation moves for a peer that
  follows the home. A class-A row marked *wire* is a correction to a copy, and the change notes name it.
- **Class C waits.** Rows 6 and 37 are stated here and land after implementations confirm or contest them.
- **Row 22 waits for its pseudocode**, written with the extension pseudocode that calls the helper.
- **Each edit is checked** by the core's gates (`spec check` on both corpora, `spec provenance`); a copy replaced
  whole by a reference is also a ledger row with the verdict `RULED`, naming the row of §2 that ruled it.
- **The version moves once**, by one increment of the fourth component, when class A and B have landed.

## §4 What this does not do

- Move the floor's type definitions (the core and `ENTITY-NATIVE-TYPE-SYSTEM` define six of them differently). That
  changes the floor digest every peer computes, and it is its own proposal.
- Change the tree layer's delete semantics, or split the conformance section. Each changes what is tested.

## §5 Open

1. Rows 6 and 37: whether any implementation already answers otherwise, and what it costs to change.
2. Row 22: how a probe on a local target names the resolving handler's pattern, given that §1.4 has no operation that strips a peer segment from a path.

## §6 Amendment 1 — the held rows ruled, four more rows, and two moves the first change notes missed

An independent re-reading of the `0.8.4.3` text against this table confirmed every class-A and class-B edit, and
found what this amendment closes. Rows 6 and 37 were held to learn whether any implementation already answers
otherwise and what changing it costs. Both are now known from source: the empty-interval order matches what
implementations of `0.8.4` already answer, and the change row 37 needs is one check in the function that serves
`renew`. They land with this amendment.

| # | where | the disagreement | ruling | class |
|---|---|---|---|---|
| 6 | §5.5 *Validity*, §5.2 step 4 | the ruling as first written ("before the clock comparisons") did not place itself against §5.5's `[MUST]` that a `created_at` later than `now + S` is decided before the interval test; and step 4 called two undefined tests in the other order, so on the request path an empty interval whose `not_before − S` is ahead of `now` answered `capability_not_yet_valid` | **The order is: the `created_at` test, then an empty interval (`capability_expired`), then `start − S`, then `end + S`.** §5.5 *Validity* states it; step 4 states the four tests in that order and the undefined names go. The walker already runs them so | C, wire, landed |
| 37 | §4.0, §4.1, §4.4, §4.7 step 2 | as first ruled, `renew` on a binding that is not secure "replaces only its own session's token". **A token is the identity's, not the session's:** §4.1 lets `authenticate` return a token already delivered, and holds at most one live token per identity, so the plain session's token can be the secure session's, and replacing it revokes it there | **On a binding that is not secure, `renew` is not served.** It is refused at §4.7 step 2 with `501 unsupported_operation`, as by a responder that does not implement it, and mints and revokes nothing; the remedy is the same, a fresh exchange. §4.0's invariant is stated as what it protects: **a connect operation reaches beyond its own session only when the identity sent it** — `authenticate`, whose proof the identity signs over the session's fresh binding value, or any connect operation on a secure binding, which carries only the authenticated peer's frames. §4.0's list of places that read whether a binding is secure gains `renew`. §9.1's revocation row refers to §5.1 rather than restating it. `ENTITY-CHANNEL-PLAIN` §4 and §5 follow: its table rated an injected `renew` as costing only the session it is written on | C, wire, **security**, landed |
| 40 | §3.3 (the concrete-path clause), §6.2 `keep` | `keep` answered a trailing `/` with `malformed_resource`, but §3.3's concrete-path clause names only a pattern, so the text did not decide, and no other resource-requiring operation stated it | **§3.3's definition of `malformed_resource` decides the class** (*a resource target present and not a usable path for this operation*): an operation that requires a resource targets a binding, and a trailing `/` names a listing, never a binding (§1.4). §3.3's concrete-path clause states the case for every resource-requiring operation, and `keep` refers to it | C, wire, landed |
| 51 | §4.7, the retired codes | *"`invalid_signature` is superseded by `authentication_failed`"* lost its scope with its history note, and §4.7 cites it as a precedent for a MUST NOT | **In its siblings' form, scoped to the connect path:** retired there, and a responder MUST NOT emit it there. Step 2's code is already `authentication_failed` at MUST, so no peer moves. `EXTENSION-IDENTITY`'s own `invalid_signature` is a different surface and is untouched | A |
| 52 | §4.7, `invalid_request`'s second population (`0.8.4` L2279) | *"a frame whose root entity is neither EXECUTE nor EXECUTE_RESPONSE"*, without the responder's first frame | **§4.11 and §3.3 govern:** the exception for the responder's first frame, whose root is its `hello` | A |
| 53 | §5.6 *Split grants* | the child *"never drops"* an exclude, while `scope_subset` lets one wide exclude cover two narrow ones | **`scope_subset` governs:** every parent exclude stays covered | A |
| 54 | §4.6 *Hardening (SHOULD)* | the heading is a SHOULD and its first sentence states §1.8 item 1's MUST | the heading moves to the one SHOULD sentence | A |

**Two moves the first change notes did not name.** Row 46: a sender built from `0.8.4` §5.8 carried one granter
identity and one signature per link, and a receiver reads every granter, signer and grantee identity from the
request (§5.1), so such a sender's delegated request is refused. Row 24: `0.8.4` §4.6 made the receive-boundary
binding a SHOULD at `authenticate`, and §1.8 item 1 makes it a MUST. Both are named in the next change notes, as is
row 40.

**What row 37 costs.** An implementation that serves `renew` reads the session's binding in the function that
serves it, and refuses on one that is not secure. An implementation that has not built `renew` builds it to this
rule. **The standing authority scenarios that use `renew`** — a root issued from a policy entry at
connect or `renew`, renewal under `ttl_ms`, and asking for more access — hold unchanged over a secure binding;
over a binding that is not secure their renewal step is a fresh exchange, which mints from the same policy entry. §5 Q1 is answered for rows 6 and 37. §5 Q2 (row 22) stays open.

## §7 Amendment 2 — row 37 is withdrawn, and what Amendment 1 landed, by kind

**Row 37's ruling in §6 is withdrawn.** It made `renew` depend on the channel, and what the protocol does does not
depend on the channel it runs over: a binding protects or does not protect the bytes, and everything that carries
authority is signed. The defect row 37 found is in the operation. `renew` is unsigned, and its mint revokes the
identity's token on every session that holds it, so a `renew` written by someone other than the identity reaches
sessions it was never sent on. **The fix belongs in `renew`:** it becomes attributable to the identity on every
binding, for example by carrying the identity's signature as `authenticate`'s proof does, so a `renew` the identity
did not send is refused wherever it arrives. That design is its own proposal, after the cleanup. Until then the text
is `0.8.4.3`'s at every place row 37 touched (§4.0, §4.1, §4.4, §4.7 step 2, §9.1), and `ENTITY-CHANNEL-PLAIN` is 1.5.

| kind | rows | state |
|---|---|---|
| wording; no answer moves | 51, 52, 53, 54 | landed `0.8.4.4` |
| change notes only; the text had already moved at `0.8.4.3` | 24, 46 | named in `0.8.4.4`'s change notes |
| an answer moves | 6, 40 | landed `0.8.4.4` |
| an answer moves; security | 37 | **landed `0.8.4.4`, withdrawn `0.8.4.6`; held** |
| pseudocode owed; no answer moves | 22 | held |

## §8 Amendment 3 — rows 6 and 40 are withdrawn; this proposal lands wording only

**Rows 6 and 40 change an answer on the wire, and they were landed without the approval a change of behaviour
needs.** This proposal is a cleanup: where a copy disagreed with its home and the home decides, the copy was
corrected. Rows 6 and 40 are not that. In each, the text did not decide, and the ruling picks an answer a peer
emits. A peer that answered the other way changes what it emits. Both are withdrawn to held, and each becomes its own
proposal, taken up after the cleanup.

- **Row 6.** §5.5 *Validity* and §5.2 step 4 are `0.8.4.3`'s again. Step 4 still names two tests the text does not
  define; defining them is the ruling, so it waits with the ruling.
- **Row 40.** §3.3's concrete-path clause is `0.8.4.3`'s, and `keep`'s resource arm is `0.8.4`'s: *"as §3.3 assigns
  them"*. Its first ruling in §2 was classed A, and was wrong: no home decided a trailing `/`, so it was class C
  from the start.

| kind | rows | state |
|---|---|---|
| wording; no answer moves | 51, 52, 53, 54 | landed `0.8.4.4` |
| change notes only; the text had already moved at `0.8.4.3` | 24, 46 | named in `0.8.4.4`'s change notes |
| an answer moves | 6, 37, 40 | **held**; each its own proposal, after the cleanup. The text is as it was before each |
| a ruling the text did not make | 22 | **held** (§5 Q2); its own proposal |

**Checked after Amendment 3.** Row 40 was classed A and was C, so every other row that landed was re-read against
its home in the pinned `0.8.4` text. Class A, wire (rows 1, 4, 7, 11, 15, 20, 21, 27, 29, 30, 32, 49): each home
stated the ruling at `0.8.4` — §5.5a's granter frame; §1.2's allocated `key_type` that *addresses and is addressed*;
`scope_subset`'s coverage loop (its comment said *inherit*, its code checked coverage); §6.8 item 1; §5.4's path-scope
arm; §8.3; §5.5 *Validity*'s *emitted at validity's step* with §5.10's once-sampled `t`; §4.4's dead entry; §6.3's
row-1 algorithm; §3.6 rule 2; §6.2's `404 not_registered`; §6.2's *Resolution*. Class B: row 8 records an input
already declared and applied at MUST; row 9's home is §6.2 *A handler's own grant* (*bounded by that operation's text,
not by its grant*), so it is class A. **No other row moves an answer.**


## §9 Amendment 4 — 2026-12-08: two places the text does not decide, ruled where no peer moves

Both rows are class B: the text does not decide, and the ruling changes nothing a measured implementation emits or
accepts. Origin: a blind read of the `0.8.2.31` → `0.8.4.11` text crossed against seven generated implementations
(findings F345 and G-17), verified against `0.8.4.12`.

| row | where | the question | ruling | class |
|---|---|---|---|---|
| **55** | §6.2 *The signature handler* (*"required of a peer that hosts a handler that keeps a signature, and only of that peer"*); §6.2's manifest annotation; §9.0's core profile; §9.5 *The conditional class* | Is `system/signature` required at every core peer? Every core peer stores grant signatures: `register` write 4, and a holder keeps its links' signatures (§6.5). Read literally, that makes `system/handler` *"a handler that keeps a signature"*, and every core peer owes the signature handler | **No.** The requirement is on a peer that **hosts** a handler whose operations keep signatures **for a caller** (an extension's). A peer's own keeping is a peer-level write under `keep`'s contract (§6.8) and needs no handler at `system/signature`. §9.0 lists four core handlers, §9.5 puts `system/signature` in the conditional class, and `POST-0.8.3.30-C`'s DRAFT 4 says the same (*"so the core floor does not move"*) | B |
| **56** | §6.9a's L0 write-set, item 4 (*"Each is written with its issuance record (§5.1)"*) | Does a tree-as-trust-root seed entry (§6.9a.0 shape 2) get an issuance record? §5.1 records a root *"the peer would honor if presented"*, and a policy entry is never presented | **No.** A detached-signature seed entry is written with its record; a tree-as-trust-root entry is not a presentable root and has none. Each token minted from it is recorded at its mint (§5.1). Not observable: the harness *"MUST NOT enumerate artifact paths"* (§6.9a.0) | B |

**Why neither moves a peer.** Row 55: a peer hosting `keep` stays conformant (the conditional class applies wherever
the handler is registered), and a peer that hosts none was conformant by §9.0 already. Both owe `keep`'s contract at
every pointer they write. Row 56: no check can see an issuance record for an entry nothing presents.

**What a check set does with row 55.** At a peer that registers no handler at `system/signature`, the rows that drive
`keep` have no input. `PROPOSAL-POST-0.8.3.38-B-A-ROW-WHOSE-INPUT-A-PEER-CANNOT-HAVE-IS-NOT-APPLICABLE-THERE-NOT-A-SKIP`
Amendment 1 records them as not-applicable there, never as a pass.

**Proposed text.**

- **Row 55, §6.2**, *"The signature handler is required of a peer that hosts a handler that keeps a signature, and only
  of that peer."* becomes:

  > The signature handler is required of a peer that hosts a handler whose operations keep a signature for a caller
  > (an extension's), and only of that peer. **A peer's own keeping is not that `[MUST]`:** the grant signature
  > `register` writes and the link signatures a holder keeps (§6.5) are peer-level writes under `keep`'s contract
  > (§6.8), and need no handler at `system/signature`.

  The manifest annotation reads *"; [MUST] for a peer that hosts a handler whose operations keep a signature for a
  caller (§6.2)"*. In *Authority is on the operation*, *"a handler of the peer's own keeps one through `keep` as
  well"* becomes *"a handler of the peer's own keeps one under `keep`'s contract as well"*.
- **Row 56, §6.9a, item 4**, *"Each is written with its issuance record (§5.1)."* becomes: *"Each detached-signature
  entry is written with its issuance record (§5.1). A tree-as-trust-root entry is not a root that is presented, and has
  none; each token minted from it is recorded at its mint."*

| kind | rows | state |
|---|---|---|
| a ruling, no answer moves | 55, 56 | **for fold**; wording and two class-B rulings, checked by `spec provenance` |

---

## §10 Amendment 4 folded — 2026-12-09

Rows 55 and 56 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.13, as §9 proposes: §6.2's signature-handler sentence, the
manifest annotation and *Authority is on the operation*'s clause (row 55); §6.9a item 4 (row 56). Class B: no peer
moves. The scoring that follows from row 55 folds in the same cut as
`PROPOSAL-POST-0.8.3.38-B-A-ROW-WHOSE-INPUT-A-PEER-CANNOT-HAVE-IS-NOT-APPLICABLE-THERE-NOT-A-SKIP` Amendment 1, and the
reference oracle records the eighteen `keep` rows that way (go `8ab9b8f2`). Row 22 stays held; this proposal stays active
for it.

## Cell disclosure

**Read from:** `entity-core-keystone` `a4bae8cd` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's 138 cells are relations of `check_permission` (42), `check_path_permission` (32) and
`scope_subset` (64). Rows 55 and 56 say which peer hosts a handler and which seed entry has an issuance record. Neither
calls the three or moves a code a cell names.

---

## §11 Amendment 5 — 2026-12-09: four more places, from building the batch and rendering the floor

Origin: the anchor rendered the `0.8.4.11` type floor from the blocks, and found F359, F360 and, with the reference
oracle, G-K08e-12; the reference oracle's reply to the anchor raised G-K08e-9; a kernel's report on `-K` raised A-K-1.
Each was read against `0.8.4.13`.

| row | where | the question | ruling | class |
|---|---|---|---|---|
| **57** | §9.5, *A core block determines its published entity* | The rule writes `extends` *"only where the block has it"* and says nothing of `fields`. A block that writes none (`system/protocol/envelope`, `system/envelope`) is published with `fields` absent or `fields: {}`? Absent and `{}` are two content hashes | **As written: each member only where the block, or the home definition, writes it.** A block with no `fields` member is published with none. A home that writes `fields: {}` (`ENTITY-NATIVE-TYPE-SYSTEM.md` §4.9, `system/deletion-marker`) is published with `{}`; `ENTITY-CBOR-ENCODING.md` §4.1 Rule 6 forbids omitting it. Each type has one home, so it has one spelling and one hash. A check compares the published entity's bytes, or its content hash, with the home's rendering. A decoded comparison treats absent and `{}` alike and cannot see the difference | B: the text decides it; a publisher that drops an empty `fields` is a defect against §4.9 and Rule 6 |
| **58** | `ENTITY-NATIVE-TYPE-SYSTEM.md` §5.4, the composition example | The example's `core/envelope` (`root` and `included` as `primitive/any`, no `key_type`) differs from its home, core §3.1. §9.5 makes a copy a reference to its home, but the example reads as a definition | **The example becomes the home's published form**: `root: {type_ref: "core/entity"}`, `included: {map_of: {type_ref: "core/entity"}, key_type: "system/hash", optional: true}`, with a line naming core §3.1 as the home | wording |
| **59** | §6.2 `revoke`; §1.2 `ZERO_HASH` | `ZERO_HASH` *"is never a content hash"* and is recognized *"wherever this document names it"*. `revoke.token` does not name it: is a `revoke` of `ZERO_HASH` a marker written at `revocations/00…00`, or a refusal? | **`400 invalid_params`.** `token` names the capability token to revoke, and `ZERO_HASH` can never be one, so the request names nothing `revoke` acts on. That is the handler's judgment of `params.data` (§5.2: member types stops at `params.data`). The other zero spellings (`h''`, `h'00'`, 32 or 34 zero bytes) are malformed hashes, and are refused there the same way. §6.2 names `ZERO_HASH` at `revoke`'s input | A: a peer that writes the marker moves |
| **60** | §5.2 *The order*, the chain step's pass 1; §5.6 *Ingest* | A link whose `expires_at`, `not_before` or `created_at` is not a `primitive/uint` is malformed, *"the `capability_denied` disposition of §5.2"*. Which step? At collection, as a link that does not decode, or in a pass? With a second fault in the chain the code differs | **Pass 1, the structural pass.** Collection reads only each link's `parent`, and a token with an unrepresentable time decodes as an entity. Its fault is the shape of its own fields, which is what pass 1 judges for every link before any is looked up. Pass 1's list gains *"a temporal field that is not a `primitive/uint` (§5.6)"* | A, narrowly: only an input with a second fault at collection (`400 chain_depth_exceeded`, a `parent` under an unrun format) moves |

**Proposed text.**

- **Row 57, §9.5**, *"…is published at `system/type/T` as `{type: "system/type", data: {name: "T", extends: "P",
  fields: {m: S, …}}}`, with `extends` only where the block has it;"* becomes *"…, with `extends` and `fields` each only
  where the block has it, and as the block writes it: a block that writes `fields: {}` is published with `{}`, and one
  that writes no `fields` with none (`ENTITY-CBOR-ENCODING.md` §4.1 Rule 6);"*.
- **Row 58, `ENTITY-NATIVE-TYPE-SYSTEM.md` §5.4**: the `core/envelope` example's `fields` become
  `"root": {"type_ref": "core/entity"}` and
  `"included": {"map_of": {"type_ref": "core/entity"}, "key_type": "system/hash", "optional": true}`, and the comment
  above it reads *"; core/envelope's published form; its home is ENTITY-CORE-PROTOCOL.md §3.1"*.
- **Row 59, §6.2**, after *"The `revoke` operation accepts a `system/capability/revoke-request`;"* add *"a `token` that
  is `ZERO_HASH` (§1.2) names no token and is refused **`400 invalid_params`**;"*.
- **Row 60, §5.2 *The order***, pass 1 becomes *"over every link, the structural tests: the type, a temporal field that
  is not a `primitive/uint` (§5.6), M3, and a path-scope pattern that canonicalizes to `NEVER_MATCH`
  (`403 capability_denied`);"*. §5.6 *Ingest*'s *"Refusal is the `capability_denied` disposition of §5.2"* gains
  *", at the chain step's structural pass"*.

**What a check set does.** Row 57: compare a published type's content hash with the home's rendering, never the decoded
shape. Row 59: `revoke` with `token: ZERO_HASH` → `400 invalid_params`; the control, a well-formed hash no token has →
`200` and a marker. Row 60: a leaf with `expires_at: -1`, in a chain one link too deep → `400 chain_depth_exceeded`
(collection precedes pass 1); the control, the same leaf in a chain within the bound → `403 capability_denied`. Row 59
also settles the reference oracle's `revoke_token_other_zero_spellings_400_invalid_params`: `400 invalid_params`.

| kind | rows | state |
|---|---|---|
| wording, and a ruling no measured kernel's answer moves | 57, 58 | **for fold** at the next cut |
| a ruling that moves a code | 59, 60 | **for build**; each folds when two kernels answer its row as ruled |


---

## §12 Amendment 6 — 2026-12-09: two walker comments, the peer's own `revoke`, and the authority at a sub-dispatch

Origin: the formal-model seat's read of the folded `0.8.4.13` text (formalization `-09-a` §5.1, §5.2: FM-09a-1,
FM-09a-2); py `-09-a` §3 items 1 and 2 (SA-PY-154, and a pointer beside go's G-09b-9). Each was read against
`0.8.4.13`. Row 64 generalizes the ruling on rust `A-466-2` and go G-09b-9 (arch `-09-d` §3) from the tree's
admission to every check at an in-process sub-dispatch.

| row | where | the question | ruling | class |
|---|---|---|---|---|
| **61** | §5.5 `verify_capability_chain`, the preamble comment; §1.4's presented-authority arm | The comment says *"`validity` is false on the request path, where every link's validity is §5.2 step 4's, judged after scope over the same collection; every other caller passes true"*. §1.4's arm is a caller (the same preamble: it *"calls this DIRECTLY"*), and §1.4 says the sender *"MUST NOT refuse on a check that reads its own clock `[MUST]`: `expires_at` or `not_before` against now, a `created_at` later than `now + S`, or the `now + S` bound on `child_ttl`"*. Read literally, the comment has the sender judge validity on its own clock | **§1.4's arm passes false.** There validity is the target's, on arrival, and nothing at the sender runs it. `check_delegation_caveats` measures `child_ttl` there as `expires_at - created_at`, as its own inline comment already says (*"at a sender presenting a target-minted credential (§1.4): expires_at - created_at"*). §5.5's prose already says so (*Validity*: *"At a sender presenting a credential its target minted (§1.4), this test does not apply, as the interval test does not"*), and so does §5.7's (*"the halves of this rule that read the clock are the target's"*) | wording: the comment disagrees with its home, §1.4 |
| **62** | §5.2 *The order*, the chain step's pass 4 | Pass 4 reads *"link by link from the leaf, each link's signature, grantee, validity and delegation"*. On the request path validity is judged after scope (*The order*: *"scope … → validity of every link"*), and the walker's comment says so (*"On the request path (validity false) these are step 4's, after scope (§5.2)"*). A leaf that is expired and outlives its parent is `capability_expired` by pass 4 read alone, and `capability_denied` by the walker | **The walker is right.** Pass 4 gains the parenthesis the walker's comment already states | wording: the list disagrees with *The order* above it |
| **63** | §6.2 *`revoke` and `configure` are authorized on the path they write*; §6.2 *Mints at a caller's request*; §6.8's row table, row 3 | §6.2 says *"A null caller capability is no authority here, as at §5.2"*. Is the peer's own `revoke` a null capability? py refuses it `403`; go admits both `revoke` and `configure` (py SA-PY-154) | **No, and the text decides it.** The peer's own acts *"are an explicit state of the dispatch, never a null capability (§5.2)"* (§6.2), and a peer-root dispatch is judged by *"no check"* (§6.8, row 3). The peer's own `revoke` passes the path check, as its `configure` does | A: py moves |
| **64** | §5.2 `check_permission`'s three-valued authority, state (b); §6.8 *Propagated caller capability is not a dispatch gate*; §6.2's path check | At an in-process sub-dispatch, under which authority does the serving handler run its own checks (§6.2's `check_grant_covers` on P, and every other)? py bounds them by the **propagated** caller capability where one is present; so does go | **Every check the serving handler runs at an in-process sub-dispatch is judged under the sub-dispatch's authority: §5.2 state (b), the dispatching handler's grant, and never the propagated caller capability.** The text decides it (below). This generalizes the A-466-2 ruling, made for a handler's own-behalf tree access, to every sub-dispatch | A, security: py and go move |

### §12.1 Row 64: what the text says, and why it is a security ruling

**§5.2, the authority is three-valued**: *"(b) GRANT — an in-process sub-dispatch. The authority is the executing
handler's grant (§6.8: gate on the handler grant, never on the propagated caller capability — the confused-deputy
door)"*, and *"(c) ABSENT — a sub-dispatch whose parent holds no handler grant and for which no explicit capability was
supplied. This MUST deny (403)."* State (c)'s *"whose parent holds no handler grant"* fixes whose grant (b) is: the
dispatching handler's.

**§6.8 says the same, four ways:**

- *"The authorization decision for an internal sub-request is made on the **executing handler's grant** (§6.5), never
  on the propagated caller capability."*
- *"The propagated `caller_capability` exists for exactly two purposes: (a) the caller-specified-path authorization
  check a handler performs **`[MUST]`** when it acts on a path the caller named (§6.7), and (b) history attribution via
  the emit pathway"*. That is the deputy's own row-1 check of its own verified caller, and attribution.
- Row 1 of its table: the authority for a path in service of the caller's request is *"the capability of the principal
  the access serves — the caller's verified capability (§6.7), or a **standing** capability … **never a propagated
  one**"*.
- *"An implementation MUST NOT fall back to the propagated caller capability to authorize a sub-dispatch that the
  executing handler's own grant does not permit — doing so is a confused-deputy escalation."*

**Why it is security.** When the propagated capability is broader than the dispatching handler's grant, a handler that
sub-dispatches `revoke` (or `configure`, or any operation whose serving handler checks a path) acts with its caller's
authority on a path its own grant does not cover. That is the escalation §6.8 forbids, and §6.8 says why no check set
has caught it: *"the defect is wire-invisible, because both readings produce a well-formed response and differ only in
which authority was consulted."* It shows only by its effect.

**What the kernels read.** Go: `ActAuthority` (`core/handler/handler.go`) returns `CallerCapability` when it is
present, before `SubDispatchGrant`, and a sub-dispatch's child context carries its parent's `CallerCapability`
unchanged (`core/protocol/local.go`, `childCallerCap`), read at go `e3990d90` on 2026-12-09. Py reports the same reading
at py (py `-09-a` §3 item 2), and says that if state (b) means every handler-side check, all three kernels read it
otherwise. Rust moved A-466-2 at the tree's admission (rust `-09-d`, G-09e-12); its other checks at a sub-dispatch were
not measured here.

### §12.2 Proposed text

- **Row 61, §5.5 `verify_capability_chain`'s preamble**, *"`validity` is false on the request path, where every link's
  validity is §5.2 step 4's, judged after scope over the same collection; every other caller passes true."* becomes:

  > `validity` is false on the request path, where every link's validity is §5.2 step 4's, judged after scope over the
  > same collection, and on §1.4's presented-authority arm, where validity is the target's, on arrival, and the sender
  > MUST NOT refuse on its own clock (§1.4); there check_delegation_caveats measures child_ttl as
  > expires_at - created_at. Every other caller passes true.

- **Row 62, §5.2 *The order***, pass 4 becomes *"4. link by link from the leaf, each link's signature, grantee, validity
  and delegation (on the request path, validity is step 4's, after scope, not this pass's)."*
- **Row 63, §6.2**, after *"A null caller capability is no authority here, as at §5.2: the peer's own withdrawal is a
  peer-level write (§6.8) or a dispatch presenting an authority that covers P."*, add:

  > A dispatch that is the peer's own act (§5.2) is not a null capability, and passes this check.

- **Row 64, §6.2**, after row 63's sentence, add:

  > At an in-process sub-dispatch, `caller_capability` here is the sub-dispatch's authority: the dispatching handler's
  > grant (§5.2, state (b)), never the propagated caller capability (§6.8).

  **Why the sentence, though the text decides it.** The call at this site spells its argument `caller_capability`, and
  that spelling is what both py and go followed to the propagated value. The sentence costs one line and removes the
  reading at the one place an implementer reads it. It adds no rule: §5.2 (b) and §6.8 already state it.

**What a check set does.** Row 61: an outbound sub-dispatch presenting a target-minted credential whose leaf is
expired by the sender's clock and not by the target's → the sender sends it, and the target answers. Row 62: a leaf
that is expired and outlives its parent → `403 capability_denied` (the chain step); the control, a leaf that is
expired and within its parent → `403 capability_expired`. Row 63, in process: the peer's own `revoke` of a token it
issued → `200` and a marker; the control, a sub-dispatch whose parent holds no handler grant and presents nothing
(§5.2 (c)) → `403 capability_denied`. Row 64, in process (the wire road it waited on, `-D` Amendment 4, is withdrawn): a handler whose grant does not cover a revocation path, serving a caller whose capability does,
sub-dispatches `revoke` of that path → `403 capability_denied`; the control, the handler's grant covers it → `200`.

| kind | rows | state |
|---|---|---|
| wording: a comment and a list that disagree with their homes; no measured kernel moves | 61, 62 | **for fold** at the next cut |
| a ruling the text decides, that moves a kernel | 63 (py), 64 (py, go; security) | **for build**; each folds when two kernels answer its row as ruled |

## §13 Amendment 7 — 2026-12-10: row 64 as ruled — a peer's own act ends at the root, and a capability the dispatching handler supplies is the sub-dispatch's

Origin: the three kernels built row 64 and read it two ways at two points: go `-09-h` §4 (R-A4), rust `-09-e` §6 item 2
(A-64-1 (1), (2)), py `-09-c` §3 items 1, 11 (SA-PY-163). Each was ruled once. **§13 replaces §12.2's row 64 sentence;
rows 61–63 stand.**

### §13.1 The peer's own act ends at the root (A-64-1 (1)) — ⛔ security

**The split.** Rust keeps the peer's own act at the root only. Go and py keep it through the whole sub-dispatch chain the
peer started: every sub-dispatch below a peer-root dispatch is judged as peer-root, with no check.

**Ruled: at the root only. Rust is right; go and py move.** The peer's own act is the dispatch the peer makes. Every
sub-dispatch beneath it is made by a handler, and runs under §5.2 state (b), the dispatching handler's authority, as any
other sub-dispatch does. §6.8 decides it twice: *"WHICH authority the handler-level check runs against is selected by
WHETHER THE ACCESS SERVES A LIVE CALLER'S REQUEST, **never by who initiated the chain**"*, and *"Authority only narrows"*:
from the peer root to a handler's grant, and further at every sub-request.

**Why it is security.** Read the other way, any handler the peer starts — a timer, a hook, work at startup —
sub-dispatches with no check at all. That gives root authority to code the peer did not write, and every extension the
peer installs runs some. A chain the peer starts that then fails because a handler's grant does not cover what it
touches is **a finding about that grant**, never a reason to propagate the root.

**Proposed text.** §6.8's row table, row 3, *"a **peer-root** dispatch — the peer acting as tree owner"*, gains in its
first cell: *"— the dispatch the peer itself makes, and no other. A sub-dispatch a handler makes beneath it, a handler the
peer started included, is not one: it is §5.2 state (b) `[MUST]`."* §6.2's sentence after the peer's own acts
(*"They are an explicit state of the dispatch, never a null capability (§5.2)"*) gains: *"That state ends at the dispatch
the peer makes; a sub-dispatch beneath it runs under the dispatching handler's authority (§6.8)."*

### §13.2 A capability the dispatching handler supplies is the sub-dispatch's authority (A-64-1 (2), SA-PY-163, R-A4)

**Agreed by all three:** §12.2's sentence names only *"the dispatching handler's grant"*. A handler that supplies a
capability for a sub-dispatch, its verified caller's for an access serving that caller (§6.8 row 1), narrows, and that
capability is what the sub-dispatch's checks read. §5.2 (c)'s *"no explicit capability was supplied"* already implies
it. Row 64's sentence at §6.2 becomes:

> At an in-process sub-dispatch, `caller_capability` here is the sub-dispatch's authority: the capability the
> dispatching handler supplied, else its grant (§5.2, state (b)); never the propagated caller capability (§6.8).

### §13.3 Rows, and what moves

Row 64's check set (§12.2, in process) gains two arms:

| arm | input | expected | control |
|---|---|---|---|
| **(b) supplied** | a handler whose grant does not cover a revocation path, serving a caller whose verified capability does, sub-dispatches `revoke` of that path **supplying that caller's capability** | `200` and a marker | §12.2's arm: the same sub-dispatch supplying nothing → `403 capability_denied` |
| **(c) beneath the root** | a handler the peer started itself (a timer or a hook: a peer-root dispatch), whose grant does not cover a revocation path, sub-dispatches `revoke` of that path | **`403 capability_denied`** | the peer's own `revoke` of the same path, made directly → `200` (row 63) |

| kernel | moves |
|---|---|
| go | the peer's own act ends at the root (`ActAuthority`; §13.1) |
| py | the same |
| rust | nothing |

**State** in §12.2's table is unchanged: row 64 is **for build** and folds when two kernels answer its arms as ruled.

## §14 Amendment 8 — 2026-12-10: row 64 arm (d) — a write a handler's own code makes is the handler's

Origin: go `-10-b` §3 item 1 (arch B-513 ①), from building §13. **§13 stands; §14 adds one arm to row 64.**

### §14.1 The question

§13 rules on sub-dispatches. Go has five sites where extension code marks a **write it makes without dispatching** as
the peer's own act: three IDENTITY hooks (on an attestation's arrival, a revocation sweep, a peer-configuration
cascade), ROLE's exclusion sweep, and REVISION's completion of an unfinished apply. §6.8 *Autonomous writes* gives such
a write the handler's grant. §6.8 *Peer-level writes* (*"code that writes to the entity tree outside the handler
dispatch chain … bypasses capability verification"*) and §6.2's list (*"the peer's own acts — startup, local
configuration, the handlers it registers itself"*) can each be read to cover it. **Which governs?**

### §14.2 Ruled: the handler's grant. The test is whose code it is — ⛔ security

**A write is the peer's own act only when it is the peer's own code: the code that runs as tree owner, which §6.8 lists as administrative
operations, application integration and post-construction setup.
Code a handler runs — a hook, a sweep, a timer, a recovery, at startup or later — is that handler's, and its writes
are §6.8 *Autonomous writes*, under its grant (row 2) `[MUST]`.** Where it runs does not change whose it is: a hook
that writes directly instead of dispatching is still its handler's.

The text already says so in three places, and §6.2's list is the only one that reads the other way:

- §6.8 *Autonomous writes* names exactly these cases: *"subscription delivery, background sync, scheduled operations
  … the handler is both the author (local peer identity) and the authority (handler grant)."*
- §6.2's same paragraph, one sentence on: *"A handler that mints on its own behalf is not the peer's own act."* A
  handler that writes on its own behalf is not one either. *"The handlers it registers itself"* names the peer's act of
  registering them, not what they do afterwards.
- §13.1: *"any handler the peer starts — a timer, a hook, work at startup"* runs under its own authority.

**Why it is security.** It is §13.1's escalation by a different road. Read the other way, every installed extension can
make any write with no check by not dispatching it. The trigger is often data another party sent: an attestation's
arrival, a revocation, a delivery. A grant that does not cover what a hook must write is **a finding about that grant**,
declared where the extension states it, as §13.1 says of a sub-dispatch. It is never a reason to treat the write as the
peer's.

**REVISION's completion of an unfinished apply** is the one site where our own draft said *"the peer's own act"*
(`PROPOSAL-A-KEPT-VERSION-KEEPS-EVERY-BYTE-IT-NAMES-AND-A-CONFIG-DELETE-NAMES-ITS-PREFIX` §3f.3, §3f.5). That draft
left *"what marks an act as the peer's own"* to this one. Under §14.2 the completion is the REVISION handler's code. It
cannot run under that handler's grant, which never authorizes a binding write (§3f.5). It cannot run as the peer's own
act either, because then the authority for its writes would be read from the `applying` record, a tree entity any
holder of that path can write. **That draft's §3j rules what authorizes it: the standing capability the apply ran
under, kept in the record.** This proposal moves nothing there.

### §14.3 Proposed text

- **§6.8 *Peer-level writes***, after *"The peer is operating as the tree owner."*, add:

  > Only the peer's own code is peer-level. Code a handler runs — a hook, a sweep, a timer, a recovery, at startup or
  > later — is that handler's, whether or not it dispatches, and its writes are *Autonomous writes* under its grant
  > `[MUST]`.

- **§6.2**, *"The peer's own acts — startup, local configuration, the handlers it registers itself — "* becomes
  *"The peer's own acts — startup, local configuration, registering its own handlers — "*. §13.1's added sentence
  (*"That state ends at the dispatch the peer makes …"*) gains: *"; what a handler it registered does later, a write
  with no dispatch included, is that handler's (§6.8)."*

### §14.4 Rows, and what moves

Row 64's check set (in process, as §12.2 and §13.3) gains:

| arm | input | expected | control |
|---|---|---|---|
| **(d) a hook's write** | a handler's own code, run with no caller and no dispatch (a hook on an arrival), writes a path its grant does not cover | **refused**; nothing is written at the path | the same write to a path its grant covers → written, attributed to the handler's grant |

| kernel | moves |
|---|---|
| go | IDENTITY's three hooks and ROLE's exclusion sweep run under each handler's grant. REVISION's completion moves per that draft's §3j |
| py | the same sites, none dispatching (py `-10-a` §4 item 1): IDENTITY's arrival effects and revocation sweep (marked the peer's own act), the peer-configuration cascade and ROLE's exclusion sweep (no capability), and more of the same kind: ROLE's definition watcher (a hand-built `*/*/*` grant), the auto-version timer, the subscription engine's lost markers, compute's reactive re-evaluation. Each runs under its handler's grant |
| rust | unmeasured: check each extension's hooks for writes marked as the peer's own |

**What it costs the extensions.** Each extension whose hooks write must state the grant they need. `EXTENSION-ROLE`
and `EXTENSION-IDENTITY` do not today (arch B-515). Until they do, an implementation installs the grant its hooks
need, and the grant is what bounds them.

**State:** §12.2's table is unchanged. Row 64's arms (a)–(c) fold as §13 says, and arm (d) does not hold them. **Arm (d)
and §14.3's text are for build**, and fold on their own when two kernels answer (d) as ruled.

## §15 Amendment 9 — 2026-12-10: five places a text-only build could not derive

Origin: the anchor built one generated peer from the `0.8.4.15` text alone, logged every reading before any oracle
ran, and then measured which MUSTs the other generated peers had not reached. Each was read against `0.8.4.15`, and each was classed first by whether landed core
already decides it.

**Landed:** §6.3 `serve_bound` and `check_path_permission`, read whole with §5.5a's frame note and §6.8 row 1: they
contradict, so the text cannot decide row 65. §3.2's block with §5.2 *How deep member types goes* and *Member types
judges only the members §3.2 declares* decide row 66; this is wording. §5.10 *Revocation-propagation bound*, read
whole: its two sentences contradict, and nothing in core can honor the first, so the text cannot decide row 67. §1.4
PD-2, §3.2, §4.2a, §4.4 and §5.2 step 3 decide row 68; this is wording. §1.5 *Where this binds*, read with §5.2 step 2
and §5.5's signature pass: the prose decides row 69 and the pseudocode disagrees with it.

| row | where | the question | ruling | class |
|---|---|---|---|---|
| **65** | §6.3 `serve_bound`, `check_caller_path`, `check_path_permission` | `serve_bound` returns `{data: {grants: max_scope}}`, which has no type. `check_caller_path` passes it to `check_path_permission`, which opens *"if authority is null or not decodable as a capability … return DENY"*, and the comment there makes the type part of decoding. Read literally, every handler that declares `max_scope` refuses every caller path | **The ceiling is matched on its grants, in the local frame, and is never type-tested.** The landed text says what a bound is: *"A bound is not an authority … it confers nothing"*. The type test (folded after `serve_bound`) exists so that no entity other than a token is read as authority, and the bound is no one's authority. It is computed by the peer from the manifest and the handler's own grant. Both are read in the local peer's frame, as §5.5a's note in `check_path_permission` already says of *"the serve bound, ctx.handler_grant"*. Giving the bound the token type would not fix this: the token block requires `granter` and `grantee`, and a bound has neither | A: the literal reading moves. The reference kernel already answers as ruled (`CheckCallerPath` matches the ceiling's grants against the local frame) |
| **66** | §3.2 `deliver_token`; §5.2 member types | §3.2's block declares `deliver_token: system/hash` with *"meaning: EXTENSION-INBOX"*, and §5.2 types every member §3.2 declares. §5.2 also says *"A peer MUST NOT refuse an extension's member at core member types."* Is `deliver_token: 5` a member-types `400`? | **Yes: `400 invalid_request`.** §5.2's rule is about members that §3.2 does **not** declare, and its own first sentence says so (*"judges only the members §3.2 declares"*). `deliver_token` has been a declared member since `0.8.4.11` (`-E`), beside `deliver_to`, which member types already judges. Typing it is what §5.2's rationale asks for: every peer publishes the block, so every peer gives the same answer whichever extensions it runs. Left to INBOX, a peer without INBOX and a peer with it would answer one input two ways. *Meaning* names whose semantics the member carries, not who judges its type | B: the text decides it. An oracle row written before `0.8.4.11` that expects `401` for a mistyped `deliver_token` under a bad signature moves to `400 invalid_request` |
| **67** | §5.10 *Revocation-propagation bound* | *"A peer that participates in cross-peer capability flows MUST declare a finite `revocation_propagation_bound`"*, then *"A peer that declares no bound … MUST NOT advertise reason-about-able revocation."* The second licenses what the first forbids | **The second governs. A bound is a commitment a peer MAY make, and a peer that makes it declares it and honors it.** Without a bound, a cap's revocation exposure is bounded by its TTL, which core already enforces at every peer. A core peer cannot honor a finite bound on its own: §5.1 checks the markers a peer holds, and the only things that bring it markers from another peer are sync and subscription, which are extensions. As a floor, the first sentence binds every core peer to a commitment it cannot keep, names no site to declare it at, and has no check. No implementation declares one. ⛔ **Security:** the change removes no assurance. The floor was never met or checked, so the real exposure bound has always been TTL. The text now says so, which a deployment that needs a short window must know, instead of implying a bound no peer gives | B: no peer moves |
| **68** | §1.4 PD-2, the ambient arm | *"Ambient — no credential is presented."* What `capability` does an ambient sub-dispatch carry on the wire, and what does a target do with none? | **Ambient names the sender's gate, never the wire form.** Like every authored EXECUTE, the sub-dispatch carries a `capability` (§3.2). That is a capability this peer holds from the target, normally the grant the target delivered at the handshake (§4.4), and it is the request's authority at the target (§4.2a). A target refuses an authored request with none, `403 capability_denied` (§5.2 step 3). *"Presented"* in PD-2 means the dispatching handler chose to present a target-minted credential to **its own** gate so that it relaxes Dimension 4. A sender that sends no `capability` is non-conformant at the sender | wording. The reference kernel answers as ruled: its ambient arm is refused at the sender's gate, and a sub-dispatch that passes carries the connection's capability |
| **69** | §5.2 step 2; §5.5's single-sig signature | The pseudocode reads *"if not verifies_key_type(author.data.key_type): return INVALID(unsupported_key_type)"*. §1.5 binds the 400 to *"a `key_type` string"*. What does an author whose entity names no `key_type` get? | **The prose: `401` for an author, `403 capability_denied` for a single-sig granter.** `400 unsupported_key_type` tells the caller *"I do not verify your algorithm"*, which is something they can act on. An entity that names no algorithm is not an identity this peer could verify under any algorithm, so the request has no verified signer. That is the signature step's answer. The multi-sig arm already answers this way (*"not counted"*) | A, narrowly: a peer that reads the pseudocode literally moves |

**Proposed text.**

- **Row 65, §6.3.** `check_path_permission`'s loop, from *"for grant in authority.data.grants:"* to its final
  *"return DENY"*, becomes `grants_allow(operation, canonical_path, grants, handler_pattern, frame, local_peer_id)`.
  `check_path_permission` keeps its canonicalization, its type test and its frame, and ends
  `return grants_allow(operation, canonical_path, authority.data.grants, handler_pattern, frame, local_peer_id)`.
  `check_caller_path`'s last line becomes:

  ```
    ; The ceiling is a bound, not an authority (serve_bound): it is never
    ; type-tested and has no granter to resolve. Both its sources, the
    ; manifest's max_scope and the handler's own grant, are read in the
    ; local peer's frame (§5.5a).
    return grants_allow(operation, canonicalize(path, local_peer_id), ceiling.data.grants, handler_pattern, local_peer_id, local_peer_id)
  ```

  *"Row 1 has one algorithm"* is unchanged. `check_path_permission` is still single-authority.
- **Row 66, §3.2.** The comment on `deliver_token` becomes *"; meaning: EXTENSION-INBOX; typed at member types (§5.2)"*.
  In §5.2 *Member types judges only the members §3.2 declares*, *"A peer MUST NOT refuse an extension's member at core
  member types"* becomes *"A peer MUST NOT refuse, at core member types, an extension's member that §3.2 does not
  declare"*.
- **Row 67, §5.10.** *"A peer that participates in cross-peer capability flows MUST declare a finite
  `revocation_propagation_bound` — the maximum latency …"* becomes *"A peer MAY commit to a finite
  `revocation_propagation_bound` — the maximum latency …"*. *"The *value* is a deployment choice; the requirement to
  **have, declare, and honor** a finite bound is the floor."* becomes *"The value is a deployment choice. A peer that
  commits to a bound declares it and honors it `[MUST]`."* After *"MUST NOT advertise reason-about-able revocation."*
  add *"Its exposure is bounded by each capability's TTL alone. Core alone brings a peer no marker from another, so
  honoring a bound rests on the mechanism that does, sync or subscription."*
- **Row 68, §1.4 PD-2.** The ambient bullet gains, after its first sentence: *"Ambient names the sender's gate, not
  the wire: the sub-dispatch is an authored EXECUTE and carries a `capability` (§3.2), a capability this peer holds
  from the target, normally the grant delivered at the handshake (§4.4). A target refuses one with none, `403
  capability_denied` (§5.2)."*
- **Row 69, §5.2 step 2**, before *"if not verifies_key_type(author.data.key_type):"*:

  ```
    if author.data.key_type is not a string:          ; names no algorithm, so
      return AUTH_DENY                                ; nothing verifies it (§1.5)
  ```

  **§5.5's single-sig signature**, before *"if not verifies_key_type(granter.data.key_type):"*,
  `if granter.data.key_type is not a string: return DENY  ; 403 capability_denied (§1.5)`. §1.5 *Where this binds*
  gains: *"An identity entity that names no `key_type` string is not refused for its key type. It verifies nothing:
  `401` as an `author`, `403 capability_denied` as a granter."*

**What a check set does.** Row 65: register an entity-native handler whose manifest declares `max_scope`, and call it
on a path inside both the caller's capability and `max_scope` → admitted. The control is a path inside the caller's
capability and outside `max_scope` → refused. Row 66: `deliver_token: 5` under a signature that does not verify →
`400 invalid_request`. The control is the same request with `deliver_token` absent → `401`. Row 68: an authored
EXECUTE with no `capability` from the session's own peer → `403 capability_denied`, as the reference oracle's
`no_capability_rejected` already drives. Row 69: an `author` whose `system/peer` has no `key_type` → `401`. The control
is `key_type: "no-such-algorithm"` → `400 unsupported_key_type`. Row 67 has no check, and that is part of the ruling.

| kind | rows | state |
|---|---|---|
| wording, and a ruling no measured kernel's answer moves | 66, 67, 68 | **for fold** at the next cut |
| a ruling that moves a code | 65, 69 | **for build**; each folds when two kernels answer its row as ruled |

Not here: the anchor's K-10c-3 is a `GUIDE-CONFORMANCE` sentence (the dialed session stays open after the answer),
and K-10c-6 (§5.9 bounds propagation, built at no peer the anchor generates) is a candidate check the anchor put to the
reference oracle.

## §16 Amendment 10 — 2026-12-10: row 70, the ceiling on an entity-native handler's caller-behalf act

Origin: a kernel building row 65's refused half needed an entity-native handler that acts for its caller, and found
the ceiling on that act stated two ways.

**Landed:** §6.1's entity-native paragraph: *"the handler's declared `internal_scope` bounds all of its impure
operations"*, then, for an operation *"on the caller's behalf"*, *"the ceiling is the handler's serve bound, which for an
entity-native handler that declares no `max_scope` is this same grant"*. §6.8, read whole, is the home of both rows:
row 2's authority is *"the executing handler's own grant, and only that"*; row 1's ceiling is the serve bound, and *"a
handler whose caller-serving reach exceeds its own grant MUST declare `max_scope`: its own grant is the authority it
spends for itself (row 2) … the serve bound is how far a caller may direct it"*. The two statements in §6.1 agree when
no `max_scope` is declared and disagree when one is: the first refuses a caller-behalf act inside `max_scope` and
outside the grant, which §6.8 admits. So the text decides, at its home.

| row | where | the question | ruling | class |
|---|---|---|---|---|
| **70** | §6.1, the entity-native paragraph | Does `internal_scope` bound an entity-native handler's caller-behalf act, or does the serve bound? | **The serve bound, as §6.8 says.** `internal_scope` bounds what the handler does on its own behalf (row 2). An act on the caller's behalf is row 1: the caller's capability MUST cover it, and the ceiling is the serve bound, the manifest's `max_scope` when declared and the handler's own grant when not. Both MUST pass. An entity-native handler is a handler: §6.8 makes no exception for how its body is written | A, narrowly: a peer that bounds a caller-behalf act by the handler's grant when `max_scope` is declared moves. With no `max_scope` declared, no answer moves |

**Proposed text, §6.1.** *"The expression runs under the handler grant — the handler's declared `internal_scope` bounds
all of its impure operations."* becomes *"The expression runs under the handler grant: the handler's declared
`internal_scope` bounds every impure operation it performs on its own behalf (§6.8 row 2)."* The next sentence's *"the
ceiling is the handler's serve bound, which for an entity-native handler that declares no `max_scope` is this same
grant"* becomes *"the ceiling is the handler's serve bound (§6.8): its `max_scope` when declared, and this same grant
when not."*

**What a check set does.** It extends row 65's check. Register an entity-native handler with `internal_scope` G and
`max_scope` M, where M covers a path p that G does not, and give the caller a capability covering p. The handler's
expression performs an impure operation on p on the caller's behalf → admitted. The control is a path the caller's
capability covers and M does not → refused. With no `max_scope`, the same handler refuses p, because the ceiling is G.

| kind | rows | state |
|---|---|---|
| a ruling that moves a code at a peer that declares `max_scope` on an entity-native handler | 70 | **for build**; folds with row 65 when two kernels answer both as ruled |

## §17 Fold record — 2026-12-21, rows 57–70 at `ENTITY-CORE-PROTOCOL` 0.8.4.20 and `ENTITY-NATIVE-TYPE-SYSTEM` 4.17

- **Folded, as each amendment's proposed text reads:** row 57 (§9.5); row 58 (`ENTITY-NATIVE-TYPE-SYSTEM` §5.4); row 59,
  whose sentence sits in §3.6 beside the capability handler's operations, where *"The `revoke` operation accepts …"*
  is, and not in §6.2 as §11 names it; row 60 (§5.2 pass 1, §5.6 *Ingest*); row 61 (§5.5's preamble comment); row 62
  (§5.2 pass 4, composed with the key-type parenthetical 0.8.4.14 added there); row 63 and row 64 as §13.2 rewords it
  (§6.2, after the null-capability sentence); §13.1's two sentences with §14.3's addition and its edit to the list of
  the peer's own acts (§6.2, §6.8 row 3); §14.3's *Peer-level writes* sentence (§6.8); row 65 (§6.3: the loop is
  `grants_allow`, which `check_path_permission` and `check_caller_path` both end in); row 66 (§3.2, §5.2); row 67
  (§5.10); row 68 (§1.4 PD-2); row 69 (§5.2 step 2, §5.5, §1.5); row 70 (§6.1). `CHANGELOG.md` carries the entry.
- **One home §15 did not name:** row 69's two inputs also get a row each in §5.2a's failure-mode table, beside the
  `unsupported_key_type` rows they would otherwise be read under. The table enumerates the class; §1.5 governs.
- **Wording rows** 57, 58, 61, 62, 66, 67 and 68 were *for fold at the next cut* when their amendments were written
  (§11, §12.2, §15). Rows 57, 58, 61 and 62 waited through five cuts (0.8.4.14 to 0.8.4.18) and rows 66–68 through three (0.8.4.16 to 0.8.4.18), with no reason recorded.
- **The fold condition for the rows that move a code:**
  - **59, 60, 69: P at go, rust and py** on one check set, `check_set_digest`
    `sha256:9341f2ea124692ba2dc29664323977b3903b9c3a7e2d7af708d833b5128c2f09` (validate-peer at go `5a00297b`,
    `--profile core`, `--posture signoff`, channel `ecs`; conformance run y, 2026-12-21):
    `revoke_rejects_zero_token`, `revoke_token_zero_hash_400_invalid_params`,
    `chain_unrepresentable_time_is_pass_1_after_collection`, `keytype_author_names_no_key_type_401`,
    `keytype_granter_names_no_key_type_403_capability_denied`.
  - **63 and 64 arms (a)–(c), in process:** go `TestPost084CAm7Row64b_…`, `…Row64c_…` (go `-10-b` §0); py
    `tests/integration/test_c_am6_rows_63_64_a_sub_dispatch_runs_under_its_own_authority.py` (py `-10-a` §0: row 64
    (b)/(c) answered as ruled); rust
    `core/peer/tests/a_sub_dispatch_runs_under_its_own_authority_never_the_propagated_capability.rs`, where §13.3 moved
    nothing.
  - **64 arm (d), in process:** go (`-10-e`, at the enforcement point, IDENTITY's arrival pass and ROLE's sweep); py
    (`-11-b`: twelve sites under their handler's grant); rust `core/peer/tests/row64_d_a_hooks_write_is_its_handlers.rs`.
  - **65 with 70, in process:** go `TestRow70_ACallerBehalfActIsBoundedByTheServeBound` (go `-11-b` §1.4), whose
    `CheckCallerPath` already matched the ceiling's grants in the local frame (§15); py
    `tests/integration/test_c_row_70_entity_native_caller_behalf_serve_bound.py`, whose admitted arm is a caller-behalf
    act inside `max_scope` and outside the handler's grant, which a type-tested ceiling refuses.
  - The in-process rows are each kernel's own report and test, read in its tree 2026-12-21; none is a cross-impl wire
    measurement.
- **Counterparty:** as the header says.

### Cell disclosure, rows 57–70

**Read from:** `entity-core-keystone` `5444dbf4` `2026-12-21` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are the relations of `check_permission`, `check_path_permission` and `scope_subset` over
the four scope dimensions. Row 65 moves `check_path_permission`'s grant loop, unchanged, into `grants_allow`, and has
`check_caller_path` call it on the ceiling's grants without the type test; no relation a cell names changes. Rows 63,
64 and 70 change which authority a check reads, not how a scope is matched. The other rows touch no scope relation.
