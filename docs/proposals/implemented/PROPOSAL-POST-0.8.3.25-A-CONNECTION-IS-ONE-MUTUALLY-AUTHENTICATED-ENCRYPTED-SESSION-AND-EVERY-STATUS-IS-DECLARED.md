# PROPOSAL — post-`0.8.3.25`: a connection is one mutually authenticated, encrypted session, and every status is declared

**Proposes:** the core proposal after `0.8.3.25`. A security audit of connection establishment found that the
protocol authenticates **requests** and never **connections**: the responder is never authenticated, responses are
never authenticated, a signed request carries no freshness and names no receiver, and nothing is confidential. The fix
is the one every established secure-channel protocol converges on: authenticate the session once, in both directions,
bound to a key exchange, and protect every byte under the session's keys. A request then arrives only on its author's
own session, so it cannot be replayed or redirected, and it names the peer it is for. The same audit found three
defects in capability validity that fail open — revocation that never reached a delegated link, a delegate choosing
its own lifetime, an unknown restriction ignored — and two small wire ambiguities (the status set, varint minimality).

**Status:** **FOLDED 2026-10-13 as `ENTITY-CORE-PROTOCOL` `0.8.3.26` + `ENTITY-CBOR-ENCODING` 1.13 + `ENTITY-NATIVE-TYPE-SYSTEM` 4.7, at revision 15.** Further findings go to
`PROPOSAL-POST-0.8.3.25-B-WHAT-THE-SESSION-FOLD-LEFT-OPEN`, not to a revision of this one. A token grants what it grants and is used by presenting it, so
nothing a peer creates because a caller asked grants more, or lives longer, than the caller's token (S-15), and no
handler receives authority it did not declare. Nothing in this proposal records requests or depends on a clock beyond a
capability's own validity interval. This file's history is its git log; it carries no revision narrative.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.4, §1.6, §2.10, §3.2, §3.3, §3.5, §3.6, §3.8, §3.13, §4.1, §4.2, §4.4, §4.5,
§4.5a, §4.6, §4.7, §4.10, §4.11, §5.1, §5.2, §5.2a, §5.5, §5.6, §5.7, §6.2, §6.3, §6.5, §6.7, §6.11, §6.12, §6.13, §7.3,
§7.4, §8.3, §9.1, §9.3 · `ENTITY-CBOR-ENCODING.md` §9.2.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier (`entity-core-{go,rust,py}`), keystone's generated tier, the check-set owners,
`entity-core-formalization`, and the application and SDK tiers (`entity-browser-rust`, `entity-workbench-go`), whose
peers run every transport this replaces.
**Companion, folded with this** (`entity-system-architecture`):
`PROPOSAL-A-RELAYED-REQUEST-IS-DELIVERED-TO-AN-INBOX-AND-ADMITTED-ONCE` — S-12 refuses `EXTENSION-RELAY`'s landed
terminal hop, so RELAY and INBOX change in the same fold.
**Not part of this fold:** the extension drafts written against revisions 1–4. None is assumed by any item here;
each is re-read on its own (`PROPOSAL-POST-0.8.3.25-B-WHAT-THE-SESSION-FOLD-LEFT-OPEN`).
**Term:** verifier rule — a rule that decides what a verifier accepts and causes no write (§0.2)
**Term:** root peer — the peer a chain is rooted at; the only place its markers are read (landed §5.1)
**Term:** request view — landed `ctx`: the store plus what the request's `included` carries, for that dispatch only
**Term:** session carries — §4.2a's verb phrase; not a term
**Term:** responder first — from S-2's title; not a term
**Term:** caller token — the capability a caller presented (landed §6.2 `request`); not a term
**Term:** because caller — from "because a caller asked", S-15's verb phrase; not a term

---

## §0 What the audit found, the items, and the test every item passes

### §0.1 The protocol today

| property | today | where |
|---|---|---|
| Initiator proves its key to the responder | **yes** — nonce echo, proof of possession, identity binding | §4.6 |
| Responder proves its key to the initiator | **no** — leg 3 is optional and no peer sends it | §4.1, §4.5 |
| The authenticate response is bound to this connection | **no** — replaying one observed response impersonates the responder | §4.4, §4.5 |
| The negotiation is protected | **no** — *"a party on the path can rewrite either hello's lists undetected"* | §4.5 |
| Requests are fresh, and name their receiver | **no** — a captured request replays to the same peer or another | §1.4, §3.2 |
| Responses are authenticated | **no** — an on-path party rewrites any result | §3.3 |
| Confidentiality | **no** — framing is plaintext; TLS is *"an operational decision"* | §1.6, §3.13 |
| Revoking a delegated capability takes effect | **no** — `is_revoked` reads only the root's marker | §5.1 |
| A delegated lifetime is bounded | **no** — the delegate writes the `created_at` its lifetime is measured from | §5.7 |
| A restriction a verifier does not understand restricts | **no** — unknown caveats and constraint keys are ignored | §5.6, §5.7 |

### §0.2 The test

Every rule below states, at its head:

- **Threat** — the adversary (§1.12 A1–A6) or the cross-peer failure it closes;
- **Authority** — for every write it causes, the token or key that authorizes it; or *verifier rule* (it decides
  what a verifier accepts and writes nothing); or *wire* (it fixes bytes);
- **Without it** — what breaks;
- **Precedent** — the established system that does the same, or why none applies.

A rule that cannot fill those four lines is not in this proposal. **Nothing here restricts what a token may contain,
and nothing here decides by who a party is.** A token grants what it grants; whoever minted it answers for it — and a
peer that mints because a caller asked mints no more than the caller's token grants (S-15). Terms
are the landed core's: *floor* (§4.4), *policy entry*, *granter*, *grantee*, *token*, *marker*.

### §0.3 The items

| id | change |
|---|---|
| **S-0** | The core states its threat model and the security properties it provides |
| **S-1** | Every connection is one hybrid post-quantum Noise session over an ordered byte stream; nothing crosses in the clear |
| **S-2** | Each peer proves its identity key over the session, the responder first; one round trip to an authenticated session |
| **S-3** | The negotiation is bound; `nonce`, `encryption` and `compression` are removed |
| **S-4** | One session carries both directions; each end grants by floor ∪ policy, whichever dialed |
| **S-5** | A request names its audience |
| **S-6** | Capabilities are renewed on the live session; expiry and not-yet-valid have their own codes |
| **S-7** | Revocation is checked at every link of a chain; markers are the only revocation authority |
| **S-8** | One validity predicate for every time-bounded statement; a delegate cannot choose its own lifetime |
| **S-10** | A signature is bound only after it verifies; carrying a thing persists nothing; a failed resolution refuses |
| **S-11** | An identity key signs only decoded entities and tagged inputs, never a bare hash |
| **S-12** | A session carries only frames its authenticated peer authored |
| **S-13** | A restriction a verifier does not understand denies |
| **S-15** | What a peer creates because a caller asked is bounded by the caller's token, in scope, time and revocation; no handler receives a scope it did not declare |
| **Y-1** | §3.3 is the complete, closed set of statuses |
| **Y-2** | A varint has one encoding |

**S-9** (peer-key revocation) and **S-14** (successor keys) are withdrawn from this proposal; the ids are not reused
(§0.4).

### §0.4 Withdrawn, and why

- **A delegator revoking without a token.** Landed §6.2: revoke is authorized by *"a cap covering
  `system/capability:revoke` on the target token … no carve-out, no granter-identity check"*. That stands. A record
  at the root peer caused by a party holding no token there is a record nothing bounds: a delegator can mint any
  number of links offline and revoke each, and the root peer cannot tell which of them will ever be presented.
  **A delegator protects itself with `expires_at` on what it delegates** (S-8 makes that bound real) **and with
  renewal** (S-6); or the root peer's operator grants it revoke authority. Macaroons and Biscuit work this way: a
  revocation list is the verifier's, written by whom the verifier authorizes.
- **S-9, peer-key revocation.** A stolen identity key is that identity. What it holds beyond any fresh identity is
  exactly what policy entries and tokens grant it: the operator withdraws the policy entry (`configure` or
  `tree:put`) and `revoke`s the tokens it knows. A token `request` minted is not stored (CAP-4), so it ends at its
  `expires_at`, which the entry's `ttl_ms` sets; an operator who wants such tokens to end sets `ttl_ms`. The floor
  the key keeps is what any fresh identity gets. A broadcast self-revocation every peer honours automatically is a
  distribution mechanism for identity continuity, which landed §1.5a routes to `EXTENSION-IDENTITY`; it belongs
  there, if anywhere.
- **At-most-once records and request lifetimes.** Under S-1 and S-12 a request arrives only on its author's own
  authenticated session. The session refuses a replayed message (P-3), and sending a request on another session
  requires the author's identity key. Nothing in the core can replay a request, so the core records none. The
  per-connection `request_id` stays as landed (§6.11), for correlation. A request that leaves its session travels
  through `EXTENSION-RELAY` or `EXTENSION-INBOX`, and its lifetime and any repeat are judged by the operation that
  accepts it (S-12), under that operation's own authorization: those extensions' subject, not the core's. Resending after `connection_broken` is a new
  request; an operation whose repetition matters is written to be idempotent.
- **A revocation marker's `expires_at`.** Discarding a marker when the chain it cancels expires revives that chain if
  the clock is set back. A marker is a write `revoke`'s authority caused, and it is kept, as landed.
- **S-14, successor keys.** Not a defect in this proposal's subject. A key type is proposed on its own analysis.
- **In-session rekeying** (`REKEY`, the message-count and timer limits). ChaCha20-Poly1305's 64-bit nonce does not
  require it. Noise's `Rekey()` is one-way, so it gives forward secrecy for earlier messages; it gives no recovery after
  a key is exposed, which a fresh exchange does. A session's
  lifetime is the peer's (S-1).
- **Padding.** §1.12 states that sizes are not hidden. A mechanism for a property the protocol disclaims is removed.
- **The clock machinery and the conformance clock handler.** The only clock the core reads is the verifier's, for a
  capability's validity interval (S-8). Nothing else depends on it.

## §1 The threat model — S-0

**Threat** every layer assumed another held the channel (the hello's `encryption` had no value and no mechanism;
`EXTENSION-ENCRYPTION` excluded transport encryption because the core *"already"* had it) · **Authority** none — text
· **Without it** no review can find a property missing, because no line says it is provided · **Precedent** every
security protocol RFC's Security Considerations; TLS 1.3 Appendix E.

**Edit, new §1.12 *Threat model and security properties*:**

> **The adversaries.** **(A1)** a passive observer of any transport, including one that records traffic to decrypt it
> with a future quantum computer; **(A2)** an active party on the path, who can read, inject, drop, delay, reorder,
> replay and redirect bytes, and terminate and open connections; **(A3)** any peer — identities are free, so any
> number of authenticated peers, each holding the floor; **(A4)** a relay or store (`EXTENSION-RELAY`, `EXTENSION-INBOX`) holding
> signed statements it did not author; **(A5)** a party that learns one session's keys; **(A6)** clocks that are
> skewed, stepped, or reset.
>
> | id | property | against | mechanism |
> |---|---|---|---|
> | P-1 | Each end of a session knows the other's identity key, and the initiator knows it is the peer it dialed | A2, A3 | §4.0, §4.6, §4.7 |
> | P-2 | Everything after the exchange is confidential, including against A1's future quantum computer | A1, A2 | §4.0 |
> | P-3 | A session's bytes arrive unaltered, in order, without replay; truncation is detected; every frame was authored by the session's peer | A2, A4 | §4.0, §4.2a |
> | P-4 | The suite offer and every declaration cannot be altered undetected | A2 | §4.0, §4.5, §4.7 |
> | P-5 | Learning one session's keys exposes no other session | A5 | §4.0 |
> | P-6 | A request executes only under authority its author holds, through a chain none of whose links is revoked or expired | A2, A3, A4 | §5.1, §5.2, §5.5 |
> | P-7 | A request executes only at its audience, and only as sent on its author's own session | A2, A3 | §4.2a, §6.5 |
> | P-8 | A caller accepts a response only from the peer it asked, and only for the request it sent | A2 | §4.2a, §6.11 (b) |
> | P-9 | Which end dialed confers no authority | A3 | §4.4 |
> | P-10 | An identity key's signature is never valid for a purpose its holder did not decide | A3 | §7.3 |
>
> **Assumptions.** P-1 and P-6…P-10 rest on the identity key type's signature being unforgeable; P-2 holds if either
> X25519 or ML-KEM-768 holds; P-3 and P-4 hold under the session's keys.
>
> **Not provided.** Hiding sizes, timing, or who talks to whom; hiding a responder's identity from whoever dials it;
> confidentiality of a statement from a relay or store (A4) — that is the statement's, sealed by `EXTENSION-ENCRYPTION`;
> deniability; availability beyond §4.10's bounds; **post-quantum authentication** — identity keys are classical until
> an identity uses a post-quantum key type (§1.5 reserves them); **correct lifetimes under a wrong clock** — *started*
> and *expired* are judged on the verifier's clock, and an adversary who moves it moves those judgements; **at-most-once
> execution across sessions** — a resend after `connection_broken` is a new request; **anything for a request that
> leaves its session** — that is `EXTENSION-RELAY`'s and `EXTENSION-INBOX`'s (A4); **protection from a stolen identity key** — to whoever dials its
> `peer_id` or verifies its signatures the thief *is* that peer (P-1 authenticates it), until each counterparty's
> operator withdraws what its policy and tokens grant that identity.
>
> **The rule `[MUST]`.** A specification that relies on a security property cites its row. A property with no row is
> not provided: a peer MUST NOT rely on TLS, a VPN or a trusted network for any row, and no specification may make a
> row conditional on one.

**Edit, §6.7 *Security Layers*:** a row between *Wire* and *Capability* — *"Session — mutual authentication,
confidentiality, integrity, authorship of every frame (§4.0, §4.2a, §1.12 P-1…P-5)"*.

## §2 The session — S-1 … S-4, S-12

### S-1 — every connection is a hybrid Noise session over an ordered byte stream `[MUST]`

**Threat** A1, A2: plaintext framing; no integrity; truncation undetectable · **Authority** wire · **Without it** P-2,
P-3, P-4 do not hold · **Precedent** Noise (WireGuard, Lightning, libp2p), TLS 1.3's hybrid `X25519MLKEM768`, OpenSSH's
`mlkem768x25519`.

**Edit, new §4.0 *Session layer*, before §4.1:**

> **Every connection begins with a key exchange, and nothing crosses it in the clear `[MUST]` (0.8.3.26).** There is
> no plaintext mode: a protection that can be negotiated off is removed by whoever is on the path.
>
> **The transport is an ordered, reliable byte stream** — TCP, a WebSocket, a QUIC stream, a reliable ordered WebRTC
> data channel, or a binding that provides one (`EXTENSION-NETWORK` defines each, including `http`). Reliability is
> below the session: a binding that loses or reorders a byte has broken the stream, which the session detects as a
> failed decryption. **WebSocket message boundaries carry no meaning:** over a transport that delivers messages (a WebSocket), the
> session's input is their concatenation in order, every element carries its own `len16`, and a receiver reassembles
> by it.
>
> **The flights.**
>
> ```
> initiator flight 1:  offer ‖ len16(M1) ‖ M1
>     offer = "ECS" 0x01 ‖ n (1 byte, 1–16) ‖ n × (len (1 byte, 1–64) ‖ suite name, bytes 0x21–0x7E)
> responder flight 2:  0x00 ‖ len16(M2) ‖ M2 ‖ T…   continue under offer[0]
>                  or  k (0x01–0x0F)                retry under offer[k]
>                  or  0xFF, then close             no offered suite is supported
> after a retry:       initiator len16(M1′) ‖ M1′ (fresh ephemerals, offer[k]); responder 0x00 ‖ len16(M2′) ‖ M2′ ‖ T…
> M1, M2 = the Noise handshake messages; len16 = 2 bytes big-endian; T = transport messages (below)
> ```
>
> `"ECS" 0x01` names this protocol and session-layer version; a stream that is not this protocol is refused at its
> first byte. **A malformed flight 1** — wrong prefix, `n` outside 1–16, a name of length 0 or over 64 or with a byte
> outside `0x21`–`0x7E`, a duplicate name, a truncated offer, or an `M1` of the wrong length under a supported
> `offer[0]` — **is closed with no byte.** Under an unsupported `offer[0]` the responder skips `M1` by its `len16` and
> answers a retry or `0xFF`.
>
> The handshake's **prologue** is `P = "entity-core-session/1" ‖ offer` (as sent); after a retry, `P ‖ k`. The
> prologue enters `h`, so an altered offer or a forged retry that a tamperer forwards makes an AEAD tag in `M2` fail at
> the initiator. `NN` authenticates neither end: an active party that completes each half itself verifies every tag,
> and is defeated by S-2's proofs over `h`, not by the prologue. **The
> initiator processes all of `M2` and aborts on any failure**, aborts on a second retry, a `k` it did not offer, or any
> other byte, and **never narrows or reorders its offer** because of a refusal, a retry or a failure. The responder
> selects the first offered suite it supports.
>
> **The suite.** One suite, which every peer MUST offer and support: **`Noise_NNhfs_25519+MLKEM768_ChaChaPoly_SHA256`**
> — Noise (revision 34) `NN` with KEM tokens `e1` and `ekem1`, KEM **ML-KEM-768** (FIPS 203):
>
> ```
> -> e, e1
> <- e, ee, ekem1
> ```
>
> **This section is the authority for the KEM tokens** (the Noise hybrid document is unofficial and names no KEM):
> **`e1`** — the initiator generates a fresh ML-KEM-768 key pair and sends its 1,184-byte encapsulation key `ek` with
> `EncryptAndHash` (no key yet, so in the clear, into `h`). **`ekem1`** — the responder applies FIPS 203 §7.2's
> encapsulation-key check (`ek` is 1,184 bytes and `ByteEncode₁₂(ByteDecode₁₂(ek[0:1152])) = ek[0:1152]`), closing
> with no byte on failure; runs `ML-KEM.Encaps(ek)` → `(ss, ct)`; sends `EncryptAndHash(ct)`; then `MixKey(ss)`. The
> initiator runs `DecryptAndHash`, `ML-KEM.Decaps`, then `MixKey(ss)`. Every message ends with an empty payload
> processed by `EncryptAndHash`. The protocol name is the 44 ASCII bytes above.
>
> **Lengths.** `M1` is exactly **1,216 bytes** (32 + 1,184); `M2` exactly **1,152** (32 + 1,088 + 16 + 16). A peer
> aborts on any other length and on an all-zero X25519 output. **Ephemerals are single-use:** every handshake
> generates fresh X25519 and ML-KEM key pairs, never cached or reused.
>
> There is no classical-only suite: one that existed would be every downgrade's target. **Agility is by suite name
> only**: a change of KEM, cipher, hash or pattern is a new name in the offer; the version byte is never negotiated,
> and no peer redials with an older one. A suite judged breakable is removed from offers, never kept as a fallback. A
> peer MAY offer a suite the core does not register only by its own configuration; such a suite may drop P-2 and P-5
> and nothing else.
>
> **Keys.** After the handshake each side holds two cipher states and the session's **binding**, the final handshake
> hash `h` — the only channel-binding value.
>
> **Transport messages.**
>
> ```
> T         = len16 ‖ ciphertext          ; 17 ≤ ciphertext length ≤ 65,535, tag included
> plaintext = type (1 byte) ‖ body
> type      = 0x01 DATA   body = bytes of the §1.6 frame stream
>             0x02 CLOSE  body empty
> ```
>
> Associated data is empty. The nonce is the count of messages in that direction from zero, so every message is
> encrypted exactly once; a binding that retransmits retransmits stream bytes beneath the session. Encrypt-and-write
> is one step under one lock, in nonce order (§6.11 (a′)). **A message that fails to decrypt or is malformed** — an
> unknown type, a `CLOSE` with a body or not on a frame boundary, anything after `CLOSE` in that direction — **ends the
> session with no byte sent**: nothing the receiver could send would be authenticated as an answer. A peer closes a
> session before a nonce reaches 2⁶⁴ − 1. *Note:* how long a session lives is the peer's; replacing one by a fresh
> exchange (RECOMMENDED within 24 hours) bounds what one session's keys expose.
>
> **Close — both directions.** (1) A peer that intends to close stops admitting: a later EXECUTE is refused **`503
> session_closing`** (not admitted; the caller MAY send it on another session). (2) When it holds no admitted,
> unanswered request, it sends `CLOSE`, which closes its direction only; afterwards it reads and discards every
> EXECUTE without admitting it. (3) The other end, on `CLOSE`, knows each of its outstanding requests on that session
> was **not admitted**; it answers what it admitted and sends its own `CLOSE`. (4) The transport ends after a peer has
> sent and received `CLOSE`; ended otherwise, it was **truncated**, and outstanding requests fail as
> `connection_broken` (§6.12), outcome unknown. A drain MAY be cut off after a declared deadline (RECOMMENDED 30 s).
>
> **Scope.** A *connection* carries EXECUTEs. A fetch that carries none and whose every byte verifies by content hash,
> or against a statement its owner signed, is not a connection.

**Edit, §1.6.** Frames are the content of `DATA` messages and never cross a transport unprotected. The WebSocket
sentence becomes: *"A sender SHOULD put each flight element and each transport message in one WebSocket binary
message; a receiver reassembles by `len16` and never relies on it (§4.0)."* Before establishment, an element larger
than the pre-establishment bound closes with no byte. **Edit, §3.13:** *"Confidentiality and integrity are the
session's (§4.0) on every transport; TLS beneath it adds nothing the protocol relies on."* **Edit, §6.11 (a′):**
*"encrypt-and-write, under one lock, in nonce order"*.

**Edit, §4.10, pre-authentication bounds (MUST, each finite and declared; past each, close with no byte):** (e)
concurrent sessions whose initiator is not yet authenticated (SHOULD drop the oldest or a random one as the bound
nears — SSH's `MaxStartups`); (f) time from accept to a verified `authenticate` (RECOMMENDED 10 s); (g) bytes received
before establishment (RECOMMENDED 64 KiB); (h) handshakes begun per second, SHOULD also per source. `connect:renew`
counts against (h) and is refused **429 `rate_limited`** past it. *No cookie:* every binding is a byte stream whose
setup already proves the source address.

### S-2 — each peer proves its key over the session, the responder first `[MUST]`

**Threat** A2: the responder is unauthenticated and its response replays · **Authority** wire; the proofs are signed by
each peer's own key over its own session · **Without it** P-1 fails · **Precedent** TLS 1.3 `CertificateVerify`,
SIGMA-I.

**Edit, §3.8, replace `hello` and `authenticate`:**

```
system/protocol/connect/session-proof := {
  fields: {
    role:     {type_ref: "primitive/string"}   ; "initiator" or "responder"
    peer_id:  {type_ref: "system/peer-id"}     ; the signer's own
    binding:  {type_ref: "primitive/bytes"}    ; the session's h (§4.0)
  }
}

system/protocol/connect/hello := {              ; the responder's declaration
  fields: {
    peer_id:      {type_ref: "system/peer-id"}
    protocols:    {array_of: {type_ref: "primitive/string"}}
    timestamp:    {type_ref: "primitive/uint"}  ; ms since epoch, the responder's clock
    hash_formats: {array_of: {type_ref: "primitive/string"}, optional: true}
    key_types:    {array_of: {type_ref: "primitive/string"}, optional: true}
    skew_ms:      {type_ref: "primitive/uint", optional: true}   ; the responder's declared S (§5.5, S-8)
  }
}

system/protocol/connect/authenticate := {       ; the initiator's identity and declarations
  fields: {
    peer_id:      {type_ref: "system/peer-id"}
    public_key:   {type_ref: "primitive/bytes"}
    key_type:     {type_ref: "primitive/string"}
    protocols:    {array_of: {type_ref: "primitive/string"}}
    timestamp:    {type_ref: "primitive/uint"}
    hash_formats: {array_of: {type_ref: "primitive/string"}, optional: true}
    key_types:    {array_of: {type_ref: "primitive/string"}, optional: true}
    grant:        {type_ref: "system/capability/grant", optional: true}   ; S-4
  }
}
```

A proof is signed by its peer's identity key over its content hash. It cannot be reflected (`role`), replayed on
another session (`binding`), or claimed by another key (`peer_id`). It signs no hello: every declaration crosses
inside the session, where altering it fails the AEAD; the only pre-key bytes, the offer, are in `h`. *A proof is valid
only received under its own session's keys* — `h` is computable from wire bytes, so it is not a secret.

**The responder's flight. Edit, §4.1 and §4.4.** Immediately after `M2`, the responder's first frame — not an EXECUTE,
no response — has root its `hello` and `included` its `system/peer`, its `session-proof` (`role: "responder"`) and the
signature over it.

**Edit, §4.7,** *"The initiator checks the response `hello` too"*, replaced by:

> **The initiator authenticates the responder before it identifies itself `[MUST]` (0.8.3.26).** On the responder's
> first frame the initiator checks, in order: the root is a `hello`; the proof's `peer_id` is the peer it dialed;
> `peer_id_of` the included `system/peer` (§7.4) equals it; its `key_type` is one the initiator can verify; the proof's
> `role` is `"responder"` and `binding` is the initiator's own `h`; the signature's `signer` is that `system/peer`'s
> content hash and the signature verifies against its key; the hello's `peer_id` equals the proof's and is canonical.
> **Any failure ends the session with no frame.**
>
> **A dial names a peer.** A dial by address alone is a **discovery dial**: it authenticates *a* key, not one the
> caller chose. An implementation never makes one implicitly; on one, it sends nothing after the exchange until its
> caller has accepted the received `peer_id` (trust on first use, as SSH's `known_hosts`).

**The initiator's flight. Edit, §4.6.** Having authenticated the responder, the initiator sends `authenticate` — an
EXECUTE on `system/protocol/connect` with no `author` and no `capability`, params the entity above, `included` its
`session-proof` (`role: "initiator"`) and signature — and MAY pipeline EXECUTEs behind it. The responder's steps:

> 0. **Declarations** — `protocols` absent or empty → **400 `invalid_request`**; none in common → **400
>    `incompatible_protocol`**; no common hash format → **400 `incompatible_hash_format`**; a key type either side
>    cannot verify → **400 `unsupported_key_type`**.
> 1. **Session binding** — `role` is `"initiator"`, `peer_id` is `authenticate.peer_id`, `binding` is the responder's
>    own `h`; else **401 `authentication_failed`**.
> 2. **Proof of possession** — the signature's `signer` is the content hash of the identity built from
>    `{public_key, key_type}` and it verifies against `public_key`; else **401 `authentication_failed`**.
> 3. **Identity binding** — unchanged (**401 `identity_mismatch`**).
>
> Success returns the grant (§4.4, S-4, S-6). A refused `authenticate` is answered, then the responder drains and
> closes; EXECUTEs pipelined behind it are discarded, never admitted. **Before establishment** the responder accepts
> only `authenticate` and what is pipelined behind it; anything else ends the session with no frame.

**Freshness of the exchange is `h`.** The issued-nonce rules are deleted and `401 invalid_nonce` is retired, and so is
`409 connection_sequence_error`: before establishment nothing but `authenticate` is admitted and nothing is answered.
A second `authenticate` is **409 `connection_already_established`**. **Negotiation (§4.5)** is computed from the two
declarations by the unchanged single-active-value rule (initiator's order). **Edit, §4.5a item 1a,** append: *"The
responder's first frame and `authenticate` cross before a format is negotiated, and are encoded under ECFv1-SHA-256
for the same reason."*

### S-3 — the negotiation is bound `[MUST]`

**Threat** A2: downgrade by rewriting a hello · **Authority** wire · **Without it** P-4 fails · **Precedent** TLS 1.3's
transcript hash.

The offer is in `h` and every declaration crosses the authenticated session. **Edit, §4.5,** *"A negotiated value
that bears on security is signed before it is specified"*: *"The session binds the negotiation (§4.0, §4.6, §4.7), so
the condition this paragraph set is met."* **Remove `encryption` and `compression`** (§3.8, §4.5's table, §9.3's
MAY): encryption is the session's on every connection, and compression under encryption with attacker-influenced
content is the CRIME/BREACH class — a compression proposal brings its own analysis. **Remove `nonce`.**

### S-4 — one session carries both directions `[MUST]`

**Threat** A3: authority tied to which end dialed; two connections per pair · **Authority** verifier rule: each end's
grant is floor ∪ its own policy, as landed · **Without it** P-9 fails · **Precedent** SSH channels, QUIC streams.

**Edit, §4.1**, after the flow paragraph (replacing leg 3 and *"Mandatory core is legs 1–2"*): *"**The session is
symmetric `[MUST]` (0.8.3.26).** Once established, either peer MAY send an EXECUTE. Which end dialed confers no
authority. Every peer demultiplexes inbound frames by root type and, for a response, by the request it answers (§3.3);
an EXECUTE at a peer that serves nothing is refused like any other (`404`, `403`, `501`). There is no third leg."*

**Edit, §4.4.** `authenticate` MAY carry `grant`, the initiator's capability for the responder. **Both ends grant by
one rule: floor ∪ the granter's policy entry for that identity.** The floor is the granter's posture — empty for a
peer that serves nothing — so a browser grants a server it dials nothing because its floor is empty, not because it
dialed. A serving peer that dials sends `grant` with at least its floor. **Edit, §4.2:** two peers MAY hold more than
one session; each is independent. **Edit, §3.13:** `system/connection` is keyed by connection.

### S-12 — a session carries only frames its peer authored `[MUST]`

**Threat** A4: `EXTENSION-RELAY`'s terminal hop writes a third party's envelope onto its own connection, so the session
authenticates a third party's bytes as the relay's · **Authority** verifier rule · **Without it** P-3's authorship
half fails; a forged response arrives on the right session from the right peer · **Precedent** Tor's link vs relay
cells; libp2p relayed streams, which the endpoints secure themselves.

**Edit, new §4.2a *What a session carries*:**

> **A session carries only frames its authenticated peer authored `[MUST]` (0.8.3.26).** An EXECUTE on a session has
> no `author` and targets `system/protocol/connect` (the session's own operations), or has `author` equal to the
> session's peer. Otherwise it is **401 `not_session_author`**, after the address gate and before the signature
> check. An EXECUTE_RESPONSE answers a request sent on that session; one that answers nothing outstanding there is
> discarded, except §4.11's uncorrelated refusal. **Carried material crosses as content:** a peer carrying a statement
> for a third party sends it inside a request it authors, to an operation that accepts carried statements, and the
> receiver verifies it on its own signature (§5.2). A carried request is executed only by an operation that admits it
> once and bounds its lifetime; the core defines none.

**The fold's companion** (`PROPOSAL-A-RELAYED-REQUEST-IS-DELIVERED-TO-AN-INBOX-AND-ADMITTED-ONCE`) is that operation:
`EXTENSION-RELAY`'s terminal hop becomes a `system/inbox:receive` the relay authors, and `EXTENSION-INBOX` admits a
carried request once, until a deadline signed inside it. Without it this item breaks landed RELAY Mode F.

**Edit, §1.4 PD-2:** a dispatcher's check of a target-rooted chain's revocation is advisory — only the target holds
its markers.

## §3 A request and capability validity — S-5 … S-8, S-10, S-11, S-13, S-15

### S-5 — a request names its audience `[MUST]`

**Threat** A4: a signed request taken off its session is valid at any peer · **Authority** verifier rule · **Without
it** a request signed for one peer executes at another · **Precedent** JWT `aud`; DPoP's `htu`.

**Edit, §3.2, the EXECUTE type.** Inside the signed entity, required on every EXECUTE that carries `author`:
`audience` (`system/peer-id`, the peer the request is for). `request_id` stays as landed: per connection, the key
that correlates a response (§6.11 (b)).

**Edit, §6.5's address gate:** ahead of the namespace check, **`audience` ≠ `local_peer_id` → `400
invalid_request`**.

**Edit, §5.2 `verify_request` — the order `[MUST]`**, so one bad request gets one code everywhere: address gate (`400`)
→ session authorship (`401 not_session_author`) → signature (`401`) → chain linkage, signatures, attenuation and
caveats (`403 capability_denied`) → scope (`403 capability_denied`) → validity of every link (`403
capability_not_yet_valid` / `capability_expired`) → revocation of every link (`403 capability_revoked`). Scope
precedes validity for the reason §6.5 puts permission before operation-existence. **At the chain step the leaf
link's `grantee` is compared with `author` by hash before anything is resolved**: a well-formed `grantee` that is not
the author is **403 `capability_denied`**; `401 unresolvable_grantee` remains for one absent, malformed, or the
author's and unresolvable.

**What a caller learns.** A request refused `503 session_closing`, or outstanding at the other end's `CLOSE`, was not
admitted. After `connection_broken` the outcome is unknown; a resend is a new request.

**Edit, §1.4,** *"the §4.6 handshake nonce gives interactive freshness"*: *"the session (§4.0) gives a direct
connection freshness; a request arrives only on its author's session (§4.2a)."* Its sentence naming
`EXTENSION-ENCRYPTED-SESSION`, a document never written, is deleted. The replaced claim was false when folded: a
captured EXECUTE replayed on any connection executed.

*Not provided:* unsigned requests inside a session. They would make a request that cannot be carried, stored or shown
as evidence, and a second request shape every forwarding handler must distinguish; a proposal that wants them brings
that analysis.

### S-6 — capabilities are renewed on the live session `[MUST]`

**Threat** no refresh path: `request` never outlives the caller's token (§6.2 step 4), and §4.2 forbids a new token on
reconnect, which `EXTENSION-NETWORK` §6.6 and all three implementations contradict · **Authority** the mint is the
handshake's, from the granter's own policy · **Without it** every expiring token forces a reconnect, and short
lifetimes — a delegator's main protection (§0.4) — are impractical · **Precedent** OAuth refresh; TLS session tickets.

- **§4.2**, *"Implementations MUST NOT issue a new capability token on reconnect"*: *"The authenticate exchange
  delivers the granter's current grant for that identity under its current policy. A granter MAY return a previously
  minted token only if it is unexpired, unrevoked, grants the same scope, and was minted under the connection's active
  format (§4.5a item 5)."*
- **New operation `system/protocol/connect:renew`.** On an established session only — before establishment no frame crosses
  (S-1), so there is nothing to refuse; no `author`, no `capability` — it is the session's own (§4.2a). It returns what the
  authenticate exchange would deliver now.
- **A handshake mint's lifetime is its policy entry's.** A token the handshake or `renew` mints under a policy entry —
  `default` included — carries that entry's `ttl_ms` (landed §5.6's rules, `0` included); absent, no `expires_at`.
  **Edit, §3.6 `policy-entry.ttl_ms`'s comment:** the ceiling applies to the handshake and `renew` as to `request`.
  What the floor alone grants is minted as landed §4.4 says.
- **Withdrawal is a policy change.** **Edit, §6.2 CAP-4:** a complete withdrawal is the policy write plus `revoke` of
  outstanding tokens for immediacy. `revoke` alone withdraws the tokens it names; the next renewal mints from
  unchanged policy, because policy is the authority and a token is its instance. **And:** *"A token `request` mints is
  not stored, so nothing but its `expires_at` ends it; an entry that grants above the floor SHOULD set `ttl_ms`."*
- **§5.2's verdict table and §3.3's authorization-code paragraph:** an expired capability or link is **403
  `capability_expired`**; one not yet valid **403 `capability_not_yet_valid`**. *"There is no separate
  `capability_expired` string"* is deleted. The remedies differ: renew; wait.

### S-7 — revocation is checked at every link `[MUST]`

**Threat** revoking a delegated token or an intermediate link changes nothing: `is_revoked` reads only the root's
marker · **Authority** `revoke` is authorized as landed — a token covering `system/capability:revoke` on the target;
this item adds no write · **Without it** P-6's revocation half fails for every delegated chain · **Precedent** X.509
path validation checks every certificate.

**Edit, §5.1 `is_revoked`:**

```
is_revoked(capability, ctx):
  current = capability
  visited = set()
  loop:
    if current.content_hash in visited: return true            ; cycle (defensive)
    visited.add(current.content_hash)
    if marker_exists(current.content_hash, ctx): return true
    if current.data.parent is null: return false               ; root reached
    parent = resolve(current.data.parent, ctx)                 ; through the request's view (S-10)
    if parent is null: return true                             ; unresolvable link
    current = parent

marker_exists(h, ctx):
  return ctx.entity_tree.get("system/capability/revocations/" || hex(h)) is not null
```

- **Markers are the only revocation authority.** A capability's storage path is an index; a missing or rebound path
  is evidence of nothing. Every operation that revokes (`revoke`, `EXTENSION-ROLE`'s unassign, `EXTENSION-IDENTITY`'s
  cascade) writes a marker. A renewal never implies revocation. *"Revocation is a tree operation: `put(path, null)`"*
  is deleted.
- **The opt-out is deleted:** `supports_revocation` and its `false` arm go; every peer checks every link. A negative
  cache of revocation state is permitted only if every marker write invalidates it synchronously; the ancestor
  short-circuit in §5.2's performance note is deleted.
- **A K-of-N root has a root peer per signer.** Each reads its own markers; a `revoke` at one stops that one honouring
  the root, and a revoker that wants all of them to stop revokes at each.
- **Edit, §6.2 *Authorization on `revoke`*.** The rule stands. Its sentence *"A caller who is the granter of a cap they
  want to disavow holds revoke authority over it naturally"* is false for a delegator, who holds no token at the root
  peer, and is replaced: *"A delegator revokes at the root peer only if the root peer's grant to it covers `revoke`;
  otherwise it bounds what it delegates by `expires_at` (§5.7)."* **`revoke`'s resource is the marker it writes**,
  `system/capability/revocations/{hex(target)}`, so a grant's `resources` bound what it may revoke as they bound every
  other write. **The refusal code is `403 capability_denied`**, the dispatch check's, replacing
  `scope_exceeds_authority`, which is the code for a mint that exceeds its caller.
- **Who may write `revocations/`.** A marker is written by `revoke` under the capability handler's own grant; raw
  `tree:put` there is allowed as everywhere, and unbinding a marker restores what it revoked. **Edit, §6.2 *Writing
  policy entries*'s new sentence (S-15)** names this subtree with the other two: *"Write authority over
  `system/capability/revocations/` is authority to restore anything revoked."* No content check is added.
- **Edit, §6.2 and §6.13(a), `unregister`:** it unbinds the manifest, the interface and the grant, and **removes no
  signature** — a verified signature binding is never displaced (S-10). *(The landed form removed the signature over
  whatever token `grants/{pattern}` then named, a path any holder of a capability on it can rebind.)*

### S-8 — one validity predicate, on the verifier's clock `[MUST]`

**Threat** a delegate sets `created_at = expires_at − max_delegation_ttl` and gets any lifetime it likes; four expiry
inequalities disagree at the boundary · **Authority** verifier rule · **Without it** a delegator's `expires_at` bounds
nothing, and two verifiers disagree on one instant · **Precedent** X.509 `notBefore`/`notAfter` judged by the
relying party.

**Edit, §5.5:**

> **Validity `[MUST]` (0.8.3.26).** A time-bounded statement with interval `[start, end)` is valid at a verifier iff
> **`start < end` and `start − S ≤ now < end + S`**, with `now` the verifier's clock and `S` its skew: at most **300 s**
> (a protocol constant), RECOMMENDED 30 s, declared in its documentation and its `hello` (`skew_ms`). A capability or
> link: `start = not_before` if present else `created_at`; `end = expires_at` (absent: no end). Below `start − S` is
> not yet valid (**403 `capability_not_yet_valid`**); at or past `end + S`, or an empty interval, is expired (**403
> `capability_expired`**).

W7 Knob 3's `δ` is deleted; `S` is that tolerance. **Delegation (edit, §5.7):** a link whose `created_at` is later
than `now + S` is **403 `capability_not_yet_valid`**; a link whose `expires_at` is later than its parent's is refused
(two fields, compared exactly); under `max_delegation_ttl` a link with no `expires_at` is refused and `child_ttl` is
measured from `min(created_at, now + S)`. Landed §5.6's nil-vs-finite rule stands unchanged: a link with no
`expires_at` under a parent that has one is refused, as one expiring after its parent is.

### S-10 — a signature counts only once verified, and carrying a thing persists nothing `[MUST]`

**Threat** first-writer-wins signature slots let anyone who learns a target hash plant a junk signature and suppress
the genuine one; landed ingestion binds every carried signature for any caller, a durable write no token authorizes;
a failed lookup falls back to the local peer's frame and grants · **Authority** a signature persists only as part of
an operation's own authorized effect · **Without it** suppression, unbounded writes by anyone, and a measured
fail-open on all five generated peers · **Precedent** none needed: it removes a write path.

- **Edit, §3.5 *Signature storage* `[MUST]`:** *"A signature is bound at its invariant pointer only after it
  verifies. A slot holding one that does not verify is reclaimed by one that does; a verified binding is never
  displaced. A signed entity counts as its signer's statement only when its signature verifies and the signer is one
  its type's specification entitles; presence in a tree or index is neither."*
- **Edit, §6.5 *Envelope.included signature ingestion* — carrying persists nothing `[MUST]`.** What an envelope's
  `included` carries — signatures, `system/peer` entities, capability links — is verified and visible through the
  request's view (`ctx`) for that dispatch alone, so a handler that looks one up finds it. Being carried writes
  nothing to the store or the tree. A signature persists only as part of an effect:
  - **an operation that binds an entity binds the verified signatures `included` carries over it**, as part of that
    entity's binding, under the caller's capability for the operation;
  - **a handler that stores authority for later** persists exactly what verifying it later needs — each link, each
    link's verified signature, and the `system/peer` of each granter and grantee — and nothing else from `included`,
    decided against durable state, not the request's view (`EXTENSION-CONTINUATION`'s `install` is the first;
    `EXTENSION-SUBSCRIPTION`'s and `EXTENSION-COMPUTE`'s are the companions');
  - **on an envelope this peer solicited** (its own request's response, its own subscription's notification) what it
    keeps is its own decision as the caller.
- **Every consumer resolves a request's entities through the request's view `[MUST]`**, and **a resolution that fails
  there is a refusal, never a fallback** to the local peer, a default frame, or anything else — including a presented
  capability's granter where it decides the frame the capability is evaluated in (§5.2).

### S-11 — an identity key signs only what its holder decided `[MUST]`

**Threat** A3: a signing oracle — a key that signs a caller-supplied hash signs anything, including another protocol's
statement · **Authority** verifier rule on the key's use · **Without
it** P-10 fails · **Precedent** TLS 1.3's context strings; the sign-what-you-decoded rule of every signing protocol.

**Edit, §7.3, new invariant:** *"**A peer's identity key signs only (a) the content hash of an ECF entity it has
decoded and decided to sign, and (b) the domain-tagged inputs a specification names, each beginning with an ASCII tag
`[MUST]` (0.8.3.26).** It never signs a bare hash a caller supplies. Domain separation between entities is by type,
which is inside the hashed bytes; format codes `0x20`–`0x7E` are reserved and never allocated, so a tagged input is
never a content hash."*

### S-13 — a restriction a verifier does not understand denies `[MUST]`

**Threat** a delegator writes a restriction the root verifier does not implement and has issued a wider link than it
wrote · **Authority** verifier rule · **Without it** narrowing silently collapses at the verifier, invisible to every
test at the issuer · **Precedent** macaroons fail an unrecognized caveat; X.509 rejects an unknown critical extension;
JOSE `crit`.

**Edit, §2.10 and §5.7:** *"A field inside a restriction-bearing container is fail-closed when not understood. The open
type rule governs representation; it never widens a restriction."* Keyed on the **container**, because a verifier
cannot tell whether an unknown field narrows:

- `delegation_caveats` and `constraints` are restriction-bearing; every key in them restricts, and an allowance is
  never added inside them.
- An unknown `delegation_caveats` key denies the link: **403 `capability_denied`**.
- A `constraints` key the target handler does not declare makes that grant entry unreadable for that handler:
  `check_permission` skips it, as it skips an entry that fails `grant_readable`; if no entry authorizes, **403
  `capability_denied`**. The target handler is the dispatched handler at `check_permission`, the tree handler at
  `check_path_permission` and listings, and the sub-dispatched handler at a §6.8 sub-dispatch.
- A handler that declares a key with a structured value understands every field of it; an unknown field inside makes
  the entry unreadable, as an undeclared key does.
- A field beside the containers stays MUST-ignore.
- **Edit, §3.6 `system/handler/manifest` and `system/handler`:** add `constraint_keys` (array of string, optional;
  absent = none). It ships with the handler's code — for `register`, the stored `system/handler`; for a built-in, the
  peer's own declaration — and is never read from the request. Built-ins declare none today; `EXTENSION-QUERY`
  (`max_results`, `type_scope`) and `EXTENSION-COMPUTE` (`system/compute`) name the handlers that declare theirs.
  *For implementers:* a grant using a key its handler has not declared becomes `403 capability_denied`.

### S-15 — what a peer creates because a caller asked is bounded by the caller's token, and no handler gets a scope it did not declare `[MUST]`

**Threat** the confused deputy. An operator grants Alice `system/handler:register` on `app/foo` and nothing else.
She registers a handler whose code she wrote, with any `requested_scope` or none; the peer mints the handler a grant —
`requested_scope` copied and compared with nothing, or, when she declared nothing, the default self-grant, the whole
local store — and runs her code under it. `configure` writes a policy entry with no bound. A one-hour token leaves a
permanent handler, and revoking the token leaves the handler running · **Authority** the caller's presented
capability; this item adds no write, it bounds the mint each operation already makes · **Without it** P-6 fails through
every mint but `request`: a `register` token is an administrator token · **Precedent** attenuation in every capability
system (SPKI, macaroons, Biscuit, UCAN): derived authority is a subset of its source and does not outlive it.

**A token grants what it grants**, so nothing the peer creates on its holder's behalf grants more. The landed `request`
already says so (§6.2 step 3); this item says it of every other mint.

**The rule (edit, §6.2, new paragraph *Mints at a caller's request*).** Whenever a peer creates or signs authority
because a caller asked — a handler's grant at `register`, a policy entry at `configure`, a token an extension mints on
the caller's behalf — it is attenuated from the caller's presented capability:

1. **Scope.** What it grants ⊆ what the presented capability covers, by §6.2's subset relation for `request`; beyond
   it, **403 `scope_exceeds_authority`**.
2. **Time.** It carries `expires_at` no later than the presented capability's; the peer sets it, the caller does not.
   A presented capability with no `expires_at` imposes none.
3. **Revocation.** It records the presented capability's content hash as `parent`, and whatever reads it — dispatch
   reading a handler's grant, a mint reading a policy entry — checks that link's validity and revocation (S-7, S-8).
   Revoking the caller's token revokes what it minted. `parent` is not a §5.5 chain link: no linkage is checked
   across it.

A mint whose `expires_at` would not be later than its `created_at` (the mint time) is refused, **403
`capability_expired`**; a peer never stores a grant that is already empty.

The peer's own acts — startup, local configuration, the handlers it registers itself — are not at a caller's request,
carry no `parent`, and are bounded by what they declare.

A handler's own grant is what landed §5.2 E1 and §6.8 read it for: the ceiling on what it sub-dispatches and on what
it serves. A compiled built-in's direct writes are its operation's semantics and are bounded by that operation's
text, not by its grant. A handler that dispatches under a presented capability declares what it may dispatch; the
continuation handler therefore declares the whole space, and that grant authorizes nothing by itself, because every
continuation dispatch also presents a capability (`advance` its `dispatch_capability`, `resume` the resumer's).

**No default grant (edit, §6.2 `process_registration` and the grant issuance contract).**
`grant_scope = manifest.data.requested_scope or manifest.data.internal_scope or []`. The paragraph *Default self-grant
shape (normative, 0.8.2.3)* and its three rationale paragraphs (*Why `resources` spans namespaces…*, *`peers: ["*"]` is
specifically wrong*, *This is a default, not a ceiling…*) are **deleted**. Every handler, the peer's built-ins
included, receives exactly the scope it declares; a handler that declares none is the landed pure-functional handler,
and its serve bound admits nothing (§5). A handler that writes a follow-mirror at `/{them}/…` declares that path. A
grant no one asked for is fail-open, and S-13 made the rest of this proposal fail-closed; 0.8.2.3's reason — a
bootstrap handler that declares nothing cannot function — is a reason for that handler to declare its scope.
`SDK-OPERATIONS` already requires it of every SDK: *"The SDK MUST NOT silently default to a wildcard grant — that is
the capability equivalent of running as root."*

- **`register`:** the handler's grant obeys 1–3. **§3.6 `requested_scope`**, *"(attenuated from the peer root
  capability)"*, becomes *"(bounded by the registrant's presented capability, §6.2)"*.
- **`configure`:** the entry obeys 1–3. **Edit, §3.6 `system/capability/policy-entry`:** add `expires_at` (timestamp,
  optional) and `parent` (`system/hash`, optional), set by `configure` as above and absent on an entry the peer
  writes itself. An entry that is expired, or whose `parent` is expired or revoked, **still matches and grants
  nothing**: it suppresses the fallback (§6.2 resolution) exactly as an entry with empty `grants` does, so a
  restriction never lapses into `default`. A mint under a live entry (`request`, the handshake, `renew`) gives its
  token an `expires_at` no later than the entry's.
- **Raw writes.** §6.2 allows `tree:put` on `system/capability/policy/` and `grants/`, and must not forbid it. **Edit,
  §6.2 *Writing policy entries*:** *"Write authority over `system/capability/policy/` or `system/capability/grants/` is
  authority over everything an entry there can grant, and over `system/capability/revocations/` is authority to
  restore anything revoked. Grant it as you would grant administration."* No content check
  is added to `tree:put`. **Edit, §6.2 `unregister`:** a path that holds no `system/handler` entity answers **404
  `not_registered`** and nothing is unbound; `unregister` never removes a revocation marker or a policy entry.
- **Extension mints** follow the same rule: `EXTENSION-CONTINUATION` §3.6a (`deliver_to` beyond the installer's
  authority is refused); `EXTENSION-IDENTITY` §6.0a (`controller_grants` ⊆ the caller's capability).
  **Edit, `EXTENSION-CONTINUATION` §3.7:** `resume` dispatches the reconstructed EXECUTE under the resumer's presented
  capability, never under the continuation handler's grant. `EXTENSION-ROLE`, `EXTENSION-COMPUTE` and
  `EXTENSION-SUBSCRIPTION`'s mints are read against this rule in
  `PROPOSAL-POST-0.8.3.25-B-WHAT-THE-SESSION-FOLD-LEFT-OPEN`.
- **`delegate`** is not added: landed §6.2 already bounds the child by its parent link in scope and `expires_at`,
  and S-7 revokes it through the chain.

It constrains nothing about what a token may contain: a caller who holds `*` may have the peer mint `*`.

## §4 The status set and the varint — Y-1, Y-2

### Y-1 — §3.3 is the complete set of statuses `[MUST]`

**Threat** cross-peer: normative text uses five statuses §3.3 lacks, and the seats read them two ways · **Authority**
wire · **Without it** a caller cannot branch on a status it cannot know · **Precedent** HTTP's registry.

**Edit, §3.3, after the table:** *"This table is the complete set of `EXECUTE_RESPONSE` statuses `[MUST]` (0.8.3.26).
A specification that assigns another is the defect; a document proposing one brings its row. A transport binding's
own HTTP status on its route is not an `EXECUTE_RESPONSE` status."* **Rows:** **202** Accepted — the result arrives
later; carries the operation's result entity. **303** Redirect — perform it at another peer; carries the operation's
redirect entity. **413** Payload too large — default `payload_too_large`. **502** Bad gateway — default `bad_gateway`;
more-specific: §6.12's `protocol_error`. **507** Insufficient storage — default `storage_full`. **The 401 row** loses
`invalid_nonce` and the `capability_revoked` carve-out for `EXTENSION-ROLE` §5.5 (revocation is **403
`capability_revoked`** everywhere; §5.2a's cascade row too) and gains `not_session_author`; **the 403
paragraph** gains `capability_expired`, `capability_not_yet_valid`; **the 503 row** gains `session_closing`.

### Y-2 — one encoding per varint `[MUST]`

**Threat** cross-peer: two implementations accept `0x80 0x00` for `0`, so one identity has two peer-id strings and a
`peers` exclusion matches at one peer and not another · **Authority** wire · **Without it** a fail-open split on
exclusions · **Precedent** multiformats' unsigned-varint (minimal, at most nine bytes).

**Edit, §7.3, the varint paragraph:** *"**One encoding `[MUST]` (0.8.3.26):** an encoder emits the minimal encoding and
a decoder refuses any other. A varint of more than one byte whose final byte is `0x00`, or of more than nine bytes, is
malformed: at a `peer_id` field or as a `content_hash`, **400 `invalid_request`**; in a scope, an unreadable value."*

## §5 Answered by landed text — editorial only

- **A frame non-canonical early and not well-formed late** is `invalid_request`. **ECF §9.2:** append *"A frame that is
  not well-formed anywhere is `invalid_request`, whatever non-canonical feature precedes the fault (1.13)."*
- **§4.11 inside a session.** Its coded-frame obligation applies on an established session; before the responder's
  proof a refusal is a close with no byte (S-1). Its uncorrelated refusal carries no `request`.
- **§6.3 reads a capability's resources in its granter's frame.** §5.5a: a capability's resource patterns
  canonicalize against its granter's `peer_id`, on every surface a target path is matched. §6.3's
  `check_path_permission` passes `local_peer_id` as the frame for `grant.resources`, so a foreign-granted relative
  pattern (`app/*`, meaning the granter's `app`) is read as the local peer's: a listing then shows a local entry name
  the dispatch check refuses to read. **§6.3:** for a principal's capability, `grant.resources` is matched with the
  frame the capability's granter `peer_id`; the path stays canonicalized against `local_peer_id`, and the serve bound
  and `ctx.handler_grant`, granted by the local peer, keep the local frame. A relative pattern in a link a party delegates to
  itself names **that party's** namespace: a check set that mints self-delegated relative patterns and expects them to
  name the verifier's is asserting the local-frame reading.
- **`delegate`'s subset is `⊆`.** §6.2 `delegate`: *"a proper subset of parent's"* → *"a subset of parent's"*, as
  the `delegate-request` type already says.
- **An empty own grant serves no caller-directed path.** **§6.8:** append *"Such a handler's serve bound admits
  nothing, so it serves no caller-directed path; a handler that must serve one declares `max_scope` (§6.3)."*

## §6 Version, fold, build order

One fold after the seats report: `ENTITY-CORE-PROTOCOL`'s next revision and `ENTITY-CBOR-ENCODING` 1.13. **A wire
break** — a peer at this revision and one before cannot connect — so the cohort moves together.

**Build units.** The **session** — S-1, S-2, S-3, S-4, S-5, S-12 — is one unit. The **authority items** — S-6, S-7,
S-8, S-10, S-11, S-13, S-15 — are local and independent, and each closes a live fail-open. Y-1, Y-2 any time. None is
held for the fold. The codec layer takes Noise's published vectors and FIPS 203's as known-answer tests; the full
suite's vectors are produced by two independent implementations and exchanged before they are pinned. Whether the
authority items fold ahead of the session is the operator's.

**What the fold encrypts.** S-1 encrypts direct connections. A relayed or stored message is signed and not encrypted
unless `EXTENSION-ENCRYPTION` seals it, and the fold's text says so where it states P-2.

**A removal deletes its tests in the same unit.** This proposal removes from landed text: the nonce and
`invalid_nonce`; leg 3; `hello` as an exchange; `encryption`, `compression`; `connection_sequence_error`;
`supports_revocation`; revocation by path unbinding; W7 Knob 3's `δ`; `capability_denied` for expiry; `revoke`'s
`scope_exceeds_authority`; `unregister`'s signature removal; durable ingestion of carried entities; the default self-grant and its three
rationale paragraphs.

## §7 Every other home the edits touch (by subject)

| subject | homes |
|---|---|
| the nonce, `invalid_nonce` | §3.3 401 row · §3.8 · §4.6 pseudocode and Hardening · §4.7 · §4.11's row · §5.2a's connect-time row · §8.3 · §9.1 |
| `hello` as an exchange | §3.8 · §4.1's flow and *"6 wire messages"* · §4.4 · §4.5 *Negotiation* · §4.7 · §9.1 · §4.3 |
| leg 3 | §4.1 · §4.8 · §6.11's rationale · §9.1 |
| `encryption`, `compression` | §3.8 · §3.13 · §4.5 · §9.3 |
| the session's framing and close | §1.6 · §6.11 (a′) · §6.12 · §6.13 (b) |
| what a session carries | new §4.2a · §1.4 PD-2 · §3.3 · §6.11 (b) |
| the request's `audience` | §3.2 · §5.2 · §6.5 · §1.4 |
| validity and expiry codes | §5.5 · §5.6 · §5.7 · §6.2 W7 Knob 3 · §3.3 · §5.2 · §5.2a · CAP-6 |
| renewal, handshake lifetime | §4.2 · §4.4 · §3.6 `policy-entry.ttl_ms` · §6.2 CAP-4 · §6.9a.2 |
| revocation | §5.1 the algorithm and *"Revocation is a tree operation"* · §3.5 *"Convention, not requirement"* · §5.2 step 4 and its performance note · `supports_revocation` (§5.1, §5.2, §9) · §6.2 `revoke` and its authorization paragraph · §3.6 the revocation type · §9's revocation rows |
| `unregister` | §6.2 · §6.13(a) · §9 |
| signatures and carriage | §3.5 · §6.5 ingestion, *Scope*, *Cross-peer sync* · §5.5 `check_creator_authority` · `EXTENSION-ATTESTATION` §4.0 · `EXTENSION-CONTINUATION` §3.2 |
| the signing rule | §7.3 |
| restrictions | §2.10 · §5.6 *Constraints* · §5.7 *Unknown fields* · §6.13 manifest · `EXTENSION-QUERY` §5.5 · `EXTENSION-COMPUTE` §5.5 |
| mints at a caller's request | §6.2 `register`, `process_registration`, the grant issuance contract, the default self-grant (deleted), `configure`, *Writing policy entries*, *Handlers handler — write authorization* · §3.6 `requested_scope` and `system/capability/policy-entry` · §6.8's serve-bound row for a handler with no `max_scope` · `EXTENSION-CONTINUATION` §3.6a, §3.7 · `EXTENSION-IDENTITY` §6.0a · §6.2 `unregister`, `delegate` |
| the threat model | new §1.12 · §6.7 · §3.13 · every sentence in either corpus that claims a channel property cites its row |

Extension homes other than those named are the companion's.

## §8 What the check set must drive

Ids are stable; withdrawn ids are not reused (K-7, K-14, K-16b, K-19, K-20, K-21, K-27, K-30, K-31, K-32, K-33, K-35).

| id | requirement | item |
|---|---|---|
| K-1 | A wrong prefix, malformed offer, wrong-length `M1`, or plaintext before the exchange → close with no byte; a failed decryption ends the session with no byte | S-1 |
| K-2 | An offer altered on the path, or a forged retry → the initiator fails an AEAD tag in `M2` and closes; a tamper of only `M2`'s payload tag → the initiator closes | S-1 |
| K-3 | **Responder harness:** a responder proof with wrong `binding`, wrong `role`, a bad signature, a `system/peer` that does not derive, an unverifiable `key_type`, or a `peer_id` other than the dialed one → the initiator closes and never sends `authenticate` | S-2 |
| K-4 | An `authenticate` proof with a foreign `binding` → `401 authentication_failed`, then the session ends | S-2 |
| K-5 | After establishment the responder sends an EXECUTE and it is dispatched | S-4 |
| K-6 | `audience` ≠ local → `400 invalid_request`; a leaf link whose well-formed `grantee` is not the `author` → `403 capability_denied` | S-5 |
| K-8 | `connect:renew` returns a fresh grant; after a policy withdrawal plus `revoke`, renew does not return the scope; after `revoke` alone, renew returns a new token; expired → `403 capability_expired`; not yet valid → `403 capability_not_yet_valid`; a handshake token carries its entry's `ttl_ms`, `default` included | S-6 |
| K-9 | A `peer_id` with a non-minimal or ten-byte varint → `400 invalid_request` at `authenticate` | Y-2 |
| K-10 | A frame with a non-canonical feature before a well-formedness fault → `400 invalid_request` | §5 |
| K-11 | No plaintext after the exchange, either direction; `M1` carries an ML-KEM encapsulation key | S-1 |
| K-12 | A responder offered `[unknown, suite]` answers retry `0x01`; an injected retry → the initiator fails `M2′`; a second retry, an unoffered `k`, `0xFF` → abort, and the next dial carries the identical offer; `M1′` has fresh ephemerals | S-1 |
| K-13 | All-zero X25519 output, wrong-length `M1`/`M2`, an `ek` failing FIPS 203 §7.2 → abort; a ciphertext under 17 bytes, an unknown type, a replayed or reordered transport message → the session ends | S-1 |
| K-15 | A responder proof whose `signer` ≠ the included `system/peer`'s hash → the initiator closes; an initiator's `signer` ≠ the identity built from `authenticate` → `401 authentication_failed` | S-2 |
| K-16 | Every operation a peer declares that signs caller-supplied material refuses a bare hash | S-11 |
| K-17 | **Not driven by the check set** — a discovery dial is an implementation API; the seat's own tests | S-2 |
| K-18 | A peer with an empty floor grants nothing when dialed or dialing; a serving peer grants its floor in both roles | S-4 |
| K-22 | An EXECUTE whose `author` is another peer → `401 not_session_author`; a response answering nothing outstanding on that session is discarded | S-12 |
| K-23 | Delegate A→B→C; revoke B's token at A → C's request `403 capability_revoked`; revoke C's token → refused; a holder revoking with a token not covering `revoke` → `403 capability_denied`; rebinding a revoked capability's path → still revoked; a `revoke` grant whose `resources` do not cover the target's marker path → `403 capability_denied`; `unregister` after rebinding `grants/{pattern}` → the other token's signature still bound | S-7 |
| K-24 | S-8's boundaries at a declared `S`, stamped relative to the `now` the peer reports (its `hello` `timestamp`), at a declared margin of at most 2 s; a future-dated link → `403 capability_not_yet_valid`; `ttl_ms: 0` → `403 capability_expired`; an expired capability outside its scope → `403 capability_denied`; a link expiring after its parent → refused; a link with no `expires_at` under a parent that has one → refused; under `max_delegation_ttl` a link with no `expires_at` → refused | S-8 |
| K-25 | A draining peer answers `503 session_closing`; both ends send `CLOSE`; an EXECUTE crossing a `CLOSE` is never executed; a transport ended before `CLOSE` → `connection_broken` | S-1 |
| K-26 | Past each pre-authentication bound → closed with no byte; EXECUTEs behind a refused `authenticate` are never admitted | S-1 |
| K-28 | A junk signature delivered first at a slot does not suppress the genuine one | S-10 |
| K-29 | An unknown `delegation_caveats` key → `403 capability_denied`; an undeclared constraint key → that entry skipped; an unknown field beside the containers → ignored; an unknown field inside a declared structured value → entry skipped | S-13 |
| K-34 | Signatures, `system/peer` entities and links carried in any `included` → absent from store and tree after the request, and found by a handler during it; a `tree:put` of a signed entity with its signature carried → both bound; a granter that does not resolve through the request's view → refused | S-10 |
| K-36 | A transport message split across two WebSocket messages, and two in one → the session proceeds | S-1 |
| K-37 | `register` with a scope the caller's token does not cover → `403 scope_exceeds_authority`; one it covers → exactly that grant, `expires_at` equal to the token's, `parent` the token; any handler declaring no scope, the peer's own included → an empty grant, and a `tree:get` it sub-dispatches → `403 capability_denied`; `configure` beyond the caller → `403 scope_exceeds_authority`; a `register` whose token expires within the skew window → `403 capability_expired` and no grant stored; a token persisted by `register`, later presented by hash and not carried → `403`; `unregister` at a revocation marker's path → `404 not_registered`, marker still bound | S-15 |
| K-38 | Register under a token, then `revoke` the token → the handler's next impure operation `403 permission_denied` (§6.8); register under a token that expires → after it, `403 permission_denied`; `configure` a restricting entry under a token beside a wider `default`, then revoke or outlive the token → `request` from that peer mints nothing, neither from the entry nor from `default`; `resume` with a capability not covering the target → refused | S-15 |

**The adversary harness `[MUST]`.** K-1, K-2, K-11…K-13, K-22, K-25 and K-26 are driven through an active party on the
path — a proxy that can read, inject, drop, reorder, replay, truncate and rewrite. An honest-peer probe cannot observe
that encryption is on: a peer whose cipher states were never used passes every honest-peer probe. The responder
harness (K-3) is rust's. The cross-implementation half — two implementations' peers over a real transport, including
a browser — runs on the application tier's rig (`entity-browser-rust`). A row that cannot be driven through the wire
or the harness is reworded to what the wire shows; it is never satisfied by assertion.

## Cell disclosure

**Read from:** `entity-core-keystone` `f4b7317c` `2026-10-12`, `tools/scope-cell-table.py` (L1 `check_permission`, L2
`check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L2-RES-IN-concrete` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-IN-trailingS` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-IN-Sinterior` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-IN-bareS` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-IN-NEVER_MATCH` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-GX-concrete` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-GX-trailingS` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-GX-Sinterior` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-GX-bareS` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |
| `L2-RES-GX-NEVER_MATCH` | `no vector` | §5's §6.3 item: for a foreign-granted capability `grant.resources` is read in the granter's frame, not the local one; for a capability the local peer granted the two frames are one value |

**No cell:** the session (S-1…S-4, S-12), the audience (S-5), validity and revocation (S-6, S-7, S-8) are checked
before or beside scope evaluation and change no dimension's matching. S-10 decides what is persisted. S-11 governs a
key's use. S-15 adds call sites of the existing L3/L4 `scope_subset` at `register` and `configure`, and deleting the
default self-grant changes the grant a no-scope handler holds, not how any grant is matched. S-13 denies on
`delegation_caveats` and `constraints`, which are not grant dimensions. Y-1 and Y-2 are wire and status text.
