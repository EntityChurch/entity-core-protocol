# PROPOSAL — post-0.8.3.39 -C: the rows say what their mechanisms do, and a refusal before establishment has one answer

**Status:** DRAFT 1 — 2026-11-28. For review and build. **Deferred past the November release.**
*2026-12-02: **C4, C5 (with W-2), C6 and W-3 move to `PROPOSAL-POST-0.8.3.42-A-BEFORE-ESTABLISHMENT-ONLY-AN-AUTHENTICATE-THE-RESPONDER-CAN-READ-IS-ANSWERED`**, which amends `-41-B` G1. The deferral did not survive `0.8.3.42`: G1 folded into the same sentences, so the two could not fold in either order, and these are contradictions in the release text. C1–C3, V-1 to V-6 and W-1 stay here.*
*2026-11-28: **C1's P-11 half is withdrawn** with P-11 (`PROPOSAL-ONCE-LEAVES-THE-CORE-AND-AT-MOST-ONCE-IS-AN-EXTENSION-IF-A-USE-IS-NAMED`);
its P-7 half and *Not provided* entry stand. Formalization's wave 3 (V-1 to V-4) is received and joins DRAFT 2, §9.* Each item is judged on its own. **No item narrows or widens
what a peer honors**: C1–C3 correct what §1.12 claims, and C4–C6 remove three places where two sections give one input
two answers.
**Tier:** core.
**Requirement:** §1.12's rule, *"A specification that relies on a security property cites its row"*, holds only if each
row states what its mechanism enforces, no more and no less. §4.7's order exists so that *"two conformant responders
never answer one input with two codes"*.
**Proposes:** the property column of P-7, P-11 and P-12 (C1, C2); three entries in §1.12 *Not provided* (C1, C2, C3);
one sentence in §5.1 *Across a restart* (C2); one sentence in §4.11 *Inside a session* and its restatement in §9's
inventory (C4); the emission sentence after §4.7's table (C5); one sentence appended to §4.7 step 1a (C6).
**Origin:** formal models of §1.12, §4.2, §4.7, §4.11 and §5.1 at `0.8.3.39`. Every finding is a model row that is
violated by the text as worded and holds under the proposed text, with a control beside it.
**Model:** `entity-core-formalization`. C1: `RequestReach` — the rows as worded violated (TLC). C2:
`RevokeChainConfigRoot` — violated as P-12 is worded (TLC). C3: `EcsSession`, `PlainSession`, `PlainSessionDialedPeer`
— P-1 as worded holds on every binding, agreement on peer ids fails over `plain` (ProVerif, Tamarin). C4–C6:
`RefusalOrder` — three inputs with two answers (TLC). Each is to be re-run against the proposed text (§8).
**Layer:** §1.12 · §4.7 · §4.11 · §5.1 · §9 *Pre-admission refusal emission*.
**State:** no wire form changes. C4–C6 each fix which of two landed answers a responder gives.
**Rests on:** §1.12's rows and rule (0.8.3.26, 0.8.3.27) · §3.2 *`expires_at`* and §5.5 *Validity* (the one predicate,
and `S`) · §4.2 *Before establishment* (0.8.3.26) · §4.7's order (0.8.3.27, 0.8.3.29) · §4.11 (0.8.3.26) · §5.1 *Across a
restart* (0.8.3.34) · `ENTITY-CHANNEL-PLAIN` §3.

---

## §0 The verdict

| id | change | home | what it corrects |
|---|---|---|---|
| **C1** | P-7 and P-11 say *before `expires_at` plus `S`* | §1.12 P-7, P-11, *Not provided* | the rows claim a bound `S` tighter than §3.2 enforces |
| **C2** | P-12 says that authority re-issued from configuration at start is issued anew, and §5.1 says a revocation of it on the second branch lasts until the next start | §1.12 P-12, *Not provided* · §5.1 | read literally, P-12 is violated by a revoked configuration root after a branch-2 restart |
| **C3** | *Not provided* names the responder's knowledge of which peer the initiator dialed | §1.12 *Not provided* | the property is not provided and no row says so |
| **C4** | §4.11's coded-frame obligation reaches what is pipelined behind an **accepted** `authenticate` only | §4.11 · §9 | §4.11 answers a frame §4.2 discards |
| **C5** | §4.7's emission sentence starts once the responder's first frame is sent | §4.7 | §4.7 answers a frame §4.11 closes on with no byte |
| **C6** | a frame that is not an `authenticate`, before establishment, is judged by step 2 first | §4.7 step 1a | the order read literally answers what §4.2 ends with no frame |

## §1 C1 — P-7 and P-11 overclaim by `S`

§3.2: *"the request is expired at or past `expires_at + S`"*. P-7: *"only before its author's `expires_at`"*. P-11:
*"executes at most once at its `audience` before its `expires_at`"*.

**The trace:** with honest clocks, a request with `expires_at = 0` presented at time 0 executes. §3.2 admits it until
`expires_at + S`; the row says it stops at `expires_at`. The mechanism is right: `S` is there so that an honest author
whose clock is behind the verifier's is not refused. **The row is wrong**, and a specification that cites P-7 to bound a
replay window relies on the tighter figure. P-11's mechanism keeps the record until `expires_at + S` (§4.2b), so its
row has the same defect and the same fix.

### Proposed text (C1)

**P-7's property column:**

> A request executes only at its `audience`, and, unless sent on its author's own session over a secure binding, only
> before its author's `expires_at` plus the verifier's `S` (§3.2) (0.8.3.27)

**P-11's property column:**

> A request that carries `once` executes at most once at its `audience` before its `expires_at` plus `S`, or is refused
> (0.8.3.27)

***Not provided*, replace *"replay protection beyond `expires_at`, over a binding that is not secure"* with:**

> replay protection beyond `expires_at` plus `S`, over a binding that is not secure

Under A6 the reach in reference time (§5.5) is `expires_at + S` plus the verifier's own clock error, which *correct
lifetimes under a wrong clock* already disclaims.

## §2 C2 — a configuration root comes back after a branch-2 restart

§5.1: *"Authority the peer derives from its own configuration at every start MAY omit it [the nonce]: that act issues
it again, under new records, and a revocation of it that must outlive a restart belongs in the configuration. Losing
state is then always safe (§1.12 P-12)."* P-12: *"honors at most what it honored before"*, unscoped.

**The trace:** token 1 is configuration authority. It is revoked, so a marker is written and the peer refuses it. The
peer restarts on the second branch, losing markers and records. Configuration issues token 1 again, with the same
bytes. Token 1 is honored. Read literally, the peer honors what it refused just before it lost state.

**The three ways to close it, from what each breaks:**

1. **Scope P-12's row** to what it is true of, and say where the revocation's lifetime ends. The mechanism is already
   correct: configuration is the peer's own standing assertion of that authority, and §5.1 already says a durable
   revocation of it belongs there.
2. **Refuse the `revoke`.** That removes immediate revocation of a leaked configuration token. Today such a revoke
   takes effect at once and lasts until the next start. Refusing it leaves the token live until its configuration is edited and the
   peer restarts, which is strictly worse.
3. **Keep those markers durable.** A peer is on the second branch because it cannot show that a marker it wrote
   survived. Requiring some markers to survive contradicts what the branch is.

**C2 takes option 1**, and makes the revocation's lifetime explicit where the reader of `revoke` finds it.

### Proposed text (C2)

**P-12's property column, append:**

> … honors at most what it honored before, except authority its configuration issues again at start, which is issued
> anew and whose revocation across a restart is the configuration's (§5.1) (0.8.3.34)

**§5.1 *Across a restart*, after *"belongs in the configuration."*, add:**

> On the second branch, a revocation of such authority holds until the peer next starts, and no longer.

***Not provided*, add:**

> **a revocation that outlives a restart, of authority a peer on §5.1's second branch issues from its configuration** —
> that revocation belongs in the configuration (§5.1)

## §3 C3 — who dialed whom is not provided, and no row says so

**The trace (`plain`, and `ecs` with the frames in the clear):** initiator I dials a dishonest peer M. M relays the
exchange unchanged between I and an honest R, so I and R hold the same binding value. M drops R's hello and proof and
sends its own, signed by M over that value. I authenticates M, the peer it dialed. I's `authenticate` is forwarded to
R, which checks the binding and records I. **R believes I dialed R. I dialed M.**

**What holds and what does not.** P-1 as worded (*"Each end … knows the other's identity key, and the initiator knows it
is the peer it dialed"*) holds on every binding, and `ENTITY-CHANNEL-PLAIN` §3's *"either end is still the peer it
proved to be"* holds. **Agreement on peer ids at the responder** (the classic unknown-key-share property) does not hold
over `plain`. Over `ecs` it holds because the frames after the exchange travel under the session key, which M does not
hold. **No row claims it**, so by §1.12's rule it is not provided, and the text should say so in the list a reader
checks.

**What it costs: nothing in authority.** P-9 says which end dialed confers no authority. I's requests name M as their
`audience`, so R refuses each at the address gate (P-7). Responses are accepted only from the peer asked (P-8).

**The remedy that was measured, and why it is not taken.** The initiator's session proof could name the peer it
dialed, and the responder could check that it names itself. Measured on both bindings, that restores agreement on peer
ids. It is a wire change to `session-proof` (§4.6, §3.8) for a property no specification rests on, and P-9 is the
design choice that makes it unneeded. **It is not taken.** A specification that comes to rest on knowing who dialed whom
proposes it then, with that specification as its use.

### Proposed text (C3)

***Not provided*, add, after *"hiding a responder's identity from whoever dials it"*:**

> **the responder's knowledge of which peer the initiator dialed** — a party on the path that relays the exchange can
> present an initiator's session with it to an honest responder as one dialed to that responder; each end still knows
> the other's identity key (P-1), and the dial confers no authority (P-9)

## §4 C4 — a frame pipelined behind a refused `authenticate`

§4.2: *"A refused `authenticate` is answered, then the responder drains and closes; EXECUTEs pipelined behind it are
discarded, never admitted."* §4.11: *"This section's coded-frame obligation applies on an established session, and to
`authenticate` and what is pipelined behind it."*

**The input:** before establishment, an `authenticate` is refused, and a frame pipelined behind it fails a §4.11 cause,
for example `non_canonical_ecf`. §4.11 obliges an answer and §4.2 discards the frame.

**From first principles:** the sender has just failed to authenticate. §4.7 step 2 gives the reason the core answers
nothing before establishment: *"its sender is not yet authenticated"*. Answering the pipelined frames would hand signed
responses (§4.11: *"Every refusal here is signed"*) to a sender the responder has just refused. **§4.2 governs**, and
§4.11 is narrowed to agree.

### Proposed text (C4)

**§4.11 *Inside a session*, replace *"This section's coded-frame obligation applies on an established session, and to
`authenticate` and what is pipelined behind it."* with:**

> This section's coded-frame obligation applies on an established session, to `authenticate`, and to what is pipelined
> behind an `authenticate` the responder accepts. What is pipelined behind a refused `authenticate` is discarded
> unanswered (§4.2).

**§9 *Pre-admission refusal emission*, replace *"on a session, and to `authenticate` and what is pipelined behind it
(0.8.3.26)"* with:**

> on a session, to `authenticate`, and to what is pipelined behind an accepted `authenticate` (0.8.3.26); what is
> pipelined behind a refused one is discarded unanswered (§4.2)

## §5 C5 — before the responder's first frame

§4.7, after its table: *"The responder MUST emit the coded error EXECUTE_RESPONSE before closing on any of the above
(§4.6 status boundary)."* §4.11: *"Before the responder's first frame has been sent no frame can be authenticated, so a
refusal there is a close with no byte (§4.0)."*

**The input:** an initiator sends before the responder's hello, and the frame fails any row of §4.7's table. §4.7 emits
a coded frame; §4.11 closes with no byte. The window is narrow, because §4.0 has the responder send its first frame as
soon as the channel is established, but a peer can construct the input, so the text owes it one answer. §4.11's reason
governs: before that frame, nothing the responder sends can be bound to the session.

### Proposed text (C5)

**§4.7, replace the sentence after the table with:**

> Once its first frame has been sent, the responder MUST emit the coded error EXECUTE_RESPONSE before closing on any of
> the above (§4.6 status boundary). Before it, a refusal is a close with no byte (§4.11).

## §6 C6 — step 1a before step 2, before establishment

§4.7 step 1a: *"Before establishment, a frame is an `authenticate` when its `uri` and `operation` say so; every other
member is judged by member types, and an `authenticate` refused there is refused as this section refuses an
`authenticate`."* Step 2: *"Before establishment no operation but `authenticate` is answered: any other ends the session
with no frame (§4.2)."* The order: a frame is *"refused by the first failure in this order"*.

**The input:** before establishment, a frame whose `uri` and `operation` name `renew`, with a mistyped member. Read
literally, the first failure is 1a and the answer is `400 invalid_request`. §4.2 says *"Anything else ends the session
with no frame."* Step 1a's sentence classifies the frame by `uri` and `operation` first, and so supports the reading
under which the two agree, but it never says that a frame which is not an `authenticate` skips 1a.

### Proposed text (C6)

**§4.7 step 1a, append to the sentence beginning *"Before establishment, a frame is an `authenticate`"*:**

> A frame that is not an `authenticate` is judged by step 2 first, and ends the session whatever its other members hold.

## §7 The checks this moves

| row | setup | asserts | mode |
|---|---|---|---|
| **C1**, **C2**, **C3** | text | — (model rows: `RequestReach` as worded violated, as proposed holding; `RevokeChainConfigRoot` is the trace C2 scopes) | formal model |
| **C4-a** | before establishment, send an `authenticate` the responder refuses, and pipeline behind it a frame that fails §4.11 (non-canonical ECF) | exactly one coded frame (the `authenticate`'s refusal), then the close; nothing answers the pipelined frame | one peer |
| **C5-a** | send a frame that fails a §4.7 row before the responder's first frame | close with no byte | one peer, timing-sensitive; drivable only where the harness can send before the hello |
| **C6-a** | before establishment, a frame naming `renew` with a mistyped member | the session ends with no frame; never `400 invalid_request` | one peer |

## §8 Fold conditions, per item

- **C1, C2, C3:** the model's rows re-run against the proposed text, and review. Text only.
- **C4, C6:** the model (`RefusalOrder`) holding against the proposed text, and C4-a and C6-a driven at two
  implementations. Which answer each kernel gives today is the first ask.
- **C5:** the model holding against the proposed text; C5-a is driven where a harness can reach the window, and its
  absence elsewhere is declared rather than counted.

## §9 Open, for review

1. **C4–C6's answers are each a signed frame or none.** Whether a signed answer to a sender that is not yet
   authenticated gives anyone anything was not modeled. C4 and C6 remove two such answers, and C5 removes one. None is
   added.
2. **P-1's mechanism column** cites C-3 on a secure binding. Whether that column should also say that agreement on peer
   ids over `ecs` follows from C-1/C-2, though no row claims it, is a wording question for review. C3 does not need it.

### Received for DRAFT 2 — formalization wave 3, 2026-11-28

Each is the same shape as an item above, and is drafted into DRAFT 2 when `-39-C` is taken up after the release.

- **V-1 → joins C4–C6.** §4.10 (h) refuses a `renew` past the rate bound `429 rate_limited`; §4.7, the authoritative
  order, has no step that yields a 429. Direction: §4.7 gains the rate step, because §4.10 (h) is the rule and §4.7 is
  the order every refusal is placed in.
- **V-2 → joins C1–C3.** §6.8's lead sentence says *live caller*; row 1 includes a standing capability fired on a fresh
  trigger. Direction: the lead sentence names the principal the access serves.
- **V-3 → joins C1–C3.** §6.2's handler-index listing shows a grant for `system/tree`, which §6.9 makes grantless under
  *No default grant* `[MUST]`. Direction: drop the listing line.
- **V-4 → joins C1.** `max_delegation_ttl`'s description reads as a lifetime from `created_at`; the mechanism admits a
  window of `max_delegation_ttl + 2S`. Direction: the description names the window. V-4's other half supports B3 of
  `-39-B` and asks nothing.

### Received for DRAFT 2 — formalization wave 4, 2026-11-28, ruled

Each was checked against the proposed text by a model run alone (`RevokeChainC2AsProposed`, `RefusalOrder39CDiscarded`,
`PreAuthBytesPipelined`). Each ruling is the direction DRAFT 2 drafts. The words are checked again when DRAFT 2 is
written.

- **W-1 → C2, widened.** As worded, C2 exempts only the authority configuration issues again. A token **delegated
  from** a revoked configuration root verifies again after a branch-2 restart, because its root is issued again with
  the same bytes. So the exemption covers the whole chain or the row is still violated. **Ruled: widen it**, in P-12
  and in §5.1: *"… except authority its configuration issues again at start, and what is delegated from it …"* and
  *"a revocation of such authority, or of anything delegated from it, holds until the peer next starts, and no
  longer."* *Not provided* names the delegated case too. The reasoning is option 1's, unchanged. A durable
  revocation of any token is a configuration entry naming its hash, which reaches a delegated child as well as a
  root. Option 3's cost (some markers must survive) is the same as before.
- **W-2 → C5, with C4's exception.** C4 discards a frame pipelined behind a refused `authenticate`, and C5's emission
  sentence would still answer it. **Ruled:** *"Once its first frame has been sent, the responder MUST emit the coded
  error EXECUTE_RESPONSE before closing on any of the above, except a frame §4.2 discards (§4.6 status boundary)."*
  C4's reason governs both sentences: a sender that was just refused gets no signed answer.
- **W-3 → joins C4–C6: what §4.10 (g) counts.** One input gets two outcomes because the text fixes neither when a
  responder reads nor when it decides. (g) exists to bound what an unauthenticated sender makes the responder hold.
  A byte the responder has not read is held by the transport's window, not by the responder. **Ruled:** *"(g) counts
  the session's input up to the end of its first `authenticate` frame. The responder decides that `authenticate`
  before it acts on, or counts, any byte past it. Once the session is established, what follows is a frame on it;
  if the `authenticate` is refused, what follows is discarded (§4.2)."* §4.6's *MAY pipeline* then has one outcome
  at every responder, whenever it reads. **Not taken:** an initiator-side SHOULD with a floor. `hello` declares no
  (g), so an initiator cannot stay under the bound on purpose. A SHOULD binds nothing a responder can rely on, so
  the input would still get two answers. `PreAuthBytesToAuth` is this ruling's model. It leaves what sits behind
  an undecided `authenticate` bounded by (a) per frame and by the transport, which is the intent.
- **V-5 → joins C1–C3, wording only.** §5.2 `check_permission`, `check_grant_covers` and §6.3 `check_path_permission`
  read `ctx`, and their signatures do not take it. The signatures gain `ctx`, as 0.8.3.32 threads it everywhere else.
- **V-6 → no item here.** §5.7's last paragraph is deleted by `-39-B` B3. Its reappearance in the light pass is a
  reason to fold B3, not a separate change.
