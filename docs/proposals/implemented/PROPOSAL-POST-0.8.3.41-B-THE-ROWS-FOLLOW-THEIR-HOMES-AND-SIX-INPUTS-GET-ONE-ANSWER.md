# PROPOSAL — post-0.8.3.41 -B: the rows follow their homes, and six inputs get one answer

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.42 (2026-12-01; §8), as DRAFT 11, everything except G6**, which waits (§6 Q1). With `ENTITY-CBOR-ENCODING` 1.18, `ENTITY-NATIVE-TYPE-SYSTEM` 4.14 and `ENTITY-CHANNEL-PLAIN` 1.4. Was: DRAFT 11 — 2026-12-01. For build. **Not a security fix, except G7 (DRAFT 5), which closes a disclosure
`0.8.3.41` already has. In the next release**, with
`PROPOSAL-POST-0.8.3.41-A-THE-ZERO-HASH-HAS-ONE-SPELLING-AND-A-PRESENT-EXPECTED-HASH-NEVER-WRITES-UNCONDITIONALLY`,
**except G6**, which needs a declaration designed and waits (§6 Q1). DRAFT 2 rules Q2 (**G7**: chain links and their
signatures resolve through the request's view) and Q3 (**R10**: §6.7's masking option is normative), adds **R11** (no
recorded peer outcome in normative text), and retires R7-a as a check. **DRAFT 3** takes the second check set's blind run
and review: G4 says the format test precedes the lookup (§1.2 already forbids reading an unrun format as a miss); G5
folds as a correction, since it moves no peer's obligation; G7 reaches every site that resolves a chain (§5.8, and the
identities in §5.5's walk) and its check is rebuilt on a store state the text creates (`keep`); R11 reaches every
recorded outcome and every named seat or implementation in core text, not seven sentences. **DRAFT 4** takes an
implementation's line-by-line review of DRAFT 3. **G4 was argued from the wrong premise:** `0.8.3.41` does not already
decide it, and a third answer (`400 invalid_request`, at member types) is read off the same text; G4 says member types
passes a hash that decodes, whatever its format. §1.2 refuses an unrun format named, but §5.1, §5.2's order and `verify_request` step 2 give a lookup and a
miss, `401`. Both are readings of the text, so a `401` there is not a `0.8.3.41` failure; G4 now picks one and amends
every site that carries the other, and G4-a drives a Reserved code every peer refuses. G7 names the six sites DRAFT 3
left reading `included` only and the one place a stored signature is looked for (§7.3, *Located by signer and target*).
R10 is scoped to the presented capability. R11 gains eleven sentences. G1 says the boundary precedes it. G5's citation
is corrected. **DRAFT 5** takes a second, independent reading of the contested points and the formal models' re-read.
**G7 is re-ruled: a request's chain is verified from what the request carries.** DRAFT 2 to 4 read the first sentence of
§6.5's paragraph (*"every consumer resolves a request's entities through the request's view"*) and not its last (*"A
capability that is not carried and is named only by hash is not presented"*, citing §6.8, where *"that the content store
holds it admits it for no one"*). The store arm DRAFT 4 added is withdrawn. Collecting the chain over the store, which
`verify_request` step 3 already does in `0.8.3.41`, tells a caller whether the peer holds a chain 64 or more links deep
under any hash it names. G7 now closes that disclosure. G4 counts three readings of `0.8.3.41`, scopes itself by §1.2's
own definition of an address, and amends the two sentences that say *"every hash"*. The member-types answer is a failure
against `0.8.3.41`, not a reading of it. G1 reaches only a frame that is an `authenticate`.
**DRAFT 6** takes an implementation's review of DRAFT 5. **G7 reaches every site that reads a request's chain:**
`verify_request` steps 4 and 4b read step 3's one collection, `is_revoked` walks that collection, and §5.1's sentences
that read the chain through the request's view are amended; marker and issuance-record reads stay where they are.
**`check_creator_authority` (§5.5) had the same disclosure:** its resolver reads the store, and its unreachable-chain
outcome precedes its writer test. Its store arms go too. G4 amends §1.2's refusal sentence (a value that is only
compared, and dropped when it does not match, is not resolved), and its format test reaches only a hash that decodes
(malformed wins, §4.11). G1: a frame refused before establishment for its size or nesting depth ends the session with
no byte, whatever the frame.
**DRAFT 7** takes the round's build at three implementations. **G4 tests every listed signer of a multi-granter** at
the chain step, whatever count the threshold has reached: §5.5's loops stop early, so a test made only where a signer is
looked up would answer by the signer's place in the list. At the leaf `grantee`, `ZERO_HASH` is recognized before the
format test, as `-41-A` Z1 says. **G7-c at `subscribe`** expects the deliver token's provenance refusal, which precedes
the creator-authority check. **G14 is new:** a dialer's establishment is bounded, finite and declared, and every
dispatch waiting on it fails with it.
**DRAFT 8**: G14-a is
driven through a dispatch that dials, `EXTENSION-NETWORK` `maintain-peer`. `GUIDE-CONFORMANCE` §7a's
`dispatch-outbound` sends its request back to the caller on the connection already open, so it never dials.
**DRAFT 9:** **G14 is in the release.** So is **R28**, moved here from `-41-C` §2:
§6.3's hash-mode `get` answers a `system/hash` entity whose `data` is the hash itself, a byte string, as the type
system already defines `system/hash`. §7 says what the fold rests on for this release.
**DRAFT 10** takes G14-a's first run at three implementations. **G14's bound is the establishment's, every transport
profile it tries included**, not each profile's: how many a dialer tries is the counterpart's signed transport set, so a
per-profile bound lets the counterpart set the wait. **A dispatch that waited on another's establishment answers as it
would had its own dial ended that way.** G14-a sends `maintain-peer` with `reconnect: false`, whose answer to a failed
connect is `502` whatever else the peer holds (`EXTENSION-NETWORK` §4.1). What a waiter answers with `reconnect` on
is `maintain-peer`'s own question, and `PROPOSAL-CONCURRENT-MAINTAIN-PEER-CALLS-ANSWER-AS-ONE-AT-A-TIME-AND-A-RELATIONSHIP-BEGINS-WHEN-IT-IS-ESTABLISHED`
(extension tier) answers it.
**DRAFT 11** takes a pass over generated implementations, which read §4.10(i) two ways: **resolving the
counterpart's name is part of the establishment**, inside the bound. The bound is what a waiting caller sees, and a caller
cannot tell a wait in name resolution from a wait in a silent connect.
**Tier:** core, with satisfaction-mode lines in `ENTITY-CHANNEL-PLAIN` §7.
**Requirement:** §9.1's preamble, *"the named section governs and the row is the defect"*, holds only if the rows say
what their homes say; and §4.7's purpose, *"two conformant responders never answer one input with two codes"*, holds
only where the text decides the input.
**Proposes:** **R1–R11** and **R28** (DRAFT 9; `-41-C` holds R12–R27), twelve corrections that bring a §9 row, a cross-reference or a scope sentence back to its home
(no peer's obligation moves); **G1–G7** and **G14**, eight inputs the text leaves open, each with a proposed answer.
**Origin:** the findings of an independent core check set (v0.1 DRAFT, §4: CSF-1 to CSF-37, read against 0.8.3.40),
each re-read against 0.8.3.41. CSF-28 is `PROPOSAL-POST-0.8.3.41-A-THE-ZERO-HASH-HAS-ONE-SPELLING-AND-A-PRESENT-EXPECTED-HASH-NEVER-WRITES-UNCONDITIONALLY`.
The rest are answered by text that already governs, or belong to an active proposal (§3).
**Model:** G7 rests on §1.12's P-13 (*knowing an entity's hash grants nothing*); the chain-verification models
let the attacker supply everything the verifier resolves, so they hold under it. G1, G3 and G7 touch text that models of the pre-establishment refusal, of replay and of chain
verification cite; they were re-read (DRAFT 5): G1 as narrowed and G7 as re-ruled move no modelled property, and G3
retires a replay restriction a model already marks as not transcribing the text. **DRAFT 6's additions were not
re-read by a model:** G1's size and depth sentence, and G7's `check_creator_authority` arm, which no chain model calls. **Nor were DRAFT 7's:** G4's every-signer sentence, which the multi-signature models' threshold count may cite, and G14, which no model covers.
**Layer:** §3.3 · §4.0 · §4.0a · §4.2 · §4.2a · §4.4 · §4.7 · §4.10(a), (d), and a new (i) (G14) · §4.11 · §6.3 `get` (R28) · §6.5 pseudocode and dispatch diagram · §6.7 ·
§9.1 · §9.3 · §9.4 · §1.2 · §5.1 (`is_revoked`, `resolve`, *Context requirements*) · §5.2 (the order, `verify_request`'s PRECONDITION and steps 2–3) · §5.2a · §5.5
(`verify_capability_chain`'s PRECONDITION, its grantee comment, `check_creator_authority`, the precedence note) · §5.8 · §6.5 *Every consumer resolves* · §9.5a ·
R11's sites (§0) · `ENTITY-CHANNEL-PLAIN` §4, §7.
**State:** R1–R9 and R11 change no behaviour. R28 changes none at a peer that already answers what `0.8.3.41` obliges. R10 pins one: under a capability that covers the handler for another
operation, the denied operation is `403`, never the masking `404`. G1–G5 each pick one of the conformant readings; none
widens what a peer honors beyond what the governing text already grants. **G7 narrows** (DRAFT 5): a chain's verdict
no longer depends on what the peer's store holds, as §6.5's last sentence and §6.8 already require. **So does `check_creator_authority`'s** (DRAFT 6). **G14 adds an obligation** (DRAFT 7): a dialer bounds its establishment. It moves no peer that already does.

---

## §0 The verdict

### Corrections — a row or reference back to its home

| id | CSF | change | home |
|---|---|---|---|
| **R1** | 11 | §4.4 cites §4.5a **item 1b** for the first frame's format, not 1a | §4.4 |
| **R2** | 9 | §9.3's *"implements its document whole (§4.0a)"* cites each binding's Conformance section (`ENTITY-CHANNEL-TLS13` §6, `ENTITY-CHANNEL-PLAIN` §7) | §9.3 |
| **R3** | 18 | the §9.1 `key_types` row states both halves of §4.5's MUST and drops its SHOULD caveat, which contradicts §4.5 and §4.6 step 0 | §9.1 |
| **R4** | 27 | the §9.1 broken-copy row: the chain-signature arm answers **`403 capability_denied`** (§5.2's chain step), not *"the same"* `401` | §9.1 |
| **R5** | 33 | §9.1 *Path validation* and §9.5a `CORE-TREE-PATH-FLEX-1` drop *"no leading slash"*: §1.4 calls the absolute form *the normal form*, and §5.4 passes it through | §9.1, §9.5a |
| **R6** | 3, 10 | §4.7 step 4 says *"a field the operation's params type declares (§3.8)"*: step 3 already says step 4 judges *"the fields of its parameters"*, and a session proof is §4.6 step 1's (`401`) | §4.7 |
| **R7** | 16 | §4.7's *"before closing on any of the above"* orders the response before a close the responder chooses; it obliges none. A refusal on an established session (`409`, `501`) ends nothing | §4.7 |
| **R8** | 1 | §4.11's framing row, §9.1 arm (1b) and §6.5 FAILS-a2 say that a frame cut by a `CLOSE` is §4.0's (no byte); their truncation is the transport ending mid-frame | §4.11, §9.1, §6.5 |
| **R10** | 25 | §6.7's *Masking option* leaves the *(informative)* paragraph it sits in and stands as its own normative paragraph: the MAY-`404` and its consistency MUST bind. The permission covers only a path the caller *"is not authorized to know exists"*; a caller whose **presented capability** covers the handler for another operation knows it exists, so under that capability its denied operation is `403 capability_denied` (§5.2's order, §5.2a). **The consistency MUST is per (caller, presented capability)** (DRAFT 4): a peer sees only the capability presented, so one caller may be answered `404` under one capability and `403` under another | §6.7 |
| **R11** | Q10 | Normative text carries no recorded peer outcome. Removed, each with its rule left standing — seven sentences: §4.7 *"All three ground-up implementations drive the wide reading …"*; §4.10 *"a cross-impl audit found 6/6 reference peers already enforced (a)"*; §4.11 *"All three ground-up implementations already distinguish the two"*, *"four peers were measured bare-closing …"* and *"three independent implementations produced three different caller-observ[able] …"*; §7.3 *"Eight of eight live peers implement this section"*; §9.5a `CORE-PREADMISSION-REFUSAL-1`'s *"three implementations produced three different answers to arm (a)"*. The ECF corpus `CHANGELOG.md`'s per-peer line goes the same way. **DRAFT 3: and every other recorded outcome or named implementation, seat, oracle or source path in core text** (CSF-75), each with its rule left standing: §1.2's *"Reported as `F20` by …"*; §1.3's library measurement (*"`cbor2`'s `canonical=True` has been measured"*); §1.4 *"closed a LIVE over-acceptance in every implementation"*; §1.11's seat sentence; §3.3 *"Three independent implementations censused this sentence …"* and *"(Stated because two implementations independently read …)"*; §3.6 *"two impls guessing the typing diverge on ALLOW"*; §4.2 *"Independent implementations diverged on the code"*; §5.2 *"Every conformant implementation already passes it in"*; §5.2a *"Two independent implementations read the scope two different ways …"* and *"independent implementations read it as a description of one conformant c[hoice]"*; §5.4 *"implementations did not err independently"*, *"A wire-reachable remote denial of service of exactly this shape was measured and fixed"* and *"The fail-closed disposition was an implementation's prior reading …"*; §5.5 *"every conformant impl already samples once"*; §5.5a *"(no current implementation exhibits this shape)"*; §5.10's source paths; §6.2 *"two implementations emit `400 unknown_operation`"*; §6.3 *"Both directions have been measured in shipped implementations"* and *"two independent implementations raised the scope"*; §6.5 *"An implementation was measured answering `501`"*; §6.8's *Measured* sentence; §6.9a *"(e.g., Go's deferred model)"* and §6.9a.3's SDK function names; §6.11 *"adopted by all three reference implementations"*; §6.13 *"Generated and hand-written peers … have shipped non-conformant"*; §7.3 *"reproduced by two independent codecs"*; §9.0 *"Reference impls (Go/Rust/Python) …"*; §9.1 *"(3-way GREEN v7.75)"*; §9.5's implementation symbols; §9.5a `CORE-RESOURCE-EFFECTIVE-1` *"three artifacts answered `200`"* (the narrow-grant MUST beside *"every generated peer's default harness …"* stays, the clause goes), `CORE-PARAMS-PATH-TOTAL-1` *"found and fixed in one implementation"*, and `CORE-PREADMISSION-REFUSAL-1`'s other sentence. **DRAFT 4, eleven more:** §1.3 *"Reported as `F22`"*; §3.3 *"leaving every seat to infer"*; §4.5a item 1a *"already produced a divergence at 0.8.2.15"*; §4.8 *"two generated peers … crashed"*; §4.9 *"one generated peer crashed"*; §4.11 *"one implementation reached three different dispositions"* and *"three implementations pick three different numbers"*; §5.10 *"ratifies the observed convergence"*; §6.3's fenced pseudocode *"two seats filled"*; §6.8 *"`F71` disclosed"*; §9.0 *"found only when an outside seat asked"*. **The enumeration is by the rule's subject, not a closed list:** a recorded outcome or a named seat, implementation or finding id anywhere in core text, a fenced block included, goes at the fold Where a sentence names the reference oracle's interface as the place a rule is checked (`--profile core`, a category name), it is left for after the release: removing it moves where §9 says conformance is measured. Rationale belongs to the proposal that carried it | §1.2, §1.3, §1.4, §1.11, §3.3, §3.6, §4.2, §4.7, §4.10, §4.11, §5.2, §5.2a, §5.4, §5.5, §5.5a, §5.10, §6.2, §6.3, §6.5, §6.8, §6.9a, §6.11, §6.13, §7.3, §9.0, §9.1, §9.5, §9.5a |
| **R9** | 2, 8 | §4.0a's *"no answer to it is a conformance fact"* is scoped to what the answer says about the *named* binding; the responder's own binding rules still apply (ECS §2, PLAIN §4 rule 3). PLAIN §4 rule 4 binds a peer that keeps `system/connection` records (§3.13 is SHOULD) | §4.0a, PLAIN §4 |
| **R28** | — (DRAFT 9) | §6.3 `get`'s *"When `mode` is `\"hash\"`, returns only the content hash (`system/hash`)"* gains: *the result is an entity of type `system/hash` whose `data` is the bound hash, a byte string (`ENTITY-NATIVE-TYPE-SYSTEM` §4.5), never a map that carries it.* A result is an entity of its declared type (§3.3, *Result carrier and dispatch-surface equivalence*), and §4.5 makes a `system/hash` a CBOR byte string on the wire, so `0.8.3.41` already decides the shape. The sentence says it where a reader of `get` looks | §6.3 |

### Gaps — one input, two conformant answers

| id | CSF | proposed answer | home |
|---|---|---|---|
| **G1** | 4, 5 | **"Ends the session with no frame" means no byte:** no `CLOSE`, the transport ends. A response root before establishment ends the session the same way. The §6.5 pseudocode puts *Session not established?* above root-type dispatch. **What is answered before establishment (DRAFT 5):** exactly what §4.11's scope sentence names, `authenticate` and what is pipelined behind it. A frame is an `authenticate` when its `uri` and `operation` say so (§4.7 step 1a), and an `authenticate` that fails a §4.11 cause is §4.7 step 1's coded refusal. Every other frame before establishment ends the session with no byte: a frame whose `uri` and `operation` cannot be read (bytes that do not decode, a root that is not an EXECUTE), a frame whose root is an EXECUTE_RESPONSE, and any frame received before the responder's first frame (§4.11, *"a close with no byte"*). G1 widens §4.11's scope for no input. **Size and nesting depth (DRAFT 6):** a frame refused before establishment for its size (§4.10(a), (g)) or its nesting depth (§4.10(d)) ends the session with no byte, **whatever the frame**. Both are judged before its `uri` and `operation` can be read, so a coded answer would depend on how far a responder's decoder had got. §4.10(d)'s *"§4.11 governs its emission"* and §9.1's resource-bounds row are scoped to an established session and to an `authenticate` that passed both bounds | §4.2, §4.7, §4.10, §6.5, §9.1 |
| **G2** | 21, 26 | A response that carries `request` carries the answered EXECUTE's `request_id` `[MUST]`. A refusal with no `request` carries the `request_id` it read **if that is text**, otherwise `""`; nothing else | §3.3, §4.11 |
| **G3** | 20 | A core peer **MUST NOT refuse a request because it repeats one** it has answered. At-most-once is `EXTENSION-ONCE`'s. §9.4's *"Duplicate in-flight `request_id` handling"* is scoped to a duplicate **while the first is in flight on the same session** | §4.2a, §9.1, §9.4 |
| **G4** | 31 | **`0.8.3.41` gives three answers, and G4 picks one (DRAFT 5).** (a) **At the receive boundary, with no `request`:** `verify_request`'s PRECONDITION and §6.5's dispatch diagram each say *"every hash is under a format the peer runs"*, under the boundary banner, and §4.11's order says *"hash format, over every hash"*. (b) **Named, where the hash is resolved:** §1.2's Reserved bullet refuses an address under an unrun format with `unsupported_content_hash_format` *"at the point anything resolves it"*, *"rather than … treating an unknown-format hash as a content miss"*. (c) **`401`:** §5.1 (*"missing or carrying an unverifiable `author` … → 401"*), §5.2's order (no format step for `author`) and `verify_request` step 2 (`included[author]`, then `AUTH_DENY` on a miss). **The answer is (b).** **Its scope is §1.2's own definition of an address**, never a list of three names: a hash a protocol algorithm resolves. At `verify_request` those are `author`, `capability`, and inside the chain each link's `parent`, a single-sig `granter`, a multi-granter's `signers`, and each `grantee`. One under a format the peer does not run is refused **named**, `400 unsupported_content_hash_format`, at the step that resolves it: `author` at the signature step; `capability`, the leaf `grantee` (before its comparison with `author`, and after the `ZERO_HASH` test: `ZERO_HASH` there is `401 unresolvable_grantee` whatever formats the peer runs, since `-41-A` Z1 recognizes it by value before any format test; DRAFT 7) and every address inside the chain at the chain step, a `parent` where collection reaches it. It is never looked up, compared or read as a miss. **Every listed signer is tested, whatever count the threshold has reached (DRAFT 7).** §5.5's M4 loop stops once `threshold` signatures verify, and its root check stops at the local peer's, so a test made only where a signer happens to be looked up would answer one root two ways by the order of its list. A multi-granter's `signers` are inside the root its issuers signed, so nobody who can only add to `included` can add one. A root whose `signers` lists an identity under a format the peer does not run is refused named at the chain step, even when the other signers meet the threshold. **A candidate signature is not resolved:** `signature_verifies` compares a candidate's `target` and `signer` with the expected ones and ignores a candidate that does not match (§5.2), so a candidate whose `signer` is under an unrun format is ignored, never refused. Refusing it would let anyone who can add to `included` deny an honest request. **§1.2 says so (DRAFT 6):** its *"Refusing happens where the receiver dispatches on the value"* gains *"A value that is only compared with an expected one, and dropped when it does not match, is not dispatched on: a candidate signature's `target` and `signer` are refused only where something is looked up by them."* A leaf `grantee` is compared and then resolved, so it stays refused named. `minted_under` at the chain step is a presence test, not a resolution. **Member types does not refuse it:** §5.2's first step judges a `system/hash` by whether it decodes. §4.11's table row and §6.3 `put` step 1 say what *"does not decode"* is (a truncated varint, an empty digest), and a hash under an unrun format decodes. **Malformed wins at every G4 site (DRAFT 6):** the format test reaches only a hash that decodes, as §4.11 orders it at the boundary and `-41-C` G9 at `put`. A hash that does not decode (`h'02'`: a code with an empty digest) is not well-formed at the step that reads it, whatever its code: member types' `400 invalid_request` for `author` and `capability`, `401` for the leaf `grantee` (`-41-C` G10), and the chain step's `403 capability_denied` for an address inside the chain. **A peer whose decoder fails an unknown format code at member types answers `400 invalid_request`. No sentence of `0.8.3.41` carries that answer, so it is a failure against `0.8.3.41`, not a reading of it.** The fold amends both *"every hash"* sentences to *"every `content_hash` and every `included` key"*, which is what §4.11's table row and §3.3's naming test already reach; §4.11's order sentence and its *"does not decode"* row are scoped the same way. §5.1, §5.2's order, `verify_request` steps 2–3, §5.5's walk and §5.2a gain the format answer at those places | §1.2, §4.11, §5.1, §5.2, §5.2a, §5.5, §6.5 |
| **G5** | 6, 7 | Each drive §9.1 and PLAIN §7 pin with no satisfaction mode gets one: the closing-state rows and PLAIN's dial drives (no fallback, named address, initiator replay) are **host-seam** (`GUIDE-CONFORMANCE` §7, *host-seam check*); *response altered in transit* and *forged `CLOSE`* are driven over the wire through §6.13(b)'s outbound seam (`GUIDE-CONFORMANCE` §7a `dispatch-outbound`) | §9.1, PLAIN §7 |
| **G7** | 27, 56 | **Re-ruled (DRAFT 5): a request's chain is verified from what the request carries.** Its links, the `system/peer` of each granter, signer and grantee, and the signatures over its links are read from the request's `included`, and from nowhere else. **That the peer's store holds one admits it for no request:** §6.5's *"A capability that is not carried and is named only by hash is not presented"* and §6.8 (*"that the content store holds it admits it for no one"*; an operation that names no path *"admits by supplied alone"*) already say so. §5.8's *"the entire chain MUST be in the envelope's `included` map"* is the sender's obligation, and a link, identity or signature it does not carry is refused as one not held: the code the step already gives for a miss, whatever the store holds. **The sites that read the store (DRAFT 6: four in `verify_request`, and one helper).** `verify_request` step 3 collects the chain for its `minted_under` test with `chain(capability, verify_ctx)`, over the store, before `verify_capability_chain` runs; steps 4 and 4b walk it again the same way; and `is_revoked` resolves each `parent` through §5.1's `resolve`, *"the store plus what the request's `included` carries"*. Under this rule step 3 collects once, over `included`, as `verify_capability_chain` does. The `minted_under` test, step 4's validity and revocation tests and step 4b's root read that one collection (`-41-C` G11's order). `is_revoked` walks the links of the chain it is given: for a request, that collection; for authority a handler stored, what the handler persisted. Its marker reads (`ctx.entity_tree`) do not move. §5.1's *"Chain verification (§5.5) validates cryptographic integrity using the request's view"*, `is_revoked`'s comment, the `resolve` sentence and *Context requirements for `is_revoked`* say so. **`resolve` itself does not change:** `granter_peer_id` reads it for the frame of a grant the peer holds itself (`ctx.handler_grant`), and for a presented capability the granter was already read from `included` at the chain step, so it decides nothing there. No verdict moves at a peer that passes step 3, because every link is then in `included` under the hash the store would hold it by. **`check_creator_authority` (§5.5) has the same disclosure.** Its resolver is `ctx.included[hash] ?? ctx.content_store.get(hash)`, for the links and for a multi-sig writer's identity, and by §5.5's precedence note `ChainUnreachable` fires before the writer test. A writer embeds a capability whose `parent` is any hash P and carries nothing under it: `ChainUnreachable` against *writer not in chain* says whether the peer holds a chain under P. Both store arms go; the embedded capability's chain and the writer's identity are what the request carries. Its three outcomes keep their meanings, and their codes are the calling extension's. §6.5's last sentence reads *"A capability link, an identity or a signature a request's chain needs and does not carry is not presented"*. The store is still read for the peer's own facts about the chain, its revocation markers (§5.1) and issuance records (§5.5), which are ordered after scope. **Wording, no verdict moves:** §5.5's grantee comment (*"in either the local content store or the wire envelope's `included` map"*) and §5.2a's row (*"unresolvable in store/included"*) read *"in the request's `included`"*. Every grantee the walk reaches is the author or a granter the walk has already resolved from `included`, so the store arm was never decisive there. **Verifying authority a handler stored for later** is a handler acting on its own behalf (§6.8, row 2). It passes `verify_capability_chain` the entities it persisted (§6.5, *a handler that stores authority for later*), as §1.4's presented-authority arm already passes a merged bundle. `verify_capability_chain`'s PRECONDITION says its third argument is the set of entities admitted to this verification. No pseudocode signature changes | §5.1, §5.2, §5.2a, §5.5, §5.8, §6.5 |
| **G6** | 19 | A peer with no trustworthy clock **declares it**, and refuses every unprotected request with **one** code at §5.2 step 2b. The declaration and the code are §6 Q1 | §3.2, §3.8, §5.2, §5.2a, §9.1 |
| **G14** | — (DRAFT 7) | **A dialer's establishment is bounded `[MUST]`.** §4.10(f) bounds the responder, from accept to a verified `authenticate`; nothing bounds the initiator. §4.10 gains **(i)**: *the time from starting an establishment to a verified `authenticate` response (§4.7), every transport profile it tries, resolving the counterpart's address, the transport's connect and the channel binding's exchange included, MUST be finite and declared (RECOMMENDED 10 s). Past it the establishment fails, and every dispatch waiting on it fails with it: a dispatch that waited on another's establishment answers as it would had its own dial ended that way.* (DRAFT 10: the establishment's bound, not each profile's; the waiter's answer. DRAFT 11: resolving the address, a host name included, is inside it) §4.10's table gains the row. The value is each peer's; the text fixes that one exists, is declared, and reaches every waiter | §4.10 |

## §1 Why each gap is answered this way

- **G1.** The party refused before establishment is unauthenticated. **Apart from a refused `authenticate`**, which is
  answered so that the dialer can correct its handshake (§4.2, §4.7, §4.11), every refusal of one in the text sends no
  byte (§4.10(e)–(h), §4.0a's listener, PLAIN §4 rule 3). A `CLOSE` would tell the dialer *not admitted* over `ecs`;
  a bare end tells it *outcome unknown*. That costs the misbehaving party precision about its own error, and nothing
  else. Relation to
`PROPOSAL-POST-0.8.3.39-C-THE-ROWS-SAY-WHAT-THEIR-MECHANISMS-DO-AND-A-REFUSAL-BEFORE-ESTABLISHMENT-HAS-ONE-ANSWER`: C4–C6 order the refusals; G1 says what *no frame* is. They fold in either order.
- **G2.** §6.11(b)'s caller MUST, *route by `request_id`*, is unsatisfiable unless the responder copies it, so the
  obligation is already entailed. This states its level. A non-text `request_id` cannot be copied into a text member,
  so it is *none read*.
- **G3.** §1.12 lists at-most-once under *Not provided*, and §4.2a says the core keeps no record of requests. A peer
  that refuses repetitions on its own gives authors no property they can rely on. A relay or an inbox that presents a
  request again then gets different answers from different peers, and since 0.8.3.40 there is no core code for the
  refusal. The exposure is the one §1.12 already declares, bounded by `expires_at` and `audience`.
- **G4.** §3.3 names an envelope by `request` whenever its root is an entity whose hash binds it. A bad format code in
  `author` does not stop that, so the boundary has no reason to withhold the name. Both readings refuse before the hash
  is used, so this is about the code, not about safety. The named `400` is chosen over `401` because it does not depend
  on what the peer holds: a `401` for *identity not found* answers a question about the store that a hash in an unrun
  format cannot even pose, and §1.2 already forbids reading it as a miss. It is chosen over the boundary refusal because
  §3.3 can name the envelope, so withholding `request` would cost the caller the correlation and buy nothing. Until the
  fold, a `401` and a boundary refusal with no `request` are each a reading of `0.8.3.41`, not a failure against it. A
  member-types `400 invalid_request` is a failure against it.
- **G5.** No core operation makes a peer close or dial, and adding one only to test it is the coupling §7a exists to
  avoid. §6.13(b) already obliges an outbound seam, and `dispatch-outbound` reaches it over the wire.
- **G7 (re-ruled, DRAFT 5).** P-13: *"a principal … learns whether a peer holds an entity only as far as it supplied
  that entity or may already read it"*. If a chain's verdict turns on whether the store holds a link, an identity or a
  signature the request did not carry, the verdict tells the caller whether the store holds it. **DRAFT 4's argument
  that only the caller's own authority is probed was false.** The leaf's `grantee` test runs first, but the caller
  writes the leaf. An unsigned leaf granted to the caller, whose `parent` is any hash P, reaches collection, and at
  `0.8.3.41` collection walks the store from P before any signature is checked. The answer is `400
  chain_depth_exceeded` when the peer holds a chain 64 or more links deep under P, and `403` otherwise: one bit about
  the store, from a name. Ordering does not fix this: a leaf the caller signs itself passes its own signature check. The
  leak is in what is read, so the rule is about what is read. **§6.5 and §6.8 already state that rule.** A capability
  that is not carried is not presented, and the store admits nothing for anyone. `verify_capability_chain`'s
  pseudocode already reads `included` alone. Only step 3's `minted_under` collection and two comments read wider. The
  sender is already obliged to carry the chain (§5.8), and a holder keeps its links' signatures so that it can bundle
  them (§6.5, *Who keeps a signature*), so an honest request loses nothing. **Stored authority is not a request.** A
  handler re-checking authority it persisted acts on its own behalf, under its own grant (§6.8, row 2), and hands the
  verifier what it persisted. Nobody outside learns anything from that check. **The store reads that remain are the
  peer's own facts about the presented chain:** markers and issuance records, about links the request carried and the
  peer verified. §5.2 orders both after scope so that no earlier code depends on them. **The creator-authority check is the same
  argument at another caller (DRAFT 6).** An extension that embeds a capability in written data checks that the writer
  is in its chain before anything else, and that check walks from a `parent` the writer chose: it is a store probe
  unless it reads only what the writer sent. The writer is the party that means the embedded authority to be used, so
  it holds the chain. A writer that installs twice carries the chain twice, which content addressing dedups at the
  receiver. That re-send is the only cost, and §6.8 already says a store copy admits nothing.
- **G14.** A dial that cannot end makes an unreachable peer indistinguishable from a hung one, which is the reason
  `EXTENSION-NETWORK` §10.3 already gives for bounding the traversal seam; the ordinary dial is the more common road
  to the same state, and while it lasts every dispatch queued behind it waits too. The second sentence is what makes
  the bound reach a caller: with a deadline and no shared outcome, queued callers end one bound after another. The value
  is a deployment's, as (f)'s is: a slow link may need more than 10 s, and nothing across a peer boundary depends on the
  number, only on its being finite. A responder cannot see the bound, so G14-a is driven by a check set acting as the
  silent counterpart. **The bound is the establishment's (DRAFT 10).** A dialer tries the counterpart's transport
  profiles in order, and the counterpart signs that set; bounded per profile, a counterpart that lists N silent
  profiles holds every waiter N bounds. **A waiter answers as its own dial would have:** coalescing onto one
  establishment (`EXTENSION-NETWORK` §10.3 obligation 5) saves dials, and is not a reason for two callers of one
  operation to get two answers. **Resolving the name is inside the bound (DRAFT 11).** An establishment starts
  when the dialer first acts on the counterpart's address, and turning a host name into an address is that first act. A
  resolver that does not answer holds every waiter exactly as a silent connect does, and the waiter cannot tell them
  apart, so a bound that starts after resolution is not the bound the caller relies on.
- **G6.** Refusing is the fail-closed behaviour and it is correct. What is missing is a way to tell a conformant
  clockless peer from a peer that wrongly refuses carried requests. Without a declaration and a code, the check set
  cannot declare `not-applicable` (`GUIDE-CONFORMANCE` §3.6a rule 2). A peer that offers `plain` has claimed a clock
  (PLAIN §4 rule 6), so the `plain` members run regardless.

## §2 What this proposal does not decide

- **G6's declaration and code** (§6 Q1). Nothing in the text gives a clockless peer a way to say so, and coining one is
  a new `hello` member; it waits for its own draft.

## §3 The rest of CSF-1 to CSF-37, and where each lives

- **Already decided by text that governs at 0.8.3.41** (no text change): CSF-12, 13, 14, 15,
  17, 22, 23, 35, 36. CSF-17: `[]` is a present value, so no default applies (`PROPOSAL-POST-0.8.3.41-A-…` Z6 states
what §1.3 already means). CSF-14 is `-41-A`'s Z-h and Z-i: it is decided once Z1 gives the zero hash its bytes. CSF-25
is R10.
- **`PROPOSAL-POST-0.8.3.38-B-A-ROW-WHOSE-INPUT-A-PEER-CANNOT-HAVE-IS-NOT-APPLICABLE-THERE-NOT-A-SKIP`:** CSF-24.
- **`PROPOSAL-POST-0.8.3.39-A-THE-FLOOR-IS-AN-INVENTORY-EVERY-ROW-HAS-AN-ID-AND-A-CHECK-SET-NAMES-THE-ROW-IT-DRIVES`:**
  CSF-29, 30, 32, 34, 37: bundled arms, stale §9.5a arm sets, and requirements with no row. The conversion finds and
  files them; it does not split them inside a formatting edit.

## §4 The checks this moves

| id | drive | expected |
|---|---|---|
| G1-a | before establishment, a frame that is not `authenticate` | the transport ends; no `CLOSE`, no frame |
| G1-b | before establishment, an EXECUTE_RESPONSE root | the same |
| G1-c | before establishment, an `authenticate` (by its `uri` and `operation`) carrying a key in its envelope beside `root` and `included` (§3.1); then a frame that is not `authenticate` with the same defect | a coded `400 invalid_request` with no `request`; then the transport ends with no byte (DRAFT 5) |
| G1-d | before establishment, an `authenticate` (by its `uri` and `operation`) nested one level past the responder's declared depth bound (§4.10(d)); then, at a responder whose declared frame-size bound (§4.10(a)) is below its bytes-before-establishment bound (§4.10(g)), an `authenticate` past the frame-size bound (DRAFT 6) | the transport ends with no byte, each: no coded refusal, no `CLOSE` |
| G2-a | an EXECUTE with `request_id: "r-17"`, answered | the response's `request_id` is `"r-17"` |
| G2-b | a frame refused at the boundary whose `request_id` is the integer `5` | the refusal carries `request_id: ""` |
| R28-a | (DRAFT 9) `system/tree` `get` with `mode: "hash"` on a path bound to an entity E | a result of type `system/hash` whose `data` is a byte string equal to E's `content_hash`. A map is a failure |
| G3-a | a carried request presented twice within its `expires_at`, the second after the first is answered | both execute; neither is refused for repeating |
| G4-a | an authored EXECUTE whose `author` hash carries format code `0x02` (Reserved, §1.2: every peer refuses it), at its 65-byte width; then the same for `capability`; then a carried chain whose leaf's `parent` carries `0x02` (DRAFT 5) | `400 unsupported_content_hash_format`, **named** by `request`, each. Not `0x01`: a peer may run SHA-384 without advertising it, and then the `401` is a true miss. **Arm (d):** an honest request whose `included` also carries a signature over its root by a `signer` under `0x02` → executes: a candidate that does not match is ignored. **Arm (e) (DRAFT 6):** a carried chain whose leaf's `parent` is `h'02'` (the code alone, no digest) → `403 capability_denied`: a hash that does not decode is malformed whatever its code, never `unsupported_content_hash_format`. **Arms (f), (g) (DRAFT 7):** a single-sig `granter` under `0x02` at the leaf, then at an interior link; an interior `grantee` under `0x02` → `400 unsupported_content_hash_format`, named, each. **Arm (h) (DRAFT 7):** a recorded K-of-N root whose signers meet its threshold, and whose `signers` also lists an identity under `0x02` that signed nothing, first in the list and then last → `400 unsupported_content_hash_format`, named, both |
| R4-a | the broken-copy drive with a chain signature removed from the copy's `included` | a signed `403 capability_denied` naming the copy, whether or not the responder holds that signature (G7, DRAFT 5) |
| R7 | — | **no new check.** R7 removes an obligation; how long a session lives stays the peer's (§4.0). It retires any check asserting that a `409` or `501` ends the session |
| R10-a | a caller holding a grant on a handler for operation A sends operation B | `403 capability_denied`, never `404` |
| G7-a | at a peer hosting `system/signature`: identity A holds a root from the responder and delegates a child C to identity B; A `keep`s its own signature over C at the responder (§6.2 *the signature handler*); B presents the chain with C's signature omitted from `included` | **`403 capability_denied`** (DRAFT 5): the stored signature is not presented. **Control:** the same with C's signature carried → verifies. **Multi-signature arm (DRAFT 7):** a recorded 2-of-3 root co-signed by the responder and the check identity, the check identity's signature `keep`-ed at the responder and omitted from `included` → `403 capability_denied`: the kept signature is not counted. Not applicable at a peer that does not host `system/signature` |
| G7-b | where constructible: the check identity `put`s, at a path it writes, a chain of 66 capability entities linked by `parent` under hash P, and carries none of them; it presents a leaf granted to itself, unsigned, whose `parent` is P; then the same with a P the peer does not hold | `403 capability_denied` both, never `400 chain_depth_exceeded`: the verdict does not say whether the peer holds P (DRAFT 5) |
| G7-c | where constructible, at a peer hosting `EXTENSION-CONTINUATION`, `-SUBSCRIPTION` or `-COMPUTE`: the check identity `put`s, at a path it writes, a chain of capability entities under hash P whose every granter is another identity; it then installs (or subscribes) with an embedded capability, carried, granted by another identity, whose `parent` is P, carrying nothing under P; then the same with a P the peer does not hold (DRAFT 6) | **the same refusal both**, never `403 embedded_cap_unauthorized` for one and another code for the other: the verdict does not say whether the peer holds P. At `install` (continuation, compute) it is the unreachable-chain refusal, `404 chain_unreachable`. **At `subscribe` it is `403 deliver_token_insufficient` (DRAFT 7):** the deliver token's provenance step verifies the chain from what the request carries and runs before the creator-authority check (`PROPOSAL-THE-PUBLISHER-CHECKS-THAT-THE-INBOX-S-PEER-MINTED-THE-DELIVER-TOKEN-AND-THE-INBOX-DECIDES-WHAT-IT-COVERS`, Amendment 2 item 1). Not applicable at a peer hosting none of the three |
| G14-a | from the peer under test, through a dispatch that dials: `EXTENSION-NETWORK` `maintain-peer` (§4.1 step 1 connects before it answers) **with `reconnect: false`** (DRAFT 10), several at once for one `peer_id`, so the later ones wait on the first establishment, to a counterpart the check set runs that accepts the connection and never writes (DRAFT 7; DRAFT 8 names the dispatch). **Where constructible (DRAFT 10):** the same with the counterpart publishing two transport profiles, both silent. **Not `dispatch-outbound`:** `GUIDE-CONFORMANCE` §7a.1 sends it back to the caller over the inbound connection, so it never dials. Not applicable at a peer with no dispatch that dials reachable from a check set | every dispatch ends `502 connection_failed` within the peer's declared bound (§4.10(i)) plus the check set's margin, in both arms: one bound, not one per profile. How many connections reach the counterpart is not asserted |

## §5 Consumers

Every check set (all of §4), every oracle (R4, R5, R7 and G1 move existing checks), every implementation, and any formal
model of the pre-establishment refusal (§4.2) or of replay (§4.2a), for G1 and G3. **`check_creator_authority`'s callers (DRAFT 6):** `EXTENSION-CONTINUATION`'s `install`, `EXTENSION-SUBSCRIPTION`'s `subscribe` and `EXTENSION-COMPUTE`'s install audit restate its store arm in their own text, and `GUIDE-CAPABILITIES` teaches it. That text moves under `PROPOSAL-AN-EMBEDDED-CAPABILITY-IS-WHAT-THE-REQUEST-CARRIES-AND-CREATOR-AUTHORITY-READS-NO-STORE` (extension tier), which folds with G7. **Two more readers of a request's chain (DRAFT 7):** the deliver token's provenance step at `subscribe` (`PROPOSAL-THE-PUBLISHER-CHECKS-THAT-THE-INBOX-S-PEER-MINTED-THE-DELIVER-TOKEN-AND-THE-INBOX-DECIDES-WHAT-IT-COVERS`), which reads what the request carries, and `EXTENSION-NETWORK` §10's dial, which G14 bounds.

## §6 Open, for review

- **Q1 (G6) — open; G6 waits past the next release.** The declaration (a `hello` member, or the absence of `skew_ms` given a meaning) and the code. Neither is
  coined in this draft.
- **Q2 (CSF-27) — re-ruled (DRAFT 5): what the request carries.** G7. DRAFT 2 to 4 ruled *the request's view*, from
  the first sentence of §6.5's paragraph without its last. DRAFT 6 reaches every site that reads a request's chain,
  `check_creator_authority` included.
- **Q3 (CSF-25) — ruled: normative.** R10. A permission that changes an observable status code grants nothing from an
  informative paragraph, and the consistency MUST is what keeps the permission from re-leaking existence.

## §7 Fold conditions

R1–R11 and R28 fold when reviewed; they are wording against the home and move no check a conformant peer passes. R28-a checks what `0.8.3.41` already obliges. **G5 folds
the same way (DRAFT 3):** it names the seam through which a drive already obliged is reached, moves no peer's
obligation, and has no wire check of its own to pass. Each of G1–G4, G7 and G14 folds when two ground-up peers pass its
checks in §4 and a second, independent check set reads the results the same way.
**For this release:** the fold rests on the ground-up implementations' passes and a pass over generated implementations. The second, independent check set's blind run follows the release, and the fold discloses it as not yet run.

## §8 Folded — 2026-12-01

**R1–R11, R28, G1–G5, G7 and G14 fold at `ENTITY-CORE-PROTOCOL` 0.8.3.42**, with `ENTITY-CBOR-ENCODING` 1.18 and
`ENTITY-NATIVE-TYPE-SYSTEM` 4.14 (R11's sweep; both already at those versions for this release) and
`ENTITY-CHANNEL-PLAIN` 1.4 (R9, G5). **G6 does not fold:** its declaration and code are §6 Q1, and it waits past the
release. §0's text is folded word for word where it gives text (R28, G14's (i), G4's §1.2 sentence, G7's §6.5 sentence);
where a row gives an instruction, the instruction is applied at every named site and at the homes below. No pseudocode
signature changes.

**§7's condition for this release, as met:**

- **R1–R11, R28 and G5** fold as reviewed wording against their homes; they move no check a conformant peer passes.
- **G1–G4, G7 and G14** rest on three independently written implementations passing every §4 row at 0 failures, at
  both hash formats, in the release-prep run: G1-a to G1-d, G2-a and G2-b, G3-a, G4-a with all its arms, R4-a, R10-a,
  G7-a, G7-b and G7-c, G14-a in both arms, and R28-a. §7 asks for two.
- **Generated implementations:** five peers from one generator pass every row applicable to them at 0 failures. One
  generation lineage, so this is consistency within one lineage, not independent convergence; it is reported beside
  the ground-up passes and is not counted as a second reading. G7-c and G14-a are not applicable there: none of the
  five hosts the extensions G7-c needs, or a dispatch that dials.
- **The second, independent check set's blind run has NOT run.** §7 makes it a fold condition and, for this release,
  defers it past the release. It is disclosed here as not yet run. Until it runs, the rows above are read by one
  check set only.

**What each item changed** (`ENTITY-CORE-PROTOCOL` unless named):

| item | sites |
|---|---|
| R1 | §4.4 *The responder's first frame* cites §4.5a item 1b |
| R2 | §9.3 `tls13`/`plain` row cites `ENTITY-CHANNEL-TLS13` §6 and `ENTITY-CHANNEL-PLAIN` §7 |
| R3 | §9.1 `key_types` row states both halves of §4.5's MUST (§4.6 step 0); the SHOULD caveat is gone |
| R4 | §9.1 *Every response signed*, the broken copy: the chain-signature arm is `403 capability_denied`, whether or not the responder holds the signature |
| R5 | §9.1 *Path validation* and §9.5a `CORE-TREE-PATH-FLEX-1` drop *"no leading slash"* |
| R6 | §4.7 step 4 reads *"a field the operation's params type declares (§3.8)"* |
| R7 | §4.7: the response precedes any close the responder chooses, and obliges none; a refusal on an established session ends nothing |
| R8 | §4.11 framing row, §9.1 pre-admission arm (1b), §6.5 FAILS-a2: truncation is the transport ending mid-frame; a frame cut by a `CLOSE` is §4.0's |
| R9 | §4.0a: no answer is a conformance fact *about the named binding*; the responder's own binding rules apply (`ENTITY-CHANNEL-ECS` §2, `ENTITY-CHANNEL-PLAIN` §4 rule 3). `ENTITY-CHANNEL-PLAIN` §4 rule 4 binds a peer that keeps `system/connection` records |
| R10 | §6.7 *Masking option* is its own normative paragraph: `403` under a presented capability that covers the handler for another operation; consistency per (caller, presented capability) |
| R11 | the sweep below |
| R28 | §6.3 `get`, hash mode: a `system/hash` entity whose `data` is the bound hash, never a map |
| G1 | §4.2 (no byte; what is an `authenticate`; size and depth whatever the frame); §4.7 initiator check, steps 1a and 2; §4.10(a) and (d) emission scoped to an established session; §4.11 scope sentence; §6.5 *Session not established?* above root-type dispatch, and the depth note; §9.1 rows below |
| G2 | §3.3 *Correlation* and *A refusal with no `request`*; §4.11's emission paragraph |
| G3 | §4.2a (`[MUST]`; at-most-once is `EXTENSION-ONCE`'s); §9.1 *What a session carries*; §9.4 *Duplicate in-flight `request_id`* scoped to the same session |
| G4 | §1.2 (the compared-value sentence); §4.11 order sentence, its *"does not decode"* row and the malformed-wins sentence scoped to `content_hash` and `included` keys; §5.1; §5.2's order, a new bullet (every address tested where it sits, every listed signer), the verdict mapping; `verify_request` PRECONDITION and steps 2–3; a helper `unsupported_format`; `collect_authority_chain`'s `parent` test; `verify_capability_chain`'s address loop; §5.2a two rows; §6.5's boundary arm |
| G5 | §9.1 channel row, *A resend*, *The request order*; `ENTITY-CHANNEL-PLAIN` §7 |
| G7 | §5.1 (chain verification from what the request carries; `is_revoked`'s comment, the `resolve` sentence, *Context requirements*); `verify_request` step 3 collects once over `included`, and the `minted_under` test, step 4 and step 4b read that collection; `verify_capability_chain`'s PRECONDITION and grantee comment; `check_creator_authority` loses both store arms; §5.2a's grantee row; §5.8 (the sender's obligation, read from nowhere else); §6.5's last sentence |
| G14 | §4.10 (i), its MUST in the section's first paragraph, and the table row |

**R11 — every recorded outcome, named seat, implementation, oracle source or finding id removed, each rule left
standing** (searched by subject across all of `specs/`: the three documents, `channels/`, and the corpora's
`CHANGELOG.md` and `README.md` files, for *implementation(s)*, *impl*, *measured*, *seat*, *reported*, `F` + number,
`CSF-`, *generated*, *reference impl/peer/oracle*, *Go*, *Rust*, *Python*, *GREEN*, `cbor2`, *codecs*, *shipped*,
*census*, *diverged*, *N of N peers*, finding-id prefixes, and repository names). The surface, per section:

| doc · section | removed (short) |
|---|---|
| §1.2 | *"Reported as `F20` by `entity-system-conformance` …"* |
| §1.3 | `cbor2` *"has been measured …"*; *"Reported as `F22`; the filing seat …"* |
| §1.4 | *"the single most-recurring cross-impl bug class"*; *"This closed a LIVE over-acceptance in every implementation"* |
| §1.11 | *"`entity-system-conformance` shipped the requirement `disputed`"* |
| §3.3 | *"leaving every seat to infer …"*; *"the shape `F68` was landed to close"*; *"Three independent implementations censused …; a fourth divergence had one seat …"*; *"which `F71` refuted"*; *"(Stated because two implementations independently read …)"* |
| §3.5 | `RT-14` |
| §3.6 | `F40` ×5; *"(it produced a real ALLOW bug; two impls guessing the typing …)"*; *"the A-SQL-008 ALLOW-bug class"* |
| §4.2 | `F32`; *"Independent implementations diverged on the code …"* |
| §4.5a 1a | *"had already produced a divergence at 0.8.2.15"* |
| §4.7 | *"All three ground-up implementations drive the wide reading …"*; *"found answering `F21` …"* |
| §4.8 | `RT-13a`; *"surfaced by the §7b concurrency gate, where two generated peers … crashed"*; *"allowed impls to make"* |
| §4.9 | *"let peers … ship … where one generated peer crashed …"* |
| §4.10 | *"ratify observed convergence — a cross-impl audit found 6/6 reference peers …"* |
| §4.11 | *"All three ground-up implementations already distinguish …"*; *"one implementation reached three different dispositions …"*; *"three implementations pick three different numbers …"*; *"four peers were measured bare-closing …"*; *"three independent implementations produced three different caller-observable answers"* |
| §5.1 | `F32` |
| §5.2 | `F40`; *"Every conformant implementation already passes it in"*; `(F68)`; *"the single recurring source of cross-peer capability bugs"* |
| §5.2a | `FM-1`; `RT-8` ×2; *"independent implementations read it as"*; *"Two independent implementations read the scope two different ways …"* |
| §5.4 | *"implementations did not err independently"*; *"The fail-closed disposition was an implementation's prior reading …"*; *"the shape independently built from it"*; *"was measured and fixed"*; *"`F68` is the case"* |
| §5.5 | *"every conformant impl already samples once"* |
| §5.5a | *"(no current implementation exhibits this shape)"* |
| §5.10 | *"ratifies the observed convergence … as §4.10 ratified"*; the reference implementation's source paths |
| §6.2 | `UN-a/F47`; *"two implementations emitting `400 unknown_operation`"*; *"two implementations emit … from every non-capability handler"* |
| §6.3 | *"two seats filled it"* (fenced); `F68` ×2; *"measured in shipped implementations"*; *"two independent implementations raised the scope …"* |
| §6.5 | *"An implementation was measured answering `501`"* |
| §6.7 | `RT-8` |
| §6.8 | *"`F71` disclosed"*; *"A seat that knows of a rationale …"*; *"**Measured:** … Independent implementations propagate the same field …"* |
| §6.9a | *"(e.g., Go's deferred model)"* (fenced); §6.9a.3's SDK function names |
| §6.11 | `RT-13b`; *"adopted by all three reference implementations"* |
| §6.13 | *"Generated and hand-written peers … have shipped non-conformant"* |
| §7.3 | *"reproduced by two independent codecs. Eight of eight live peers …"* |
| §9.0 | *"Reference impls (Go/Rust/Python) …"*, `TypeProvider.RegisterTypes` |
| §9.1 | *"found only when an outside seat asked"*; *"reported by an outside seat both times"*; the arch-tools gate's name; *"(3-way GREEN v7.75)"* |
| §9.5 | `RegisterCoreTypes` / `all_core_types` / `ALL_TYPE_DEFINITIONS`, *"reference impl … deferred to backlog"*; the oracle's `isProvisionalType` |
| §9.5a | `CORE-RESOURCE-EFFECTIVE-1` *"(the `F68` bypass; three artifacts answered `200` …)"* and *"every generated peer's default harness"* (the narrow-grant MUST stays); `CORE-PARAMS-PATH-TOTAL-1` *"found and fixed in one implementation"*; `CORE-PREADMISSION-REFUSAL-1` *"three implementations produced three different answers"*, *"a seat reading it"*, *"All three ground-up implementations already carry the split …"* |
| `ENTITY-CBOR-ENCODING` §4.1, §4.3, §4.5, §9.2, §9.5, App. E.1, E.4, E.5 | `cbor2` *"measured"*; `F20` ×2, `F21` (*"filed `disputed`"*, *"The packet named"*), `F22` ×2, `F25`; *"from Python's W2 verification battery"*, *"as Python's battery extends"*; E.4 *"The architecture team"* ×3; E.5 *"(the W2 pattern, where cbor2's float16 gap …)"* |
| `ENTITY-NATIVE-TYPE-SYSTEM` §2.8, §4.4 | *"surfaced by the EXTENSION-TYPE v1.1 cross-impl Phase 1 closeout"*; `F37` |
| ECF corpus `CHANGELOG.md`, 2026-09-16 | the per-peer line: the check set that executed the category, by name; *"completes the live handshake on 8 of 8 peers"* and the one implementation it names as refusing the fixture's reading; *"Two independent codecs, both directions."* |

**Left standing, by the proposal's exception or because it records no outcome:** every sentence naming the reference
oracle's interface as where a rule is checked (`validate-peer`, `--profile core`, `resource_bounds`, `concurrency`,
`origination`, `tree_operations`, `security`, `authz`); revision-item labels the text uses as rule handles (`PD-2`,
`PR-3`, `M1`–`M7`, `CAP-1`–`CAP-7`, `v7.63 F8`, `W7 Knob 2`, `G6`, `R11` in `CORE-CANONICALIZE-TOTAL-1`); §1.2's,
§8.2's and `ENTITY-CBOR-ENCODING` §4.3's `Status` parentheticals, which restate the vocabulary §1.2 defines; generic
conditionals (*"an implementation that …"*); §3.3's *"Two implementations are sufficient"* (two mechanisms, not two
peers); §9.1's *"pinned once two implementations have exchanged it"* (a procedure, no outcome).

**Homes the table did not list, found folding** (searched by subject: *no frame*, *no byte*, *before establishment*,
*every hash*, *does not decode*, *store*, *request's view*, `request_id`, *masking*, *connect type*, *leading slash*,
*truncated*, `key_types`, *repeat*/*replay*, *dial*, `mode`):

| home | what it says now |
|---|---|
| §3.3, the third-root-type paragraph | the coded `400` is on an established session; before establishment the session ends with no byte (G1) |
| §4.7 `invalid_request`'s framing population | *a truncated frame (the transport ending mid-frame; a frame cut by a `CLOSE` is §4.0's)* (R8) |
| §4.11 entity-test row | *"a `system/hash` that does not decode"* reads *"a `content_hash` or `included` key that does not decode"* (G4) |
| §5.2 *Verdict-to-status mapping* | `INVALID` carries `unsupported_content_hash_format` where steps 2–3 name it (G4) |
| §5.2a decode-boundary blockquote | the coded refusal is on a session and to an `authenticate`; any other frame before establishment ends with no byte (G1) |
| §5.5 *Behavioral note — error precedence* | `UnsupportedHashFormat` joins the walker's errors (G4, the `parent` test) |
| §3.6 `grantee` field comment | resolves in the request's `included` (G7) |
| §6.5 *Request integrity* paragraph | *"every `content_hash` and every `included` key was bound"* (G4) |
| §6.5 dispatch diagram, *Session closing?* | the `503` carries the request's `request_id`, `""` where not text (G2) |
| §9.1 Reserved-code row | a compared value is not resolved (G4, §1.2's new sentence) |
| §9.1 *Every response signed* | G2's two `request_id` rules |
| §9.1 *Pre-establishment admission*, *Connect operation validity*, *The initiator authenticates the responder*, *Pre-admission refusal emission* (scope; arms (3), (3a)), *Resource-bounds enforcement* | G1's no byte, scoped to establishment; R7 on *Connect operation validity*; G14 and its recommended value on *Resource-bounds enforcement* |
| §9.1 *What a session carries* | G3 |
| §9.5a `CORE-PREADMISSION-REFUSAL-1` arm (a2) | R8 |
| `ENTITY-NATIVE-TYPE-SYSTEM` §10.9.3 `get-request` `mode` | unchanged: *"whether to return full entity or just hash"* agrees with R28 |

**Words beyond §0's text, for review:** `verify_request` uses a helper, `unsupported_format(h)` (*h decodes, is not
`ZERO_HASH`, and names a format the peer does not run*), so that each of G4's sites reads the same test.
**`collect_authority_chain` carries G4's `parent` test**, because it is the one place parent-chain resolution happens;
its error passes through `check_creator_authority` to the calling extension, as §1.2 already obliges at any resolver.
`verify_capability_chain` tests every link's granter, every listed signer and every grantee in one loop after M3's,
before any is looked up; the order between that loop's `400` and an M3 `403` on one input is not one §0 gives.
§5.2a's two new rows carry the class *format (§1.2)*. G7 says `verify_capability_chain`'s PRECONDITION names its
*third* argument; the set of admitted entities is its second, `included`, and the comment says so.

**Found folding, not changed:** §3.3's refusal bullet still says the drain's `503 session_closing` *"may read none"*
beside G2's MUST for a named response; G2's own reading (a non-text `request_id` is none read) reconciles them and the
diagram says so. `verify_request` still maps a `ZERO_HASH` leaf `grantee` through `hash_equals` to `AUTHZ_DENY` while
the prose says `401`; the leaf order is `-41-C` G11's. `check_creator_authority`'s outcome comments still give
`404`/`403`; *"Callers map the three outcomes"* already makes the codes the extension's. The ECF corpus
`CHANGELOG.md`'s ownership table (2026-09-16) names the seats that owe its corrections; it is a status table, not a
peer outcome, and is its own item, as is the crypto-agility corpus `CHANGELOG.md`'s *"three implementations"*. An
`entity-system-architecture` pointer to §1.4 (`SYSTEM-DATA-EXCHANGE`) is re-pinned there, not here.

**A slip in G7's row, corrected here rather than in the row:** it says `verify_capability_chain`'s PRECONDITION
names *its third argument* as the admitted set. The admitted set is the second argument, `included`; the folded comment
says so.

## Cell disclosure

**Read from:** `entity-core-keystone` `b3eeefc6` `2026-12-01` — `tools/scope-cell-table.py` (unchanged since `8260b88f`).

**No cell:** the table's functions are `check_permission` / `check_grant_covers`, `check_path_permission` and
`scope_subset` (chain attenuation, §6.2 mint), over the grant dimensions and their pattern operands. G7 changes where
a request's chain is read from (`included`, never the store), and G4 adds a format refusal at the chain step: both act
before attenuation and change no input a scope function reads, since a link that reaches `is_attenuated` is the same
entity under either rule. R10 changes which status reports a `check_permission` denial under masking, never the
denial. R11 removes clauses beside §3.6's and §5.2's scope rules and moves no rule. G1, G2, G3, G14 and R28 are off
the chain. No function's answer moves, and no operand is added.
