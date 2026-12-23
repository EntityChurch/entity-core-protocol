# PROPOSAL — post-`0.8.3.26`: a request carried by another is verified on its own, and the core keeps no request state

**Proposes:** a session may carry a request its peer did not author. Such a request is verified exactly as a direct
one: its own signature, its `audience`, its capability chain. It must also carry an **expiry its author signed**,
and it is refused once that expiry has passed. The core keeps **no record of requests**:

- **A request sent on its author's own session over a secure binding** cannot be replayed by anyone else, because
  the channel refuses a replayed message. **That is not at-most-once:** the author's own resend after a lost
  connection is a new presentation the channel cannot see (`0.8.3.26` §4.0 *What a caller learns* already says so).
- **A request that arrives any other way** (forwarded, relayed, stored, carried by hand, posted, or sent over a
  binding that is not secure) can be presented again at its audience **until its author's expiry, and no longer, and
  nowhere else.** The core states this as a property it does not provide.
- **At-most-once execution is opt-in, per request, by its author** (DRAFT 1, §6). A request that asks for it carries
  `once`; a peer that offers it records `(author, request_id)` until the request's `expires_at`, and a peer that does
  not refuses the request. Nothing is recorded for a request that did not ask. The handler's own idempotency stays
  the primary defense for operations that can express it.
- **Every response is signed by its responder and names the request it answers** (DRAFT 2, §3a). A response then
  verifies by its own bytes, as a request does, whatever carried it.

This restores the core's position from `0.8.1` to `0.8.3.25`, keeps everything `0.8.3.26` added for the live
session, and returns relaying, store-and-forward and multi-identity sessions to the core. **With §3a it also closes a
gap every version has had:** no response was ever signed, so before `0.8.3.26` a party on the path could alter one,
and since `0.8.3.26` only the channel prevents it.

**Status:** **FOLDED 2026-10-16 as `ENTITY-CORE-PROTOCOL` `0.8.3.27` + `ENTITY-CBOR-ENCODING` 1.14 + `ENTITY-NATIVE-TYPE-SYSTEM` 4.8, with the channel bindings `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13` and `ENTITY-CHANNEL-PLAIN` 1.0, together with the channel proposal and proposal B; the extension half is `PROPOSAL-THE-EXTENSIONS-FOLLOW-A-CORE-THAT-VERIFIES-A-CARRIED-REQUEST-ON-ITS-OWN-AND-NAMES-ITS-CHANNEL` (arch), Part I folded with it. Further findings go to amendments of this proposal, recorded in its amendment log, and fold as a later revision.** **DRAFT 8, 2026-10-16. Built at every seat: go, rust, py, keystone's two spike peers and its five M1
peers, each at 0 F; the name's vector reproduced from independent constructions at four seats.** DRAFT 8 rules what
the builds of DRAFT 7 left open (§12e): five placements the text did not decide (F123–F127), the true reason for the
empty-`included` rule (F122), how a field is ever added to the closed wrapper (rust A2, py SA-PY-96), and §1.8's
mechanism (b), which the name withdraws (py SA-PY-95). **Next: the fold, with the channel proposal and proposal B.**
DRAFT 7, 2026-10-16. Built at go at DRAFT 6; the name holds. **The wire wrapper is closed** (§12d,
F121): a key the hashes do not cover is refused, with no name, so one name is one envelope as the text says. **Next:
go adds the wrapper check; keystone reproduces the name's vector, attacks DRAFT 7 and carries it onto M1; rust and
py build DRAFT 7.** DRAFT 6, 2026-10-16. One name, not two (§12c): **`request` names the envelope**, from the hashes it
already carries, and only when every one of them binds; a refusal that cannot name it ends nothing. It costs nothing
per byte, closes F120 for carried requests too, and replaces DRAFT 5's `envelope_hash`, which no seat had built.
**Next: go and keystone build it; keystone carries DRAFT 6 onto M1; rust and py build DRAFT 6.** DRAFT 5, 2026-10-16.
F120 (§12b): a copy of a request with its signature broken could earn a signed refusal that names the real request.
DRAFT 4, 2026-10-15. Re-measured clean at go's build of DRAFT 3, both directions, all three bindings**
(keystone `ROUTING-2026-10-15-c-entity-system-architecture-entity-core-go-k-27-1-is-clean-the-tls13-vector-exists-and-two-stacks-agree-and-f108-on-the-wire-needs-a-drain`).
DRAFT 4 closes F117 (§12a): **a root whose hash can be computed is named by that hash**, whatever it was refused
for; the `request_id`-only match is for a root nobody can hash, and it matches only a refusal. **Next: go and the
spike move the one arm; rust and py build their halves.** DRAFT 3, 2026-10-15. BUILT at go on all three bindings, and at keystone's two spike peers; the two seats
agree on every row in both directions** (go `ROUTING-2026-10-15-e-entity-system-architecture-entity-core-keystone-the-carried-request-draft-is-built-at-go-on-every-binding-and-pass-7-is-clean`,
keystone `ROUTING-2026-10-15-b-entity-system-architecture-entity-core-go-go-and-keystone-agree-on-every-draft-row-over-three-bindings-and-what-is-left-is-yours`).
DRAFT 3 rules what the two builds and keystone's attack left open (§12): a resend after *not admitted* is a new request
(F108), the refusal order is placed whole (F110), *carried* keeps one meaning (F111), when absence of a signature is
refused (F113), and how a refusal names its request (F114). **Next: rust and py build it with the channel; keystone
re-measures.** DRAFT 2: taken off hold by the operator (2026-10-15), with the operator's design rule:
**the protocol is secure on any channel, and a secure channel adds guarantees on top of it.** DRAFT 2 takes every
review point in §11 into the text, and adds §3a: every response is signed and carries `request`. It is the object
half of a pair; its sibling's DRAFT 3 is the channel half (it registers `plain`, a binding with no confidentiality,
which is only sound once this proposal holds). **Next: keystone analyses and builds both on live peers, then go.**
Until the fold the landed §4.2a, `not_session_author` included, is the text. The title is DRAFT 0's and is kept
because it is cited: the core keeps no request state **that no author asked for**.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Depends:** `ENTITY-CORE-PROTOCOL.md` `0.8.3.26` §1.4, §1.12, §3.2, §3.3, §4.0, §4.2a, §5.2, §6.5, §6.11 ·
`EXTENSION-RELAY` 1.6 · `EXTENSION-INBOX` 5.10 · `EXTENSION-NETWORK` 1.17 · `EXTENSION-ENCRYPTION` 1.2.
**Sibling:** `PROPOSAL-POST-0.8.3.26-THE-SESSION-IS-A-CORE-CONTRACT-AND-THE-SECURE-CHANNEL-UNDER-IT-IS-A-BINDING`
(the channel). This proposal does not touch the channel.
**Extension consequences:** designed in arch's exploration of what INBOX, RELAY and CONTINUATION are for after the
session (`EXPLORATION-WHAT-THE-INBOX-THE-RELAY-AND-THE-CONTINUATION-ARE-FOR-AFTER-THE-SESSION`), and folded by an
extension companion written from it. Not by this document.
**Audience**: the core tier, keystone, `entity-core-formalization`, the RELAY, INBOX and NETWORK authors.

**Requirement:**
1. A request is executable at its audience however it arrived. The protocol is frozen across every transport,
   including store-and-forward and sneakernet (`DESIGN-REGISTER` OR-30).
2. The core keeps no per-request state that no author asked for. Capabilities are stateless (`0.8.1`,
   `PROPOSAL-NON-INTERACTIVE-FRESHNESS-KNOBS`).
3. The replay that remains is bounded by what the author signed, and the core says so.
4. An author who needs a request to run at most once can say so in the request, and gets either that guarantee or a
   refusal, never silence (§6).
5. **(DRAFT 2.)** Every property this proposal states holds on every channel binding, including one that provides
   neither confidentiality nor integrity (the sibling's `plain`). A secure binding adds to them; none rests on one.

**Origin:**
- the operator, 2026-10-13, twice: the replay question, and (DRAFT 1) the correction that a session does not give
  at-most-once across a reconnect and that the opt-in is one field on the request, recorded until its deadline;
- keystone's review of DRAFT 0 (`ROUTING-2026-10-13-b-entity-system-architecture-b-is-clean-but-c-9-inverts-m-e-and-the-channel-binding-hold-with-nine-points`, M-1 to M-5);
- keystone's design review of `0.8.3.26` (D-1);
- arch's `AUDIT-2026-10-13-the-replay-requirement-was-ours-and-the-session-is-structure-where-the-standing-rule-says-data`.

**Layer:** core §4.2a (who may author a frame on a session), §3.2 (one field), §1.12 (the rows).
**Overturns:**
- `0.8.3.26` §4.2a's *"a session carries only frames its authenticated peer authored"* and `401 not_session_author`.
- The rule's first form, as hardening, came from S-12 at revision 3. It became load-bearing at revision 13, when
  the session became the core's only replay defense.
- With it, the extension text that existed only to repair its consequences: INBOX 5.10 §3.2a as the **only**
  executor of a carried request, and RELAY 1.6 §3.1.1's terminal hop.

**State:** none by default. A peer that offers `once` keeps one record per admitted `once` request, until that
request's `expires_at`, within a count it declares (§6). (Revisions 1–12 kept a record of **every** request in every
peer for up to 7 days. This proposal does not return that.)
**Removes:** nothing a `0.8.3.25` peer could do. Against `0.8.3.26` it removes a guarantee that only an INBOX peer
ever had: that a relayed request runs at most once. That guarantee becomes the author's to ask for (§6).
**Term:** once record — the `(author, request_id)` entries a peer that offers `once` keeps until each request's `expires_at` (§6)
**Term:** extension companion — the arch-side proposal that folds the extension text with this one; not a term
**Term:** core keeps — plain English in the title's sense; not a term
**Term:** lost connection — `0.8.3.26` §6.12's `connection_broken`, in plain words; not a term
**Term:** channel binding — the sibling's term (its §3): a document that provides the §4.0 contract with one concrete protocol
**Term:** secure binding — the sibling's term (its §3, DRAFT 3): a channel binding that provides C-1 to C-4
**Term:** longest lifetime — plain English: the largest `expires_at` a peer accepts for a `once` request (§4.2b item 4); not a term
**Term:** responder signature — plain English: the responder's `system/signature` over a response (§3a); not a term
**Term:** authored request — an EXECUTE that carries `author` (§3.2), as against the session's own `connect` operations; not a term
**Term:** author's deadline, author deadline — plain words for `expires_at` (§3); not a term
**Term:** clockless peer — a peer with no trustworthy clock (§1.12 A6); not a term
**Term:** unprotected request — a request that must protect itself because the channel does not: a carried request, or any authored request on a binding that is not secure (§3, DRAFT 3)
**Term:** presentation — one arrival of a request's bytes at its audience; not a term
**Term:** carried case — prose, §3a and §12c; not a term
**Term:** carrier forwards — prose, §3a and §12c; not a term
**Term:** response names — prose, §3a and §12c; not a term
**Term:** secure channel — prose, §3a and §12c; not a term
**Term:** responder judged — prose, §3a and §12b; not a term
**Term:** signature broken — prose, §3a and §12b; not a term
**Term:** caller discards — prose, §3a and §12b; not a term
**Term:** ends nothing — prose, §3a and §12b; not a term
**Term:** presented again — prose, §3a and §12b; not a term
**Term:** response answers — prose, §3a and §12b; not a term
**Term:** landed text — prose, §3a and §12b; not a term
**Term:** wire wrapper — the frame's envelope map and the entity maps directly in it, which no hash covers; closed at DRAFT 7 (§3.1 text, §12d)
**Term:** honest request — prose: a request as its author wrote it; not a term
**Term:** go build — prose, a seat's build; not a term
**Term:** py build — prose, a seat's build; not a term
**Term:** go reading — prose, a seat's reading of the text; not a term
**Term:** reopens — prose; not a term
**Term:** emit first, enforce second — the transition rule this proposal used until its fold (§3a); not a term, and not in the folded text
**Term:** three bindings — prose: `ecs`, `tls13` and `plain`; not a term

---

## §0 The question

The operator's question: *"Since when did that become a requirement, what is the requirement really, and if I run a
peer forever do I have to save every request?"*

**The record answers it.**

- **The `0.8.1` position.** The core decided after a full red-team of relays, store-and-forward and offline
  verification (`EXPLORATION-NON-INTERACTIVE-FRESHNESS-AND-ANTI-REPLAY`). It said: replay outside a live connection
  is *"bounded, not eliminated"*, *"caps are stateless by design; handlers own at-most-once natively"*, and strong
  non-interactive freshness is *"deliberately not mandated in the stateless cap core."*
- **Revision 1 (2026-10-06) replaced that position** with a core record of every request, and did not cite it.
- **Revision 13 (2026-10-11) deleted the record**, and made the session the only defense. That required a session to
  carry only its peer's own requests.
- **The consequences of that requirement:**
  - the relay's last hop had to become an INBOX deposit;
  - a peer without INBOX could receive no relayed request;
  - nothing carried by hand or stored could run in core;
  - two identities needed two sessions.

**The requirement, stated from first principles, is smaller than either revision.** §2 derives it.

## §2 What a request needs, and from which layer

A request is a signed statement: *author A, holding capability C, asks peer P to do X.*

| threat | defense | state | where |
|---|---|---|---|
| forged | A's signature | none | object |
| unauthorized | C's chain | none | object |
| sent to P, delivered to Q | `audience`, signed | none | object (`0.8.3.26`) |
| executed after A meant it to be | **`expires_at`, signed by A** | none (the verifier's clock) | object (**this proposal**) |
| read in transit | the channel (live) · `EXTENSION-ENCRYPTION`'s sealing (carried) | none | channel / object |
| **its response altered, forged, or matched to another request** | **the responder's signature over the response, which names `request`** (DRAFT 2, §3a) | none | object |
| **a true answer to another envelope, written onto yours** (a copy with its signature broken, refused while yours runs) | **`request` names the envelope**, from hashes that all bind (DRAFT 6, F120) | none | object |
| **an old answer written onto a new presentation** | **a resend is a new request**, so no stored answer names it (DRAFT 3, F108); `once` for the resend that must keep its key | none | the author |
| executed twice by someone else | the channel, for a request on A's own session · `expires_at` bounds it for any other | none | channel / object |
| executed twice, **including by A's own resend after a lost connection** | **the handler**, keyed on what it does · or **`once`**, if A asked for it and P offers it (§6) | **one record per `once` request, until its `expires_at`** | **the endpoint, at the author's request** |

**Only replay needs state, and only for a request that left its author's session.** By the end-to-end argument,
*"this action happens once"* can be completely provided only at the endpoint that knows what the action means:

- **An idempotent operation needs no record.**
  - `put` of a content hash, `get`, setting a member.
- **A non-idempotent one needs a record keyed on its meaning.**
  - An order number, a transfer id.
  - The request's hash is not enough. The same intent signed twice is two hashes.

**So a core record is too much and too little at once.**
- *Too much:* it stores every request for every operation, including the idempotent ones.
- *Too little:* it misses a resubmitted intent signed again.
- *Its cost:* rate × lifetime of state in every peer, a persistence or boot-time rule across restarts, and a
  refuse-or-evict choice under storage pressure. **Evicting reopens replay. Refusing is an availability failure the
  core would have to specify.**

**The session does not close the gap either (DRAFT 1, the operator's correction).** It stops anyone else replaying
A's request. It does not stop A. When a connection drops with a request outstanding, the outcome is unknown, and A's
resend on a new session is a new presentation (`0.8.3.26` §4.0 *What a caller learns*). That is exactly when a
non-idempotent operation runs twice, and no channel can see it.

**What is left is a record the author asks for.** The receiver cannot tell which requests matter, so a receiver-side
guarantee has to record all of them: that is how revisions 1–12 came to record every request. **The author can tell.**
One signed field moves the choice to the party that knows:

- *not too much:* only requests that ask are recorded, and only until their own signed deadline;
- *not too little:* the key is `(author, request_id)`, which the author reuses when it resends, so a re-signed retry
  of the same intent is caught, not only a byte-identical copy;
- *bounded:* `expires_at` is required with it, so the record's lifetime is signed and its count is the receiver's
  declared bound.

**Why this is not the registry `0.8.1` rejected** (`PROPOSAL-NON-INTERACTIVE-FRESHNESS-KNOBS`, *Alternatives*;
`GUIDE-MULTISIG` *Why caps can't enforce at-most-once*). That study rejected a consumed-nonce registry on the
**capability** for three reasons. (1) *Unbounded*: here every entry ends at a signed deadline. (2) *Pruning is
domain-specific*: here it is the deadline, the same for every domain. (3) *It does not compose with handler
idempotency*: here it does not replace it. `once` gives one semantic, *refuse the second*, and a handler that needs
another (return the cached result, reject a changed payload) keeps its own receipt. The capability stays stateless:
the record is about a **request**, which is used once by meaning, and never about a capability, which is not.

**Established practice draws the same line.**
- **A secure channel** prevents replay within itself: TLS, SSH, the session.
- **Signed requests outside a channel** are valid within a signed lifetime, untracked:
  - AWS Signature V4, with a 15-minute window;
  - HTTP Message Signatures (RFC 9421), where a `nonce` is the verifier's optional policy;
  - TLS 1.3's own 0-RTT data, which RFC 8446 §8 leaves replayable and assigns to the application.
- **At-most-once across a channel** is the application's: HTTP's `Idempotency-Key`.

## §3 The rule — proposed core text

**§3.2, the EXECUTE type, gains one field:**

```
    expires_at: {type_ref: "primitive/uint", optional: true}   ; ms since the epoch; the author's deadline
```

> **`expires_at` is the author's deadline, signed with the request.** It is judged by §5.5's one validity predicate:
> the request is expired at or past `expires_at + S`, and is refused `403 request_expired` **immediately after the
> signature step** (§5.2's order, below). **A peer sets no ceiling on an `expires_at` without `once`** (DRAFT 5, py SA-PY-94): it keeps no state for such a
> request, so a long lifetime costs only its author (Q-1), and a ceiling no author can read would be a refusal no
> author can avoid. The ceiling on a `once` request is `once_max_ms` (§4.2b items 4 and 7). **A peer with no trustworthy clock (§1.12 A6) cannot judge `expires_at`, so it refuses every
> request that relies on one: an unprotected request and a `once` request.** A request on its author's own session
> **over a secure binding** needs no clock, so this costs such a peer nothing live there. **Over a binding that is not
> secure every authored request is unprotected, so a peer with no trustworthy clock can serve none of them** (DRAFT 3,
> F109); the sibling's §4.4 says so beside the binding.

**§5.2's order becomes** (DRAFT 3, F110; it replaces the `0.8.3.26` order, and `not_session_author` leaves it):

> **member types** (`400 invalid_request`: a member of the EXECUTE's `data` that does not have its declared type,
> `uri`, `operation`, `audience` and `deliver_token` included) → address gate (`400`, §6.5) → **structure**
> (`400 invalid_request`: an unprotected request with no `expires_at`; `once: true` with no `expires_at` or no
> `author`; at a peer that offers `once`, an `expires_at` past its longest lifetime) → signature (`401`: the
> request's own signature, by its `author`, over its root) → **the author's deadline** (`403 request_expired`) →
> **the chain**: every refusal the capability chain makes, whatever its status (`400 chain_depth_exceeded`, §4.10 (b);
> `401 unresolvable_grantee`; linkage, signatures, attenuation and caveats, `403 capability_denied`) → scope (`403`, `check_permission`) →
> validity of every link → revocation of every link → … every refusal §6.5 makes before the handler runs … → **the
> `once` step, last** (`501 once_unsupported`; `409 duplicate_request_id`; `503 once_record_full`) → the handler.
>
> - **What comes before the order (DRAFT 8, F126).** The receive boundary (§3a: the whole-frame canonical check, the
>   closed wrapper, the entity test, the width rule, every hash binding) refuses with no name. On a session that is
>   closing, `503 session_closing` (§4.0) refuses every request that passed the boundary, before anything in it is
>   read. Every refusal from **member types** on is named (§3a). *Member types come first because no later step can
>   read a member it cannot type: the address gate cannot gate a `uri` that is not text.*
> - **The deadline is judged on the request's own signature, before any part of the chain (DRAFT 8, F123).** Once the
>   author's signature verifies, `expires_at` is the author's, and nothing in the chain is needed to judge it. So an
>   expired request is `403 request_expired` even if its chain would also fail, and `401 unresolvable_grantee`, though
>   its status is `401`, is a chain refusal and comes after it.
> - **The structure step covers every EXECUTE (DRAFT 8, F124)**, the session's own `connect` operations included:
>   `once: true` on `renew` or `ping` has no author and is `400 invalid_request`. **`once: false` is the same request as
>   no `once`** and is never refused for it; an author that does not want at-most-once omits the field.
>
> - **The deadline comes after the signature, because `expires_at` is the author's only once the signature says the
>   author wrote it.** Judging it earlier judges a field anyone could have set. A request that is both forged and
>   expired is a forgery first.
> - **The `once` step comes last, after every refusal that could stop the handler.** `0.8.3.26` §3.3 makes every `501`
>   reachable only after `check_permission` passes, and `once_unsupported` keeps that one-line rule. A record written
>   for a request that is then refused would make a later `409` say *"it was admitted"* when it was not.
> - **The order is of checks, not of functions** (DRAFT 5, py). Where one routine performs several steps (a chain
>   verifier that also checks validity), the peer runs them in this order inside it; judging the deadline on the
>   routine's result places it after the chain, which is wrong.
> - **Structure needs no signature to judge**, and a request that fails it is refused at the same step everywhere.

**§4.2a is replaced:**

> **§4.2a What a session carries `[MUST]`.** A session carries frames. An EXECUTE on a session either targets
> `system/protocol/connect` with no `author` (the session's own operations), or carries `author`, `capability`,
> `audience` and a signature, and is verified on them (§5.2), whoever sent it.
>
> - **A request whose `author` is the session's peer, on a session whose binding is secure** (§4.0, C-2), is
>   protected by the channel: it cannot be replayed onto this session or another (P-3), so it needs no `expires_at`.
> - **Every other authored request is *unprotected*:** a **carried** request, one whose `author` is not the session's
>   peer, and **any authored request on a session whose binding is not secure** (DRAFT 2). An unprotected request
>   MUST carry `expires_at`, and is refused without one, `400 invalid_request`. *The receiver knows its own binding,
>   so this needs no field: a request the channel cannot protect protects itself.*
> - **A carried request runs under its own `capability` and nothing else.** The carrying session's grant, the
>   floor and the policy entry for the session's peer never apply to it; one with no `capability` is refused as
>   §5.2 refuses any request without one. A peer that resolved authority through the session would lend the
>   carrier's authority to the author: the confused deputy `not_session_author` prevented by accident, named here
>   so its removal does not reopen it. **This rule is about *carried*, never about *unprotected*** (DRAFT 3, F111): a
>   request whose `author` is the session's peer runs under that session's grant on every binding, `plain` included.
> - **Within its `expires_at` it may be presented again at its `audience`.** The core neither detects nor prevents
>   this unless the request carries `once` (§4.2b). An operation whose repetition matters is written to be
>   idempotent, or its author sends `once`.
>
> **The response to a carried request** returns on the session it arrived on, to its sender. The request's author
> receives it as the sender forwards it, or by `deliver_to`, and verifies it by its signature (§3a).
>
> **A resend is a new request `[MUST]` (DRAFT 3, F108).** An author that sends a request again, after any answer or
> none, sends it under a **new `request_id`**, and so as new bytes, **unless the request carries `once`**, which keeps
> its `request_id` and its `expires_at` (§4.2b). *Why:* a response names the envelope it answers (§3a), not which arrival
> of it. Two arrivals of one envelope are named alike, so a party that kept an answer to the first (a
> `503 session_closing`, a refusal, a result) can write it onto the second, and its signature and `request` both
> verify. A new `request_id` gives the resend a hash no kept answer names. A `once` resend keeps its key on purpose,
> and the record is what makes that safe: whatever answer reaches the author, the next resend is refused `409` if any
> earlier one was admitted. **A carrier cannot make a resend new**, since it cannot re-sign, so a carrier that presents
> the same bytes again cannot tell its presentations' answers apart (*Not provided*).

### §3a Every response is signed and names its request (DRAFT 2)

**§3.3, EXECUTE_RESPONSE, gains:**

```
    request: {type_ref: "system/hash", optional: true}   ; the name of the request answered (below); absent when it has none
```

**This is a return, not a new field.** `request` was removed at S-5, and go gated its absence
(`TestExecuteResponseFieldsAreTheSpecs`). It comes back under the same name and type. DRAFT 1 made it optional and
required it only on a carried request's response; **DRAFT 2 requires it on every response that has a request to
name**, and the fold says so, so no seat treats it as new. **DRAFT 6 changes what it names:** the envelope, not the
root (F120).

> **Every EXECUTE_RESPONSE is signed by its responder `[MUST]`**, with a `system/signature` over the response's
> content hash in `included`, found by target-matching exactly as an EXECUTE's is (§3.2), and **carries `request`,
> the name of the request it answers.**
>
> - **A request is its envelope** (`ENTITY-CBOR-ENCODING.md` §5.3): the root and everything in `included`. The root's
>   hash does not cover `included`, and `included` carries what decides the answer: the author's signature, and the
>   signatures on its capability chain. Two envelopes with one root can earn different answers, so a response names
>   the envelope (DRAFT 6, F120).
> - **The name.** `request` is SHA-256 over the ECF encoding of one array: the root's `content_hash`, then every key
>   of `included` in the envelope's own canonical order, as a `system/hash` under format code `0x00`. **It reuses the
>   hashes the envelope already carries**, so it costs one SHA-256 over a few dozen bytes per entity, whatever the
>   envelope's size, and never a second pass over its content: the reason `0.8.1` and its predecessors did not hash
>   the envelope on the wire stands. The sender computes it over the envelope it wrote.
> - **A responder names an envelope only when it has established that the name identifies it:** the envelope is
>   canonical ECF and well-formed (§3.1: no key beside the ones the wrapper defines), the root is an entity by
>   `core/entity`'s test (§6.3 `put` step 1), and the root's `content_hash` and every `included` key bind to what
>   they label, under a format the responder runs. Every honest request meets this, and the responder checks all of
>   it already (§1.8, §5.2a). **Then two envelopes with one name are one envelope**: the hashes fix every entity, the
>   wrapper carries nothing the hashes do not, and the encoding is canonical. **Anything short of it gets no
>   `request`**: a non-canonical envelope (F118), a root with no `content_hash` (F119), a mis-keyed entry, a root
>   that fails its hash, a format the responder does not run, a key in the wrapper that §3.1 does not define (F121).
>   Each of those can be made from an honest request by anyone on the path, and each would otherwise carry the
>   honest request's name.
> - **The one signature covers the whole response.** `result` is inside the response entity, and everything it
>   references is referenced by content hash, so verifying the root verifies every entity reached from it. Nothing
>   below the root is signed separately, and entities in `included` that the response does not reach are covered by
>   their own hashes or signatures, or by nothing, as on a request.
> - **A caller accepts a response only when** its signature verifies under the identity key of the peer the request
>   was sent to, and its `request` names an envelope the caller sent and has not had answered. **The signature is one
>   whose `target` is the response's root** (DRAFT 8, F127); any other signature in `included`, such as one on a
>   grant token the response carries, is not the response's and decides nothing here. A response that fails
>   either test is discarded, and the request it claims to answer stays outstanding; at the request's deadline it
>   fails as §6.12's `recv_timeout`. *A forged response must not be able to end a wait it could not answer, and
>   neither may a true answer to another envelope.*
> - **A carried request is answered to its author only if its envelope arrives as authored.** A carrier that drops,
>   adds or alters an entry presents a different request, and its answer names that one. *An envelope is content: a
>   carrier forwards it, never rebuilds it.*
> - **Correlation.** On a session a caller routes a response by `request_id` (§6.11 (b)) and verifies `request`; two
>   authors on one session may choose the same `request_id`, and `request` tells them apart.
> - **The responder's identity.** The session's peer for a response on a session; the request's `audience` for a
>   response forwarded or delivered by `deliver_to`.
> - **A refusal with no `request` ends nothing** (DRAFT 6, replacing DRAFT 3's F114 and DRAFT 4's F117). It is signed,
>   and a caller treats it as information only. It MAY carry a `request_id` it read, for the caller's record; **no
>   response is matched by `request_id` alone**, because a `request_id` is bound to nothing the responder judged.
>   §4.11's uncorrelated refusal is this case. A sender that writes what §5.2 requires never meets it.
> - **Responses the caller constructs itself** (§6.12's `recv_timeout`, `connection_broken`) never crossed a wire and
>   are not signed.
> - **A caller SHOULD count the responses it discards.** It is the only sign that someone on the path is writing them.
> - **A response is never answered** (DRAFT 8, F125). §4.11's refusals answer a request. A frame that decodes as CBOR
>   and whose root `type` is `system/protocol/execute/response`, and that fails the boundary or these tests, is
>   discarded and counted, and nothing is written back. Anything that does not decode that far keeps §4.11. *A
>   refusal written back to a response is a reply nobody is waiting for, and two peers that each answered the
>   other's bad response would loop.*
>
> **Emit first, enforce second** (DRAFT 3, F113, go A-82; the sibling's K-1 and K-2 follow the same rule). A peer signs
> every response, and sets `request`, as soon as it builds §3a. **On a binding that is not secure, a caller discards a
> response with no signature from the first build**: no peer runs such a binding without §3a (the sibling's §4.4), and
> nothing else protects the response there. **On a secure binding, a caller discards an unsigned response from the
> fold that lands §3a**, and hears it until then, since the channel protects it and the seats that have not built §3a
> are still conformant to the landed text. A response that carries a signature over its root or `request` is held to
> both on every binding, always. **The fold that lands §3a is one event for §3a and for the sibling's K-1 and K-2**
> (DRAFT 8): a peer's one switch turns all three on together.

**§3.1, after *"The envelope is an entity"* (DRAFT 7, F121):**

*Three homes (by subject): the rule is stated here; ECF §5.3 and `ENTITY-NATIVE-TYPE-SYSTEM.md` §8.3, after its
last sentence, carry one line each: "A frame's envelope is closed: `ENTITY-CORE-PROTOCOL.md` §3.1."*

> **The wire wrapper is closed `[MUST]`.** A frame's envelope is a map holding `root` and, when it has entries,
> `included`, and nothing else; every entity directly in it, the root and each `included` value, is a map holding
> `type`, `data` and `content_hash`, and nothing else. Open types (§2.10) govern the fields in `data`, which the
> content hash covers. The wrapper is framing, which no hash covers, so a key in it would travel bound to nothing a
> signature or a response's `request` (§3.3) can name. A received request whose wrapper is not this shape is
> refused **`400 invalid_request`**, with no `request`; a caller discards a response whose wrapper is not this
> shape. This governs the frame only: a `system/envelope` or `core/entity` value held inside `data` is content, and
> open as content is. **An `included` with no entries is written as absent:** absent and empty are one fact, and
> the wire gives one fact one spelling, as ECF does for every value. Requests with no author (`renew`, `ping`, a read
> with no author) are the common case.
>
> **How the wrapper gains a field.** Only by a protocol revision that defines it, adds it to the name (§3.3), and
> names the declaration (§4.5) by which a peer says it accepts it. **A peer writes the field only to a peer that has
> declared it**, so no peer ever receives a key it does not define. The declaration travels in `data`, which is open,
> so no wrapper change is needed to negotiate one. *Anything whose integrity matters belongs in a signed entity, in
> `data` or in `included`, not in the wrapper, which no signature covers.*

**§6.3 `put` step 1, after *"whose total byte length matches its format code (§1.2)"* (DRAFT 7, go's §7 question):**

> A length is checked against a format code the peer runs. A code it does not run, reserved or unallocated, is §1.2's
> dispatch refusal, **`400 unsupported_content_hash_format`**, whatever the length: a reserved code's width in the
> §1.2 table is an earmark, not a fact about the code. A `system/hash` that does not decode (a truncated varint, an
> empty digest) is `400 invalid_request`. *This is §1.2's `peer_id` rule (0.8.3.25) on the hash axis.*

**Why every response and not only a carried one (DRAFT 1's Q-3, widened):**
- **The operator's rule:** the protocol is secure on any channel. A response is the only statement on the wire that
  claims an origin and verifies by nothing of its own, so an unsigned response is integrity that only the channel
  provides.
- **It is the request's own rule turned around** (design contract DC-4): a thing verifies by its own bytes, whatever
  carried it.
- **It makes the depth of defense real.** Over a secure binding an attacker who breaks the channel can read; to alter
  or forge a response they must also forge a signature.
- **One shape, not two.** A response signed only when it was carried is a second response format and a branch every
  caller must choose correctly.

**What it costs:** one signature at the responder and one verification at the caller, per response. Requests already
carry one each, so each exchange's signature work about doubles. With Ed25519 that is tens of microseconds per
operation on a current CPU (general knowledge, not measured here). **Keystone measures it on live peers before this
folds** (§9).

**§3.2 *Request ID*, *Scope*:** *"The combination `(author, request_id)` uniquely identifies a request"* →
*"`request_id` is chosen by the author; a peer correlates responses on a session by it (§6.11 (b)), and by `request`
for a carried request (§4.2a). For a `once` request, `(author, request_id)` is the key of its record at the
audience (§4.2b), and an author resending the same intent reuses it."* This resolves the `0.8.3.26` contradiction with §4.2a's *"per session"*.

**§1.12:**
- **P-3:** drop *"every frame was authored by the session's peer"*. P-3 is the channel's, and the channel protects
  bytes, not authorship.
- **P-7:** *"A request executes only at its `audience`, and, unless sent on its author's own session over a secure
  binding, only before its author's `expires_at`"*.
- **P-8 (DRAFT 2):** *"A caller accepts a response only from the peer it asked, and only for the request it sent"*,
  mechanism **§3.3** (the responder's signature and `request`, which names the envelope; DRAFT 6), no longer §4.2a. It holds on every binding.
- ***Not provided*** gains, replacing *"anything for a request that leaves its session"*:
  - ***"at-most-once execution of a request that did not ask for it (§6): within its `expires_at` an unprotected request
    may be presented again at its audience, and after a lost connection its author's resend is a new request"***;
  - ***"confidentiality of a carried request's response from its carrier: the responder's signature proves its
    origin, and the carrier reads it"***;
  - **(DRAFT 2, §11)** ***"`once` at a peer built before it, which ignores the field (O-3); `once` across several
    instances of one identity that do not share the record (RP-5)"***;
  - **(DRAFT 6, F120)** ***"which of two arrivals of one envelope a response answers: on a binding that is not secure,
    an envelope presented again within its `expires_at` can earn a different answer (`403 request_expired`, `409`)
    under the same `request`"***. It narrows the next row to what remains;
  - **(DRAFT 3, F108)** ***"which presentation a response answers: it proves what its responder answered to those
    request bytes, so a carrier that presents the same bytes twice cannot tell the answers apart; an author resends
    under a new `request_id` (§4.2a)"***.
- **P-11 (new):** *"A request that carries `once` executes at most once at its audience before its `expires_at`, or is
  refused"* (§6). *(DRAFT 1 numbered it P-9, which the landed table already uses for "which end dialed confers no
  authority"; P-10 is also taken.)*

**§1.4, the *Non-interactive replay window* paragraph.** Rewritten whole from the `0.8.1` text: handler idempotency
first, then `once` for an author who needs at-most-once from an operation that is not idempotent (§4.2b), then short
author lifetimes, then the revocation bound, then a session for the highest-value operations. The
sentence `0.8.3.26` appended to it is deleted. This removes the paragraph's present contradiction, where two replay
models stand in one paragraph.

## §4 What this costs, honestly

- **What a carrier can do.** Whoever holds a carried request (a relay, a store, the bearer of a file) can present it
  again at its audience until it expires. This is A4 in §1.12, and it is the exposure `0.8.3.25` had. One thing is
  better than in `0.8.3.25`: the author now sets the bound, rather than the capability's TTL.
- **What a carrier cannot do:**
  - present it anywhere else (`audience`);
  - extend it (`expires_at` is signed);
  - alter it (the signature);
  - read it, if the author sealed it (`EXTENSION-ENCRYPTION`).
- **A live, on-path attacker against a secure binding gains nothing.** The channel protects every session that runs
  one, so the replay go demonstrated at revision 1 stays closed there.
- **Against a binding that is not secure (DRAFT 2),** an on-path party is in the carrier's position and no better:
  every authored request on that session is unprotected, so it can present one again at its audience until it expires,
  and it can read what is not sealed. It cannot alter or forge a request or a response, take either end's
  identity, extend a lifetime, or make a caller accept a true answer to an envelope the caller did not write
  (`request` names the envelope, DRAFT 6). That is the whole cost of choosing such a binding, and the sibling's §4.4 states
  it beside the binding.
- **Per response (§3a):** one signature and one verification.

## §5 The strong end: a live relayed request inside an end-to-end session

`EXPLORATION-NON-INTERACTIVE-FRESHNESS-AND-ANTI-REPLAY`'s **Knob 1** was the strong end of non-interactive freshness:
run the interactive handshake end to end over a relay circuit (RELAY Mode C), with the relay carrying opaque bytes.
In July it waited on a session that did not exist. **It exists now.**

- **What it gives.** A peer that wants a live relayed request to run at most once opens a session *through* the relay
  to the destination. The request is then on its author's own session, and the channel refuses its replay. No
  record is needed anywhere.
- **What it requires** is Mode C, which is RELAY's to define (the exploration). The core needs nothing more: a
  channel binding over a relayed byte stream is a channel binding.

## §6 At-most-once: the author asks, the receiver records or refuses (DRAFT 1)

DRAFT 0 offered at-most-once through the handler or an optional **admission service** at the receiver. The operator's
correction: the receiver cannot know which requests need it, so a receiver-side service has to record all of them, and
that is the cost this proposal exists to remove. **The author knows. It says so in the request.**

**§3.2, the EXECUTE type, gains a second field:**

```
    once: {type_ref: "primitive/bool", optional: true}   ; the author asks for at-most-once at the audience
```

> **§4.2b At-most-once, at the author's request `[MUST]`.** A request with `once: true` executes at most once at its
> `audience` before its `expires_at`, or is refused. It applies however the request arrived, on its author's session
> or carried.
>
> 1. **`expires_at` is required with it.** Without one: `400 invalid_request`. **`once` on an EXECUTE with no
>    `author` has no key, and is `400 invalid_request`** (DRAFT 2, keystone O-7).
> 2. **A peer that does not offer `once` refuses the request** (`501 once_unsupported`). It MUST NOT
>    execute it as if the field were absent: an ignored `once` is a guarantee the author was told it had. **This is
>    why the field is core and not an extension's: an unknown field is ignored (ADR-0002), so only a core field can
>    oblige a refusal.**
> 3. **A peer that offers `once`** admits the request only after it is fully verified and authorized (§5.2), and
>    then records `(author, request_id)` until `expires_at + S`. **Check-and-insert is one atomic step across every
>    session, and the record is in place before the handler runs** (DRAFT 2, go RP-4, keystone O-6). A second
>    request with the same `(author, request_id)` while that record stands is refused **`409 duplicate_request_id`**
>    (an existing code, one fact; RP-7, Q-6), and is not executed. The refusal tells the author the first was
>    admitted. **Refusal order** (RP-6, every step placed at DRAFT 3): the structural refusals (`400`) and `request_expired`
>    come where §3's order places them; `501 once_unsupported`, the `409` and `503 once_record_full` are the `once`
>    step, the last before the handler.
> 4. **The record is bounded, and full means refuse, never evict.** The peer declares the longest `expires_at` it
>    accepts for a `once` request, and keeps a bound on its records that it MAY apply per author (keystone O-5: one
>    author must not be able to fill it for everyone). Past the lifetime it refuses `400 invalid_request`; at the
>    bound, **`503 once_record_full`**. Evicting a live record would reopen the replay it promised to stop.
> 5. **Across a restart, one of two.** Either the record survives the restart, or the peer refuses every `once`
>    request **`503 once_record_full`** until the longest lifetime it accepted **before** the restart, plus `S`, has
>    passed since it started (keystone O-4). Every record it could have lost has then expired, so it needs no
>    persistence, only a clock.
> 6. **The record is admission, not outcome.** A request admitted and then failed in its handler stays recorded:
>    `once` is at-most-once, not exactly-once. An author that needs the result of the first attempt reads it from the
>    operation (a receipt, `GUIDE-MULTISIG` Pattern 1), not from the record.
> 7. **Where it is declared (DRAFT 2, F103, go RP-1).** `once_max_ms`, in **both** `hello` and `authenticate`,
>    because the session is symmetric (§4.1): present means offered, and its value is item 4's longest lifetime.
>    **An author MUST NOT send `once` to a peer that has not declared it** (RP-2). A declaration is covered by the
>    session proof (the sibling's K-2), so a party on the path cannot strip it on any binding.
> 8. **`request_id` becomes load-bearing** (RP-3): an author chooses it unique among its own requests within their
>    lifetimes, and unpredictable.

**What the author of a `once` request does after a lost connection, or after *not admitted*** (DRAFT 2, keystone
F102; DRAFT 3 scopes it to `once`, since any other resend is a new request, §4.2a): resend **the same request**, or the same
intent re-signed under **the same `request_id` and the same `expires_at`**. `409 duplicate_request_id` means it ran (or
is running). Success means it had not. **A resend never carries a later `expires_at`:** the record lapses at the first
deadline, so a resend with a new one, after that deadline, finds no record and runs again. After `expires_at + S` the
resend is refused as expired, and the author learns the outcome from the operation, never by resending.

**Which `once` cases still need the handler's own idempotency:**

- a domain that needs the cached result returned rather than a refusal;
- a domain that keys on something other than the author's `request_id` (an order number shared by two signers);
- a dedup window other than the request's own lifetime.

`once` is the floor every operation gets for free. A handler's receipt is the richer form, and the two compose.

**What it costs a peer that offers it:** a set of `(author, request_id)` pairs, bounded by its declared count, each
dropped at its own deadline. **What it costs a peer that does not:** one refusal arm.

**The other two roads stay:** the handler (above), and **a session end to end** (§5), which protects a live relayed
request against everyone but its author. For the author's own resend, `once` is the road.

**What becomes of INBOX 5.10 §3.2a's carried admission** (DRAFT 0's *admission service*): it was a receiver-side
record of every carried request, which is what this section replaces. Whether INBOX keeps anything is the exploration's
question (W-4); under this section a depositor who needs at-most-once sends `once`.

## §7 What changes, per seat

**Order (DRAFT 2): keystone first, on live peers, then go's oracle and reference peer, then rust and py.**

- **keystone (M1):**
  - delete `not_session_author`; add `expires_at` and its refusal; add `once` (the refusal arm at least);
  - **sign every response and carry `request`; verify both as a caller (§3a)**;
  - **measure the cost of §3a**: throughput and latency per peer with and without response signing;
  - the oracle-side checks in §9, for go to take into its validator.
- **go:**
  - delete the `not_session_author` refusal;
  - `expires_at`, `once`, and §3a, as keystone;
  - keep `ext/inbox/carried.go` **and the `Dispatcher.AdmitCarried` seam it calls** until the extension companion says
    what INBOX keeps; they go together (DRAFT 3, go A-81: DRAFT 2 asked for both, and they cannot both be done);
  - **measured at go (go `ROUTING-2026-10-15-a-entity-system-architecture-the-session-differential-is-measured-a-plaintext-binding-is-the-operator-s-question-and-twelve-channel-findings`
    §2): §4.2a is the cause of nine multi-peer failures** (delegated controllers, the relay's terminal hop, source
    routes). This proposal is their answer; none needs its own.
- **rust, py:** build §4.2a as written here, and §3a, when it folds. Both have built `0.8.3.26`'s `not_session_author`
  refusal, and that one arm is removed.
- **The channel's bytes do not change.**

## §8 Every other home (by subject: replay, authorship, correlation)

| home | change |
|---|---|
| core §1.4 | the replay paragraph, rewritten whole (§3) |
| core §1.12 | P-3, P-7, P-8, *Not provided* (§3) |
| core §3.2 | `expires_at`; `once`; *Request ID* scope |
| core §4.2b (new) | at-most-once at the author's request (§6) |
| core §6.11 (c) / §4.0 *What a caller learns* | after `connection_broken`, a resend under the same `request_id` with `once` is how a caller learns the outcome |
| core §3.3 | `request`, the envelope's name, wherever a responder can establish it (DRAFT 6); **every response is signed** (§3a) |
| core §4.11 | the uncorrelated refusal is signed and carries neither name; a `request_id` in it is information only (DRAFT 5) |
| core §6.12 | a response that fails §3a's tests is discarded; the request ends as `recv_timeout` if nothing valid arrives |
| core §4.2a | replaced (§3) |
| core §4.7 / §8.3 | `not_session_author` retired; `request_expired` (403) added |
| core §5.2 `verify_request` and its order paragraph | the authorship step is removed; structure, then the signature, then the author's deadline; the `once` step last (DRAFT 3, F110) |
| core §4.0 *Close* (1) | *"the caller MAY send it on another session"* → *"…MAY send it again, as a new request, or unchanged if it carries `once`"* (DRAFT 3, F108) |
| core §4.11 | a pre-admission refusal names the envelope where §3a's test establishes the name, and otherwise ends nothing; *"correlated by request_id where the id is available"* is replaced (DRAFT 6, F120) |
| core §6.11 (b) | routing by `request_id`, verified by `request`; two authors on one session told apart by `request` |
| `ENTITY-CBOR-ENCODING.md` §5.3 | an envelope's name: SHA-256 over the ECF array of its root's `content_hash` and its `included` keys (DRAFT 6) |
| core §9 | rows for `expires_at`, the carried request, the signed response, `once` |
| `guides/GUIDE-MULTISIG.md` *Idempotency / at-most-once is handler logic* | `once` is the floor; the receipt pattern is the richer form; the nonce-cap aside stays true of capabilities (arch's tree) |
| `EXTENSION-RELAY` 1.6 §3.1.1, §3.5, §6.1, §10.1 | the terminal hop forwards the request; `inbox` and `carried_horizon_ms` in the declaration are re-examined (extension companion) |
| `EXTENSION-INBOX` 5.10 §2.4, §3.2a, §6.2, §8, §9.1 | carried admission is replaced by `once` (§6), or moves out; §1's *"transport logic only"* is made true again (extension companion) |
| `EXTENSION-NETWORK` 1.17 §6.5.2c | a POST of one signed request is a carried request, verified on its own, protected hop by hop by HTTPS. This gives live `http` a conformant definition again (extension companion) |
| core §1.8 item 1, its disposition table, §5.2a's decode-boundary corollary, §9's resolution-integrity row (DRAFT 8, py SA-PY-95) | mechanism (b) is withdrawn: every peer binds every `included` key at the receive boundary, a mis-keyed entry, referenced or not, is `400 hash_mismatch` with no `request`, and the clause forbidding a check set to assert a refusal on an unreferenced entry is deleted. `EXTENSION-CONTENT` §6.3 and `EXTENSION-TREE` Appendix A, which cite the same code, are read for it (the extension companion) |
| core §4.11 (DRAFT 8, F125) | its refusals answer a request; a response that fails the boundary is discarded and counted, never answered |
| `EXTENSION-ENCRYPTION` 1.2 §13.3 | *"freshness is a session-extension concern"* → *"a sealed request is a carried request: `audience` and `expires_at` bound it (core §4.2a)"* |

## §9 What a check set must drive

- A request authored by a third party, sent on a session, with a valid signature, `audience` and `expires_at` → it
  executes. Its response carries `request` and a responder signature.
- The same request with no `expires_at` → `400 invalid_request`. Past its `expires_at` → `403 request_expired`.
- The same request with `audience` naming another peer → `400 invalid_request` at the address gate.
- A request on its author's own session with no `expires_at` → it executes.
- Two authors on one session using the same `request_id` → each response reaches its own request, by `request`.
- **§3a, every response (DRAFT 2):**
  - every response a peer sends carries `request`, the envelope's name, where §3a establishes it, and a signature
    that verifies under its identity key;
  - a response whose signature is absent, invalid, or by another key → the caller discards it; the request stays
    outstanding and ends `recv_timeout` if nothing valid arrives;
  - a validly signed response whose `request` names a request the caller did not send, or one already answered →
    discarded the same way;
  - **the same checks pass over every registered binding** (the sibling's §9), `plain` included;
  - **cost:** requests per second and latency with and without §3a, per peer (keystone measures; not a pass/fail row).
- **A request on its author's own session over a binding that is not secure, with no `expires_at`** → `400
  invalid_request` (DRAFT 2, §3). **The same request presenting the session's own grant** → it runs (DRAFT 3, F111).
- **The order (DRAFT 3, F110):** an expired request with a bad signature → `401`; an expired, validly signed request
  outside its capability → `403 request_expired`; a `once` request outside its capability at a peer that does not
  offer `once` → `403`, never `501`.
- **F108:** a caller that receives a signed `503 session_closing` resends under a new `request_id`; a kept copy of the
  first `503`, written onto the resend's session, is discarded (its `request` names nothing outstanding).
- **F120 (DRAFT 6), the broken copy:** on a session over `plain`, a caller sends R, and a copy of R's envelope with
  the author's signature altered is written onto the session ahead of it → the responder's signed `401` names the
  copy's envelope, the caller discards it, and R's own answer is the one accepted. The same with a capability-chain
  signature removed from the copy's `included`. **Plant:** a caller that matches on the root's hash accepts the
  `401`, and must turn the row red. **The carried case:** a carrier presents a copy with an entry removed and forwards
  its refusal → the author discards it.
- **The name (DRAFT 6):** for a fixed envelope, `request` equals SHA-256 over the ECF array of the root's
  `content_hash` and the `included` keys, under `0x00`. This is a known-answer vector, and two seats exchange it
  before it is pinned.
- **F114, F117, F118, F119 (DRAFT 6):** a root with an integer `operation` → a signed refusal naming the envelope.
  A root failing its hash; a mis-keyed `included` entry; a root with no `type`, a `type` that is not text, or no
  `content_hash`; a `content_hash` under a format the responder does not run (a reserved code); an envelope that is
  not canonical (keys out of order, a non-minimal head, a tag in `data`) → each a signed refusal with **no
  `request`**, which ends nothing. The codes are the landed text's: `hash_mismatch` for the first two; no `type` or no
  `content_hash` → `400 invalid_request`; a reserved code → `400 unsupported_content_hash_format`;
  `400 non_canonical_ecf`. A signed `200` with no `request` → discarded. A refusal with a `request_id` and no
  `request` → ends nothing.
- **F121 (DRAFT 7), the wrapper:** an honest request R, and copies of it with ① an extra key in the envelope map,
  ② an extra key in the root's entity map, ③ an extra key in one `included` entity's map → each copy gets a signed
  `400 invalid_request` with **no `request`**, which ends nothing, and R's own answer is the one accepted. ④ R's root
  alone with `included: {}`, whose name would be that of R's root with no `included` → the same refusal, no `request`. **Plant:** a responder that names an
  envelope after a decode that drops unknown keys names copies ① to ③ as R, and must turn the row red. A response with
  an extra key in its wrapper → the caller discards it.
- **A reserved format code at a width other than the §1.2 table's** (`0x02` with a 33-byte value) →
  `400 unsupported_content_hash_format`, no `request`. A `content_hash` of the format byte alone → `400
  invalid_request`, no `request`.
- **(DRAFT 8) The placements:** an expired request whose leaf grantee does not resolve → `403 request_expired`; the
  same with a chain longer than the peer's maximum → `403 request_expired`; `renew` with `once: true` →
  `400 invalid_request`, named; `once: false` → as if absent; an EXECUTE whose `uri` is not text, on an open session →
  `400 invalid_request`, named, and on a closing one → `503 session_closing`; a response whose wrapper is open → the
  caller discards it and writes nothing; a response carrying a grant token's signature and none over its root, over a
  secure binding before the fold → heard, and after it → discarded.
- **(DRAFT 8) The sender:** an EXECUTE with no `included` entries from the seat under test is written `{root}`.
- **(DRAFT 8, SA-PY-95) A mis-keyed `included` entry the request does not reference** → `400 hash_mismatch`, no
  `request`. The same for one it references.
- **(DRAFT 8) An `included` key under a format the responder does not run** → `400 unsupported_content_hash_format`,
  no `request`.
- **A replayed carried request without `once`, within its expiry, executes again.** The check asserts the *Not
  provided* row, so no peer silently claims more than the core says.
- A carried request whose session peer holds a grant covering it, and whose own `capability` does not → refused. The
  carrier's authority is never lent (M-2).
- **`once`:**
  - with no `expires_at` → `400 invalid_request`;
  - at a peer that does not offer it → refused, never executed;
  - at a peer that offers it: the first executes; a second with the same `(author, request_id)`, on another session
    or carried, before `expires_at + S` → `409 duplicate_request_id`, and the handler is not invoked a second time;
  - the same after `expires_at + S` → refused as expired, never executed;
  - at the declared record bound → refused; an existing record is not evicted;
  - after a restart of a peer that does not persist the record → refused until the quiet period has passed.

## §10 Open questions

- **Q-1.** Should a carried request's lifetime have a core ceiling? This proposal says no: the receiver keeps no
  state, so a long lifetime costs only its author. **Ruled DRAFT 5 (py SA-PY-94):** no receiver ceiling without `once`;
  with it, `once_max_ms`.
- **Q-2.** Is `request_expired` a new code, or is `capability_expired` reused? A new one is recommended: the author's
  deadline and the capability's lifetime are different facts with different owners.
- **Q-3. Ruled DRAFT 2: every response is signed, carried or not** (§3a). DRAFT 1's text: Must every carried
  response be signed, or only when the sender asks? Recommended: always. A signature
  costs one operation, and an unsigned response to an absent author proves nothing.
- **Q-4.** Should the extension companion keep INBOX's carried admission inside INBOX, or move it to its own small
  extension? That is the exploration's question. **DRAFT 1:** with `once` in core, the recommended answer is that INBOX
  keeps none.
- **Q-5 (DRAFT 1).** Must every peer offer `once`, or only refuse it? Recommended: **a peer MAY offer it and MUST
  refuse it if it does not.** Offering costs a bounded record and a restart rule, and a clockless peer cannot offer it
  at all. The refusal is what keeps the guarantee honest, so the refusal is the floor.
- **Q-6 (DRAFT 1).** `409 duplicate_request_id` today means a duplicate in flight on one connection. `once` widens its
  scope to "already admitted here, under this key". Recommended: one code, because it is one fact. The working codes
  `once_unsupported` and `once_record_full` are to be settled with go. **Settled DRAFT 2 (go RP-7):** one
  `409 duplicate_request_id`, `501 once_unsupported`, `503 once_record_full`.
- **Q-8 (DRAFT 5). Ruled DRAFT 6:** a carrier forwards an envelope as authored (§3a). One that rebuilds it presents a
  different request, and its author cannot match the answer. What INBOX and RELAY store is the envelope; the
  extension companion says so.
- **Q-7 (DRAFT 1).** Should the duplicate refusal carry the first attempt's outcome status? Recommended: **no**. An
  outcome store is the richer, domain-specific form (§6), and the record stays one pair per request.

## §11 Reviews received while held (2026-10-13), taken in DRAFT 2

From go `ROUTING-2026-10-13-d-entity-system-architecture-entity-core-keystone-b-is-built-at-go-b-2-holds-for-own-handlers-only-c-10-rename-only-with-a-refusal-and-the-two-proposals-reviewed`
§3 and keystone `ROUTING-2026-10-13-c-entity-system-architecture-once-holds-but-a-resend-with-a-new-deadline-runs-twice-and-the-offer-is-declared-both-ways`
§1. **All taken into the text at DRAFT 2** (§3, §4.2b items 1 and 3–8, the resend paragraph, *Not provided*). The
table is kept as the record of where each came from.

| id | point | arch's reading |
|---|---|---|
| **F102** (keystone O-1) | **A resend with a new `expires_at` runs twice.** The record lapses at the first deadline. An author offline past it who re-signs under the same `request_id` with a later deadline finds no record | **Right, and only the author can catch it.** Fix: a resend reuses its `request_id` **and its `expires_at`**. After `expires_at + S` it is refused as expired, and its outcome is learned from the operation, never by resending |
| **F103** (keystone O-2), go RP-1 | **Where a peer declares `once`.** §6 item 4 names no place. A peer built before the fold ignores the field (ADR-0002) and runs the request | Declare it in **both** `hello` and `authenticate`, because the session is symmetric (§4.1): one value, `once_max_ms`, present meaning offered. RP-1's `max_records` is dropped: the author cannot act on it, and a full record already answers `503` |
| go RP-2 | An author MUST NOT send `once` to a peer that has not declared it | Agreed |
| keystone O-3 | A carried `once` request at a peer that predates the fold runs as if `once` were absent | Agreed. It goes under *Not provided* |
| go RP-3 | `request_id` uniqueness becomes load-bearing: per author, within its lifetime, unpredictable | Agreed |
| go RP-4, keystone O-6 | The record is durable before the handler runs. Check-and-insert is one step across sessions | Agreed |
| keystone O-4 | The quiet period after a restart uses the longest lifetime accepted before it. Its refusal is `503` | Agreed |
| go RP-5 | One identity on several instances gets `once` only if they share the record | Agreed. It goes under *Not provided* |
| keystone O-5 | One author can fill the record for everyone. The bound MAY be per author | Agreed |
| go RP-6 | Refusal order: the structural refusals sit with `request_expired`; the `409` after authorization | Agreed |
| keystone O-7 | `once` on an EXECUTE with no `author` has no key: `400 invalid_request` | Agreed |
| go RP-7 | Q-5 to Q-7 as drafted: one `409 duplicate_request_id`, `501 once_unsupported`, `503 once_record_full` | Agreed |

## §12 What the two builds and keystone's attack left open, ruled at DRAFT 3

From keystone `ROUTING-2026-10-15-a-entity-system-architecture-plain-holds-but-a-signed-answer-is-not-bound-to-the-presentation-it-answers`
(F108–F114, the attack on DRAFT 2 over `plain`), keystone `ROUTING-2026-10-15-b-entity-system-architecture-entity-core-go-go-and-keystone-agree-on-every-draft-row-over-three-bindings-and-what-is-left-is-yours`,
and go `ROUTING-2026-10-15-e-entity-system-architecture-entity-core-keystone-the-carried-request-draft-is-built-at-go-on-every-binding-and-pass-7-is-clean` (A-81 to A-84).
**The attack's result:** over `plain`, with both drafts, a party on the path can observe, present a request again
within its `expires_at`, and drop, delay or cut, **and nothing else, once F108 is closed.** go and keystone's spike
then agreed on every row of each other's checks over `ecs`, `plain` and `tls13`, in both directions. That is
cohort-consistent: both read the same two drafts.

| id | finding | ruling |
|---|---|---|
| **F108** | A response names the request's bytes, not the presentation, so a kept answer can be written onto a later presentation of the same bytes. A kept `503 session_closing` makes a caller resend something that ran | **Keystone's (a): a resend is a new request, unless it carries `once`** (§4.2a). The binding-bound alternative (b) is rejected: it does not cover an answer that returns through a carrier, which is the same defect on every binding. Since go's caller already mints a `request_id` per call, the cost is text. **It is not a fourth place where the core reads the binding:** the rule is the same on every binding |
| **F109** | A clockless peer can serve no authored request over `plain` | **Right.** The clock sentence is scoped to a secure binding; the sibling's §4.4 states the requirement beside the binding |
| **F110**, go A-83 | Three steps of the refusal order were not placed, and go and the spike placed two differently | **Every step placed** (§3's order). The deadline after the signature, because it is the author's only once signed. The `once` step last, because every `501` follows `check_permission` (`0.8.3.26` §3.3) and a record must not outlive a refusal. The missing-`expires_at` `400` with structure. **go moves both** (it had the deadline and the `501` before the signature); the spike already builds this |
| **F111** | *Carried* meant two things, and one reading refused an author's own session grant over `plain` | Two words. **Carried** keeps the authority rule; **unprotected** names what must carry `expires_at`. Both seats already built the intended reading |
| **F112** | `request`'s type, its format, and the listener's third byte | `request` is optional in the type and required by rule outside two cases; it is the hash as received, under the format received. The third byte is the sibling's |
| **F113**, go A-82 | Enforcing §3a at the caller locks out every peer that does not sign yet | **Emit first, enforce second, one trigger for §3a, K-1 and K-2:** on a binding that is not secure, from the first build; on a secure binding, from the fold. go's split is that rule; the spike agrees |
| **F114**, go A-84 | A pre-admission refusal cannot name its request | **Both halves:** a decoded root by its recomputed hash (go's, built); an undecoded root by `request_id`, on a session, from the session's peer, when exactly one outstanding request carries it (keystone's; go builds it) |
| go A-81 | DRAFT 2 asked go to delete the `AdmitCarried` seam and to keep the INBOX code that calls it | **Keep both until the extension companion rules INBOX**; they go together |
| keystone §3 cost | | **Measured at two seats:** about 52–54 µs per exchange (one Ed25519 signature and one verification), a sixth of the cheapest exchange's throughput, nothing measurable on a listing. go and keystone measured separately and agree. **The fold is not held by it** |

## §12a What the re-measure left open, ruled at DRAFT 4

From keystone `ROUTING-2026-10-15-c-entity-system-architecture-entity-core-go-k-27-1-is-clean-the-tls13-vector-exists-and-two-stacks-agree-and-f108-on-the-wire-needs-a-drain`
§3–§4, and go `ROUTING-2026-10-15-g-entity-core-keystone-entity-system-architecture-go-s-four-changes-are-built-re-measure-show-f108-on-the-wire-and-the-tls13-vector-is-the-fold-s-one-blocker` §4.

| id | finding | ruling |
|---|---|---|
| **F117**, go §4 reading 1 | DRAFT 3 did not say which half covers a root that decodes as an entity but whose fields do not type as an EXECUTE. go and the spike named it by `request_id` only; naming the recomputed hash is as safe | **The hash, whenever it can be computed.** A response names its request by the strongest name the responder holds. The hash matches exactly the bytes the author sent and needs no *exactly one* test; the `request_id` match is the fallback for a root no one can hash, never a second way to name one that can be. One rule instead of a judgement of how far a frame decoded |
| keystone §4, a missing member | Is a root missing a required member *undecoded*? | Under F117 the question no longer decides the naming: the root is hashed, so it is named by its hash. Which status and code a missing member gets is the landed text's, unchanged here |
| go §4 reading 2 | What status the `request_id`-only match accepts | **A refusal only, 400 or above.** *Not admitted* is what a refusal means; a `200` with no `request` claims an outcome nothing binds to a request, and is discarded |
| keystone §3 | A peer that shuts down without draining gives a caller *outcome unknown* (`connection_broken`), not *not admitted* | **Permitted.** A drain is what lets a peer say *not admitted*; without it, outcome unknown is the honest answer, and the caller's rule for it is the landed §4.0's. No text |

## §12b What keystone's probe left open, ruled at DRAFT 5

From keystone `ROUTING-2026-10-16-a-entity-system-architecture-entity-core-go-k-28-1-is-clean-at-af4c572-and-f117-leaves-two-shapes-unruled-a-non-canonical-root-and-a-root-with-no-hash`
(F118, F119, §4–§7) and go `ROUTING-2026-10-15-h-entity-system-architecture-entity-core-keystone-g-e-is-built-the-vector-holds-at-go-and-go-had-f108-live-too`
(§3, go's Q-1). **Ruling F118 and Q-1 exposed F120, and F120 decides both.** **DRAFT 6 (§12c) replaces this table's `envelope_hash` with one name, `request`, for the envelope; where a row below names a refusal by `envelope_hash`, read §12c.**

| id | finding | ruling |
|---|---|---|
| **F120** (arch) | `request` names the root, which does not cover the signatures in `included`. On a binding that is not secure, a party on the path writes a copy of a caller's request with the author's signature broken; the responder's signed `401` names the same `request`; arriving first, it is accepted, and the real answer is discarded as already answered. **The caller reads *refused* for a request that ran.** DRAFT 4's `request_id`-only match was the same defect, wider. DRAFT 3's *"two presentations of one request share every answer"* was false for any two that differ outside the root | **`envelope_hash` on every response on a session** (§3a): the hash of everything the responder judged, computed as any content hash. A caller on a session matches by it; the `request_id`-only match is withdrawn. **On every binding:** an outsider cannot write onto a secure one, but one response shape is DRAFT 2's rule, and the carried case does not depend on the binding. What remains is in *Not provided* and Q-8 |
| **F118** | A root that decodes and is not canonical: go hashed the bytes as sent, the spike the re-encoding, three answers on a tagged root | **No hash** (keystone's first choice). A non-canonical root has no `ecfv1` hash, so no `request`; its envelope is not canonical either, so the refusal (`400 non_canonical_ecf`) carries neither name and ends nothing. A conformant sender never writes one (`ENTITY-CBOR-ENCODING.md` §5.2) |
| **F119** | A root with no `content_hash`: go `400 hash_mismatch`, the spike runs it | **Refused `400 invalid_request`**: it is not an entity by §6.3 `put` step 1's test, and a peer never computes a missing `content_hash` for its sender (landed §9, the `system/tree:put` admission row). It names no format, so it has no `request`; it is named by `envelope_hash`. **Running it is a fail-open defect** |
| go's Q-1 | Must a responder read `request_id` from a root it cannot hash? | **Moot.** Nothing matches on `request_id` alone. A whole, canonical frame is named by `envelope_hash`; a refusal of anything else MAY carry a `request_id` as information. A row that warns on a dropped id stops warning |
| keystone §5 | go's codes for a typeless root and a reserved format | **The landed text's:** no `type`, or one that is not text, is `400 invalid_request`, never `hash_mismatch` (nothing was hashed; §4.11's warning); a reserved format code is `400 unsupported_content_hash_format` (§1.2, MUST). No new text |
| keystone §6, (a2) | Does §4.0 govern a truncated frame on a session? | **Yes, keystone's reading.** On a session, a `CLOSE` off a frame boundary ends it with no byte (§4.0); (a2)'s best-effort `400` is reachable there only when the transport ends mid-frame with the write side open |
| K-28-2 | F108 on the wire against a drain | **Not a fold item.** §9's F108 row drives the same assertion at the caller, and the allocator rows hold the resend rule. It may run; nothing waits on it |

## §12c One name, not two, ruled at DRAFT 6

From the operator's review of DRAFT 5: *the envelope was hashed once, and was stopped because it was duplicate work;
why add it back?*

| point | finding | ruling |
|---|---|---|
| **The history** | Before the current line, the envelope carried an `envelope_hash` for *"transmission integrity"*: a Merkle-style hash of the root's hash and the sorted `included` keys. A later revision stopped validating the envelope's own hash on the wire, as a *"transport optimization"*: the root's hash and signature and every entry's hash already protect the request, so a second pass over the message is redundant | **That reasoning holds for the request and was never about the response.** No response was signed or named its request then. F120 is about naming, not integrity |
| **DRAFT 5's cost** | `envelope_hash` re-hashed the whole envelope: a second pass over every message, exactly what the optimization removed | **A fault. Replaced** by the old Merkle form: SHA-256 over the hashes the envelope already carries, constant size per entity |
| **Merkle over carried hashes is forgeable unless they bind** | An attacker alters an entry and keeps its key, or the root's `content_hash` field, or the encoding: the hashes listed are unchanged, so the name would be the honest one | **The name is issued only when every listed hash binds and the envelope is canonical.** The responder checks both anyway. Then one name is one envelope |
| **Two names** | DRAFT 5 kept `request` (the root) for the carried case and added `envelope_hash` for the session | **One name.** `request` names the envelope everywhere; a carrier forwards the envelope as authored (Q-8). That also closes the carried half of F120, which DRAFT 5 left in *Not provided* |
| **Is a secure channel enough?** | Over `ecs` and `tls13` no outsider can write a broken copy | **True, and the name still earns its place:** `plain` and carriers need it, and one response shape is DRAFT 2's rule. The cost is too small to justify a second shape |
| **Alternatives rejected** | (a) classify each refusal as caused by the root or by what travels beside it: every code needs a ruling, and one mistake reopens F120; (b) name the author's signature too: misses chain signatures and mis-keyed entries; (c) let no refusal end a wait over `plain`: loses every honest refusal; (d) withdraw `plain`: leaves the carried case | |
| **What is given up** | A request that fails its own hash, is not canonical, or names a format the responder does not run is refused with no name, and its sender waits to its deadline | Only a broken sender, or someone on the path, makes one. DRAFT 4's quick answer to them was exactly what an attacker could reuse |

## §12d The wrapper the hashes do not cover, ruled at DRAFT 7

From go's build of DRAFT 6, which held the construction and found the one sentence it overstated.

| point | finding | ruling |
|---|---|---|
| **F121 (go)** | *"Two envelopes with one name are one envelope"* is false for a key the hashes do not cover: one in the envelope map beside `root` and `included`, or one in an entity map beside `type`, `data` and `content_hash`. Canonical ECF admits both. A seat that refuses such a key sends that refusal under the honest request's name: F120 again, made by anyone on the path | **The wire wrapper is closed (§3.1, ECF §5.3), and a request whose wrapper is not that shape is refused `400 invalid_request` with no name.** The sentence is then true as written |
| **Why closed and not MUST-ignore** | MUST-ignore makes *"one name, one judgment"* a claim about every seat's decoder. A strict decoder anywhere reopens F120, which is the shape §12c rejected for a per-code ruling: one mistake reopens it. Closed makes the claim a check at the one site that issues the name, run by the party the name protects | Closed. A responder checks it by counting map entries, with no pass over content |
| **Is this an open-type violation?** | §3.1 says the envelope is an entity, and §2.10 says an entity is never refused for an unknown field | **No.** §2.10 governs fields in `data`, and its reason is that the hash covers them. The wire wrapper is never hashed in transit (§3.1, the transport optimization), and an extra key beside `{type, data}` is dropped by content addressing anyway (ECF §5.4 item 1). An open-type value inside `data`, a `system/envelope` included, stays open. Searched for a wrapper key any spec defines: `specs/` in both corpora and `guides/` in the extension corpus (the core has none), at DRAFT 7. Every `root`/`included` pair outside the frame is a `system/envelope` in `data` |
| **`included: {}`** (arch, found ruling F121) | `{root}` and `{root, included: {}}` have one name and are two envelopes | **`included` is present only when it has entries.** *(DRAFT 8, F122: the reason first given here, that every request carries its author's signature in `included`, is false; see §12e.)* |
| **A reserved code at the wrong width** (go §7, keystone's caveat) | `put` step 1 says a `content_hash` whose length does not match its code is *not an entity* (`400 invalid_request`); §1.2 says a reserved code is refused with the unsupported code | **`400 unsupported_content_hash_format`, go's current behaviour.** A width is known only for a code the peer runs; a reserved code is held, its earmark may be withdrawn, and `0x09` and `0x0A`–`0x1F` have no width at all. §1.2 already rules the same for a `peer_id` (0.8.3.25). A hash that does not decode stays `invalid_request`. Either way it gets no name, so DRAFT 6's security does not turn on this |
| **go's reading of DRAFT 6's emit-first row** | *"Until the fold, over a secure binding, hear a response with no `request`"* means unsigned and unnamed: a peer that has not built §3a. A signed response with no `request` is a no-name refusal and ends nothing, on every binding | **Confirmed.** That is §3a's text |

## §12e What the builds of DRAFT 7 left open, ruled at DRAFT 8

From keystone `ROUTING-2026-10-16-b-entity-core-go-entity-system-architecture-the-name-reproduces-draft-7-holds-at-both-spike-peers-and-included-empty-rests-on-a-false-premise`
(§5 F122), keystone `ROUTING-2026-10-16-c-entity-system-architecture-entity-core-go-k-29-1-is-built-m1-is-881-0f-at-8dab8b9-and-five-splits-the-oracle-cannot-see`
(§2, §3 F123–F127), go `ROUTING-2026-10-16-c-entity-system-architecture-entity-core-keystone-draft-7-is-built-at-go-f122-is-right-and-wider-and-py-writes-included-empty-on-every-frame`
(Q-4, Q-5), rust `ROUTING-2026-10-16-a-entity-core-go-entity-system-architecture-entity-core-py-drafts-6-and-7-are-built-at-rust-the-name-vector-reproduces-and-f122-caught-a-reason-we-had-copied`
(§5, §7 A2) and py `ROUTING-2026-10-16-a-entity-core-go-entity-system-architecture-drafts-6-and-7-are-built-at-py-gate-green-and-arm-f-was-driven-for-one-cause-of-five`
(§5 SA-PY-95, SA-PY-96). **Keystone's attack on DRAFT 7 found nothing that survives at a DRAFT 7 seat**: 22 mutations
over three bindings at three seats, every one that keeps the hashes refused with no name, every one that changes them
named as itself.

| id | finding | ruling |
|---|---|---|
| **F122** (keystone; go, rust, py) | §12d's reason for the empty-`included` rule, *"every request carries its author's signature in `included`"*, is false: `renew`, `ping` and a read with no author carry nothing there. Five seats wrote `{root, included: {}}` for them, conformant to `0.8.3.26` | **The rule stands; its reason is replaced** (§3.1 text): absent and empty are one fact, and the wire gives one fact one spelling. **It is a sender change too**, and the fold's change list says so: a sender writes `{root}`. Every seat that wrote `{}` has changed its encoder |
| **F123** | Where the deadline sits against a chain refusal whose status is `401` (`unresolvable_grantee`) or `400` (`chain_depth_exceeded`) | **Right after the request's own signature, before every chain refusal** (§3's order). The deadline needs only the author's signature to be the author's; the chain is a separate question, and a status does not move a step |
| **F124** | Whether the structure step covers the session's own operations | **Yes**: `once: true` with no `author` is `400 invalid_request` on every EXECUTE. `once: false` is the same request as no `once` |
| **F125** | Whether a caller answers a bad response | **Never.** §4.11's refusals answer requests; a response that fails the boundary is discarded and counted (§3a) |
| **F126** | Where the member-type check sits | **After `503 session_closing`, before the address gate**, `400 invalid_request`, named (§3's order). The address gate cannot read a member that does not type |
| **F127** | Which signature *"a response that carries a signature"* means | **One whose `target` is the response's root** (§3a). A grant token's signature in a response's `included` is not the response's; reading it as one locked a built seat out of an unbuilt one |
| **keystone §2** | Are §3a's fold trigger and the sibling's K-1/K-2 trigger one event? | **One event, the fold that lands all three.** One switch per peer is right |
| **SA-PY-95** (py) | The name requires every `included` key to bind, so §1.8 item 1's mechanism (b), which discards the keys, cannot issue it | **Right. Mechanism (b) is withdrawn**, in §1.8 item 1 and in each home that blesses it (§8). Every peer binds every key at the receive boundary; a mis-keyed entry, referenced or not, is `400 hash_mismatch` with no `request`; the clause that forbids a check set to assert a refusal on an unreferenced entry is deleted, because the input now has one answer. **What it costs: nothing a peer could observe before.** The one (b) seat has moved to (a) |
| **A2** (rust), **SA-PY-96** (py) | A closed wrapper cannot be phased in: a new key would be refused with no name at every older peer, which presents as a timeout. Is a wrapper addition a locked-core event? py proposes a fifth alternative: hash every wrapper key the receiver does not model into the name, and keep MUST-ignore | **The closed wrapper stands, and a wrapper addition is an ordinary revision, negotiated** (§3.1 text). A revision that adds a field names the declaration by which a peer accepts it, and a peer writes the field only to a peer that declared it. The declaration is in `data`, which is open, so nothing has to cross the wrapper to negotiate it, and no peer ever receives a key it does not define. That is the transition, in place of *emit first, enforce second*. **py's alternative is declined**, for three reasons. (1) **The name would be fixed but the field would not be authenticated.** A wrapper key is covered by no signature, so anyone on the path can add, change or strip it, and the name only makes that visible after the fact. A field whose integrity matters belongs in a signed entity; a field whose integrity does not matter has no reason to be in the wrapper. (2) **MUST-ignore at the wrapper fails silently.** An older peer that ignores a field its sender relies on runs the request without it, and the sender is never told. That is the failure `once` exists to prevent (§4.2b item 2), and the reason a field that must be honored is declared, not assumed. (3) **The name stops being a function of what the responder checked.** It would cover bytes the responder does not understand and so cannot judge, which is the shape §12c rejected. *What is given up:* a wrapper field cannot be sent to a peer that predates it. No such field is defined, and the declaration is the road for any that is |
| **py §1** | An entity serializer wrote a top-level `uri` | **The core defines no entity-level key beside `type`, `data` and `content_hash`** (§1.1). The closed wrapper refuses one. A seat's own check that it never writes one is good practice, not text |
| **At the fold** (arch, folding §5.2's order into §6.5's chain) | §6.5 tests operation-existence (`501 unsupported_operation`) inside the handler step, so a `once` step placed *before the handler* records a request it then refuses `501` | **The `once` step comes after operation-existence**, immediately before the handler's body: a record must not outlive a refusal, which is the step's own reason. A refusal the handler's body makes (a Level-2 path check) is an outcome, and the record stands (§4.2b item 6) |
| **At the fold** | B-2's *"four writes"* for an own handler with an empty scope: with no grant there is no grant signature either | **Three.** The spec states which writes do not occur rather than a count |
| **py §8.1** | No row varies an `included` key's format | **A row:** an `included` key under a format the responder does not run → `400 unsupported_content_hash_format`, no `request` (§9) |

## Cell disclosure

**Read from:** `entity-core-keystone` `8378fafe` `2026-10-16`, `tools/scope-cell-table.py` (L1 `check_permission`, L2
`check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

**No cell:** a carried request runs under its own `capability`, matched by the existing L1–L4 functions unchanged;
what changes is which grant is presented, never how one is matched. `expires_at`, `once`, the signed response and its
name, the closed wrapper, the refusal order and §1.8's mechanism are checked before or beside scope evaluation.

## Amendment log

- **Amendment 1, DRAFT 1, 2026-10-17 (folded 2026-10-18 as `ENTITY-CORE-PROTOCOL` `0.8.3.29`, at the amendment's DRAFT 4).** In `PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF`: §3's order tail (F128), the pseudocode's missing `once`/`author` refusal (F130), and `once` on connect operations (F129, an open choice). **§6 (`once`) stays as folded**; the question of what requirement it meets is held in `PROPOSAL-HELD-AT-MOST-ONCE-AT-THE-AUTHOR-S-REQUEST`.

- **DRAFT 8, 2026-10-16.** From the builds of DRAFT 7 at every seat (§12e). **F123–F127 placed:** member types
  after `503 session_closing` and before the address gate; the deadline right after the request's own signature and
  before every chain refusal; the structure step on every EXECUTE; a response is never answered; a response's
  signature is the one over its root. **F122:** the empty-`included` rule keeps its text and gets its true reason,
  and is a sender change. **A2 / SA-PY-96:** the closed wrapper stands; a wrapper field is added by a revision and
  written only to a peer that declared it; py's fifth alternative is declined with reasons. **SA-PY-95:** §1.8's
  mechanism (b) is withdrawn. The fold trigger is one event. §9 gains the rows. The name and its vector are unchanged.

- **DRAFT 7, 2026-10-16.** From go's build of DRAFT 6 (§12d). **F121: the wire wrapper is closed**, so a key the
  hashes do not cover cannot travel beside the name; such a request is refused `400 invalid_request` with no name.
  `included` is present only with entries. A reserved code at the wrong width is `400 unsupported_content_hash_format`
  (`put` step 1 clarified). §9 gains F121's row and the width row. The name and its vector are unchanged.

- **DRAFT 6, 2026-10-16.** From the operator's review (§12c). **`request` names the envelope**: SHA-256 over the
  root's `content_hash` and the `included` keys, issued only when every one binds and the envelope is canonical.
  DRAFT 5's `envelope_hash` is withdrawn: it re-hashed the whole envelope, and it left the carried case open. A
  refusal without a name ends nothing. A carrier forwards an envelope as authored (Q-8 ruled). §9's rows rewritten,
  with a known-answer vector for the name.

- **DRAFT 5, 2026-10-16.** From keystone's probe past go's checks (§12b). **F120:** `request` does not cover
  `included`, so a broken copy's refusal could be accepted for the real request; **every response on a session
  carries `envelope_hash`**, and a caller matches by it. The `request_id`-only match is withdrawn, and §4.11's
  uncorrelated refusal carries neither name. F118 (no hash for a non-canonical root), F119 (`400 invalid_request`),
  go's Q-1 (moot) ruled. §9's F114/F117 row rewritten, F120's row added; Q-8 opened. py SA-PY-94: no receiver
  ceiling on a lifetime without `once`. py §4.2: the order is of checks, not of functions. py SA-PY-93 is superseded:
  the sentence it corrected is gone.

- **DRAFT 4, 2026-10-15.** From the re-measure at go's build of DRAFT 3 (§12a). **F117:** a root whose hash can be
  computed is named by it, whatever it is refused for; the `request_id`-only match is for a root nobody can hash,
  and accepts only a refusal (go's reading 2). §9's F114 row rewritten to drive both arms and the discarded `200`.

- **DRAFT 3, 2026-10-15.** Built at go on all three bindings and at keystone's two spike peers; the two seats agree.
  The open findings ruled (§12):
  - **A resend is a new request, unless it carries `once`** (F108). *Not provided* names what a response cannot tell.
  - **§5.2's order placed whole** (F110): structure, signature, the author's deadline, authority, the `once` step last.
  - **Carried and unprotected** are two words (F111). An author's own request is authorized by its session's grant on
    every binding.
  - `request` is optional by type, required by rule, hashed as received (F112). A clockless peer and `plain` (F109).
  - **Emit first, enforce second** for §3a, with the sibling's K-1 and K-2 on one trigger (F113, A-82).
  - **A pre-admission refusal names what it can** (F114, A-84). The seam and the INBOX code go together (A-81).

- **DRAFT 2, 2026-10-15.** Taken off hold by the operator, with the rule that the protocol is secure on any channel
  and a secure channel adds to it.
  - **§3a: every response is signed and carries `request`** (Q-3 widened from carried responses to all). Closes
    response integrity on every binding; P-8's mechanism moves from §4.2a to §3.3.
  - **An authored request on a binding that is not secure is a carried request** (§3), so the sibling's `plain`
    binding costs replay within `expires_at` and confidentiality, and nothing else.
  - §11 taken in full: F102 (a resend keeps its `expires_at`), F103 and RP-1 (`once_max_ms` in `hello` and
    `authenticate`), RP-2 to RP-7, O-3 to O-7.
  - P-9 renumbered **P-11**: the landed table already has P-9 and P-10.
  - §7: keystone builds first and measures §3a's cost; go's nine multi-peer failures are cited as this proposal's.

- **DRAFT 1, 2026-10-13.** Keystone's review: M-1 (`expires_at` is judged by §5.5's predicate), M-2 (a carried
  request runs under its own capability only), M-3 (the carrier reads the response: *Not provided*), M-4 (`request`
  is a return), M-5 (a clockless peer refuses what relies on a clock). The operator's correction: the session does
  not give at-most-once against its author's own resend, and at-most-once is one field the author signs, recorded
  until its deadline. §6 is rewritten around `once`, and DRAFT 0's *admission service* is withdrawn.
