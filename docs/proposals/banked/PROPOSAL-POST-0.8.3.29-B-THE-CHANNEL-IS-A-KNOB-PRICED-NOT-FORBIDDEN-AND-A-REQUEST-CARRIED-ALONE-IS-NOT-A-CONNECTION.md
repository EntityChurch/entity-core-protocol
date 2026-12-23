# PROPOSAL — post-`0.8.3.29` B: the channel is a knob, priced and not forbidden, and a request carried alone is not a connection

**Proposes:** four core changes that let a deployment turn the channel down and know what it gave up, one
wording fix in §3.13, and **two rules a request carried alone needs (DRAFT 2):** how a stranger gets its first
grant (CS-6), and `once` without a session (CS-7). **It adds no binding.** The registry keeps three bindings (`ecs`,
`tls13`, `plain`). One of them is loosened, the floor is moved from deployments to implementations, a dialer gets one
explicit opt-in, and the core gets the sentences `EXTENSION-NETWORK` needs to define live `http`.

**Status:** **BANKED 2026-10-22 `[operator]`, at DRAFT 2.** Complete and reviewed; no seat builds it and none owes work on it. It comes back when a named deployment needs live HTTP, a TLS binding, or a configured fallback. **CS-5 alone is carried out** into the next fold with `PROPOSAL-POST-0.8.3.30-A-A-SIGNATURE-SLOT-HOLDS-ONE-ENTITY-AND-WHAT-THE-SIGNATURE-DOES-NOT-COVER-IS-FIXED-BY-THE-SLOT`, without its sentence on `http` carrying requests alone, which is CS-4's and stays here. *DRAFT 2, 2026-10-21:* The post-`0.8.3.29` cycle closed and folded as `0.8.3.30`. This draft answers
the three reference builds' reviews of DRAFT 1. **Next** `[operator]`: the architecture's reading and the reference
implementation's are reconciled, and then the draft is routed for build in the next cycle, beside
`PROPOSAL-POST-0.8.3.30-A-A-SIGNATURE-SLOT-HOLDS-ONE-ENTITY-AND-WHAT-THE-SIGNATURE-DOES-NOT-COVER-IS-FIXED-BY-THE-SLOT`.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, the extension authors.

**Requirement:** a deployment can choose a weaker channel without being made non-conformant, and the cost of every
choice is stated in §1.12's rows. **And:** two conformant implementations always share a secure binding.
**Origin:** the architecture repository's foundation audit of transports and channels (2026-10-20), and the anchor's
F169. The audit's K-1 to K-4 are CS-1 to CS-4 here; K-5 to K-8 are extension changes and live in the companion
(§7).

**Removes:** `tls13`'s refusal of a classical group (CS-1); §4.0a's rule that every *deployment* publishes `ecs`
(CS-2); `ENTITY-CHANNEL-PLAIN` §4 rule 2 as an absolute (CS-3). **Adds:** one sentence in §4.0 *Scope* (CS-4); one
row split in §1.12 (CS-1); one named class in §4.0a (CS-2).

**Term:** carried alone — as in *a request carried alone*: an EXECUTE sent by itself, one per exchange, with no binding and no session (CS-4); proposed for the spec, defined in §4.0 *Scope*.
**Term:** runs a session — a transport over which a binding and the §4.1 session run; descriptive, not a term of the spec.
**Term:** proposed text — this proposal's quoted replacement wording; not a term of the spec.
**Term:** operator requires — as in *its operator requires the hybrid group*: a peer's local configuration that ends a `tls13` session on a classical group; proposed for `ENTITY-CHANNEL-TLS13` §2, and not recorded (CS-1).
**Read at:** `ENTITY-CORE-PROTOCOL` `0.8.3.29` (`specs/ENTITY-CORE-PROTOCOL.md` sha256
`1804033a61698f62bf3286ecd24a1e77c7f315c6606ac09b2dec7a1f41dda4ab`); **DRAFT 2 re-read at `0.8.3.30`**; §4.0,
§4.0a, §3.13 and §4.2b are unchanged between the two. `ENTITY-CHANNEL-TLS13` 1.1;
`ENTITY-CHANNEL-PLAIN` 1.1; `ENTITY-CHANNEL-ECS` 1.1. Section and quoted words are the citation.

---

## §0 The verdict first

**The model is right, and it already is the knob.** §4.0: *"No guarantee of this protocol rests on the binding."*
Eight of §1.12's eleven rows hold on every binding. A secure binding adds P-2, P-3 and P-5, and §4.0a already
prices their loss for `plain`. **What the text gets wrong is four places that forbid where they should price.**

| | today | proposed |
|---|---|---|
| **CS-1** `tls13` | refuses any classical group, so a deployment bound to a TLS stack without `X25519MLKEM768` has no secure binding it may use | **one `tls13`**: offers and prefers the hybrid group, accepts a classical one unless its operator requires the hybrid, records which it ran. P-2's post-quantum clause holds when the hybrid ran |
| **CS-2** the floor | every **deployment** publishes an `ecs` address, or is not conformant | every **implementation** dials and serves `ecs`; a deployment that publishes no `ecs` address is a named class with a stated reachability cost |
| **CS-3** fallback | a dialer whose secure attempt fails never redials `plain` | still the default; a dialer **MAY be configured** to dial a published `plain` address after its secure ones fail, and the record says so |
| **CS-4** live `http` | §4.0 *Scope* has no place for a request with no session, so `EXTENSION-NETWORK` cannot define `http` | **a request carried alone is verified as a carried request and is not a connection** |
| **CS-5** (F169) | §3.13's `protocol` comment lists `quic` and `bluetooth`; the next paragraph says no datagram transport | the comment lists what `EXTENSION-NETWORK` defines, and states that a binding runs inside each |
| **CS-6** *(DRAFT 2)* | a stranger with no session holds no grant, so over `http` it can do nothing | `system/capability:request` is admitted with no `capability`, and mints what `authenticate` would deliver |
| **CS-7** *(DRAFT 2)* | `once` is declared only in `hello` and `authenticate`, so no author can lawfully send it over `http` | a request carried alone may carry `once` undeclared, and the signed answer is the peer's |

**What stays forbidden, and why:** `ecs` stays post-quantum only (§2). A binding is still named by the address, never
negotiated (§4.0a). No row rests on an outer TLS, a VPN or a trusted network (§1.12 *The rule*).

## §1 The offering, on one page

**One binding every implementation carries. Everything else is optional and named by the address.** This is the
answer to *"which one do I implement?"*:

| | must an implementation carry it? | what a deployment gets from it |
|---|---|---|
| `ecs` | **yes — the floor** (CS-2) | P-1 … P-11, post-quantum confidentiality; pure software over any ordered byte stream, so every runtime can carry it, including a browser inside `wss://` |
| `tls13` | no | P-1 … P-11 over a platform TLS stack; post-quantum confidentiality when the hybrid group ran (CS-1) |
| `plain` | no | P-1, P-4, P-6 … P-11; no confidentiality, replay bounded by `expires_at`. Priced in `ENTITY-CHANNEL-PLAIN` §5, with an outer TLS in §6 |
| a request carried alone (live `http`) | no | P-6 … P-11 for that one request; no session, so no P-1 to P-5. Defined by `EXTENSION-NETWORK` (CS-4) |
| a self-verifying fetch (`http-poll`) | no | content-hash and signed-root verification; *"not a connection"* (§4.0 *Scope*, unchanged) |

**Why `ecs` and not `tls13` is the floor.** The floor must be carryable by every implementation in every runtime, or
two conformant implementations can fail to meet. `tls13` needs the RFC 9266 exporter from the platform's TLS stack,
and not every runtime exposes it: a browser's `WebSocket` hides its TLS entirely, and at least one language's
standard TLS module has no exporter. `ecs` is a Noise handshake in software over any ordered byte stream. That is the
criterion, not strength. **It is also why the floor's post-quantum suite costs nobody anything:** every
implementation carries ML-KEM in software, and no deployment is stuck without it.

## §2 CS-1 — one `tls13`, hybrid preferred, classical accepted

**The problem.** `ENTITY-CHANNEL-TLS13` §2: *"no classical-only group is offered … ends the connection if it is not
the hybrid group."* That rule does not bind implementations, which can carry `ecs`. It binds **deployments that must
use a particular TLS stack** — a certified module, a pinned library, an embedded stack — that runs TLS 1.3 with the
exporter and has no `X25519MLKEM768`. Such a deployment has no secure binding it may use, so the text pushes it to
`plain`. **The rule meant to keep deployments strong makes this one weaker.**

**Why one name, not a second classical binding.** The audit proposed a second name. From the fundamentals, that buys
nothing:

1. **TLS 1.3 already protects the group choice** (C-4). The ClientHello's key shares are in the transcript. A party
   that strips the hybrid share and forwards the rest fails the `Finished` check, because it cannot compute the keys.
   A party that terminates each half itself gets two different exporters, and the session proofs (§4.6) fail. The
   only party that can force the classical group is **an active one that breaks X25519 during the handshake**.
2. **That party already defeats P-1.** Identity keys are classical (§1.12 *Not provided*: *"post-quantum
   authentication"*). A real-time quantum adversary forges the session proofs themselves, so a channel that resists
   it adds nothing that adversary cannot take another way.
3. **What the hybrid group actually buys is protection against A1's recorder** — a passive observer who decrypts
   later. Against that adversary the group is chosen honestly, so it is the hybrid whenever both ends offer it. A
   classical group runs **only when one end lacks the hybrid**, and that is exactly the case where the alternative
   today is `plain` or no connection.
4. **A second name costs fragmentation and buys none of the above.** Two names make a hybrid-capable dialer and a
   classical-only listener fail to meet unless both publish both. One name lets them meet on the best group they
   share.

`ecs` is different on point 4 only, and that is why it stays post-quantum only: every implementation carries ML-KEM
in software, so no `ecs` peer ever lacks the hybrid suite, and a classical suite would only ever be chosen when
something interfered.

**Proposed text — `ENTITY-CHANNEL-TLS13` §2, first bullet, replaced:**

> - **The key exchange group.** A peer whose stack offers `X25519MLKEM768` offers it, first, and a responder that is
>   offered it selects it. **A peer MAY run a classical group** (`X25519`, `secp256r1`) when the other end does not
>   offer the hybrid one, **unless its operator requires the hybrid group**, in which case it ends the connection after
>   the handshake if the negotiated group is not the hybrid group. After the handshake each end reads the negotiated
>   group and records it in `system/connection.parameters.group` (`ENTITY-CORE-PROTOCOL.md` §3.13) **as the
>   group's name in the IANA *TLS Supported Groups* registry, byte for byte** — `X25519MLKEM768`, `x25519`,
>   `secp256r1`. The value is mapped from the code point the handshake negotiated; a stack's own spelling of it is
>   not the value. A negotiated group with no registry name ends the connection. A configured preference is not a
>   verified outcome; the record is the outcome. **A peer whose stack cannot report the negotiated group does not
>   register `tls13`.** Whether an operator requires the hybrid group is local configuration: it is not recorded,
>   and no peer reads it.

**§5 C-1** reads *"with the group recorded (§2)"* in place of *"with the hybrid group"*. **§5 Assumptions** gains:
*"Over a classical group, P-2 holds except against A1's future quantum computer (`ENTITY-CORE-PROTOCOL.md` §1.12)."*
**§6** replaces *"a responder that completes with a classical-only group → the initiator ends the connection"* with
two rows: *"both ends offer the hybrid group → it runs, and both record it"*; *"the responder offers only a classical
group → established and recorded, or ended if the initiator requires the hybrid group"*.

**Core §1.12, P-2 row, replaced:**

> | P-2 | **Over a secure binding**, everything after the exchange is confidential; **against A1's future quantum
> computer as well when the binding ran a post-quantum exchange** — `ecs` always, `tls13` when its record names the
> hybrid group | A1, A2 | §4.0 (C-1), §4.0a |

**Core §4.0a's `tls13` row** reads *"TLS 1.3, preferring a hybrid post-quantum group and recording the group it ran"*
in place of *"restricted to a hybrid post-quantum group"*.

**Check against §4.0's closed list.** §1.12's P-2 row is already one of the three places the core reads whether a
binding is secure. This refines the row and adds no place. **Check against the invariant:** a classical group loses
confidentiality to a future adversary, and no authority, because no core value is a bearer secret.

**Version:** `ENTITY-CHANNEL-TLS13` 1.1 → **1.2**. A peer built to 1.1 (hybrid only) is a 1.2 peer whose operator
requires the hybrid group, so no built peer becomes non-conformant.

**Why the registry name** *(DRAFT 2)*. The record is the only place P-2's `tls13` clause can be checked, so it must be
one spelling at every peer. Stack names are not: one library has spelled the hybrid group two ways across releases,
and another capitalizes `X25519`. `suite` already records the IANA cipher-suite name (§3.13), and `group` follows it.

**What this does not fix:** a runtime whose TLS stack does not expose **the RFC 9266 exporter, or the negotiated
group**. Either one is a reason a peer does not register `tls13`, and both are unchanged. At least one language's
standard TLS module exposes neither, although the library under it has both. A third-party TLS library can supply the
exporter, and none surveyed reports the group. Such a peer carries `ecs`, as every peer does.

## §3 CS-2 — the floor is per implementation; publishing is the deployment's

**The problem.** §4.0a: *"a peer that publishes any address publishes at least one whose binding is `ecs`. A peer
that offers `plain` and not `ecs` is not floor-conformant, and this document names no class for it."* The floor
exists so that two conformant peers always share a secure binding. **That is a property of what an implementation
can do**, and it holds if every implementation can dial and serve `ecs`. Requiring every deployment to *publish*
`ecs` goes further: it makes a public peer that chooses to speak only `plain`, or only `tls13`, non-conformant,
instead of a peer with a stated reachability cost.

**Proposed text — §4.0a, *The floor is per peer*, replaced:**

> **The floor is per implementation `[MUST]`.** `ecs` is the one mandatory binding: every implementation dials it and
> serves it, so two conformant implementations that share nothing else always share it. **What a deployment
> publishes is its own choice.** A peer that publishes no `ecs` address is **a peer off the floor**: it is reachable
> only by dialers that speak a binding it publishes, and a dialer that will not speak those does not reach it. That is
> a cost to the deployment, never a fault in the dialer. A peer off the floor says so by what it publishes; nothing
> else is required of it.

**Check against the invariant.** Nothing reads whether a peer is on the floor. No row changes.

## §4 CS-3 — no fallback by default; one recorded opt-in

**The problem.** `ENTITY-CHANNEL-PLAIN` §4 rule 2: *"A dialer whose `ecs` or `tls13` connection fails never redials
with `plain`."* As a default this is right: **a fallback is triggered by whoever can break the secure attempt**, so
an active party picks the outcome. As an absolute it removes a deployer's choice to reach a peer that published both,
having accepted that cost.

**The cost, stated first.** A dialer that opts in hands every active party between it and that peer the choice of
binding. Against such a party, that dialer's sessions with that peer are `plain`. The responder's consent is
unchanged (it published `plain`), and the identity, authority and response properties hold (`ENTITY-CHANNEL-PLAIN`
§5). **What is lost is P-2, P-3 and P-5, at the attacker's choosing rather than the deployer's.**

**Proposed text — `ENTITY-CHANNEL-PLAIN` §4 rule 2, replaced:**

> 2. **Never a fallback, unless the dialer is configured for one.** A dialer whose `ecs` or `tls13` connection fails
>    does not redial with `plain`. **A dialer MAY be configured**, for a named peer or for every peer, to dial a
>    peer's published `plain` address after every secure address that peer published has failed. The setting is off
>    unless set. A session reached that way records `fallback: true` in `system/connection.parameters`
>    (`ENTITY-CORE-PROTOCOL.md` §3.13), beside `channel: "plain"`. *Cost:* an active party that can make the secure
>    attempts fail chooses `plain` for this dialer; a dialer that is not configured never reaches `plain` this way.

**Core §4.0a** keeps *"no binding is a default for, or a fallback from, another"* as the protocol's rule and adds:
*"A dialer's own configured fallback (`ENTITY-CHANNEL-PLAIN` §4) is that dialer's choice, recorded, and changes
nothing at any other peer."*

**Version:** `ENTITY-CHANNEL-PLAIN` 1.1 → **1.2** (a permission added; no built peer changes).

**§3.13, `system/connection.parameters` comment, gains two keys** *(DRAFT 2)*. Each has one absent form, so a
session has one spelling:

> `group` — `tls13` only: the IANA *TLS Supported Groups* name of the group the handshake ran (`ENTITY-CHANNEL-TLS13`
> §2), on every `tls13` record; absent on every other binding. `fallback` — `true` when the dialer reached this
> session by its configured fallback (`ENTITY-CHANNEL-PLAIN` §4); otherwise absent, and never written `false`.

## §5 CS-4 — a request carried alone is not a connection

**The problem.** §4.0 *Scope*: *"A connection carries EXECUTEs."* So a single signed EXECUTE posted over HTTP is
either a connection, and needs a binding and a session it cannot have, or is nothing the core recognises.
`EXTENSION-NETWORK` §6.5.2c has had no conformant definition since `0.8.3.26` for this reason.

**The design it enables** (the companion's N-1): one signed request per POST, verified on its own, answered by a
signed response naming it. This is what HTTP-native systems that authenticate requests converge on (per-request
signature, no session, replay bounded by a time window), and it holds more than they do, because every response here
is signed (P-8).

**Proposed text — §4.0 *Scope*, appended:**

> **A request carried alone is not a connection either `[MUST]`.** An EXECUTE sent by itself, one per exchange, with
> no binding and no session — over HTTP, for instance (`EXTENSION-NETWORK`) — is verified as a carried request
> (§4.2a): **it is unprotected**, so it carries `expires_at` and is refused without one; it runs under its own
> `capability` and nothing else, except as §5.2's one exception for `system/capability:request` allows (CS-6); and its
> response is the responder's signed EXECUTE_RESPONSE naming it (§3.3). **The binding a request arrived under is a
> fact the receiver knows from how it arrived. A request carried alone arrived under none, and nothing supplies one
> for it.** §4.0a's *absent means `ecs`* reads an address's published `channel`, and is never a default for a
> request. **Nothing a session provides holds for it:** no P-1 to P-5. A `connect` EXECUTE carried alone has no
> author, and is `401 authentication_failed` (§5.2a).

**Check against §4.0's closed list.** A request with no session is unprotected under §4.2a's existing predicate
(*"every other authored request is unprotected"*). The core reads nothing new. **Check against the invariant:** no
bearer value is exposed, because the request carries its own signature and a token bound to its grantee.

**What a request carried alone runs under.** Its own `capability`, as any carried request. *Why not the author's
policy entry, since there is no carrier to lend authority:* the core has one authorization path (§5.2), and a second
path for sessionless requests would be a fourth place that reads the binding.

**Why the positive statement** *(DRAFT 2)*. DRAFT 1 wrote this as an exception to a default (*"absent means `ecs`
does not apply"*). An implementation reads a rule written as an exception to a default as the default: a field
nobody writes takes its default value, and the request reads as secure. Two reference builds shipped exactly that
defect, in two different fields, and the only symptom was that everything looked secure. X-1 (`expires_at` absent →
`400`) is the row that catches it.

**Q-1 is answered yes, and it is CS-6.** All three reference builds read it as a requirement, and the reason is
structural: on a session a stranger's authority arrives at `authenticate` (§4.4's floor ∪ the policy entry). A
client that will only ever POST, which is the profile's whole audience, has no such moment, and so cannot even make
the reads a session stranger makes. **Q-2:** `401 authentication_failed`, above. All three builds read it so.

## §5a CS-6 *(DRAFT 2)* — a stranger's first grant, with no session

**The fundamentals.** What `authenticate` delivers to a stranger is `default_connection_grants` (§4.4): the floor and
the policy table's `default` entry, minted by the target and naming the identity that proved its key. **Its
authority rests on one fact, that the requester holds the key it names.** The session proof establishes that, and so
does a request's own signature over a request naming this peer as its `audience` and carrying `expires_at`. Neither
establishes anything else. So the same grant, minted on the same evaluation, delivered to the same identity, is
neither wider nor narrower for arriving one way rather than the other.

**The mechanism is one that already exists.** §4.4 calls `system/capability:request` the second trigger point of
the same policy evaluation. Its contract (§6.2, *Evaluation contract for `request`*) already states the case of a
caller whose authenticated cap does not cover the request: the matched policy entry bounds it alone.

**Proposed text — §3.2, the `capability` exception, gains a second case `[MUST]`:**

> … **except** requests targeting the connection path (§4), **and a request for `system/capability:request` that
> carries no `capability`.** Such a request is authenticated as every request is (§5.2 step 2: `author`, signature,
> `audience`, `expires_at`), and is evaluated as `authenticate`'s grant is: the floor ∪ the matched policy entry
> (exact identity, else `default`) for its verified author, intersected with what it asks. **It is admitted on
> every carrier**, and it grants nothing `authenticate` would not.

**Check against the invariants.** No bearer value: the minted token names the author as grantee, so a replayed
request yields a token only the author can use. No fourth read of the binding: the exception keys on the operation,
never on the carrier. Cost: minting is one signature, the same as `authenticate`, and §4.10's bounds apply. **What
it does not do:** it does not let a capability-less request reach any other operation. A stranger's next request
presents the token it received.

**Public content needs no grant at all.** A stranger that only reads what a peer publishes fetches it by `http-poll`,
where every byte verifies by hash or signed root (§4.0 *Scope*, *not a connection*). CS-6 is for the stranger that
must *ask*.

## §5b CS-7 *(DRAFT 2)* — `once` on a request carried alone

**The problem** (the reference implementation's review). §4.2b item 7: *"An author MUST NOT send `once` to a peer that
has not declared it"*, and the declaration (`once_max_ms`) is carried only in `hello` and `authenticate`. A request
carried alone has neither, so every non-idempotent operation over `http` is replayable at its `audience` until its
`expires_at`, and no author may ask otherwise.

**Why item 7 exists.** F103: *"A peer built before the fold ignores the field (ADR-0002) and runs the request."* The
declaration is how an author knows its target understands `once`. **That cannot arise for a request carried alone.**
Only a peer at this revision or later serves one (CS-4), and every such peer defines `once`, so it either offers it
or refuses `501 once_unsupported` (item 2). It never ignores it. Its answer is a signed response (§3.3), so no party
on the path can forge the refusal or remove it.

**Proposed text — §4.2b item 7, appended:**

> **A request carried alone (§4.0 *Scope*) MAY carry `once` with no declaration.** Its target either offers `once`
> or refuses `501 once_unsupported` (item 2), and refuses one whose lifetime exceeds its own longest lifetime
> `400 invalid_request` (item 4). Both answers are signed (§3.3).

**What it does not change, and the price that stays.** A peer that cannot keep item 3's record atomically across
every instance that serves it does not offer `once`. That includes a serverless host with no shared store, which is
the kind of deployment `http` exists for. **Without `once`, `expires_at` bounds how long a request can be replayed,
not how many times.** `EXTENSION-NETWORK` §6.5.2c states that for the deployer.

## §6 CS-5 (F169) — §3.13 names the transports a binding runs inside

**The finding** (the anchor's F169): §3.13's `protocol` comment lists *"tcp", "quic", "bluetooth", "websocket"*.
Two lines below, *"No registered binding runs over a datagram transport … so `protocol` names no datagram
transport."* And no text says what `channel` means on a WebSocket.

**Proposed text — §3.13's `protocol` comment:** `; a transport EXTENSION-NETWORK defines: "tcp", "websocket", "quic", "webrtc", "http", "http-poll"`.
*(DRAFT 2: `http-poll` added. DRAFT 1 omitted it while giving `http` its new meaning, so a self-verifying fetch and a
live POST would have recorded one `protocol` with two meanings.)* **`system/connection.transport`'s comment** lists
the transports that run a session: `"tcp", "websocket", "quic", "webrtc"`. A request carried alone and a fetch write
no `system/connection`, because there is no session to record.
**And the paragraph after the block, appended:** *"A binding runs inside the ordered byte stream its transport
provides — a TCP connection, a WebSocket's binary messages in order, a QUIC stream, a reliable ordered WebRTC data
channel (§4.0) — and `channel` names it on each. A transport's own security (`wss://`, QUIC's TLS, WebRTC's DTLS) is
beneath the binding and proves nothing for §4.6. `http` carries requests alone (§4.0 *Scope*) and has no
`channel`."* `bluetooth` is dropped: `EXTENSION-NETWORK` defines no such transport, and an example list names only
what is defined.

## §7 The companion

`EXTENSION-NETWORK`, `EXTENSION-RELAY` and the hygiene pass are the architecture repository's
`PROPOSAL-THE-CHANNEL-SET-LIVE-HTTP-IS-ONE-SIGNED-REQUEST-PER-POST-AND-A-BINDING-RUNS-INSIDE-EVERY-TRANSPORT`. It
takes over N-1 and N-2 from that repository's
`PROPOSAL-THE-EXTENSIONS-FOLLOW-A-CORE-THAT-VERIFIES-A-CARRIED-REQUEST-ON-ITS-OWN-AND-NAMES-ITS-CHANNEL` Part II.

## §8 What a check set must drive

| row | input → answer | change |
|---|---|---|
| TC-1 | `tls13`: both ends offer the hybrid group → it runs; both records name it | CS-1 |
| TC-2 | `tls13`: responder offers only `X25519` → established, recorded `X25519`; the same with the initiator requiring the hybrid → ended after the handshake | CS-1 |
| TC-3 | `tls13`: a party on the path strips the hybrid key share → no session (the `Finished` check or the session proof fails) | CS-1 |
| TC-4 | a peer that publishes only `plain` is dialed over `plain` by a dialer that speaks it; a dialer that does not speak `plain` reports no route, not a fault at the peer | CS-2 |
| TC-5 | dialer not configured, secure address fails → never `plain`; configured → `plain`, recorded `fallback: true` | CS-3 |
| TC-6 | a request carried alone with no `expires_at` → `400 invalid_request`; with one → executes under its own capability, response signed and naming it; a `connect` carried alone → `401 authentication_failed` | CS-4 |
| TC-7 | `tls13` established → `parameters.group` is the IANA registry name, byte for byte; on `ecs` and `plain` it is absent; a session not reached by fallback has no `fallback` key | CS-1, CS-3 |
| TC-8 | a request carried alone for `system/capability:request` with no `capability` → a token naming its author, no wider than `authenticate` grants that identity; the same request for any other operation → refused as today | CS-6 |
| TC-9 | a request carried alone with `once` at a peer that offers it → executes; the same request again → `409 duplicate_request_id`; at a peer that does not → `501 once_unsupported`, signed | CS-7 |

Rows TC-3 and TC-5 need a party on the path; the anchor's multi-peer suite already places one.

## §9 Not changed

- `ecs` and its single suite. Every implementation carries it, and its suites are chosen by offer, where a classical
  suite would be the only thing an interferer could select.
- §4.0a's *named, never negotiated*. CS-1 is negotiation **within** one binding, protected by C-4, which §4.0a
  already allows (*"Within one binding its own agility applies, as its document states"*).
- §1.12 *The rule*. No row rests on an outer TLS; `ENTITY-CHANNEL-PLAIN` §6 remains the model for pricing one.

## Cell disclosure

Not yet disclosed. At the fold, from the anchor's table (`GUIDE-CONFORMANCE` §5.3a, `spec disclose`).

## Amendment log

- **DRAFT 1, 2026-10-20.** From the foundation audit. **Changed from the audit:** K-1's second classical binding name
  is replaced by one `tls13` that accepts a classical group (§2's four points). F169 added as CS-5.
- **DRAFT 2, 2026-10-21.** From the three reference builds' reviews of DRAFT 1. **CS-1:** `group` is the IANA
  registry name, mapped from the code point; an unnamed group ends the connection; *require hybrid* is unrecorded
  local configuration; *what this does not fix* names both missing capabilities. **§3.13:** `group` and `fallback`
  join `parameters` with one absent form each; `http-poll` joins `protocol`; `system/connection.transport` lists only
  session transports. **CS-4** is stated positively (*unprotected*; no default binding for a request), and Q-2 is
  `401 authentication_failed`. **Q-1 is a requirement and is CS-6:** `system/capability:request` with no
  `capability`. **CS-7:** `once` on a request carried alone needs no declaration. All three builds agreed with CS-2
  and CS-3 as written.
