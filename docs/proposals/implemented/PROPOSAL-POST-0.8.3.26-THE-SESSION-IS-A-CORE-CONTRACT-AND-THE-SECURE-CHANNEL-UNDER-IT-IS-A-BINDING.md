# PROPOSAL — post-`0.8.3.26`: the session is a core contract, and the secure channel under it is a binding

**Proposes:** core §4 separates the **secure channel** from the **session**. The channel is the layer that protects
bytes, and it is today's Noise-based exchange. The session is what this protocol does over those bytes: who the two
peers are, what they declare, what they grant, and how they close. Core states the channel as a **contract** of
properties. Today's exchange moves, byte for byte, into a companion document as the first **channel binding**. A
second binding over TLS 1.3 is registered beside it. The inner protocol (peer authentication, declarations, grants,
frames, capabilities, entities) is then independent of the channel's technology, in its text as it already is in
fact.

**DRAFT 3 adds the other half of the seam: what the core keeps when the channel gives nothing.** The contract splits
into what **every** binding provides and what a **secure** binding provides on top. A third binding, **`plain`**, provides only the
first: it carries the session with no confidentiality and no integrity of its own. It is sound because the core's own
guarantees no longer rest on the channel. Its sibling (DRAFT 2) signs every response and makes every request the
channel cannot protect carry its own lifetime, and this proposal makes the session proof cover the declarations
(K-2). **So choosing `plain` costs confidentiality and replay within a request's signed lifetime, and nothing else**
(§4.4). The title is DRAFT 0's and is kept because it is cited.

**Status:** **FOLDED 2026-10-16 as `ENTITY-CORE-PROTOCOL` `0.8.3.27` + `ENTITY-CBOR-ENCODING` 1.14 + `ENTITY-NATIVE-TYPE-SYSTEM` 4.8, with the channel bindings `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13` and `ENTITY-CHANNEL-PLAIN` 1.0, together with the carried-request proposal and proposal B. Further findings go to amendments of this proposal, recorded in its amendment log, and fold as a later revision.** **DRAFT 7, 2026-10-16. Folds with its sibling and proposal B.** §10's conditions hold (§10, DRAFT 7). Each binding
is its own document, under `specs/channels/` in the core repository (Q-5, amended): `ENTITY-CHANNEL-ECS.md`,
`ENTITY-CHANNEL-TLS13.md` and `ENTITY-CHANNEL-PLAIN.md`. A binding added later, such as one over QUIC, is a fourth
document there and a row in §4.0a, and nothing else. DRAFT 6, 2026-10-16. Two corrections from the builds, no change to any binding's bytes: a record of an
attachment that runs no session carries no `parameters.channel` (§4.3), and §10 step 1's conditional on K-1 alone
is deleted, since every seat built K-1 and K-2 as one change. DRAFT 5, 2026-10-15. §9's exporter vector exists and is cross-implementation**: Go `crypto/tls`
initiating, the Haskell `tls` package responding, and an independent computation from RFC 8446 agree on it byte for
byte, and stock Haskell `tls` disagrees, which pins keystone's F104 (keystone
`ROUTING-2026-10-15-c-entity-system-architecture-entity-core-go-k-27-1-is-clean-the-tls13-vector-exists-and-two-stacks-agree-and-f108-on-the-wire-needs-a-drain`
§2). DRAFT 5 says what the vector's fixed inputs are (§9). **What §10 still needs before the fold:** step 2's
second half, keystone's two `tls13` peers on their main line. **Next: keystone carries both drafts to M1 with the
vector; rust and py follow it.** DRAFT 4, 2026-10-15. §10 steps 1, 2, 3 and 6 are BUILT:** K-1 and K-2 at go and at keystone's five M1
peers; `tls13` and `plain` at go and at keystone's two spike peers (Go `crypto/tls` and the Haskell `tls` package), with
go's whole suite run over all three bindings and the two seats agreeing in both directions. DRAFT 4 rules what the
builds left open (amendment log): one trigger for *emit first, enforce second*; the floor is per peer, not per address
(F116); `channel` on `EXTENSION-NETWORK`'s live profiles (A-80); `plain` inside an outer TLS (F115); `plain` needs a
clock (F109). **Next: rust and py build K-1, K-2 and, if they choose, `plain`; keystone re-measures; the census
(step 4).** DRAFT 3 (2026-10-15). The operator's design rule (2026-10-15): **the protocol is secure on any
channel, and a secure channel adds guarantees on top of it; how a deployment uses a binding is its own business.**
DRAFT 3 registers `plain` (§4.4, replacing DRAFT 2's *"no plaintext binding"*), splits the contract (§3), adds K-2
(the proof covers the declarations), states what `CLOSE` proves on each kind of binding, and takes the twelve findings
rust and py filed on DRAFT 2 (amendment log). **Next: keystone analyses DRAFT 3 with its sibling and builds `plain`
on live peers; go continues §10 steps 1–3, which DRAFT 3 does not change except to add K-2 to step 1.** The `ecs`
bytes are unchanged; the session proof gains two fields (K-1, K-2).
DRAFT 2 (2026-10-14): go and keystone adopted it, and keystone built `tls13` on two peers with different TLS stacks,
which interoperate. Its blocker (a TLS stack that cannot tell a clean close from a cut connection) was removed by
moving the close into the core.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Depends:** `ENTITY-CORE-PROTOCOL.md` `0.8.3.26` §1.6, §1.12, §3.8, §3.13, §4.0, §4.1, §4.2, §4.4–§4.7, §4.10,
§6.11 · `EXTENSION-NETWORK` 1.17 · `EXTENSION-ENCRYPTION` 1.2 · `SYSTEM-ARCHITECTURE.md` §13.5a.
**Sibling, not part of this proposal:** `PROPOSAL-POST-0.8.3.26-A-REQUEST-CARRIED-BY-ANOTHER-IS-VERIFIED-ON-ITS-OWN-AND-THE-CORE-KEEPS-NO-REQUEST-STATE`
(who may author a frame on a session, §4.2a; every response signed, its §3a). This proposal does not touch §4.2a or
§3.3. **`plain` (§4.4) is registered no earlier than the fold that carries the sibling's DRAFT 2**: without it, `plain`
would also lose response integrity and bound no replay.
**Audience**: the core tier, keystone, `entity-core-formalization`, and the application tier (browser peers reach
the network only through WebSocket).

**Requirement:** the inner protocol does not depend on the technology of the secure channel. A channel can be
replaced, or a second one added, by a companion document, with no change to peer authentication, the session, or
anything above it.
**Origin:** the operator, 2026-10-13. The standing rule in `SYSTEM-ARCHITECTURE.md` §13.5a (*"Regime III complexity
is kept out of Regime I and II structure"*) was breached at `0.8.3.26`, when §4.0 wrote one channel into core as
structure.
**Layer:** core §4 (document structure and one stated contract), plus a new companion document.
**Overturns:**
- §1.12's *"a peer MUST NOT rely on TLS"*, which narrows to: no property rests on a channel's own identity claims;
- `DESIGN-REGISTER` SE-13's *"one mandatory suite"*, which becomes one mandatory binding;
- **(DRAFT 3)** §4.0's *"nothing crosses it in the clear … There is no plaintext mode"*, and §4.6's *"It signs no
  declaration"*;
- **(DRAFT 3)** SE-1's *"always on, no flag"* narrows to: **every connection runs over a registered binding, chosen by
  name and never negotiated**, and the core's guarantees hold on every one of them.

**Why this does not break DC-9 (*"a protection is never negotiated off"*).** Nothing is negotiated. A binding is named
by the address (§4.3), the session proof names the binding it ran on (K-1), and `plain` is never a default, never a
fallback, and accepted by a responder only by its own configuration (§4.4). A party on the path cannot move a session
from `ecs` to `plain`: the bytes differ from the first one, and the proofs say which ran.
**State:** none added.
**Removes:** nothing. Every `0.8.3.26` property row holds over every secure binding; over `plain`, P-2, P-3 and P-5 do not, and §4.4 says so (DRAFT 3).

**Term:** secure channel — the layer that protects the frame stream's bytes; the term is RFC 5056's
**Term:** channel binding — a document that provides the §4.0 contract with one concrete protocol
**Term:** binding value — the per-channel byte string both ends compute and each peer's session proof signs (today `h`)
**Term:** companion document — a specification versioned on its own beside the core, as `ENTITY-CBOR-ENCODING.md` is; not a term
**Term:** early data — TLS 1.3's 0-RTT application data (RFC 8446 §2.3)
**Term:** ticket — a TLS 1.3 session ticket (RFC 8446 §4.6.1), the token a resumed handshake presents
**Term:** negotiated group — the key exchange group a completed TLS 1.3 handshake used, as the stack reports it
**Term:** largest body — a binding's declared maximum number of frame-stream bytes in one `DATA` message
**Term:** outlet — the `0.8.3.26` configuration-only suite sentence that §4.4 deletes; not a term
**Term:** secure binding — a channel binding that provides C-1 to C-4 as well as C-0 and C-5 (§3, DRAFT 3)
**Term:** registered binding — a channel binding listed in §4.0a's registry; plain English; not a term
**Term:** proof covers — plain English: a value inside the signed session proof (K-2); not a term
**Term:** authored request — the sibling's plain words: an EXECUTE that carries `author`; not a term
**Term:** outer TLS — plain English: a TLS connection that carries a binding as its transport (layer T), such as `wss://`; not a term
**Term:** amendment log — this proposal's own history section; not a term
**Term:** main line — prose: a seat's default build, as against a spike branch; not a term

---

## §1 What core §4 contains today, layer by layer

The question to settle first: is "the session" Noise? **No.** Read section by section, `0.8.3.26` §4 holds four
layers. Noise is part of one of them.

| layer | job | where in `0.8.3.26` | technology of its time? |
|---|---|---|---|
| **T — transport** | deliver bytes between two endpoints | §4.0 *"an ordered, reliable byte stream"*; §1.6's WebSocket rule; §3.13 `system/transport`; `EXTENSION-NETWORK`'s bindings | yes: TCP, WebSocket, QUIC, WebRTC |
| **C — secure channel** | make those bytes confidential, unaltered, ordered and unreplayable, and produce a value unique to this channel | §4.0 (the offer, the flights, retry, the prologue, the suite, the KEM tokens, the lengths, the ephemerals, agility by suite name, the keys, `h`, transport messages `DATA`/`CLOSE`, the nonce rule, failure semantics); §6.11 (a′)'s *encrypt-and-write in nonce order*; part of §4.10 (g) | **yes**: Noise, X25519, ML-KEM-768, ChaCha20-Poly1305, HKDF |
| **A — peer authentication** | each end proves its identity key, bound to this channel | §3.8 `session-proof`; §4.6 the proof and `authenticate` steps 1–3; §4.1 *responder first*; §4.7 the initiator's checks; the discovery dial | **no**: an ordinary entity, signed under the identity's `key_type` and hashed under the negotiated `content_hash_format` |
| **S — session** | what two authenticated peers declare, negotiate and grant, and how they close | §3.8 `hello`/`authenticate`; §4.2; §4.4 the grant and `renew`; §4.5–§4.5a negotiation; §4.6 step 0; §4.7 the refusal order; §4.1 symmetry; §4.0 *Close* (drain, `503 session_closing`, *admitted / not admitted*); §4.8–§4.11; §6.11; §6.12; `system/connection` | **no** |

**Two conclusions:**

- **Layers A and S are the protocol, and they are already agile.** They change only when the protocol changes. Their
  cryptography is the identity's `key_type` and the negotiated `content_hash_format`, both of them registries.
- **Layer C is the only point-in-time technology in §4.** It touches A at **exactly one value**: the binding value
  that a session proof signs. Nothing in A or S reads a Noise message, a KEM ciphertext or a cipher state.

The coupling is therefore **textual, not structural**:
- §4.0 writes one channel into core;
- §4.1, §4.6 and §4.7 name its `M2` and `h` where they mean *"the channel is established"* and *"the binding
  value"*;
- §1.12 forbids any other channel.

## §2 Why this is the seam, from first principles

**What a secure channel must provide can be stated without naming a mechanism** (§3). That statement is Regime I,
and any designer arrives at it. *Which* exchange and *which* cipher provide it is Regime III, the deployed technology
of a given decade. `SYSTEM-ARCHITECTURE.md` §13.5a's standing rule is that Regime III enters as **data behind a
Regime I structure**, never as structure. The core already does exactly this three times:

- **content hashes**, by `content_hash_format`;
- **signatures**, by `key_type`;
- **encoding**, by `ENTITY-CBOR-ENCODING.md` as a companion beside the core.

The channel is the fourth, and the only one written inline.

**Authenticate above, protect below: the layering is the internet's own.** An upper layer authenticates its parties
by signing a value the channel exports; the channel protects the bytes. This is *channel binding* (RFC 5056, 2007).
Its uses include SCRAM-PLUS in SASL, TLS's exporters (RFC 5705, RFC 9266) and Token Binding. **This proposal adopts
a layering, not a mechanism.** The `0.8.3.26` session proof already does exactly this over Noise's `h`; it was only
never stated as the contract.

**What breaks without it:**

- **Replacement means a core revision.** A break in ML-KEM, in the unofficial Noise hybrid extension, or in the
  composition (which no published proof covers) can only be fixed by revising core, and with it every peer's
  understanding of what core is.
- **No better-analysed channel can be offered** beside the unproven one.
- **The core spec carries two vocabularies.** A reader of the protocol meets Noise tokens (`e1`, `ekem1`, `M1`,
  `M2`) in the document that defines entities.

**What the seam must not do: let the channel claim identity.** Identity is a property of keys in `key_type`'s
registry, and is proven in layer A. A channel binding's own authentication (a TLS certificate, a DNS name, a Noise
static key) is **never** an input to layer A. That is what §1.12's *"MUST NOT rely on TLS"* was protecting, and it is
kept, stated precisely (§6).

## §3 The contract — proposed core §4.0

> **§4.0 The channel `[MUST]`.** Every connection runs over a channel provided by a registered channel binding
> (§4.0a), named by the address (§4.3). **No guarantee of this protocol rests on the binding:** requests and responses
> verify by their own signatures (§3.2, §3.3), declarations by the session proofs (§4.6), and replay is bounded by
> what the author signed (§4.2a, §4.2b). A **secure** binding adds the guarantees below on top of them.
>
> **Every binding provides**, for the frame stream (§1.6) in each direction:
>
> - **C-0 A fresh binding value**: a byte string both ends compute, to which each end contributed fresh randomness,
>   so a session proof made for one connection is never valid for another made later (DRAFT 3). It is the only value
>   layer A reads.
> - **C-5 Whole transport messages**: the binding delivers each transport message (§4.0 *Transport messages*) whole
>   and in order. **A frame MAY span transport messages:** a sender splits the frame stream to its binding's largest
>   body, and the split is not observable above the channel (DRAFT 3, py CH-PY-4). **The end of a direction is the
>   core's `CLOSE` message, never the binding's own close signal.** A direction that ends without a received `CLOSE`
>   was truncated, whatever the binding reports (§4.0 *Close*).
>
> **A secure binding also provides:**
>
> - **C-1 Confidentiality and integrity** under keys from a fresh exchange, such that learning one channel's keys
>   exposes no other (P-2, P-5).
> - **C-2 Order and no replay** within the channel: a byte delivered was sent once, in that position, by the other
>   end of this channel (P-3).
> - **C-3 An exclusive binding value**: C-0's value is derived from the key exchange, so a party that completes each
>   half separately cannot make it equal at both ends.
> - **C-4 A protected negotiation**: whatever the binding negotiates (its suite, group or version) is bound into the
>   binding value or otherwise cannot be altered without failing the exchange (P-4).
>
> A binding **declares**: whether it is secure; the transport it requires (an ordered byte stream, today, for every
> registered binding); how it protects and delimits a transport message; the largest `DATA` body that leaves, and
> whether a receiver may lower it; the bytes and time its exchange costs before establishment (§4.10 (f)–(g) only;
> (e) and (h) are the deployment's, DRAFT 3, py CH-PY-2); and its name (§4.0a). **A binding authenticates no
> identity.** Whatever authentication it carries of its own is never an input to §4.6.

**Every other §4 sentence then reads against the contract.** Where it says `M2` it means *"the channel is
established"*; where it says `h` it means *"the binding value"*.

- **§4.1** — *"Immediately after `M2`"* becomes *"as soon as the channel is established"*.
- **§4.6** — `binding: h` becomes `binding:` the binding value.
- **§3.8 `session-proof` gains `channel`** (DRAFT 1, keystone K-1): `channel: {type_ref: "primitive/string"}`, the
  name of the binding the value came from (`"ecs"`, `"tls13"`). The signature then names the protocol its value came
  from, and does not rest on two different bindings' 32-byte values never colliding. This is the practice of every
  channel-binding user: SCRAM-PLUS binds the binding's type name into its proof with the binding data (RFC 5802 §6). **It changes
  the signed proof's bytes for `ecs` too**, so go and M1 rebuild the proof; the channel's own bytes do not change.
- **§4.7** — *"its binding is the initiator's own `h`"* becomes the initiator's own binding value.
- **§4.0 *Transport messages* and *Close* stay in core** (DRAFT 2, go CH-1, confirmed by keystone's spike). They
  stay as layer S: the plaintext `type ‖ body`, `DATA` and `CLOSE`, the malformed-message rules, the drain,
  `503 session_closing`, and the *admitted / not admitted* rule. **What a binding supplies is only the protection
  and delimiting of each message.** `ecs` does it with `len16 ‖ ciphertext`, as today. `tls13` does it with
  `len16 ‖ plaintext` in TLS application data.
  - **Why the close cannot be the binding's.** Go's TLS stack (`crypto/tls`) reports a TCP end at a record boundary
    with no `close_notify` as the same clean end of stream it reports after one. A Go peer therefore cannot tell
    truncation from close. A contract property that a major stack cannot observe is not a property.
  - **Moving the end-marker into the core makes truncation one rule over every binding**, and it needs nothing from a
    binding beyond C-1 and C-2.
  - **This is a move, not a change, for `ecs`:** the bytes are the same, and only the section that owns them moves.
- **A session proof with no `channel`, or one naming a binding other than the one the session runs, is a failed
  proof** (DRAFT 2, keystone): `401 authentication_failed` at step 1 at the responder; at the initiator the session
  ends with no frame, as for any failed proof there. **Emitting and enforcing are two steps** (DRAFT 3, py CH-PY-1;
  the trigger named at DRAFT 4, go A-79): a peer sends `channel` and `declarations` as soon as it builds K-1 and K-2.
  **On a binding that is not secure it refuses a proof without them from its first build**, since no peer runs such a
  binding without them (§4.4). **On a secure binding it refuses their absence from the fold that lands K-1 and K-2**,
  and accepts it until then: an absent field cannot be stripped from a signed proof by a party on the path, so
  accepting it admits only a peer built to the landed text. The sibling's §3a follows the same trigger. A proof naming
  **another** binding, or whose `declarations` names another hash, is refused from the start: no conformant peer
  sends one.
- **K-2: the session proof covers the declarations** (DRAFT 3). `session-proof` gains `declarations:
  {type_ref: "system/hash"}`, the content hash of the declaration entity it is sent with: the responder's `hello`,
  the initiator's `authenticate` params. It is computed as the proof's own hash is (§4.5a). §4.6 step 1 gains *"and
  its `declarations` is the content hash of the `authenticate` it arrived with"*; §4.7's check of the responder's
  proof gains the same against `hello`. **§4.6's *"It signs no declaration"* is deleted:** the declarations
  (`protocols`, `hash_formats`, `key_types`, `skew_ms`, the sibling's `once_max_ms`) then cannot be altered on any
  binding, where today only C-1 protects them. **K-1 and K-2 change the same entity, so they are built as one change**
  and the handshake vectors are regenerated once (§10).
- **What `CLOSE` proves depends on the binding** (DRAFT 3). On a secure binding a received `CLOSE` was sent by the
  other end (C-2), so §4.0 *Close* (3) holds: each request outstanding there was **not admitted**. **On a binding that
  is not secure, anyone on the path can write a `CLOSE`, so it ends the direction and proves nothing more:** requests
  outstanding at it have an **unknown** outcome, as after `connection_broken`. A caller learns *not admitted* there
  only from a signed `503 session_closing` that names its request (the sibling's §3a). **That answer means what it says
  on every binding because a resend is a new request** (the sibling's §4.2a, DRAFT 3, keystone F108): a kept `503`
  names bytes no later presentation carries. *Without the first rule, a forged `CLOSE` tells a caller to resend
  something that already ran; without the second, a replayed `503` does.*
- **The core reads whether a binding is secure in exactly three places** (DRAFT 3): the sibling's §4.2a (a request on
  its author's session needs no `expires_at` only over a secure binding); `CLOSE` (above); and §1.12's rows P-2, P-3
  and P-5, which hold only over one. **No other core rule reads which binding a session runs, and a proposal that adds
  a fourth place says so and why** (design contract DC-3). *(DRAFT 4: keystone's attack looked for a fourth and found
  one candidate, the meaning of a kept `503`, F108. It is closed by a rule that holds on every binding, so it is not a
  fourth place. The emit-and-enforce trigger above reads the binding during the transition only, and is gone at the
  fold.)* **Two invariants keep the list closed, and a change that breaks either adds a place** (keystone, DRAFT 4):
  **no core value is a bearer secret** (`deliver_token` is bound to its grantee), so losing confidentiality never loses
  authority; and **a `connect` operation has no effect beyond its own session**.

## §4 The bindings

### §4.1 `ecs` — today's exchange, unchanged

The `0.8.3.26` §4.0 text from *"The flights"* through *"Keys"* moves **verbatim** into a companion document,
versioned on its own: `ENTITY-SECURE-CHANNEL-ECS.md`, in the core repository beside `ENTITY-CBOR-ENCODING.md` (Q-5).
So does *Transport messages*' protection: `T = len16 ‖ ciphertext`, the empty associated data, the nonce rule, and
encrypt-and-write in nonce order. The plaintext `type ‖ body` and its rules stay in core (§3).

- Offer, suites, `Noise_NNhfs_25519+MLKEM768_ChaChaPoly_SHA256`, lengths, `len16`, and the binding value `h`.
- **Largest `DATA` body: 65,518 bytes** (65,535, less the 16-byte tag and the type byte).
- **No byte changes.** A peer built to `0.8.3.26` is a conformant `ecs` peer.
- Its agility is unchanged: by suite name, inside its own offer.
- It is a secure binding: it satisfies C-0 to C-5 as `0.8.3.26` already argues.

### §4.2 `tls13` — TLS 1.3 as a channel binding

TLS 1.3 (RFC 8446) over an ordered byte stream, constrained as follows. Each constraint is there because the contract
needs it.

| constraint | why |
|---|---|
| The key exchange group is a hybrid post-quantum group (`X25519MLKEM768`); no classical-only group is offered. **After the handshake each end reads the negotiated group and ends the connection if it is not the hybrid group** (DRAFT 2, go CH-2) | C-1: P-2 claims confidentiality against a future quantum adversary. A classical group would be the downgrade target, as in `ecs`. **A configured preference is not a verified outcome**: a stack with a looser default policy would otherwise land a classical group silently |
| **0-RTT (early data) is refused** | C-2: TLS 1.3 early data is replayable by design (RFC 8446 §8). A binding that admitted it would hand back exactly the replay the session closed |
| Binding value = the TLS exporter for channel binding (RFC 9266): label `EXPORTER-Channel-Binding`, empty context, 32 bytes, computed exactly as RFC 8446 §7.5 defines it, **including the `Hash("")` context of its Derive-Secret step** | C-3. It is computed from the full handshake, so it covers the negotiation (C-4). **Two ends whose stacks compute it differently fail every handshake between them, while two peers on the same stack still agree with each other** (DRAFT 2, keystone F104: one stack built did exactly this). That is why §9's vector is cross-implementation |
| The certificate is never read for identity. A raw public key (RFC 7250) or a self-signed certificate is sufficient, and client certificates are not requested | §3: identity is layer A's. A certificate naming a host proves nothing about a `peer_id` |
| ALPN `entity-core/1` is required at both ends; absent or different ends the connection | So a TLS endpoint serving other protocols cannot be confused with this one |
| Each transport message (§4.0) is `len16 ‖ plaintext` in the TLS application data stream, `1 ≤ plaintext length ≤ 65,535`. **Largest `DATA` body: 65,534 bytes.** After sending and receiving `CLOSE`, a peer sends `close_notify`. **Truncation is decided by `CLOSE` alone** (§3, C-5) | C-5. `close_notify` is TLS's own housekeeping, and nothing in the session reads it |
| **A peer never completes a resumed handshake** (DRAFT 2, keystone F105). A client offers no PSK and keeps no ticket; a server accepts no PSK offered, so every connection is a full handshake. A server whose stack issues a ticket anyway is conformant: a ticket nobody can redeem is not resumption | Resumption saves one round trip, and layer A re-proves identity on every connection anyway. It costs a ticket store (state), a second handshake mode to test, and, as `psk_ke`, forward secrecy (C-1, P-5). DRAFT 1's *"no ticket is issued"* cannot be built on every stack: one stack examined sends a ticket whenever the client offers `psk_dhe_ke`. The rule is now stated as what a counterparty can observe |
| A receiver may lower the record size (RFC 8449, `record_size_limit`) | **It lowers the record buffer only** (DRAFT 1, keystone K-3): a receiver can decrypt and authenticate in small pieces. It does not lower the frame bound: a frame up to §4.10 (a)'s maximum is still assembled whole before it is decoded. A constrained receiver lowers that bound separately, by declaring a smaller §4.10 (a) maximum |

The frame stream (§1.6) is carried in `DATA` messages, exactly as over `ecs`. Layer A and everything above it run
unchanged. **No QUIC mapping is registered** (DRAFT 2). QUIC uses TLS 1.3's handshake but not its record layer, so
a QUIC mapping is its own binding document, and none has been built.

### §4.2a A TLS stack that does not expose the exporter (DRAFT 1, the operator's question)

**Why the binding value has to come from the key exchange.** Layer A's signature over the binding value is what
stops an attacker in the middle: one who completes a TLS connection with each peer separately and relays between them.
Each peer signs its own connection's value. The two connections' values differ, so neither signature verifies on the
other side. **That only works if the value is something the attacker cannot make equal on both of its connections,
which means it must be derived from that connection's key exchange.** The exporter is TLS's way of handing it out.

**Three ways around a missing exporter, and what each costs:**

1. **Each peer sends a random value inside TLS and both are signed.** **Does not work.** Values sent inside the
   connection are just data; the attacker relays them unchanged between its two connections, so both peers sign the
   same values and both signatures verify.
2. **The binding rides on the TLS certificate** (libp2p's TLS handshake does this). Each peer's identity key signs the
   public key of its TLS certificate, and TLS's own handshake signature (`CertificateVerify`) proves that key is in use
   on this connection. **It works, with no exporter.** It costs: certificates in both directions (the client
   certificate this binding does not request), a custom certificate check, the certificate becoming identity-bearing
   (the reverse of §4.2's *"never read"*).
   It also needs stack features, different ones from the exporter.
3. **Our own key exchange inside TLS.** It works, and it is `ecs` running inside TLS. Nothing is gained over `ecs`.

**Ruling: `tls13`'s binding value is the exporter, and only the exporter.**

- A stack without it does not implement `tls13`. Nobody is stranded: `ecs` is the floor (§5), and `tls13` is there to
  prove the seam, not to be universal.
- **A second method inside `tls13` would be an option two peers negotiate**, which is a downgrade surface and two
  handshakes to test under one name.
- **A stack "has the exporter" only if its output matches a second, independent stack's** (DRAFT 2, F104). A
  census counts measured output, never a documented API.
- **If keystone's stack census (K-4) shows the exporter widely missing, method 2 is registered as its own binding**
  (working name `tls13-cert`), named by the address like any other (§4.3), never negotiated against `tls13`.
  That is the seam doing its job: a different way to derive the binding value is a different binding.
- **A browser peer can do none of the three** (DRAFT 3, rust CH-R2): browser JavaScript exposes neither the exporter
  nor a client certificate. `tls13` and `tls13-cert` are both out of a browser's reach by structure, which is why
  the floor is `ecs` (§5).

### §4.3 How a connection names its binding

**By the address, never by in-band negotiation between bindings.**

- **The rule (Q-3, ruled DRAFT 2).** Core §3.13's `system/transport` gains `channel: {type_ref: "primitive/string",
  optional: true}`, the binding its addresses use: `"ecs"`, `"tls13"` or `"plain"`. **Absent means `ecs`**, the floor
  (go CH-5), so every bare `host:port` address in use today keeps its meaning. *(DRAFT 3: absent stays `ecs` and does
  not become `plain`. "Absent" is the case nobody chose, and giving up confidentiality is a choice, so it is made by
  writing the name.)* A dialer uses the binding its profile names. A textual form a
  tool accepts, such as `tls13://host:port`, is that tool's convention, not the protocol's.
- **`system/connection` records it:** `parameters.channel` names the binding (`"ecs"`, `"tls13"`, `"plain"`), and
  `parameters.suite` is the binding's own suite or cipher suite (keystone). **`parameters.channel` is required on
  every record of a session, `ecs` included** (DRAFT 3, py CH-PY-3), **and a record of an attachment that runs no
  session (core §3.13, such as `http-poll`) carries none**, since it has no binding to name (DRAFT 6, rust A-R15-1). `system/transport` is a dialer's profile, where a default is
  safe; `system/connection` is a record of what happened, where a default would make *"ran on `ecs`"* and *"the peer
  did not write the field"* the same observable.
- **No bytes are exchanged to choose a binding.** That leaves no in-band step a party on the path could alter to pick
  the weaker one. A downgrade would need a forged address, and addresses are signed or entered by the operator.
- **Within one binding**, its own agility applies: `ecs` by suite name, `tls13` by group within the contract's
  constraint.
- **An address serves the binding it names** (DRAFT 4, keystone F116). A dialer speaks only the binding an address
  names, so an `ecs` flight sent to a `tls13` or `plain` address is the dialer's error, and no answer to it is a
  conformance fact. A listener MAY serve several bindings on one port, told apart by their first bytes (§4.4), and is
  not required to. **The floor is per peer:** a peer that publishes any address publishes at least one whose binding
  is `ecs` (§5). *Why per peer and not per address:* the floor exists so that two conformant peers can always reach
  each other, and one `ecs` address does that. Per address would put a byte-reading step in front of every TLS stack
  and rule out ending TLS in a separate process, which is the ordinary deployment (§4.4, outer TLS).
- **Where a dialer reads `channel`** (DRAFT 4, go A-80). Core §3.13's `system/transport` is the core home and §4.3 is
  the rule's only statement. **`EXTENSION-NETWORK`'s live profiles that carry a dial address (`tcp`, `websocket`,
  `quic`) gain the same optional `channel`, by reference to core §4.3, absent meaning `ecs`**, because those are the
  profiles a dialer reads. A binding has to be named wherever an address is published, or every address published there
  means `ecs`. go's field on the `tcp` profile is that field. `webrtc` carries no address and is not changed.

### §4.4 `plain` — the session with no channel protection (DRAFT 3)

**DRAFT 2's §4.4 (*"No plaintext binding"*) is withdrawn.** Its first reason was *"No channel without C-1 is
conformant. A sentence that lets one exist will be used for more than the local socket it was written for."* That
was right while response integrity, declaration integrity and replay rested on C-1, because a deployment that turned
C-1 off lost all three without being told. DRAFT 3 and its sibling move all three into the objects. **What a
deployment gives up by choosing `plain` is now confidentiality and replay within a request's signed lifetime, written
beside the binding (below), and nothing else.** How a deployment uses it, for debugging, behind a tunnel it trusts
for confidentiality, or on a constrained device, is the deployment's business (the operator, 2026-10-15).

**The bytes.**

```
initiator:  "ECP" 0x01 ‖ r_i          r_i = 32 random bytes
responder:  0x00 ‖ r_r                r_r = 32 random bytes
            (a responder that does not accept plain closes with no byte)
binding value = SHA-256("entity-core-plain/1" ‖ r_i ‖ r_r)
then:       T = len16 ‖ type ‖ body   ; 1 ≤ len ≤ 65,535; type and body as §4.0 Transport messages
```

- **Largest `DATA` body: 65,534 bytes**, as `tls13`'s.
- **The binding value is C-0 and not C-3.** Each end's random value makes the other's proof fresh, so no recorded
  proof is ever valid on a later connection. It is not exclusive: a party on the path who relays both halves
  unchanged leaves both proofs valid. **That party gains a seat on the connection and no identity.** Either end is
  still the peer it proved to be.
- **Responder-first, `authenticate`, `renew`, the drain and every §4.10 bound run unchanged.** `plain`'s exchange costs
  one round trip and 69 bytes before establishment.
- **The first bytes differ from every other binding's** (`"ECS"`, a TLS `ClientHello`, `"ECP"`), so a listener that
  serves several bindings tells them apart within **the first three bytes** (`0x16` is TLS; `"ECS"` and `"ECP"` differ
  at the third; DRAFT 4, keystone F112), and an `ecs` responder refuses `"ECP"` as a stream that is not its protocol.
  A responder checks each byte as it arrives and closes at the first that fits no binding it serves; it does not
  wait for a whole opening first (keystone's spike held a stray HTTP line open until its deadline by doing so).
- **Known-answer vector** (DRAFT 4, computed at keystone and go): SHA-256(`"entity-core-plain/1"` ‖ `00`×32 ‖
  `01`×32) = `917fd699dcdbc1a6859d60c57d76af31237ff191ecf8a9603929992367b323b5`.

**The rules that make it a choice and never an accident `[MUST]`:**

1. **Named, never negotiated.** A dialer speaks `plain` only to an address whose `channel` is `"plain"` (§4.3).
2. **Never a fallback.** A dialer whose `ecs` or `tls13` connection fails never redials with `plain`.
3. **Accepted only by configuration.** A responder accepts `"ECP"` only if its operator enabled `plain`; otherwise it
   closes with no byte. Publishing a `plain` address is that responder's consent; dialing it is the dialer's.
4. **Recorded.** Both ends' proofs carry `channel: "plain"` (K-1), and `system/connection.parameters.channel` records it.
5. **The sibling with it** (DRAFT 4, keystone on go A-82). A peer that offers or dials `plain` signs every response
   and verifies every response it receives (the sibling's §3a), requires `expires_at` on every authored request (its
   §4.2a), and refuses a proof without `channel` and `declarations`, **from its first build.** `plain` without them is
   the binding this section's table does not describe: a session whose responses and replay bound rest on nothing.
   No transition applies, because nobody built `plain` before these rules.
6. **A trustworthy clock at both ends** (DRAFT 4, keystone F109). Every authored request on `plain` is unprotected
   (the sibling's §4.2a), so it carries `expires_at`, and a peer that cannot judge one serves none of them. A constrained
   device uses `plain` only if it keeps time. `plain` itself stores nothing.

**What `plain` keeps, loses, and how each is bounded** (with the sibling's DRAFT 2 folded):

| | over `plain` | why |
|---|---|---|
| identity of each end (P-1) | **kept** | the proofs are signed and fresh (C-0) |
| declarations (P-4) | **kept** | K-2: the proof covers them |
| authority, capabilities, `audience` (P-6, P-7) | **kept** | inside the signed request |
| responses (P-8) | **kept** | the sibling's §3a: signed, naming `request` |
| confidentiality (P-2, P-5) | **lost** | content sealed with `EXTENSION-ENCRYPTION` stays confidential; paths, operations and identities are visible |
| replay | **bounded** | every authored request on `plain` is unprotected (the sibling's §4.2a), so it carries `expires_at` and can be presented again only at its audience until then; `once` makes it at most once |
| `CLOSE` | proves only the end of the direction | outstanding requests are outcome-unknown (§3) |
| availability | as on any binding | a party on the path can always drop, delay or cut a connection; a secure channel does not prevent that either |
| injected `connect` operations | harmless | unauthored and carry no authority: an injected `renew` delivers a grant naming its grantee, usable only with that grantee's key |

**`plain` inside an outer TLS** (DRAFT 4, keystone F115, from the operator). The ordinary deployment of `plain` is
inside a TLS connection that something else provides: `wss://`, or a TLS-terminating proxy. That is layer T, not a
binding, and it needs none. What each layer gives:

- **The outer TLS gives confidentiality on its hop, as far as whoever terminates it.** A CDN or a reverse proxy reads
  the plaintext. No core property rests on the outer TLS, and nothing in the session reads it.
- **The protocol gives everything else, end to end:** each end's identity, the declarations, authority, responses,
  and replay bounded by `expires_at`.
- **The session proof is bound to the `plain` opening (`r_i`, `r_r`), not to the TLS connection.** So the TLS
  terminator stands exactly where a party on the path stands for bare `plain`. It can present a request again within
  its `expires_at`, drop and delay, and read what is not sealed; it can do nothing the table above does not list.
- **Why the protocol has a binding layer at all, when TLS exists.** TLS secures one hop between hosts named by DNS.
  This protocol's parties are keys, and a request often crosses more than one hop: a relay, an inbox, a store, a
  file. Everything but confidentiality is therefore in the objects, end to end, where no hop's TLS can reach. What a
  binding adds is a session proof tied to the connection it was made on (channel binding, §2). `ecs` and `tls13` tie
  it to a key exchange, so nobody between the ends can replay or inject; `plain` in TLS trusts the terminator with
  that. **Nothing here argues for dropping either.**

**Why `plain` is worth registering:** it is the binding every seat can build in a day, and with `ecs` and `tls13` it
makes **three** bindings on which the same layer A and S checks must pass (§9). rust and py have both declined
`tls13`, so without `plain` the claim that the channel is a slot rests on go and keystone alone. It replaces every
seat's temporary plaintext mode with a conformant one (rust CH-R5, go's `--temporary-plaintext`: superseded).

## §5 What is mandatory — FOR THE OPERATOR

Two conformant peers must share one binding, or they cannot talk. So the floor names exactly one binding that every
peer offers. What the reference implementations and keystone carry is a separate question.

| | `ecs` | `tls13` |
|---|---|---|
| **Reachable from a browser** | **yes**, over WebSocket | **no**. Browser JavaScript can open `wss://`, but it cannot read the TLS exporter, so it cannot sign the binding value. A browser peer's channel to a server is `ecs` inside the browser's TLS. |
| Built today | go and keystone's M1 (5 peers) | none |
| Independent implementations available | narrow. 4 of keystone's 5 M1 peers take it from one C library. About 25 of the other 41 would too, and one is likely infeasible (keystone's review §3) | *to verify.* TLS 1.3 with the hybrid group ships in major stacks (Go's standard library, rustls, OpenSSL 3.5, BoringSSL). How many of the cohort's languages reach one natively is unmeasured |
| Published analysis of the composition | **none** for `NNhfs` plus signatures over `h` | TLS 1.3 is extensively analysed, its hybrid groups less so. Exporter-based channel binding is standard (RFC 9266) |
| Constrained devices | small: a fixed suite and about 2.4 KB on the wire per handshake | heavier stacks. The record size can be lowered |
| Moving parts the peer must reject | small | certificates (even unused), extensions, early data, resumption: each is a constraint to test |

**Ruled by the operator (2026-10-13):** `ecs` is the floor's one mandatory binding, and `tls13` is registered. (It
was DRAFT 0's recommendation, and keystone agreed.)

- **Why `ecs` for the floor.** **It is the only secure binding a browser peer can complete**, it is smaller, and it is
  built. *(DRAFT 4, after F115: a browser can also complete `plain` over `wss://`, but `plain` is not secure, so it
  cannot be the floor; the floor promises P-2, P-3 and P-5 to every pair of peers.)*
- **`plain` is not the floor and is not mandatory** (DRAFT 3). Two peers that share nothing else always share `ecs`.
  `plain` is registered for whoever chooses it, and every seat can build it cheaply (§4.4).
- **A peer that offers `plain` and not `ecs` is not floor-conformant, and the core names no class for it** (DRAFT 4,
  keystone `-15-a` §5). It interoperates with every peer that offers `plain`, and with no peer that offers only the
  floor. A conformance class is a promise to a stranger about whom a peer can reach, and a second class would be a
  second island. A test harness that runs such peers labels them itself.
- **The two reference seats, go and keystone, implement both.** The contract (§3) is validated only when **the same
  layer A and S checks pass over two bindings**. One binding cannot show that nothing above it depends on its
  details. This is the "one oracle cannot measure itself" principle applied to a layer.
- **This is also the operator's proposal** (*"maybe we do both just to prove that the design is right"*).
- **What "carries both" means** (DRAFT 1, keystone K-4; DRAFT 2, CH-K2): go, and `tls13` on **two** of keystone's
  M1 peers, with layer A and S checks run over both bindings (§9). **The `tls13` peers prove the seam only if their
  TLS stacks differ from each other and from go's.** Two peers on one stack prove that stack. F104 is the case:
  two peers on one stack agreed with each other, and disagreed with every other stack.
- **Measured (DRAFT 2):** keystone built `tls13` on its `go` peer (Go `crypto/tls`) and its `haskell` peer (the
  Haskell `tls` package), on a spike branch. The same layer A and S code runs over both bindings, and the two stacks
  interoperate 8 of 8, once one stack's exporter defect (F104) is corrected. Cost: about 1,100 lines with tests on
  one peer, and a dependency raise on the other.
- **Before `tls13` is called cheap for anyone else**, keystone measures stacks across its 46 languages (CH-K3), as it
  did for `ecs`, on seven properties: the RFC 9266 exporter's **output**; the hybrid group; reading the negotiated
  group; no early data; no resumption; the certificate ignored or raw public keys; truncation reporting. A cell
  reads *unknown* until a probe has run it. The desk study already finds the exporter missing from several common
  stacks.

## §6 Every other home the change touches

| home | change |
|---|---|
| core §1.6 | *"the content of the session's `DATA` messages"* → *"carried by the secure channel (§4.0)"*. The WebSocket sentence moves to the `ecs` document |
| core §1.12 (DRAFT 3) | P-2, P-3 and P-5 are stated as holding **over a secure binding**. P-4's mechanism becomes §4.6 (K-2) for the declarations and C-4 for the binding's own negotiation. P-1 and P-6 to P-11 cite no binding (P-7, P-8, P-11 per the sibling). *Not provided* gains: *"confidentiality, and replay protection beyond `expires_at`, over a binding that is not secure (§4.4)"* |
| core §1.12 | The mechanism column cites §4.0's contract (C-0 to C-5), not one binding. *"MUST NOT rely on TLS, a VPN or a trusted network for any row"* → *"**no row rests on a channel's own authentication of identity, nor on a property of the network.** A registered binding (§4.0a) provides C-1 to C-5, and §4.6 alone authenticates peers"*. *Assumptions*: *"P-2 holds if either X25519 or ML-KEM-768 holds"* moves to each binding |
| core §3.13 `system/transport` | `protocol`'s comment drops `"udp"`; no registered binding runs over a datagram transport. `channel` is added, absent meaning `ecs` (§4.3) |
| core §4.0 | Becomes §3's contract plus §4.0a, the binding registry: `ecs`, `tls13` and `plain` (DRAFT 3), each pointing at its document (`plain`'s is §4.4's text, in the same companion as `ecs` or its own; settled at the fold). *Transport messages* (the plaintext `type ‖ body` and its rules) and *Close* stay, with §3's rule on what `CLOSE` proves; the `ecs` protection of a message moves (§4.1). The configuration-only outlet is deleted. *"Nothing crosses it in the clear … There is no plaintext mode"* is replaced by §3's opening paragraph |
| core §4.1, §4.6, §4.7 | `M2` → *"the channel is established"*; `h` → *"the binding value"* (§3). **§4.6 (DRAFT 3):** K-2's step-1 clause; *"It signs no declaration … the only bytes sent before the keys, the offer, are in `h`"* is deleted; *"A proof is valid only received under its own session's keys"* → *"…only on the connection whose binding value it signs"*. **§3.8:** `session-proof` gains `channel` and `declarations` |
| core §4.10 (e)–(h) | (g)'s bound **counts every byte of the session's input stream from its first byte, the channel's own handshake included** (DRAFT 2, keystone F106; DRAFT 3, rust CH-R3: *"the session's input"*, not *"the socket"*, which does not exist on a WebSocket or a WebRTC data channel). The two spike peers counted two ways: one from the first byte, one from the frame stream. Counted from the first byte, the bound means the same thing to a responder under every binding. 64 KiB covers both registered handshakes. DRAFT 1's row (*"counts bytes after the channel is established"*) is withdrawn |
| core §3.13 `system/connection` | `parameters` comment: `channel` names the binding and is required (DRAFT 3); `suite` is the binding's own (§4.3) |
| core §6.11 (a′) | *"each transport message is encrypt-and-write, under one lock, in nonce order"* → *"each write to the channel is atomic and in the channel's order"* |
| core §9 | The floor row names `ecs`; a row for `tls13`, *if implemented* |
| `EXTENSION-NETWORK` §6.5.2c | Live `http`, today an unprotected POST of a bare envelope, has no conformant definition at `0.8.3.26`. **This proposal does not define it.** A POST per request is not a channel. What it can carry is ruled by the sibling proposal (a request verified on its own), and over HTTPS it is protected hop by hop |
| `EXTENSION-NETWORK` `nonce_required` (Proposal B, B-7) | → *requires a session*. Renamed here, because this proposal owns the vocabulary |
| `EXTENSION-NETWORK` §6.5.2, §6.5.2a, §6.5.2b (DRAFT 4, go A-80) | the `quic`, `tcp` and `websocket` profiles gain `channel: optional string`, `ecs` when absent, defined by core §4.3. The `websocket` profile's text says that `plain` over `wss://` is `plain` with an outer TLS (§4.4), and `ecs` over `wss://` is the browser's floor |
| `EXTENSION-ENCRYPTION` §7.1, §13.3, §20; `ROADMAP-EXTENSIONS` | *"`EXTENSION-ENCRYPTED-SESSION` (planned)"* is retired. Channel security is core §4.0 and its bindings. ENCRYPTION is the statement's own protection (peer mode, sealed) |
| `DESIGN-REGISTER` SE-1, SE-3, SE-13 | **SE-1 narrows (DRAFT 3):** every connection runs over a registered binding, named and never negotiated; the core's guarantees hold on every one. SE-3's *"one transport class"* becomes *"each binding declares its transport; both registered bindings require an ordered byte stream"*. SE-13: *"by name, never by fallback"* holds at both levels, binding (by address) and within a binding (by suite or group) |

## §7 What does not change

- **The `ecs` bytes** (offer, flights, suite, lengths, transport messages). rust and py build them exactly as
  `0.8.3.26` specifies.
- `authenticate` steps 0–3. The `session-proof` entity is unchanged except for `channel` and `declarations` (K-1, K-2, §3).
- Every property row P-1 to P-10, over a secure binding. Over `plain`, §4.4's table.
- **The identity's `key_type` and the `content_hash_format` agility. No binding touches either.**
- The session's declarations, its negotiation, its grants, its close semantics, and its bounds.

## §8 Open questions

- **Q-1 (operator). Ruled 2026-10-13:** `ecs` is the floor; go and keystone carry both (§5).
- **Q-2. Ruled DRAFT 2: the outlet is deleted** (§4.4).
- **Q-3. Ruled DRAFT 2: core §3.13's `system/transport.channel`, absent meaning `ecs`** (§4.3). Core is where a
  dialer reads its profile, and a core-only peer must know the binding before the first byte.
- **Q-4. Closed DRAFT 2: not required.** No row depends on the certificate's key, and §4.2 already says nothing
  reads it. A binding rule that no row needs is a constraint to test with nothing to protect.
- **Q-5. Ruled DRAFT 2:** `ENTITY-SECURE-CHANNEL-ECS.md`, in the core repository. Every core peer must speak it, as
  it must speak `ENTITY-CBOR-ENCODING.md`. **Amended DRAFT 7 (the operator):** one document per binding, in their own
  directory, `specs/channels/`: `ENTITY-CHANNEL-ECS.md`, `ENTITY-CHANNEL-TLS13.md`, `ENTITY-CHANNEL-PLAIN.md`. `plain`
  is its own document, not a section of `ecs`'s, because a reader choosing a binding reads one document. The prefix
  drops *secure* because `plain` is not. **The directory is `channels`, not `transports`:** a transport is layer T
  (§1), the byte stream a binding runs over, and every document here is layer C. Core §4.0a names each, says in a
  line what it provides, and sends the reader to it.

## §9 What a check set must drive

- **Layer A and S over each binding.** The same checks: responder first, `authenticate` steps 0–3, the refusal order,
  close and drain. Passing on one binding and failing on the other localizes a contract violation to the binding.
- **On every binding:**
  - a session proof with no `channel` (over `plain` from the first build; over a secure binding from the fold, §3), or
    naming another binding → the proof fails (§3);
  - **(K-2)** a `hello` or `authenticate` altered after its proof was made (the proof's `declarations` names
    another hash) → the proof fails;
  - **(rust CH-R4)** a peer sends `CLOSE` with a request of its own outstanding, and the response arrives afterwards
    → it is delivered to the caller, not discarded;
  - **(py CH-PY-4)** a frame larger than the binding's largest body crosses intact; **the row asserts the frame, never
    where the messages split**, because the same frame splits differently on each binding;
  - **a transport ended after the binding's own close but before a received `CLOSE` → truncated, `connection_broken`**
    (C-5);
  - more than 64 KiB received before establishment, the binding's handshake counted → close with no byte (§4.10 (g)).
    **What the row asserts (py CH-PY-5):** no frame arrived and the direction ended. It cannot tell which bound
    fired, and it does not try; a harness that also scores a crash as a pass is ruled out by asserting both.
- **`tls13` specific:**
  - early data offered → refused;
  - a PSK offered → a full handshake, never a resumed one;
  - a responder that completes with a classical-only group → the initiator ends the connection (the negotiated
    group is read, not assumed);
  - ALPN absent or different → no channel;
  - a certificate naming a different identity than the session proof → the proof decides;
  - **the exporter vector:** given fixed handshake inputs, the binding value and the signed session proof,
    byte-exact. **It is produced by two independent TLS stacks that agree on it** (F104). A vector from one stack
    certifies that stack. **The fixed inputs are what each random draw produced, never a seed** (DRAFT 5): a seed
    means something only to one stack's generator. The vector records the initiator's client random, session id,
    X25519 scalar and ML-KEM-768 seed; the responder's key share and ML-KEM ciphertext as they crossed the wire; the
    hybrid shared secret, both key logs, the transcript hash and every record. A responder's private draws cannot be
    injected through common stack APIs, so **a third stack is checked from the initiator's side**, and a stack checked
    only as a responder is checked by its interop with one that was. **A stack whose exporter disagrees with the
    vector is not a `tls13` stack for this binding until it is corrected.**
- **`ecs`:** unchanged from the `0.8.3.26` vectors keystone and go agreed, apart from K-1's `channel` and K-2's
  `declarations` in the signed proof.
- **`ecs` in a browser (rust CH-R1)**: the floor is justified as the binding a browser peer can complete, and no other
  row drives that. **Owner: rust**, which has the wasm target in its gate and offered.
- **`plain` specific (DRAFT 3):**
  - `"ECP"` at a responder that has not enabled `plain` → close with no byte;
  - an `ecs` dialer whose connection fails never redials `plain`;
  - a responder proof replayed from an earlier `plain` connection → the initiator's check fails (C-0);
  - the sibling's rows over `plain`: an authored request with no `expires_at` → `400`; a response altered in transit
    → discarded; a forged `CLOSE` → outstanding requests end outcome-unknown, never *not admitted*.
- **(DRAFT 4)** the `plain` binding value's known-answer vector (§4.4), computed at two seats;
- **(DRAFT 4, F116)** a check that sends a binding's opening bytes sends them only to an address naming that binding.
  An `ecs` row run against a `tls13` or `plain` address measures the harness, not the peer;
- **(DRAFT 4)** a responder that serves `plain` closes an HTTP request line, and any other foreign opening, at the
  first byte that fits no binding it serves, with no byte sent.
- **Three bindings, one set of layer A and S checks.** Passing on `ecs` and `plain` and failing on `tls13`, or any
  other split, localizes the fault to a binding.

## §10 The order of the build, and when it folds (DRAFT 3)

1. **K-1 and K-2 together, first, on `ecs`** (keystone CH-K1; K-2 added DRAFT 3). They are the only change to
   `ecs`'s signed bytes, and both change the one proof entity. go's oracle carries them, then go and M1 build them,
   and the handshake vectors are regenerated **once**. **Emit first, enforce second** (py CH-PY-1): every seat sends
   both fields as soon as it builds them; refusing a proof that lacks them is on from the first build over `plain`,
   and from the fold over a secure binding (§3, DRAFT 4).
2. **`tls13` at go's reference peer,** and keystone's two `tls13` peers move from the spike to their main line.
3. **Interop across seats:** go's reference peer and keystone's non-Go `tls13` peer, both directions, layer A and S
   checks over both bindings.
4. **The census (CH-K3), measured,** with each stack's exporter output checked against a second stack.
5. **rust and py** build K-1 and K-2 when they reach the session. `tls13` is theirs only if they choose it: the floor
   is `ecs`.
6. **`plain` (DRAFT 3), keystone first.** Keystone builds it on live peers with the sibling's DRAFT 2 and runs the same
   layer A and S checks over `ecs` and `plain`. go builds it after splitting `core/session` into layer S and a binding
   (which `tls13` needs anyway), and then deletes `--temporary-plaintext`. rust and py MAY build it; it is a day's work
   at either, and py's `SessionStream` already takes any binding.

**DRAFT 7: the conditions hold.** Steps 1 and 3 are measured at go and keystone; step 2 is on keystone's main line
for both its `tls13` peers. The Haskell peer's main line builds the `tls` package as released, whose exporter is
F104's defect, so its cross-library pairs fail closed until that peer carries the one-line correction or the package
is fixed upstream. That is §9's last sentence applied, *a stack that disagrees with the vector is not a `tls13` stack*,
and not a gap in the binding: the corrected stack interoperated with Go's in every cell, and the vector is
cross-implementation. **It folds when 1 to 3 hold and §9's exporter vector is cross-implementation.** *(DRAFT 5: the vector condition is
met; step 2's second half is what remains.)* The census decides whether
`tls13-cert` (§4.2a) is registered as well. It does not hold the fold. **`plain` is registered at that fold only if
the sibling's DRAFT 2 folds with it, and step 6's checks pass at two seats; otherwise it waits for both** (§4.4).

## Cell disclosure

**Read from:** `entity-core-keystone` `8378fafe` `2026-10-16`, `tools/scope-cell-table.py` (L1 `check_permission`, L2
`check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

**No cell:** the channel contract, the binding registry, the three bindings and K-1/K-2's proof fields are below
peer authentication; no grant dimension, matching function or frame changes.

## Amendment log

- **Amendment 1, DRAFT 1, 2026-10-17 (folded 2026-10-18 as `ENTITY-CORE-PROTOCOL` `0.8.3.29`, at the amendment's DRAFT 4).** In `PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF`: the binding documents' slips (F133, F140 f–i) and two open choices (D-3 early data, D-4 receive-boundary order).

- **DRAFT 7, 2026-10-16.** Q-5 amended: three binding documents under `specs/channels/`. §10's conditions read as
  met, with F104's main-line gap stated as a stack defect. Folds with the sibling's DRAFT 8 and proposal B.

- **DRAFT 6, 2026-10-16.** rust A-R15-1: `parameters.channel` is required of a record of a session, and absent from a
  record of an attachment that runs none (§4.3). py: §10 step 1's conditional on K-1 alone is deleted; every seat
  built K-1 and K-2 together.

- **DRAFT 5, 2026-10-15.** From keystone's vector
  (`ROUTING-2026-10-15-c-entity-system-architecture-entity-core-go-k-27-1-is-clean-the-tls13-vector-exists-and-two-stacks-agree-and-f108-on-the-wire-needs-a-drain`
  §2): **§9's vector condition is met.** The row says its fixed inputs are the recorded draws, not a seed; that a third
  stack is checked from the initiator's side; and that a stack disagreeing with the vector is not a `tls13` stack.
  Building it found two Go-stack facts every Go initiator needs (`crypto/ecdh` draws an extra byte at random, and the
  ClientHello's suite order depends on AES hardware); they are the vector's README, not this text.

- **DRAFT 4, 2026-10-15.** From keystone's attack and spike (keystone
  `ROUTING-2026-10-15-a-entity-system-architecture-plain-holds-but-a-signed-answer-is-not-bound-to-the-presentation-it-answers`,
  `ROUTING-2026-10-15-b-entity-system-architecture-entity-core-go-go-and-keystone-agree-on-every-draft-row-over-three-bindings-and-what-is-left-is-yours`)
  and go's builds (go `ROUTING-2026-10-15-b-entity-system-architecture-entity-core-keystone-c-10-k-1-and-k-2-are-built-the-multi-peer-suite-is-in-the-gate-and-three-of-the-nine-were-the-validator`,
  go `ROUTING-2026-10-15-d-entity-system-architecture-entity-core-keystone-plain-and-tls13-are-built-the-gate-runs-the-suite-over-three-bindings`,
  go `ROUTING-2026-10-15-e-entity-system-architecture-entity-core-keystone-the-carried-request-draft-is-built-at-go-on-every-binding-and-pass-7-is-clean`):
  - **The emit-and-enforce trigger is named** (go A-79): from the first build over `plain`, from the fold over a
    secure binding. One trigger for K-1, K-2 and the sibling's §3a.
  - **What a `503` proves holds on every binding** once a resend is a new request (the sibling's F108). The three-place
    rule stands; the two invariants that keep it closed are written down.
  - **F116: the floor is per peer.** An address serves the binding it names; a peer publishes at least one `ecs`
    address. A check sends a binding's bytes only to an address that names it.
  - **A-80:** `channel` on `EXTENSION-NETWORK`'s live profiles that carry an address.
  - **§4.4:** the third byte (F112), checked byte by byte; the known-answer vector, at two seats; rule 5, a `plain`
    peer carries the sibling from its first build; rule 6, a clock (F109); `plain` inside an outer TLS (F115).
  - **§5:** the floor is the only *secure* binding a browser completes; a `plain`-only peer is not floor-conformant
    and the core names no class for it.

- **DRAFT 3, 2026-10-15.** The operator's rule: the protocol is secure on any channel; a secure channel adds to it.
  go's analysis (`ROUTING-2026-10-15-a-entity-system-architecture-the-session-differential-is-measured-a-plaintext-binding-is-the-operator-s-question-and-twelve-channel-findings`
  §2–§3, and its review doc) found three guarantees resting on the channel: response integrity, declaration
  integrity and live-request replay. The sibling's DRAFT 2 takes the first and third; this draft takes the second.
  - **§3 splits the contract:** every binding provides C-0 (a fresh binding value) and C-5; a secure binding adds
    C-1 to C-4. The core reads *secure* in exactly three places.
  - **K-2:** the session proof covers the declarations. §4.6's *"signs no declaration"* is deleted.
  - **What `CLOSE` proves** on a binding that is not secure: the end of a direction, nothing more. (Found at arch
    while drafting: a forged `CLOSE` would otherwise make a caller resend something that already ran.)
  - **§4.4: `plain` is registered**, replacing DRAFT 2's deletion of every plaintext form. The deleted outlet stays
    deleted: it dropped C-1 by configuration while the guarantees still rested on C-1.
  - Taken from rust (rust `ROUTING-2026-10-14-a-entity-core-go-entity-system-architecture-revision-14-is-closed-and-revision-15s-two-rulings-are-built-the-ml-kem-choice-is-made-and-six-findings-on-channel-draft-2` §5):
    CH-R1 (a browser `ecs` row, rust owns it), CH-R2 (§4.2a: a browser can do none of the three), CH-R3 (§4.10 (g)
    counts the session's input, not the socket), CH-R4 (a response after our own `CLOSE` is delivered). CH-R5 is
    superseded by `plain`. CH-R6 is not proposal text; rust and py have both pinned it.
  - Taken from py (py `ROUTING-2026-10-14-b-entity-core-go-channel-draft-2-reviewed-at-py-six-findings-and-the-build-order-splits-k-1-in-a-way-no-seat-can-follow-whole`):
    CH-PY-1 (emit, then enforce), CH-PY-2 (a binding declares §4.10 (f)–(g) only), CH-PY-3 (`parameters.channel`
    required), CH-PY-4 (a frame MAY span transport messages, and the split is never vector material), CH-PY-5 (what a
    close-with-no-byte row asserts). CH-PY-6 was go's harness, fixed at go.

- **DRAFT 2, 2026-10-14.** go's and keystone's reviews, and keystone's spike (`tls13` on two stacks):
  - **The close moves into core** (go CH-1, confirmed by the spike). The authenticated end is the core's `CLOSE` on
    every binding. C-5 becomes *whole transport messages*, and C-2 drops *detected truncation*, which the core's
    `CLOSE` now supplies.
  - The negotiated group is verified after the handshake (go CH-2).
  - The exporter is computed per RFC 8446 §7.5, and the vector is cross-implementation (keystone F104).
  - Resumption is stated as what a counterparty observes (keystone F105).
  - §4.10 (g) counts from the first transport byte (keystone F106).
  - Each binding declares its largest `DATA` body. A proof without `channel` fails. `system/connection` names the
    binding (keystone).
  - The `tls13` peers must be on different stacks (keystone CH-K2), and the census measures seven properties
    (CH-K3).
  - Q-2 to Q-5 ruled or closed. QUIC's one-line claim is withdrawn: nothing tested it.
  - §10: the build order and the fold condition, with K-1 first and alone (keystone CH-K1).

- **DRAFT 1, 2026-10-13.** Q-1 ruled by the operator. Keystone's review: K-1 (`channel` in `session-proof`), K-2
  (resumption refused), K-3 (`record_size_limit` lowers records, not frames), K-4 (what "carries both" means, and the
  stack census before `tls13` is called cheap). §4.2a answers the operator's question about a stack with no exporter.
