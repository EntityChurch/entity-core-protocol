# PROPOSAL — post-`0.8.3.30` B: one floor peer reaches every other, and the core stabilizes on it

**Proposes:** the stabilization fold, `0.8.3.31`. It names the three kinds of MUST the core carries, then sets the
floor (crypto and transport) as one of them. It also folds the open corrections it carries from other proposals.
**Nothing in it adds an option.**

**Status:** **FOLDED 2026-11-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.31`** (with `ENTITY-NATIVE-TYPE-SYSTEM` 4.11), at DRAFT 3. Built at the reference implementation and at both other reference implementations under its gate (exit 0 at every seat), and measured at the conformance anchor: `942 · 0F` on all five of its peers, executed set `1634746f…`. **Was:** **DRAFT 3, 2026-10-23** `[operator]`. §0a names three kinds of MUST, and every floor item is the reach
kind. The transport floor is **TCP for a listener**. **The WebSocket listener goes from MUST to SHOULD**, because a
browser reaches it only over `wss://` with a certificate it trusts, and that is a deployment property. §3a's three
sentences stand, under the SHOULD. DRAFT 2, 2026-10-23. DRAFT 1, 2026-10-22: built at the reference implementation
(go `20eec7d`, gate exit 0). **Next:** the reference implementation reads DRAFT 3; the conformance anchor reviews and
measures. It folds with `PROPOSAL-POST-0.8.3.30-C-A-SIGNATURE-MEANS-WHAT-ITS-MATH-SAYS-AND-THE-INVARIANT-POINTER-IS-WHERE-YOU-LOOK`
when both measure `0F`. **After this fold the core is called stable** `[operator, 2026-10-22]`.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, anyone building a peer from the text.

**Requirement:** a developer who builds a native peer from the text, makes no optional choice, and listens, is
reachable by every other such peer, and reaches every such listener. And a reader of the core can tell **which MUSTs
make a peer work** from **which ones decide whom it can reach.** **Origin:** the operator's questions of 2026-10-22
(*how many reasonable choices end in peers that cannot talk?*) and 2026-10-23 (*what does each MUST cost, and which
ones are a working peer?*). **Research:** the v7.70 design record `PROPOSAL-V7-V7.70-CONTENT-FORMAT-STANDARD-COMPLIANCE-AND-DIVERGENCE`
(pre-split archive), which set SHA-256 and Ed25519 as SHOULDs.

**Term:** floor peer — a peer that meets every reach MUST: Ed25519, SHA-256, `ecs`, and a TCP listener if it listens; not a term of the spec.
**Term:** floor listener — a TCP listener accepting `ecs` under §3 item 1; not a term of the spec.
**Term:** reference build — any of the three implementations written from the text; not a term of the spec.
**Term:** reach MUST — a MUST whose violation leaves a peer working with the peers that share its choices, and unreachable by the rest (§0a); the spec's word for meeting all of them is *floor-conformant* (§4.0a).

**Configuration space:** **before:** three reach-cutting choices (transport, hash format, key type). **After:**
zero among floor peers. A floor peer reaches every other floor listener over TCP, `ecs`, SHA-256 and Ed25519.
Reaching a **browser** is a deployment choice (`wss://` and a certificate), named and priced in §3. It is not a
reach-cutting choice between floor peers.

---

## §0 The verdict first

| layer | today | after | kind (§0a) |
|---|---|---|---|
| channel | `ecs` MUST (§4.0a) | unchanged | reach |
| hash format | SHA-256 SHOULD (§1.2a) | **SHA-256 MUST on the wire.** The home content format MAY still differ | reach |
| key type | Ed25519 SHOULD (§1.2a, §4.5 default) | **Ed25519 MUST**, verified by every peer and held by every floor identity | reach |
| transport, listening | no floor | **a peer that listens accepts `ecs` over TCP** | reach |
| transport, browser | no floor | a peer that wants browser dialers **SHOULD** serve `ecs` over WebSocket, and a browser reaches it over `wss://` | — (a SHOULD) |

## §0a Three kinds of MUST

The core carries over four hundred MUSTs and, until now, one distinction among them: §4.0a's *floor-conformant*. A
peer developer cannot tell the MUSTs that make a peer work from the ones that decide whom it can reach. This fold
names the three kinds, and states it in §1 as the reading of every MUST:

| kind | break it and… | examples |
|---|---|---|
| **correctness** | the peer gives wrong answers, or fails with a peer that made every choice it made | ECF encoding, content hashing, signature verification (§7.3), envelope and capability verification (§5) |
| **security** | a party the peer did not authorize can act on it, or on its users | verification before authority, capability checks, resolution integrity (§1.8) |
| **reach** | the peer still works with the peers that share its choices, and cannot reach the rest | `ecs` (§4.0a), SHA-256 and Ed25519 on the wire, a TCP listener |

**A conformant peer meets every correctness and security MUST. A floor-conformant peer also meets every reach MUST.**
That is §4.0a's existing reading of `ecs` (a `plain`-only peer is *"not floor-conformant"*), now stated for the whole
document. **A reach MUST is proposed only with its cost, what it limits, and its effect on the configuration space**,
and this proposal states those for each one (§2, §3).

**Tagging the existing MUSTs** by kind is not part of this fold. The fold states the three kinds and tags the reach
MUSTs it touches. Tagging the rest is owed work, done section by section, and it is the base for a minimal-peer
reading of the core.

## §1 The text, §1 (*Conformance*)

> **Three kinds of requirement `(0.8.3.31)`.** A requirement in this document is one of three kinds. **Correctness:**
> a peer that breaks it gives wrong answers, or fails with a peer that made every choice it made. **Security:** a
> peer that breaks it lets a party it did not authorize act on it. **Reach:** a peer that breaks it still works with
> the peers that share its choices, and cannot reach the rest. A **conformant** peer meets every correctness and
> security requirement. A **floor-conformant** peer also meets every reach requirement, and is marked here
> `[MUST · reach]`. Two floor-conformant peers can always talk.

## §2 Ruled — the crypto floor `[MUST · reach]`

1. **§1.2a's first sentence** → *"**Standard compliance is Ed25519 + SHA-256, and it is the floor `[MUST · reach]`
   (0.8.3.31).** Every peer supports SHA-256 (`content_hash_format = 0x00`) on the wire and includes `ecfv1-sha256`
   in its `hash_formats`. Every peer verifies Ed25519 and includes `ed25519` in its `key_types`. A floor peer's
   identity key is Ed25519."* The list of what a peer MAY do keeps its first and third items. The second becomes:
   *"a peer that omits SHA-256 or Ed25519 is conformant and not floor-conformant"*.
2. **§4.5's table** is unchanged. The defaults already are the floor values.

**Cost:** none measured. Every reference build and every M1 peer at the anchor already does both. **What it
limits:** nothing. A closed SHA-384 or BLAKE3 network stays conformant, and `hash_formats` and `key_types` still
negotiate. **Configuration space:** removes two reach-cutting choices. **Why v7.70's SHOULD is not kept:** a
developer who read SHOULD and built a BLAKE3-only peer was conformant and reached nobody, and nothing told them
where the floor was.

## §3 Ruled — the transport floor

1. **§4.0a, after *"The floor is per peer"* `[MUST · reach]`:** *"**A listening peer accepts `ecs` over TCP
   (0.8.3.31).** It MAY listen on any other transport besides. A peer that only dials needs no listener. A peer that
   cannot open a TCP listener (one running in a web page) is conformant and not floor-conformant as a listener. A
   connection within one process or one page crosses no network and is outside this rule."*

   **Cost:** none measured among the reference builds. go, rust and py each listen on TCP and publish a `tcp`
   profile. The anchor is asked to confirm it for M1. **What it limits:** nothing a native peer does. **Why TCP:**
   every native stack has it, it is `EXTENSION-NETWORK`'s default live transport (§6.5.2a), and it needs no HTTP
   machinery in front of the stream.

2. **§4.0a, the browser sentence, SHOULD:** *"**A peer that wants browser dialers SHOULD accept `ecs` over a
   WebSocket** (`EXTENSION-NETWORK` §6.5.2b). A browser on a secure page reaches it only over `wss://`, with a
   certificate the browser trusts. That certificate is a deployment property this document cannot require."*

   **Why not a MUST** (DRAFT 1 and 2 had it as one): a MUST does not deliver what it was for. go's floor listener
   publishes `ws://`, and a browser on an `https` page refuses it as mixed content. A MUST WebSocket listener without
   a certificate reaches no browser on a secure page. With a certificate, reaching browsers is a deployment the
   operator of a peer chooses. **Cost, for a peer that does it:** a second listener, an HTTP upgrade parser in front
   of the stream (more attack surface), and a certificate. Most stacks have a WebSocket library: go and rust already
   ship one, and py has none.

### §3a Under the SHOULD — three sentences the reference build found missing

They hold for any peer that serves the WebSocket listener:

1. **The WebSocket listener is not the stream-transport listener.** A byte stream on the stream transport that does
   not open with a Flight 1, an HTTP request line included, is still closed with no byte. The reference build tried
   the same port and its own gate refused it.
2. **Where the address goes.** A peer that publishes its own transport profiles (`EXTENSION-NETWORK` §6.5.1a)
   publishes this one, as a `websocket` profile at `system/peer/transport/{peer_id_hex}/{profile-id}`, where
   `{peer_id_hex}` is the hex of the identity entity's content hash (§3.5). All three reference builds write that form.
   `EXTENSION-NETWORK` §6.5.1a's `{peer_id}` is corrected to it, as wording, in that extension. Publication itself
   stays that extension's SHOULD.
3. **No unspecified host.** A published address names a host a dialer can reach. An unspecified address (`0.0.0.0`,
   `::`) is never published.

## §4 Carried into this fold from other proposals

| from | what folds | what does not |
|---|---|---|
| `PROPOSAL-THE-NEGOTIATION-FLOOR-CARRIES-ONE-OF-THREE-FIELDS-AND-4.5A-IS-ABSENT-ENTIRELY` | the §9.1 rows: an empty `hash_formats` intersection → `400 incompatible_hash_format`; `key_types` mutual verifiability → `400 unsupported_key_type`; §4.5a items 1–2 (author under the active format); §4.5a item 4 (never re-derive a received identity's hash). The §9.2 row for §4.10(c) admission | its vector-naming delta. Its precedent (`AGILITY-UNKNOWN-1`) no longer exists in any spec |
| `PROPOSAL-THE-V7.75-CLOCK-SCHEDULES-A-RETIREMENT-THAT-ALREADY-HAPPENED-UNDER-ANOTHER-NAME` | its two edits, retargeted to §6.9a.0 (`default` entry) and §6.9a.4 (*`debug_open_grants` retirement*), plus §6.9a's *"or equivalent debug-mode wildcards"*. All three then say the same thing: a **declared** wide policy is conformant, and a **hardcoded** one is not | — |
| `PROPOSAL-POST-0.8.3.30-C-…` | the signature text (F173, F174, F175) and CS-5. It replaces A, which is declined | — |

## §5 What this does not do

No new channel, transport, record or negotiation. Nothing from the banked channel set. No change to `once`, which
has its own banked proposal.

## §6 What a check set must drive

| row | input → answer |
|---|---|
| floor declarations | the peer's `hello` lists `ecfv1-sha256` in `hash_formats` and `ed25519` in `key_types` |
| floor identity | the peer's identity `key_type` is `ed25519` |
| floor listener | a TCP dial to the listener, under `ecs`, completes the session, and the session's peer is the target |
| WebSocket listener *(profile row, for a peer that declares one; not a floor row)* | a WebSocket dial to the declared address, under `ecs`, completes the session, and the session's peer is the target. A published `websocket` profile's host is not unspecified |
| empty format intersection | `authenticate` declaring only an unsupported format → `400 incompatible_hash_format` |
| key type not verifiable | `authenticate` from a `key_type` outside the responder's set → `400 unsupported_key_type` |
| §6.9a | **no row.** A wording correction; a declared policy and a hardcoded one are indistinguishable on the wire |

## Cell disclosure

**Read from:** `entity-core-keystone` `785ef691` `2026-11-06`, `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134 live). The vector column is the table's own source read of check names, not an execution.

**No cell:** the crypto floor, the TCP listener, the WebSocket SHOULD and the three kinds of requirement say which algorithms, transports and bindings a peer supports and how a requirement is classified. The table enumerates scope evaluation, not negotiation, transport or conformance classes.

## Amendment log

- **2026-11-06, FOLDED** as `0.8.3.31`. **Made at the fold:** §3a places the published `websocket` profile at `system/peer/transport/{peer_id_hex}/{profile-id}`, and §3.13 still placed a remote peer's transports at `system/peer/transport/{peer_id}/{protocol}` in three sites (its prose, the WebSocket discovery sentence and the path table). One subtree with two key forms is read at one form and written at the other, so §3.13's three sites now name `EXTENSION-NETWORK` §6.5.1a's profile path. §1's *Conformance* section does not exist; the three kinds of requirement open §9 *Conformance*. §3a's *"a Flight 1"* is folded as *"a binding's opening"*, the core's own term.
- **2026-10-23, DRAFT 3** `[operator]`. §0a and §1: three kinds of MUST (correctness, security, reach). Conformant
  means the first two; floor-conformant adds reach. The transport floor is TCP for a listener. WebSocket goes from
  MUST to SHOULD, because without `wss://` and a trusted certificate it reaches no browser on a secure page. §3a's
  sentences stand under the SHOULD. §6's WebSocket row becomes a profile row. Each reach MUST states its cost, what it
  limits, and its configuration-space effect.

- **2026-10-23, DRAFT 2.** §3a: the floor listener is not the stream listener; *publishes* points at
  `EXTENSION-NETWORK` §6.5.1a and stays a SHOULD there; no unspecified host. §6 splits the listener row from the
  publication row. All three points are from the reference build (go `-22-a` §5), endorsed by the anchor.

- **2026-10-22, DRAFT 1.** Written as the stabilization fold.
