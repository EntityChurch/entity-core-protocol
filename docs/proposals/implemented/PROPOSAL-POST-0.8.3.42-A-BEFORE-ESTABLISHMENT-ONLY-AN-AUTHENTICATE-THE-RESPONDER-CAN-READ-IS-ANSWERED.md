# PROPOSAL — post-0.8.3.42 -A: before establishment, only an `authenticate` the responder can read is answered

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4 (2026-12-02; §9), as DRAFT 9,** with `ENTITY-CHANNEL-ECS` 1.2, `ENTITY-CHANNEL-TLS13` 1.3, `ENTITY-CHANNEL-PLAIN` 1.5 and `EXTENSION-NETWORK` 1.23. **The formal models have not run DRAFT 6 to 9; their run is against the folded text** (§9). Was: DRAFT 9 — 2026-12-02. **Peers build and verify from this draft** (§7). DRAFT 9 requires the drain
deadline before establishment: a refused `authenticate`'s session ends within a finite time the responder declares,
the refusal's and the `CLOSE`'s writes included, and where that time starts is the responder's, no later than its
decision (§2, §8). It moves no row. It moves two ground-up implementations, whose deadline covers the drain and not
every write before it (§8). DRAFT 8 edits the two homes
DRAFT 6 left on the old wording (§4.0 *Close* (3), §9.1 *Resource-bounds enforcement*) and one in the extension tier
(§2b), and leaves to the implementation when its own timers start and stop around the decision (§3). **It moves no row,
no row's expected answer and nothing any implementation built: a measurement taken on DRAFT 6's rows stands** (§8).
DRAFT 6 names the unit (g)
counts through and a responder holds, for every binding, by a declaration each binding makes; says that a refused
`authenticate` is closed as §4.0 closes a session, `CLOSE` first, and every other way its drain ends; defines *no byte*
once; answers a `CLOSE` received before the `authenticate` (P7); and edits one more home (§8). DRAFT 5 fixed what P4
left open: what §4.10(g) counts in the transport message that carries the `authenticate`'s end, how much a responder
holds before it decides, and what ends a refused `authenticate`'s drain; it added row P4-c. DRAFT 4 stated the rule
**once**, at §4.2, and turned every other home into a reference to it. Amends
`PROPOSAL-POST-0.8.3.41-B-THE-ROWS-FOLLOW-THEIR-HOMES-AND-SIX-INPUTS-GET-ONE-ANSWER` G1, as folded at `0.8.3.42`, and
takes over C4, C5 and C6 of `PROPOSAL-POST-0.8.3.39-C-THE-ROWS-SAY-WHAT-THEIR-MECHANISMS-DO-AND-A-REFUSAL-BEFORE-ESTABLISHMENT-HAS-ONE-ANSWER`
with the rulings W-2 and W-3 recorded there. **It does not fold until §7's conditions hold.**
**Tier:** core.
**Requirement:** §4.11: *"two conformant responders never answer one input with two codes."* At `0.8.3.42` the text
gives three pre-establishment inputs two answers each (§0). Two of them were filed and ruled before `0.8.3.42`, in a proposal
deferred on the reading that it and G1 fold in either order, which they do not; the third was created by G1's size and depth sentence, which no model had read when it folded. A fourth (P5) is a
§9 row `0.8.3.42` did not re-scope when it scoped its home.
**Proposes:** one rule for what a responder answers before establishment, **stated once, in §4.2**. Every other
section that touched it (§3.3, §4.7, §4.10, §4.11, §5.2a, §6.5, §9.1, §9's conformance table) refers to §4.2 and
restates none of it.
**Moves no obligation on an established session.** Every change is to what a responder sends, or does not send, before
establishment.
**Model:** the three readings below are formal-model findings at `0.8.4` (`ConnCodesPipeAnswered` /
`ConnCodesPipeNoByte`, `RefusalOrderBoundAnswered`) and at `0.8.3.39` (`RefusalOrder39CDiscarded`,
`PreAuthBytesPipelined`, `PreAuthBytesToAuth`). **No model has yet run against this draft's text.** That run is a fold
condition (§7), not a review courtesy.

## §0 The verdict

| item | the input | answer one | answer two | ruled |
|---|---|---|---|---|
| **P1** (was `-39-C` C4) | before establishment, an `authenticate`, and behind it a frame that fails a §4.11 cause | §4.11: *"coded-frame obligation applies … to `authenticate` and what is pipelined behind it"*: a coded frame | §4.11's next sentence and §4.2: *"every frame before establishment other than an `authenticate` … ends the session with no byte"* | **neither as worded.** A pipelined frame is judged after its `authenticate` is decided (P4): on the session if accepted, and discarded unanswered if refused. **This moves one answer:** a frame past §4.10(a) or (d) behind an accepted `authenticate` ended with no byte at `0.8.4` (*"whatever the frame"*) and is now coded on the session, `413` or `400`, as any frame there is (formalization F-02a-1) |
| **P2** (was `-39-C` C5, with W-2) | before establishment, an `authenticate` past the size or depth bound; or any frame before the responder's first frame | §4.7: *"MUST emit the coded error … on any of the above"* | §4.2, §4.10(a), (d): no byte, *"whatever the frame"*; §4.11: before the first frame, *"a close with no byte"* | **no byte.** §4.7's emission sentence says whom it binds: an established session, and before establishment an `authenticate` within the bounds |
| **P3** (was `-39-C` C6) | before establishment, a frame naming `renew` with a mistyped member, or with bytes that are not canonical ECF | §4.7 step 1a, or step 1 for the non-canonical one, first in the order: `400 invalid_request`, `400 non_canonical_ecf` | §4.2: *"Anything else ends the session"*; §4.11: *"every frame before establishment other than an `authenticate` within those bounds ends the session with no byte"* | **no byte.** Before establishment the order is applied only to an `authenticate` within the bounds; every other frame ends the session, whichever step it would fail, step 1 included |
| **P6** | `CORE-PREADMISSION-REFUSAL-1` arm (e), a connect-auth failure, and arm (f) over it | DRAFT 2's sentence: *"Every arm is driven on an established session"* | §4.7 step 3: on an established session the same frame is a second `authenticate`, `409`; and (f) needs an admitted request in flight, which does not exist before establishment | **(e) is driven before establishment,** on an `authenticate` within the bounds, and every other arm on an established session; **(f) does not bind (e).** The emission row's (5) and (6) likewise |
| **P5** | an undecodable hash in `params` (`authenticate`'s `grant.token`, `put`'s `expected_hash`) | §9.1 arm (4d): *"a `system/hash` that does not decode → `400 invalid_request`, no `request`"* | §4.11 (scoped `0.8.3.42`): only a `content_hash` or `included` key; §4.7 step 4 and §3.9 judge the others, named | **§4.11 and the body govern;** (4d) is scoped to match |
| **P4** (was `-39-C` W-3) | what §4.10(g) counts, and when a pipelined frame is judged | the text fixes neither when a responder reads nor when it decides | — | (g) counts through the first `authenticate`'s last byte and the protection that follows it in the unit its binding reads whole, and none of the bytes that unit carries after it; the responder decides the `authenticate` before acting on any byte past it, and holds no input past that unit until then. Each binding declares its unit (DRAFT 6): under `ecs` the transport message, under `tls13` the TLS record, under `plain` the transport message. A refused `authenticate` is answered, then closed as §4.0 closes a session: `CLOSE`, then a drain that holds nothing and that neither (f) nor (g) ends |
| **P7** (DRAFT 6) | before establishment, a `CLOSE` received before the `authenticate`; and what *no byte* excludes | `0.8.4` §4.2: *"Anything else ends the session with no byte: no `CLOSE`"* | DRAFT 5 §4.2 ended *"every other frame"*, and a `CLOSE` is a transport message, not a frame, so §4.0 *Close* (3) answered it with the responder's own `CLOSE` | **no byte**, `0.8.4`'s answer. *No byte* means no transport message; what a binding sends of its own as its transport ends (a TLS alert, `close_notify`) is not one |

## §1 Why each is answered this way

The party a responder refuses before establishment is unauthenticated. The core answers it in one case only: an
`authenticate`, so that an honest initiator learns why its handshake failed. Every other signed answer before
establishment is handed to a sender the responder has not authenticated, or has just refused (§4.7 step 2: *"its
sender is not yet authenticated"*). From that one premise:

- **P2.** A responder cannot know a frame is an `authenticate` until it has read the frame's `uri` and `operation`.
  A frame past the size or depth bound is refused before either can be read, so a coded answer would depend on how far
  a responder's decoder had got: two answers to one input, at the cross-peer seam. G1 ruled this for §4.2 and §4.10
  and did not carry it to §4.7's emission sentence or to §4.11's scope sentence, which still names *"`authenticate`"*
  without the bound. Before the responder's first frame nothing can be bound to the session (§4.0), so the same answer.
- **P1.** *"Pipelined behind it"* was written to admit the frames an initiator MAY send behind `authenticate` (§4.6).
  It admits them; it never said when they are judged, so §4.11 read them as pre-establishment frames to be answered
  and §4.2 read them as pre-establishment frames to be ended. They are neither. Their fate is their `authenticate`'s:
  if it is accepted they arrive on an established session and §4.11 governs them in full; if it is refused, answering
  them signs for a sender just refused, which §4.2 already forbids (*"discarded, never admitted"*).
- **P4.** P1 holds at every responder only if the decision point is fixed. Otherwise a responder that reads ahead
  judges the pipelined frame before establishment and one that does not judges it after: the same seam. (g) exists to
  bound what an unauthenticated sender makes the responder hold; a byte not yet read is held by the transport's
  window, not the responder. So (g) counts through the unit that carries the first `authenticate`'s last byte, and
  nothing past it is acted on until that `authenticate` is decided. Not taken: an initiator-side SHOULD, because `hello` declares no (g) and a
  SHOULD binds nothing a responder can rely on.
- **What P4 counts, holds and drains (DRAFT 5).** The same premise settles the three questions building P4 raised.
  *Counts:* a responder cannot read the `authenticate` until it has the whole unit its binding reads whole that
  carries its last byte (DRAFT 6: the binding declares that unit, and it is not always the transport message); that
  unit's protection is input the responder had to receive to read the `authenticate`, so it counts, and the bytes the
  unit carries after the `authenticate` do not, as P4 says. *Holds:* those later bytes are uncounted, so something
  else must bound them; a responder holds no input past that one unit until it decides, which bounds the uncounted
  bytes by one unit under every binding.
  Reading a byte is not acting on it. *Drains:* a refused `authenticate`'s drain discards what it reads, so there is
  nothing for (g) to bound; ending it at (g) closes the transport with input unread, and a transport that ends that way
  may destroy the refusal already sent. The drain deadline (§4.0) bounds it instead. *Where the binding's exchange
  ends* needs no text: (g) counts every byte from the session's first, so the boundary between the exchange and the
  frames after it changes no count.
- **The unit is the binding's, by declaration (DRAFT 6).** What a responder must receive whole before it can deliver
  a byte is fixed by how its binding protects input: `ecs` seals each transport message, so the message; `tls13`
  protects TLS records, and a transport message is `len16 ‖ message` inside the record stream, spanning records or
  sharing one, so the record; `plain` protects nothing, and its transport message is the unit it delimits. DRAFT 5
  said *"transport message"*, which under `tls13` ends at the frame's body and carries no protection after it, so P4-c
  would be answered there and the hold would run up to four records past the one a responder needs. The core does not
  name bindings in the rule: §4.0 already lists what a binding declares, and this is one more declaration, read as the
  largest `DATA` body is. *What counts in the unit* follows from the same premise: its protection counts, and every
  byte it carries after the `authenticate` does not, a later message's `len16` and type, or a whole `CLOSE`, included.
- **A refused `authenticate` is closed as every session is (DRAFT 6).** §4.0 *Close* (2) already says what a peer
  holding no admitted request does: it sends `CLOSE`, then reads and discards. A responder that has refused the
  `authenticate` holds none, so its *"drains and closes"* is that close, `CLOSE` first; over a secure binding the
  `CLOSE` proves to the initiator that nothing behind the `authenticate` was admitted, and the initiator's own `CLOSE`
  in reply ends the drain. Every other end of that drain is a bound the responder already has: a message §4.0 ends a
  session on, the drain deadline, and §4.10(e), since a refused session's initiator is unauthenticated and a drain
  outside (e) would let refused sessions escape it. §4.10(f) has done its work before the drain begins; a (f)
  still running would end the drain early, which is the loss DRAFT 5 took (g) out of the drain to prevent.
- **No byte means no transport message (DRAFT 6).** The rule exists so that a responder sends nothing an
  unauthenticated party can take as an answer; the binding's own signalling carries no answer and nothing in the
  session reads it (§4.0 *Close*). A `tls13` stack alerts on a record that fails, and suppressing that is not the
  core's to require. Stated once, in §4.0, where transport messages are defined, so every *no byte* in the text means
  the same.
- **P7.** Before establishment the responder sends its first frame, the answer to the `authenticate`, and, if it
  refuses it, its `CLOSE`. A `CLOSE` received before the `authenticate` is input like any other there, and gets what
  every other does; DRAFT 5 moved it to §4.0's handshake by narrowing *"anything else"* to *"every other frame"*,
  without ruling it, which is F-02a-1's shape. `0.8.4`'s answer stands.
- **P5.** `0.8.3.42` scoped §4.11's row to the hashes the receive boundary reads, because a hash in `params` is read
  by its operation, which names the request. Arm (4d) restates that row and kept the old scope.
- **P3.** Step 1a's sentence classifies by `uri` and `operation` first, but never says a non-`authenticate` skips 1a.
  The order read literally answers a frame §4.2 ends. Step 1 comes before 1a and has the same shape: a `renew` whose
  bytes are not canonical reads as `400 non_canonical_ecf` there. The fix is not a second instance sentence at step 1
  but one sentence that scopes the whole order before establishment. It can be applied at every responder: wherever
  the order would yield a code other than a size, depth or framing refusal (each already no byte), the frame is
  well-formed CBOR, so its `uri` and `operation` are readable and the responder knows whether it is an `authenticate`.
- **P6.** A connect-auth failure is a refused `authenticate`, which exists only before establishment; on a session the
  same frame is a second `authenticate`, refused `409` at step 3. (f) asks that a refusal not cost an admitted
  request its response, and before establishment none has been admitted. So (e) has one place to be driven, and (f)
  over (e) has none. DRAFT 2's sentence also named *"the depth arm"*, which is the emission row's (3a) and not an arm
  of this row.
- **Why the rule is stated once (DRAFT 4).** Every defect this proposal removes, and every one found in its review,
  sat in a restatement of §4.2 that had drifted from it. A home that restates the rule can drift; a home that refers
  to it cannot. So §4.2 carries the whole rule and every other home names it.
- **Why a size or depth refusal behind an accepted `authenticate` is coded (F-02a-1).** Once the `authenticate` is
  accepted its sender is authenticated, and the frame behind it is a frame on the session like any other. A reader
  that checks a length prefix as it reads ahead may see the size early; P4 forbids it to act on it before the
  `authenticate` is decided.
- **Why §4.7 now states whom it binds.** DRAFT 2 replaced the emission sentence with a rule and a list of exceptions.
  A list after a colon reads as complete, and it left out the case §4.2 ends most often: a readable frame that is not
  an `authenticate`. Stating the rule by whom it binds (an established session; before establishment, an
  `authenticate` within the bounds) cannot omit a member, because it names none.

## §2 Proposed text — `ENTITY-CORE-PROTOCOL`

Each edit below is against the `0.8.4` text, and each quoted passage occurs there exactly once. §4.2 is the rule; every
other edit replaces a restatement with a reference to it.

**§4.0, *A binding declares*: replace** *"how it protects and delimits a transport message;"* **with:**

> how it protects and delimits a transport message, and the unit it reads whole: the input it must have in full before it delivers any byte of it, and which bytes of that unit are its protection (§4.10(g));

**§4.0, *Transport messages*: replace** *"A `DATA` message with an empty body is well-formed."* **with:**

> A `DATA` message with an empty body is well-formed. **No byte**, wherever this document ends a session with it, means no transport message is sent, neither a `CLOSE` nor a frame; what a binding sends of its own as its transport ends is the binding's, and no rule of this document reads it.

**§4.0, *Close — both directions*, (3) (DRAFT 7): replace** *"On either, the receiver answers what it admitted and sends its own `CLOSE`."* **with:**

> On either, the receiver answers what it admitted and sends its own `CLOSE`; before establishment §4.2 governs.

**§4.0, *Close — both directions*, (4) (DRAFT 9): replace** *"A drain MAY be cut off after a declared deadline (RECOMMENDED 30 s)."* **with:**

> A drain MAY be cut off after a declared deadline (RECOMMENDED 30 s); after a refused `authenticate` §4.2 requires one.

**§3.3, the sentence on a root that is neither EXECUTE nor EXECUTE_RESPONSE: replace** *"on an established session; before establishment it ends the session with no byte (§4.2; 0.8.3.42)."* **with:**

> on an established session; before establishment §4.2 governs.

**§4.2, the first bullet — the one statement of the rule; replace the whole bullet: replace** *"- **Before establishment the responder accepts only `authenticate` and what is pipelined behind it (0.8.3.26).** Anything else ends the session with no byte: no `CLOSE` and no frame is sent, and the transport ends (0.8.3.42). **A frame is an `authenticate` when its `uri` and `operation` say so** (§4.7 step 1a). Every other frame before establishment ends the session this way: a frame whose `uri` and `operation` cannot be read (bytes that do not decode, a root that is not an EXECUTE), a frame whose root is an EXECUTE_RESPONSE, and any frame received before the responder's first frame (§4.11). **A frame refused before establishment for its size (§4.10(a), (g)) or its nesting depth (§4.10(d)) ends the session with no byte, whatever the frame** (0.8.3.42): both are judged before its `uri` and `operation` can be read. A refused `authenticate` — one that fails a §4.11 cause included — is answered with §4.7's coded refusal, then the responder drains and closes; EXECUTEs pipelined behind it are discarded, never admitted."* **with:**

> - **Before establishment the responder answers one frame: the session's first `authenticate`, if it arrives after the responder's first frame and within the size and nesting-depth bounds (0.8.3.26).** A frame is an `authenticate` when its `uri` and `operation` say so; a frame whose `uri` or `operation` cannot be read, or is not text, is not one. **Every other frame before establishment, and a `CLOSE` received before the `authenticate`, ends the session with no byte (§4.0), and the transport ends (0.8.3.42).** Among them: a frame past the size bound (§4.10(a), (g)) or the nesting-depth bound (§4.10(d)), whatever the frame, since both are judged before its `uri` and `operation` can be read; a frame whose root is an EXECUTE_RESPONSE; any frame received before the responder's first frame; and a frame that is not an `authenticate`, whatever cause of §4.7 or §4.11 it would also fail. **The `authenticate` the responder refuses** — for any §4.7 or §4.11 cause — is answered with §4.7's coded refusal, and the responder then closes as §4.0 closes a session: it sends `CLOSE`, then drains, discarding each transport message as it reads it and assembling no frame. The drain holds nothing, so §4.10(g) does not end it, and §4.10(f) does not end it; it ends at the initiator's `CLOSE`, at the transport's end, at a message §4.0 ends a session on, at the drain deadline (§4.0), or when §4.10(e) drops the session, and at nothing else. **Here the drain deadline is required:** the responder MUST end the refused session within a finite time it declares, the refusal's write and the `CLOSE`'s included; its value, and where it is counted from, no later than the responder's decision on the `authenticate`, are the responder's (§4.10). **What is pipelined behind the `authenticate` is judged after it:** the responder decides the `authenticate` before it acts on any byte past it, and until then holds no input past the unit its binding reads whole (§4.0) that carries the `authenticate`'s last byte. If it is accepted, what follows is a frame on the established session, answered as any frame there is, a size or depth refusal included (§4.11); if it is refused, what follows is discarded unanswered, never admitted.

**§4.7, *Refusal order across rows*: the paragraph's close: replace** *"the order in which the responder can know each fact:"* **with:**

> the order in which the responder can know each fact. Before establishment it applies only to the frame §4.2 answers:

**§4.7, step 1a: its pre-establishment sentences: replace** *"**Before establishment, a frame is an `authenticate` when its `uri` and `operation` say so; every other member is judged by member types, and an `authenticate` refused there is refused as this section refuses an `authenticate`.** A frame whose `uri` or `operation` is not text is anything else, and ends the session with no byte (§4.2)."* **with:**

> **Before establishment, the `authenticate` §4.2 answers has every member but its `uri` and `operation` judged here, and one refused here is refused as this section refuses an `authenticate`.**

**§4.7, step 2: its pre-establishment sentence: replace** *"Before establishment no operation but `authenticate` is answered: any other ends the session with no byte (§4.2), because its sender is not yet authenticated (0.8.3.27)."* **with:**

> Before establishment §4.2 governs.

**§4.7, *Connection-auth is the authentication boundary*: replace** *"**before** it drains and closes (a bare close is indistinguishable from a network fault)"* **with:**

> **before** it closes as §4.2 says (a bare close is indistinguishable from a network fault)

**§4.7, the emission sentence after the table: replace** *"The responder MUST emit the coded error EXECUTE_RESPONSE before any close it chooses on any of the above (§4.6 status boundary)."* **with:**

> The responder MUST emit the coded error EXECUTE_RESPONSE before any close it chooses on any of the above (§4.6 status boundary): on an established session, and before establishment to the frame §4.2 answers. §4.2 governs every other frame before establishment.

**§4.7, *Retired (0.8.3.26)*: replace** *"and before establishment nothing but `authenticate` is admitted and nothing else is answered (§4.2)."* **with:**

> and what is answered before establishment is §4.2's.

**§4.7, *A state conflict is 409*: replace** *"Before establishment it is not answered at all (§4.2; 0.8.3.27)."* **with:**

> Before establishment §4.2 governs.

**§4.10 (a), *Emission shape*: replace** *"; before establishment a frame past this bound ends the session with no byte, whatever the frame, because its size is judged before its `uri` and `operation` can be read (§4.2; 0.8.3.42)."* **with:**

> ; before establishment §4.2 governs.

**§4.10 (d): replace** *"; before establishment a frame past this bound ends the session with no byte, whatever the frame, because its depth is judged before its `uri` and `operation` can be read (§4.2; 0.8.3.42)."* **with:**

> ; before establishment §4.2 governs.

**§4.10 (f): replace** *"(f) time from accept to a verified `authenticate` (RECOMMENDED 10 s)"* **with:**

> (f) time from accept to the session's first `authenticate` (§4.2; RECOMMENDED 10 s)

**§4.10, the table of defaults: replace** *"| Time to a verified `authenticate` (f) |"* **with:**

> | Time to the first `authenticate` (f) |

**§4.10 (g): replace** *"so that the bound means the same to a responder under every binding;"* **with:**

> so that the bound means the same to a responder under every binding, and counting through the last byte of the session's first `authenticate` and the protection that follows it in the unit its binding reads whole (§4.0), and none of the bytes that unit carries after it (§4.2);

**§4.11, *Inside a session*: the scope sentences: replace** *"This section's coded-frame obligation applies on an established session, and to `authenticate` and what is pipelined behind it. Before establishment a frame is an `authenticate` when its `uri` and `operation` say so (§4.7 step 1a), and one refused for its size or nesting depth (§4.10(a), (d), (g)) is not answered: every frame before establishment other than an `authenticate` within those bounds ends the session with no byte (§4.2; 0.8.3.42). Before the responder's first frame has been sent no frame can be authenticated, so a refusal there is a close with no byte (§4.0)."* **with:**

> This section's coded-frame obligation applies on an established session, and before establishment to the frame §4.2 answers; §4.2 governs every other frame before establishment.

**§5.2a, *A decode-boundary refusal is a REFUSAL*: replace** *"on a session and to an `authenticate` (§4.11; any other frame before establishment ends the session with no byte, §4.2, 0.8.3.42)"* **with:**

> where §4.11 applies (§4.2 governs before establishment)

**§6.5, dispatch chain: the pre-establishment head comment: replace**

```
  ; ⛔ Before establishment (§4.2; 0.8.3.42), a frame past the size or
  ;    depth bound (§4.10(a), (d), (g)), a frame whose `uri` and
  ;    `operation` cannot be read (FAILS-a1, FAILS-a2, a root that is not
  ;    an EXECUTE) and an EXECUTE_RESPONSE root end the session with no
  ;    byte: no CLOSE, the transport ends. An `authenticate` (by its `uri`
  ;    and `operation`) that fails an arm below is answered as the arm says.
```

**with:**

```
  ; ⛔ Before establishment, every arm below applies only to the frame
  ;    §4.2 answers, and §4.2 says how every other frame ends the session.
  ;    A byte past that `authenticate` reaches no arm until it is decided
  ;    (§4.2); then it is a frame on the session, or discarded.
```

**§6.5, dispatch chain: the *Session not established?* arms: replace**

```
  |   +- an `authenticate` by its `uri` and `operation` (§4.7 step 1a),
  |   |   or pipelined behind it                → Connection handler (§4.6)
  |   +- anything else, an EXECUTE_RESPONSE root included
  |   |                                         → end the session, no byte
```

**with:**

```
  |   +- the frame §4.2 answers                → Connection handler (§4.6)
  |   +- every other frame                      → as §4.2 says
```

**§9.1, *Pre-establishment admission*: replace** *"before establishment the responder accepts only `authenticate` and what is pipelined behind it; anything else — a frame whose `uri` and `operation` cannot be read, an EXECUTE_RESPONSE root, and any frame past the size or nesting-depth bound, whatever the frame — ends the session with no byte: no `CLOSE`, the transport ends (0.8.3.42); EXECUTEs behind a refused `authenticate` are never admitted. **§4.2 is the normative home and this row is a restatement.**"* **with:**

> what a responder answers before establishment, and how every other frame ends the session.

**§9.1, *Connect operation validity*: replace** *"and before establishment ends the session with no byte (0.8.3.27; 0.8.3.42)"* **with:**

> and before establishment as §4.2 says

**§9.1, *Resource-bounds enforcement*: replace** *"and before establishment, whatever the frame, a close with no byte (§4.2; 0.8.3.42)"* **with:**

> and before establishment as §4.2 says

**§9.1, *Resource-bounds enforcement*, the pre-authentication bounds (DRAFT 7): replace** *"unauthenticated sessions, time to a verified `authenticate`, bytes before establishment"* **with:**

> unauthenticated sessions, time to the first `authenticate` (§4.10(f)), bytes before establishment

**§9.1, *Pre-admission refusal emission*: its scope clause: replace** *"on a session, and to `authenticate` and what is pipelined behind it (0.8.3.26), an `authenticate` being a frame whose `uri` and `operation` say so; any other frame before establishment, and any frame there past the size or nesting-depth bound, ends the session with no byte (§4.2; 0.8.3.42);"* **with:**

> on a session, and before establishment to the frame §4.2 answers (§4.2 governs every other);

**§9.1, *Pre-admission refusal emission*: arm (3a)'s drive note: replace** *"— (3) and (3a) on an established session (0.8.3.42);"* **with:**

> — every arm but (5) driven on an established session, and (5) before establishment, on the `authenticate` §4.2 answers;

**§9.1, *Pre-admission refusal emission*: arm (6): replace** *"never (1b)**, whose stream has no next boundary for that response to travel in (0.8.2.26)."* **with:**

> never (1b)**, whose stream has no next boundary for that response to travel in (0.8.2.26), and never (5), which arises only before establishment, where no request has been admitted.

**§9.1, *Pre-admission refusal emission*: arm (4d) (P5): replace** *"or a `system/hash` that does not decode"* **with:**

> or a `content_hash` or `included` key that does not decode (a hash in `params` is judged where its operation reads it, and named)

**§9, `CORE-PREADMISSION-REFUSAL-1`: arm (f)'s members: replace** *"consumed whole — (a1), (b), (c), (d), (e)**"* **with:**

> consumed whole — (a1), (b), (c), (d)**

**§9, `CORE-PREADMISSION-REFUSAL-1`: the end of its description cell: replace** *"being correct.)* |"* **with:**

> being correct.)* Every arm but (e) is driven on an established session; arm (e) before establishment, on the `authenticate` §4.2 answers, since on an established session the same frame is §4.7 step 3's. (f) does not bind (e): before establishment no request has been admitted. |

## §2a Proposed text — the channel bindings

Each is against the binding document as it stands with `0.8.4`; each moves by its minor version at the fold. Each
row goes immediately after the row *Protection of a transport message* in its §1 table.

**`ENTITY-CHANNEL-ECS.md`:**

> | **Read whole** | Each transport message: no byte of it is delivered until its tag verifies. Its `len16` and its tag are its protection (`ENTITY-CORE-PROTOCOL.md` §4.0, §4.10 (g)) |

**`ENTITY-CHANNEL-TLS13.md`:**

> | **Read whole** | Each TLS record: no byte of it is delivered until it verifies. Its header, inner content type, padding and tag are its protection. A transport message may span records, and a record may carry more than one (`ENTITY-CORE-PROTOCOL.md` §4.0, §4.10 (g)) |

**`ENTITY-CHANNEL-PLAIN.md`:**

> | **Read whole** | Each transport message, `len16 ‖ message`. It has no protection (`ENTITY-CORE-PROTOCOL.md` §4.0, §4.10 (g)) |

## §2b Proposed text — the extension tier (DRAFT 7)

Against `EXTENSION-NETWORK.md` 1.22; it moves by its minor version at the fold. The passage is wrapped across lines
in the source and quoted here unwrapped.

**`EXTENSION-NETWORK.md`, *Pings are bounded*: replace** *"A ping is legal only on an established session; before establishment nothing but `authenticate` and what is pipelined behind it is admitted, and a frame that is neither ends the session with no frame (`ENTITY-CORE-PROTOCOL.md` §4.6, 0.8.3.26)."* **with:**

> A ping is legal only on an established session; before establishment `ENTITY-CORE-PROTOCOL.md` §4.2 governs.

## §3 What this does not decide

- **`-39-C` V-1** (§4.7 has no step yielding §4.10(h)'s `429`) is on an established session and stays in `-39-C`.
- **`-39-C` C1–C3** stay in `-39-C`.
- **When a responder's own timers start and stop around its decision** (DRAFT 8): whether (f) stops when the
  `authenticate` arrives or when it is decided, and where the drain deadline is counted from, no later than the
  decision. Each is the implementation's. They differ only for an `authenticate` arriving within the responder's
  decision time of a limit's edge, where the answer is already decided by network delay, and no check can place one
  there. **That the refused session has a finite, declared bound, its writes included, is not the implementation's**
  (DRAFT 9): §4.10 leaves the values to the implementation and not the requirement to have them.
- **`-41-B` K-01a-3** (*"a format the peer runs"* has no declared referent) is not touched.

## §4 The checks this moves

| row | input | expected |
|---|---|---|
| **P1-a** (was C4-a) | before establishment, an `authenticate` the responder refuses, and pipelined behind it a frame that fails a §4.11 cause (non-canonical ECF) | exactly one coded frame, the `authenticate`'s refusal, then the responder's `CLOSE`; nothing answers the pipelined frame |
| **P1-b** | before establishment, an `authenticate` the responder accepts, and pipelined behind it a frame that fails a §4.11 cause | the `authenticate`'s response, then that cause's coded refusal on the established session |
| **P1-c** | before establishment, an `authenticate` the responder accepts, and pipelined behind it a frame past §4.10(a) | the `authenticate`'s response, then `413 payload_too_large` on the established session; never a close with no byte |
| **P1-d** | as P1-c, the frame past §4.10(d) | the `authenticate`'s response, then `400 invalid_request` on the established session; never a close with no byte |
| **P1-e** | as P1-c, the `authenticate` refused | the `authenticate`'s coded refusal, then the responder's `CLOSE`; nothing answers the pipelined frame; never a close with no byte before the refusal |
| **P2-a** | before establishment, an `authenticate` past the declared depth bound | the transport ends with no byte (unchanged from G1-d; listed because §4.7 no longer contradicts it) |
| **P2-b** (was C5-a) | a frame that fails a §4.7 row, sent before the responder's first frame | close with no byte; drivable only where a harness can send before the `hello`, and declared not applicable elsewhere |
| **P5-a** | on an established session, `put` with an `expected_hash` that does not decode | `400 invalid_params`, naming the request; never an unnamed `400 invalid_request` |
| **P3-a** (was C6-a) | before establishment, a frame naming `renew` with a mistyped member | the session ends with no byte; never `400 invalid_request` |
| **P3-b** | before establishment, a frame naming `renew` whose bytes are well-formed and not canonical ECF | the session ends with no byte; never `400 non_canonical_ecf` |
| **P4-a** | before establishment, an `authenticate` the responder accepts, ending within the responder's declared §4.10(g) bound, and pipelined behind it a frame within §4.10(a) that takes the session's input past the (g) bound and fails a §4.11 cause (non-canonical ECF) | the `authenticate`'s response, then `400 non_canonical_ecf` on the established session; never a close with no byte. Driven with the two in one transport message where the binding allows, and in separate messages |
| **P4-b** | as P4-a, the `authenticate` refused (its proof signature fails); the pipelined input past (g) by more than one unit its binding reads whole, still being written when the refusal arrives; then the initiator's `CLOSE` | the `authenticate`'s coded refusal, then the responder's `CLOSE`; nothing answers the pipelined frame; never a close with no byte before the refusal. **The drain is not ended early:** every byte the initiator writes before its `CLOSE` is taken, and the transport ends after that `CLOSE`, not reset, within the responder's declared drain deadline. Where the transport cannot show that input was left unread, the row reaches the drain without detecting an early end, and says so |
| **P4-c** | before establishment, an `authenticate` within the bounds, nothing pipelined behind it, whose last byte lies within the responder's declared §4.10(g) bound and whose unit read whole ends past it | the transport ends with no byte; never the `authenticate`'s response. Drivable over a binding whose unit read whole has protection after the bytes it carries (`ecs`: the transport message's tag; `tls13`: the record's inner type and tag); declared not applicable elsewhere (`plain`) |
| **P7-a** | before establishment, after the responder's first frame, a `CLOSE` and nothing else | the transport ends with no byte; never a `CLOSE` in reply |
| **P6-a** | `CORE-PREADMISSION-REFUSAL-1` (e): before establishment, an `authenticate` within the bounds whose proof signature fails | coded `401`, then the responder's `CLOSE`. A check set drives (e) here and only here, and asserts (f) over (a1), (b), (c) and (d) only |

The holding bound in §4.2 has no row: what a responder holds is not observable to an initiator, as with §4.10(a)'s
*"before fully buffering"*. Nor do the drain's ends at §4.10(e) and at the drain deadline: each turns on a bound the
responder declares and no wire carries. Each is verified where it is built, by an implementation's own tests; the fold
record cites the tests the implementations have reported. A row for DRAFT 9's bound (a refused `authenticate`, then an
initiator that neither reads nor closes; the transport ends within the declared deadline) is brought with the check set
after the fold (§7 item 0).

**A check whose citation moves.** An `authenticate` with an undecodable `grant.token` (P5) passed the receive boundary,
so it is judged where its operation reads it: §4.7 step 1a or step 4, both `400 invalid_request`, **named by
`request`** (§3.3). A check that asserted it under (4d)'s old wording keeps its code and adds the name.

## §5 Consumers

Every check set (§4), every oracle, every implementation's responder, and every formal model of the pre-establishment
refusal: `ConnCodes`, `RefusalOrder`, `PreAuthBytes`. The three channel binding documents (§2a) and every
implementation of a binding, for the unit it reads whole. A check set that asserts `CORE-PREADMISSION-REFUSAL-1` (f) over (e) drops that case (P6). Extension tier: `EXTENSION-NETWORK` already states P1's refused
case (*"An EXECUTE pipelined behind an `authenticate` the responder refuses is discarded, never admitted"*) and needs
no edit; its restatement of admission under *Pings are bounded* is edited (§2b).

## §6 Open, for verification

1. **P1-b's order.** Answering the accepted `authenticate` before judging what follows it is what P4 implies; a
   responder that answers the pipelined frame's refusal first would still be judging after the decision. Whether the
   order on the wire is also fixed is for the verifiers to say.
2. **§4.11's table** keeps its `413` and depth rows unscoped; the scope sentence governs them. Whether a row-level
   scope note is needed as well is a review question.

## §7 Fold conditions — all of them, before the fold

**Everyone builds and verifies from this draft**, §2 read against the `0.8.4` text, and names the draft number. A
refinement is a proposal amendment, never a spec edit; a verification taken against an earlier draft is re-checked
against the one that folds. The fold applies §2 once, when the conditions below hold.

0. **Sign-off on this draft** by every verifier: the formal models, the three ground-up implementations at both
   hash formats, and the generated implementations. The independent check set is brought to the folded text after
   the fold; it is not a fold condition. **DRAFT 8 changes nothing an implementation built, so a figure taken on
   DRAFT 6's rows is a figure for DRAFT 8**, and a verifier's confirmation that DRAFT 8 moves nothing it built is its
   sign-off.
1. **The models.** `ConnCodes`, `RefusalOrder` and `PreAuthBytes` run against §2's text, both readings of every
   finding above gone, and their controls still caught.
2. **Two ground-up implementations** drive P1-a, P1-b, P2-a, P3-a and P5-a at 0 F; P2-b where reachable, declared where not.
3. **Every home in §2 is edited in the same fold.** One home left on the old wording is the defect this proposal
   exists to remove.
4. **Every row of this proposal is either verified or named as unverified in the fold record**, and an unverified row
   does not fold.

## §8 What DRAFT 3 changed, and why

DRAFT 2 was reviewed before anything was built on it, and three readings came back. Each is the
shape this proposal exists to remove, so each is fixed by stating the rule, not by patching the instance:

- **The emission sentence listed exceptions** and the list missed the commonest one. It now says whom it binds (§1).
- **P3 fixed step 1a and left step 1.** One sentence now scopes the whole order before establishment, and step 1a's
  sentence defers to it.
- **The added sentence on `CORE-PREADMISSION-REFUSAL-1` put (e) where it cannot occur** and named an arm the row does
  not have (P6). The same inference was already in (f)'s member list and the emission row's (6), and both are scoped.
- **Three homes of the rule were not in DRAFT 2's list**: §9.1's *Pre-establishment admission* row, which still
  carried P1's old wording; §6.5's pre-establishment comment, which carried the same incomplete list as §4.7; and
  §5.2a's decode-boundary note, which carried P2's old scope. They were found by searching the text for the subject
  (*before establishment*, *pipelined behind*, *Session not established*), not for the sentences the draft quoted.
- **P4 was ruled in §0 and had no row in §4**, so nothing would have measured it. P4-a and P4-b drive it, with the
  packaging the ruling is about: the end of the `authenticate` and the start of the next frame in one transport
  message.

**DRAFT 4.** Three more readings came back from the formal models (F-02a-1, F-02a-2, N-02a-1), and the remedy for
the whole class was taken: a rule is defined once, and everywhere else refers to it.

- **The rule is stated once.** §4.2 carries all of it; the twenty-two other edits in §2 replace restatements with a
  reference. This is the remedy for every finding above, applied to this rule only; the same remedy for the rest of
  the core and extension text is separate work, after this release.
- **F-02a-1.** DRAFT 3 moved the answer to a size or depth refusal behind an accepted `authenticate`, from no byte to
  coded, without saying so. §0's P1 now says so, §1 says why, and P1-c, P1-d and P1-e drive it.
- **F-02a-2.** §4.2's first sentence carried P1's old wording; §4.2's bullet is now rewritten whole. §6.5's wait sat
  below the arms it must precede; it is now in the head comment, which scopes every arm below it, so the depth and
  *"coded frame is MANDATORY"* comments under it are scoped by it and need no edit of their own.
- **N-02a-1.** §4.2 answers *the session's first `authenticate`*, so the general clause stands alone.

**DRAFT 5.** P4 was built at the generated implementations and at a ground-up one, and building it met five questions
the text did not answer (K-02b-1 to K-02b-5). Two of them were built two ways.

- **K-02b-1** — a size or depth refusal pipelined behind an accepted `authenticate` — is F-02a-1, already answered in
  DRAFT 4 (P1-c, P1-d). Every implementation measured already answers it as DRAFT 4 does.
- **K-02b-2: what (g) counts in the carrying message.** Through the message that carries the `authenticate`'s last
  byte, its framing and tag included, less the later frames' bytes it carries (§1). §2's §4.10(g) edit says so;
  P4-c drives it.
- **K-02b-3: how far a responder reads before it decides.** It holds no input past that message (§1). Added to §4.2.
- **K-02b-4: whether a refused `authenticate`'s drain counts toward (g).** It does not; the drain deadline bounds it
  (§1). Added to §4.2. P4-b's input is now required to outrun (g) by more than one message, so that P4-b reaches it.
- **K-02b-5: where a binding's exchange ends, for (g).** No text: (g) counts from the session's first byte (§1).
- **The independent check set is not a fold condition** (§7 item 0); it is brought to the folded text after the fold.

**DRAFT 6.** DRAFT 5 was built at the generated implementations and at a ground-up one, and the formal models ran
it on three engines; building it met six questions (K-02c-1 to K-02c-6, with G-02e-1 the same as K-02c-1), and a
search of the text by subject found one home DRAFT 4 did not list.

- **K-02c-1, G-02e-1: what (g) counts through, and what a responder holds, under `tls13`.** The unit the binding reads
  whole, which each binding declares (§2a): the TLS record under `tls13`. DRAFT 5's *"transport message"* read
  literally answers P4-c under `tls13`. Every implementation that built it built the record.
- **K-02c-2: a later message's framing in that unit.** Not counted: only the unit's protection counts, and every byte
  it carries after the `authenticate` is given back.
- **K-02c-3: the drain's other ends.** §4.10(e) ends it, and §4.10(f) was met at the decision (§1). The list in §4.2
  is closed, and a message §4.0 ends a session on is in it.
- **K-02c-4: P4-b did not detect an early end.** P4-b now expects the drain to last to the initiator's `CLOSE`, and
  says when a transport cannot show it. The ends with no row are named in §4.
- **K-02c-5:** §4's table is whole; the paragraph under it is below it.
- **K-02c-6: what *no byte* covers.** No transport message (§1); a binding's own end signals are the binding's. A
  `CLOSE` received before the `authenticate` gets no byte (P7), and a refused `authenticate` is closed with `CLOSE`
  first, as §4.0 closes any session; P1-a, P1-e, P4-b and P6-a now say so.
- **One more home.** §9.1's *Connect operation validity* row restated §4.2 for an unimplemented operation before
  establishment, and no draft edited it. It now refers to §4.2.

**DRAFT 7.** DRAFT 6 was built at the generated implementations and at the three ground-up ones, every row at 0 F.
Their reports found two homes DRAFT 6 did not edit, one reading of (f) built three ways, and a write nothing bounded.
**No row and no row's expected answer moves.**

- **Two homes on the old wording.** §4.0 *Close* (3) answers every received `CLOSE` with the receiver's own, which
  answers P7's input with a `CLOSE`; it now defers to §4.2 before establishment. §9.1 *Resource-bounds enforcement*
  still restated (f) as *"time to a verified `authenticate`"*, under which a refused `authenticate`, never verified,
  keeps (f) running into its drain; it now names (f) as §4.10 does. Both were missed by searching for the phrases the
  rule uses (*no byte*, *before establishment*); neither contains one. A search of the text by subject (*verified
  `authenticate`*, *own `CLOSE`*, *drains and closes*, *pipelined behind*, every *no byte*) finds no third.
  §4.10(i)'s *"verified `authenticate` response"* is the dialer's own bound and is not (f).
- **The extension tier's home (§2b).** `EXTENSION-NETWORK` restated admission in `0.8.3.26`'s words, under which a
  pipelined frame is admitted before establishment. It now refers to §4.2.
- **(f)'s end and the drain deadline's start** were ruled in DRAFT 7 and are withdrawn in DRAFT 8 (below).
- **Readings confirmed, no text:** during the drain, a `CLOSE` is the initiator's `CLOSE` wherever it falls, since
  the drain assembles no frame and has no frame boundary to judge it by; *"received before the responder's first
  frame"* means read by the responder; a responder's `CLOSE` is owed after every refused `authenticate`, for any §4.7
  or §4.11 cause, not only on the rows that name it.
- **Editorial:** §1's P4 bullet now counts through the unit, as §2 does; §4's table is one table.

**DRAFT 8.** DRAFT 7 ruled when (f) stops (at the `authenticate`'s receipt, not its decision) and when the drain
deadline starts (at the decision). Both are a responder's own timers. Neither puts a different byte on the wire for
any input an initiator can send to a responder working within its own declared limits, and no check can drive either.
They are the implementation's (§3), and DRAFT 6's *"(f) met at the decision"* goes with them. §4.10(f) keeps only what
the text needs: the time to the first `authenticate`, no longer *verified*. Nothing any implementation built moves.

**DRAFT 9.** DRAFT 8 was confirmed at the generated implementations and the three ground-up ones: it moves nothing any
of them built. Both confirmations found the same gap (G-02h-1, K-02e-1), and §3's sentence that the timers are
*"finite as §4.0 and §4.10 already require"* was not true of the drain: §4.0 *Close* (4) only permits a drain deadline,
and nothing bounded the refusal's or the `CLOSE`'s write. An initiator that sends an `authenticate` that fails, then
neither reads nor closes, held a conformant responder with no deadline for as long as it liked, and §4.10(e)'s cap,
whose eviction is a SHOULD, turned enough of them into a refusal of every new session. `0.8.3.42` did not have the gap:
its (f) ran to a *verified* `authenticate`, which a refused one never is, so (f) ended the drain at 10 s. DRAFT 6 rightly
took (f) and (g) out of the drain; DRAFT 9 puts the drain's own deadline in their place, as a MUST.

- **§4.2: the drain deadline is required before establishment**, the refusal's and the `CLOSE`'s writes included. Its
  value and where it is counted from are the responder's, counted no later than the decision: a count that starts
  after a write that never finishes never starts. §4.0 *Close* (4) points at it.
- **What comes to the core, restated** (§3): a difference in the bytes sent for one input, or in whether and when the
  transport ends; and whether a hold an unauthenticated party controls has a bound at all. A bound's value and where it
  starts are the implementation's. That is §4.10's own division.
- **§3's reason for P8 is corrected** (G-02h-1 §3): the timers' start points differ only at a limit's edge, which
  network delay already decides; not only against a responder slower than its own limit.
- **Reading confirmed, no text** (K-02e-1 §2 item 6): *"received before the responder's first frame"* means read by the
  responder. Only an initiator that sends before verifying the responder's first frame, which §4.7 forbids, can tell a
  responder that writes first from one that reads first.
- **No row moves**, and DRAFT 6's figures stand. One ground-up implementation's deadline and the five generated
  implementations' cover both writes and the drain, as their reports state. **Two ground-up implementations move,
  read in their source:** in one the deadline starts at the `CLOSE`, so the refusal's write has none; in the other it
  bounds only the drain's read, so neither write has one. Each is the same deadline started earlier, and no wire
  answer changes.

## §9 Folded — 2026-12-02

**DRAFT 9 folds at `ENTITY-CORE-PROTOCOL` 0.8.4**: every edit of §2 and §2a, and §2b's in `EXTENSION-NETWORK`.
`ENTITY-CBOR-ENCODING` and `ENTITY-NATIVE-TYPE-SYSTEM` are not edited. §2's passages were applied as quoted, each
matched once in the `0.8.4` text and each replacement found afterwards; a search of the folded text by subject
(*verified `authenticate`*, *drains and closes*, *pipelined behind*, *nothing but `authenticate`*, *drain deadline*)
finds no home on the old wording. §4.10(i)'s *"verified `authenticate` response"* is the dialer's bound, not (f).

**§7's conditions, as met:**

- **0, sign-off.** The three ground-up implementations and the five generated ones confirmed that DRAFT 8 moves
  nothing they built, and each made DRAFT 9's sentence its condition. DRAFT 9 is that sentence. It moves two
  ground-up implementations (§8, DRAFT 9): the deadline each already has starts earlier. No row moves.
- **1, the models: NOT MET at the fold.** `ConnCodes`, `RefusalOrder` and `PreAuthBytes` held on three engines
  against DRAFT 5 and have not run DRAFT 6 to 9: the unit a binding reads whole, P7, and DRAFT 9's bound are unmodelled.
  **The fold is taken before that run, and the run is against the folded text.** A finding there is answered by a
  new revision, as any finding against folded text is.
- **2, two ground-up implementations.** Three drove every §4 row at 0 failures on DRAFT 6, at both hash formats, P2-b
  where reachable and declared not applicable where not; the five generated implementations did the same. One
  generation lineage, so the five are consistency within one lineage, not a second reading. DRAFT 7 to 9 move no row,
  so these figures stand.
- **3, every home.** As above.
- **4, every row.** Every §4 row is driven. The ends with no row (the holding bound; the drain's ends at §4.10(e) and
  at the drain deadline) are verified by each implementation's own tests, as their reports name them. **DRAFT 9's
  bound has no row yet**; it is brought with the check set after the fold.

**Not run:** the independent check set (§7 item 0: after the fold, not a condition).

## Cell disclosure

**Read from:** `entity-core-keystone` `e8820814` `2026-12-02`, `tools/scope-cell-table.py` (L1 `check_permission`, L2
`check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

**No cell:** every delta is to what a responder answers, holds and sends before establishment, and to what a channel
binding declares it reads whole. No grant is matched before establishment, and no scope function's inputs or result
moves; the refusals §4.2 governs are judged before any scope evaluation is reached.
