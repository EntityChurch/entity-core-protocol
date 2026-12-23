# PROPOSAL — post-0.8.3.33 -O: an entity's format is set by who must compute its hash, and authority travels in the format it was issued in

**Status:** DRAFT 3 — 2026-11-24. **For build after the current release**. It folds when two implementations have built
O3 and a check set drives the required configurations of §7 at them.
**Draft 3** (after three implementations read DRAFT 2 against their code, and one ran a full check surface in C1): an
entity a party signs before another stores it takes the format the signature's target declares, a fifth row (O8); a
root issued before any session to its holder takes a format the holder is known to run, not the floor, and a link reads
its format from its parent's `content_hash` (O3); a receiver refuses a chain only when it **cannot verify** its format,
and *advertised* governs what a sender and an issuer may rely on (O1); a link's signature travels with it in the link's
format (O3); a kept entity is stored and looked up under the hash it carried (O4); §7 adds delegation, signing and
whole-surface requirements, and §8 a second guard.
**Draft 2** (after a review of DRAFT 1 read against the landed text): three landed sentences that forbid O3 and that
DRAFT 1 left in place are now amended (O7); *known to run* is defined as the party's advertised `hash_formats`, and
the content row says what a reader that does not run the format gets (O1); a sender SHOULD NOT present a chain to a
receiver that does not advertise its format, and the route by which authority moves to another format is stated
(O3); §7 adds the configuration that checks the content row's refusal (C4) and names the single non-floor network
(C3).
**Tier:** core, with an extension half (§6) that folds beside it.
**Proposes:** the `content_hash_format` of every entity a peer authors is fixed by **one** rule — *a format every party
that must compute the hash is known to run, chosen once by the author and never re-derived* — in place of five
statements keyed on five different properties; and, as the one consequence that changes behaviour, **a capability
chain is carried in the format it was issued in**, on any session whose receiver runs that format, instead of being
re-minted for every session whose active format differs.
**Requirement:** a site that authors or verifies an entity can determine its format from what the entity is and who
must compute its hash, with no global default; and one grant has one hash, so one revocation marker ends it.
**Origin:** building the hash-agility path at three independent implementations in the configuration where a peer's
home format differs from a session's active format. Every defect in §1 was found by building or by running a check in
that configuration; none was found by reading the text.
**Layer:** §1.2 *Peer home format* · §1.8 item 1 · §4.2 *the authenticate exchange delivers* · §4.5 *Single active value* ·
§4.5a lead and items 1, 1a, 2, 3, 4, 5 · §5.5 *Cap-chain format-code freeze* · §9 *Authoring under the active
`content_hash_format`*.
**State:** no new type, field, status code or wire shape. One rule restated as a single rule with four arms (O1, O2).
**One MUST withdrawn** (item 5's prohibition on carrying a chain on a session of another format, and the re-mint it
requires), and **one MUST narrowed** to what its own section already permits (§4.5's prohibition on *transmitting*
an entity outside the active format becomes a rule on *authoring*, which is what §4.5a item 2 states). One MUST made explicit that the text implied (O4). One false build-state sentence removed (O6).
**Term:** none new. *Issued in* is used in its ordinary sense.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **O1** | **One rule `[MUST]`.** An authored entity's `content_hash_format` is a format **every party that must compute its hash** runs, where a party runs a format **if it lists it in its advertised `hash_formats`** (§4.5). The author fixes it when it authors the entity, and no party re-derives it under another format (§1.8). Content is the one row whose later readers are not known to the author: it takes the author's home format, and a reader that does not run it refuses it `400 unsupported_content_hash_format` (§1.2) | §4.5a, new lead paragraph |
| **O2** | **The four arms that follow from O1**, stated once as a table: *anyone, with no exchange* → the floor · *the two ends of one session, for that session* → the session's active format · *a capability issued to another party* → the active format of the session it is issued on · *content and substrate* → the home format | §4.5a, replacing items 1 and 2's lists |
| **O3** | **A capability chain is carried, not re-authored `[MUST]`.** A root is authored in the active format of the session it is first handed over on. A link continues its parent's format (the §5.5 freeze, unchanged). From then on the chain travels as its original bytes, like content, on **any** session whose receiver runs its format. A receiver that cannot verify its format refuses it with §1.2's existing code, **`400 unsupported_content_hash_format`**, and a sender SHOULD NOT present a chain to a receiver whose advertised `hash_formats` omits the chain's format. **Item 5's prohibition and the re-mint it requires are withdrawn**, and so is §4.2's reuse condition *"minted under the session's active format"*. Authority moves to another format by expiry and re-issue; an issuer that retires it sooner revokes the old grant | §4.5a item 5, §4.2 |
| **O4** | **Verification is under the declared format `[MUST]`.** *Compute the expected hash from `{type, data}`* means under the format the `content_hash` declares, and a signature is checked against the signed entity's own `content_hash`, never against a recomputation under another format | §1.8 item 1 |
| **O5** | §1.2 names a capability chain as the second kind of persisted entity outside the home format, beside the identity entity | §1.2 |
| **O6** | §5.5's sentence *"Today only `0x00` is in production use; the freeze rule is structurally inert"* is removed. It is a build-state claim, and it is false | §5.5 |
| **O8** | **An entity signed before it is stored takes the signer's format `[MUST]`** (DRAFT 3). Where one party signs an entity's hash and another authors and stores it from fields the request carries (an attestation, an identity certificate), the storing party authors it under the format the carried signature's `target` declares, if it can verify that format, and refuses `400 unsupported_content_hash_format` if it cannot. The signature fixed the hash when it was made, so re-authoring under any other format is the re-derivation §1.8 forbids. A signer SHOULD sign in the active format of the session it submits on, which both ends run | §4.5a lead table, a fifth row |
| **O7** | **The three sentences that forbid carrying are amended.** §4.5's *"MUST NOT transmit an entity whose `content_hash_format` is outside the negotiated active value"* becomes a rule on authoring; item 1a's 0.8.2.29 paragraph keeps the identity pin's reach into item 2 and drops *"the only entity that is"*; item 3's relay of a received entity across a format boundary is carried bytes, and only *translation* stays out of v1 scope. **The first two already contradict item 2 for content in the landed text**, so this repairs an existing inconsistency as well as making room for O3 | §4.5, §4.5a items 1a, 3 |

**What this proposal does not do.** It does not change the §5.5 freeze: a chain's own links share one format, and
crossing it still needs a re-signing. It does not touch the identity pin (item 1a), the floor (§1.2a), or the
two-content-address-space scope (§1.5). It adds no refusal code and no negotiation.

---

## §1 The defect

### 1.1 What building found

One round of building in the configuration *home ≠ active* found these sites, across three independent
implementations. Each authored an entity under a format the text does not assign to it:

| shape | sites | authored under | owed |
|---|---|---|---|
| session traffic (envelope roots, response roots, the signatures over them, a re-entry frame) | 4 | the home | the session's active format |
| the frames before negotiation (the `authenticate` root, the first frame's proof signature, a pre-negotiation default) | 5 | the home, or a run-wide default | the floor |
| **a capability issued to another party** (`capability:request`'s token, a continuation's result-delivery token, extension-minted grants) | 7 | the home | **no rule says** (§1.2 below) |
| content (a type descriptor's inline constraint, a synthesized null result) | 2 | the floor | the home |
| **a re-derivation** (a fetched entity recomputed under a default; a signature computed over the root re-hashed under the home; seven further recomputations of chain links not yet audited) | 3 + 7 | a default | **nothing** — the entity's own `content_hash` |
| the session's format read before the frame that negotiates it | 1 | the floor (unset) | the negotiated value |

**Every one is invisible when home = active = floor.** That is every single-format deployment and every check run
before the configuration was built. One of them made every authenticated request from a SHA-384-home peer on a
SHA-256 session fail `401`.

**They are one defect.** Each site asked a global *"which format?"* and got an answer that is right for some other
kind of entity. The text invites that question, because it never asks the one that decides it.

### 1.2 Where the text assigns a format, and where two places disagree

| where | keyed on | assigns |
|---|---|---|
| §1.2 *Peer home format* | **where the entity is persisted** | the home, *"uniformly"*, with one named exception |
| §4.5a item 1 | **where it is transmitted**, by a list: *framing, the capabilities it mints for this connection, signatures* | the active format |
| §4.5a items 1a, 1b | **what it is**: the identity entity; the frames before negotiation | the floor |
| §4.5a item 2 | a second list: *content entities* | the home, carried self-describing |
| §4.5a item 5 with §5.5 | a chain's own links | its mint format, **and not transmittable on a session of any other** |

**A capability issued to another party is in two of these at once.** It is persisted — the issuer keeps it, because
it verifies the chain when the chain is presented back to it — so §1.2 says the home. It is transmitted, so
item 1 says the active format, but only for a capability minted *"for this connection"*. **A capability minted for a
session that does not exist yet has no rule at all:** a continuation's result-delivery token, minted before the
dispatch picks its session and presented back on a session its holder will dial; a capability a holder fetches now
and presents later; a dispatch capability rooted at a remote peer, carried back to that peer on the carrier's own
session. Under item 5, the last case cannot be satisfied by the party that holds it, because only the root's issuer
can re-mint.

---

## §2 From first principles: what a format is for, and who has to compute the hash

**A format is part of an address**, not a property of a session (§1.2: the address space is the tuple
`(format_code, digest)`). It is chosen when an entity is authored and never changes, because re-hashing an entity
under another format manufactures a second address for it (§1.8, §4.5a item 4).

**A hash is computed by a known set of parties**, and each of them must run the format, or the hash means nothing to
it:

| who must compute the hash | so the format must be | examples |
|---|---|---|
| **anyone, independently, with no exchange** | one every peer runs: **the floor** | the identity entity (item 1a: *no author-chosen content*, so every consumer derives it); a derive-to-meet key; the frames exchanged **before** a format is negotiated (item 1b) |
| **the two ends of one session, for that session** | one both ends run and agreed for it: **the session's active format** | the EXECUTE and EXECUTE_RESPONSE roots and the signatures over them; anything authored to be read on this session and not after it |
| **the issuer and the holder of a capability, and the verifier, who is the issuer** | one the issuer and the holder both run: **the active format of the session it is issued on** — the one format the issuer *knows* the holder runs | a handshake grant; `capability:request`'s token; a result-delivery token; any root minted for another party |
| **the author, and whoever later fetches the entity by its hash** | the author's own choice: **the home format**, carried self-describing (item 2) | stored entities, trie nodes, results, substrate |

**The third row is why the issuing session decides, and why nothing later does.** The holder must run the chain's
format to verify it before presenting it (§1.4: the sender checks that a presented credential verifies) and to
attenuate it (a link continues its parent's format). The verifier is the root's issuer (§5.5 *root trust*: the root's
`granter` is the local peer, or the local peer signed a multi-signature root), and the issuer authored the root, so it
runs the format by construction. **After issue, no other party has to compute anything in a new format, so no later
session has a reason to change it.**

---

## §3 Why item 5's prohibition goes: every mechanism it could protect, tested

Item 5 was written when one identity had two hashes across two formats, and a capability's `grantee` minted in one
format failed `grantee == author` against an author identity in the other. *One format per session* was the remedy,
and *a chain does not cross a format boundary* was its consequence for cached chains. **Item 1a removed the cause:**
every identity reference is now the floor hash on every session, so `grantee`, `granter` and `signer` are the same
bytes whatever the session's format.

**What would fail if a chain issued in format X were carried on a session whose active format is Y?** Each mechanism,
read in the text:

| mechanism | with a chain in X on a Y session | |
|---|---|---|
| `grantee == author`, `signer == author` (§5.2) | identity references are floor bytes (item 1a) | **holds** |
| chain continuity (§5.5 freeze) | the chain's links are all X; nothing extends it in Y | **holds — unchanged** |
| verification of each link | self-describing: §1.2's format-code interpretation, and §5.5's own sentence that targets *"MAY reference … a different `content_hash_format`"* | **holds** |
| root trust | the verifier is the issuer, which authored the root in X | **holds** |
| the envelope naming the chain | an entity in Y referencing a hash in X is the shape content already has (item 2) | **holds** |
| **revocation (§5.1)** | a marker is keyed by the capability's own hash, format byte included (§3.6). **Under item 5, every re-mint for a new format is a different capability with a different hash, and no text says that revoking one revokes the others** | **item 5 is the mechanism that fails** |

**And the security argument it might have been carrying, stated so it can be checked.** A session's active format is
a preference among formats both peers already accept — a peer advertises in `hash_formats` only formats it will
verify, which is what advertising one means (§4.5) — and each declaration that selects it is covered by its sender's
session proof (§4.6). **A chain's strength is fixed by its issuer,
when it chooses the session to issue on, and no later session raises or lowers it.** An issuer that does not trust a
format does not advertise it and never issues in it. A party that wants a chain in the floor format can always get a
floor session, because the floor is `[MUST · reach]` (§1.2a). So a rule that kept a floor chain off a SHA-384 session
would protect nothing.

**So the prohibition protects no property, and the re-mint it requires breaks one.** It goes. The prohibition on
*authoring* a session-scoped entity outside the active format stays: that is O2's second arm, and it has its own
reason (both ends must compute it, for that session).

---

## §4 The alternatives, and why each is refused

| alternative | what it costs | verdict |
|---|---|---|
| **Keep item 5**; the holder dials preferring the chain's format, refuses locally when it cannot get it, and asks the issuer to re-mint | a dial order per presentation; a second session per format where one is open; a refusal with no wire code; a re-mint whose old and new copies revoke separately (§3); and **no remedy at all for a chain rooted at the peer it is presented to**, whose holder cannot re-mint | refused: it adds four mechanisms to protect a property nothing depends on |
| **Pin every capability to the floor**, as item 1a pins identity | item 1a's test fails: a capability has author-chosen content, so it is not derive-to-meet. And it caps all authority at the floor forever, so a network adopting a stronger home format together (§1.2a's *wholesale migration*, the reason hash agility exists) could never move its authority off the floor | refused |
| **Put the case out of v1 scope under §1.5** | §1.5 is two peers with **no** common format. Here the issuer and the holder share the format by construction. Excluding it would fail result delivery between two peers that negotiated SHA-384 | refused: wrong case |
| **One hash format per network**, or **identity referenced by key bytes rather than by an entity's hash** | both are larger designs that would remove the home/active distinction or item 1a altogether | out of scope; **O is compatible with either** and removes nothing they need |

---

## §5 Proposed text

**§4.5a, new lead paragraph**, before item 1:

> **Which format an authored entity takes `[MUST]`.** An entity's `content_hash_format` is fixed by its author when
> the entity is authored, and is a format **every party that must compute the entity's hash** runs. A party runs a
> format if it lists it in its advertised `hash_formats` (§4.5), and every peer runs the floor (§1.2a); that is what
> an author, a sender and an issuer may rely on. A receiver refuses an entity only for a format it cannot verify
> (§1.2), whether or not it advertises it. No party re-derives a received entity's hash under another format (§1.8).
> The table names the cases; an entity in none of them is content.
>
> | who must compute the hash | format |
> |---|---|
> | any peer, independently, with no exchange (the identity entity, item 1a; a derive-to-meet value; the frames before negotiation, item 1b) | the floor, ECFv1-SHA-256 |
> | the two ends of this session, for this session (EXECUTE and EXECUTE_RESPONSE roots and the signatures over them; a grant scoped to this session) | the session's active format |
> | the issuer and the holder of a capability issued to another party | the active format of the session the root is first handed over on; a link continues its parent's (§5.5) |
> | the signer of an entity, and the party that authors and stores it from the fields a request carries | the format the carried signature's `target` declares; a storer that cannot verify it refuses `400 unsupported_content_hash_format` (§1.2) |
> | the author, and whoever later fetches it by hash (content and substrate, §1.2) | the author's home format; a reader that does not run it refuses it `400 unsupported_content_hash_format` (§1.2) |

**§4.5, *Single active value*** — replace *"both peers MUST author every entity transmitted on this session under
it, and MUST NOT transmit an entity whose `content_hash_format` is outside the negotiated active value (§4.5a)"* with
*"both peers MUST author every session-scoped entity they author for this session under it; an entity carried on the
session keeps the format it was authored in (§4.5a)."*

**§4.5a item 1a, the 0.8.2.29 paragraph** (*"The exception reaches item 2 and §4.5's transmission prohibition as
well"*) — replace with: *"**The exception reaches item 2 as well `[MUST]`.** The identity entity is authored at the
floor on every connection, whatever the active format, and item 2's rule on authoring outside the active format does
not apply to it. Without this sentence the pin would make every non-floor connection unestablishable, because the
handshake requires sending it."* The sentences *"and it is the only entity that is. Nothing else in `included` gains
an exemption"* go: an entity carried on the session (item 2, item 5) is not authored for it, so it needs no
exemption.

**§4.5a item 3** — replace its second sentence with: *"Relaying it across a connection whose active format differs is
permitted, as its original bytes; a receiver that does not run its format refuses it `400
unsupported_content_hash_format` (§1.2). Translating it into another format is the cross-content-address-space case,
out of v1 scope per §1.5 (a translator handler's concern, not core's)."*

**§4.5a item 1** — replace the first sentence's list with *"Every session-scoped entity a peer authors for this
connection (the lead table's second row) MUST be content-hashed under the active format."* Keep the reason (*"the
surface where identity-equality is evaluated"*) and items 1a and 1b unchanged.

**§4.5a item 2** — after *"Content entities … travel self-describing"*, add: *"So does a capability chain issued
earlier (the lead table's third row): it is carried as its original bytes, never re-authored for this session."*

**§4.5a item 4** — *"within a single connection there is exactly one `content_hash_format` in play for authored
traffic"* stands; add *"Carried entities, content and capability chains alike, keep the format they were authored
in."*

**§4.5a item 5** — replace the whole item:

> **5. A capability chain travels in the format it was issued in `[MUST]`.** A root issued to another party is
> authored under the active format of the session on which it is first handed over. A root issued to another party
> before any session to it is authored under a format the holder is known to run: one the holder advertised in its
> last session with the issuer, else the floor. A root only its issuer computes is content (the lead table's last
> row). A link continues its parent's format (§5.5), read from the parent's `content_hash`, never from a default. The
> signature over each link travels with it, in the link's format. A peer MAY present or deliver a chain on any
> session whose receiving peer runs the chain's format, and MUST NOT re-author it for that session. A receiving peer
> that cannot verify the chain's format refuses it **`400 unsupported_content_hash_format`** (§1.2), and a peer SHOULD
> NOT present or deliver a chain, or a link delegated from it, to a receiver whose advertised `hash_formats` omits the
> chain's format. A peer that wants authority in another format issues a new grant; the new grant is a
> different capability, with its own hash and its own revocation (§5.1). **Authority moves to another format by
> expiry and re-issue**, and an issuer that retires the old format's grants sooner revokes them.

**§4.2, *the authenticate exchange delivers*** — strike *"and was minted under the session's active format (§4.5a item
5)"*. A previously minted token MAY be returned when it is unexpired, unrevoked and grants the same scope, **and the
remote runs its format.**

**§1.2, *Peer home format*** — replace *"with **one named exception** — the peer's own `system/peer` identity entity"*
with *"with **two named exceptions** — the peer's own `system/peer` identity entity, authored and stored at the floor
(§4.5a item 1a), and a capability chain, stored in the format it was issued in (§4.5a item 5)"*.

**§1.8 item 1** — *"Compute expected hash from `{type, data}`"* becomes *"Compute the expected hash from `{type, data}`
**under the format the `content_hash` declares**"*. Add: *"A signature is verified against the `content_hash` the
signed entity carries, never against a recomputation of it under another format `[MUST]`. An entity a peer keeps is
stored, indexed and looked up under the `content_hash` it carried, never one recomputed under another format."*

**§5.5, *Cap-chain format-code freeze*** — delete *"Today only `0x00` is in production use; the freeze rule is
structurally inert and exists to constrain future format-code transitions when proposed."*

**§9, *Authoring under the active `content_hash_format`*** — the restatement follows §4.5a: *"session-scoped entities
under the session's active format; a capability chain in the format it was issued in, carried; content in the home
format, carried (§4.5a lead, items 1, 2, 5)."*

---

## §6 The extension half

Each of these states or depends on the rule O3 replaces. Each changes only in the sentence named.

| document | site | change |
|---|---|---|
| `EXTENSION-NETWORK` | §6.6 `minted_capability` field semantics | the reuse condition follows §4.2 as amended: same scope, unexpired, unrevoked, **and the remote runs its format**; strike *"minted under the connection's active format"* |
| `EXTENSION-NETWORK` | §6.6 session-record schema | `held_capability` and `minted_capability` hashes are typed `bstr(33)`, which is the floor width. **A capability issued in a wider format does not fit.** Type them as a `system/hash` of the width its format byte declares; `remote_identity_hash` stays `bstr(33)`, because identity is floor-pinned |
| `EXTENSION-SIGNALING` | the dialer's mint | *"authored under the connection's active `content_hash_format`"* stands: it is the third row, issued on that session |
| `EXTENSION-CONTINUATION` | §3.6a `mint_result_deliver_token` | the token is minted **when the dispatch that carries it is sent**, under that session's active format, and its issuance is recorded then; §4.2's `dispatch_capability` is carried in the format its root's issuer chose, and the host peer needs to run that format, which install already checks by verifying the chain |
| every extension operation that mints a capability for another party | its mint | the third row; no per-extension rule |
| `EXTENSION-ATTESTATION` | §6.1 `:create` (and `:supersede`) | the attestation is authored under the format the entitled signer's carried signature targets (O8); with no carried signature, the home |
| `EXTENSION-IDENTITY` | the certificate a device or controller signs before `create_attestation` stores it | O8, by the same sentence |
| `EXTENSION-ROLE`, `EXTENSION-IDENTITY` | role-derived roots; the controller capability | item 5's *before any session* sentence; the role's delegation child moves with its root |

---

## §7 Conformance — requirements a check set must meet

**Three configurations are required, because no one of them separates the arms.**

- **C1 — home ≠ active = floor.** A peer whose home is a non-floor format, on a session negotiated down to the floor.
  Separates the home from the active format.
- **C2 — home = floor ≠ active.** A floor-home peer that also runs a wider format, on a session that negotiates the
  wider one. **Separates the active format from the floor**, which C1 cannot: under C1 a peer that authors session
  traffic at the floor where the active format is owed, or issues a capability at the floor, passes.
- **C4 — home ≠ floor, against a counterpart that does not run the home.** The only configuration that checks the
  content row: the peer's session traffic is accepted, and its home-format content is refused `400
  unsupported_content_hash_format`. Under C1 and C2 the checking party runs both formats, so it can never observe the
  refusal.
- **C3 — home = active ≠ floor** is named, not required: a network that adopted a stronger format together, which is
  the deployment §1.2a describes. It separates the floor-pinned sites (item 1a, item 1b) from everything else.

**What each must drive:**

| requirement | C1 | C2 | C4 |
|---|---|---|---|
| session roots and their signatures are in the active format | ✓ | ✓ | ✓ |
| the frames before negotiation are in the floor format, and a non-floor `authenticate` is `400 invalid_request` (§4.7) | ✓ | ✓ | |
| `capability:request`'s token, and a result-delivery token, are in the issuing session's active format | ✓ | ✓ | |
| **a chain issued on one session is presented on a later session of another active format, and it is accepted** (O3's positive) | ✓ | ✓ | |
| a chain in a format the receiver does not run is refused `400 unsupported_content_hash_format` | ✓ | | ✓ |
| **a reconnect with a different active format returns the same handshake grant** where the scope is unchanged (§4.2) | ✓ | ✓ | |
| a signature computed over a recomputed hash, not the entity's own, is refused (O4) | ✓ | ✓ | |
| a peer's own content (stored entities, type descriptors) is in its home format | ✓ | ✓ | ✓ |
| **home-format content sent to a reader that does not run the home is refused `400 unsupported_content_hash_format`**, and the session itself stays up | | | ✓ |
| **a link delegated from a chain whose format is not the delegator's home is in the parent's format, and is accepted when presented** (DRAFT 3) | ✓ | ✓ | |
| **an entity a caller signs and the peer stores (an attestation, a certificate) is stored under the hash the signature targets**, and its signature is kept (O8) | ✓ | ✓ | |
| **a chain kept by an operation that stores authority (subscribe, install) is found under its carried hash after a reconnect at another active format** (O4) | ✓ | ✓ | |

**C1 drives the whole surface, not a category** (DRAFT 3). A re-derivation shows only where an operation keeps,
rebuilds or delegates a carried entity, and those operations are spread across every extension. A C1 run of the
session layer alone passed three implementations that a C1 run of the full surface found re-hashing carried chains.

**C2 needs an advertisement that is not derived from the home.** A floor-home peer that advertises only its home can
never negotiate a wider format, so a C2 target is configured to advertise a wider format it verifies. **C4's
counterpart lacks the home in what it can verify**, not only in what it advertises.

⚠ **The posture check comes first.** A run in which the session did not in fact negotiate the intended format measures
nothing. Each configuration first asserts the active format and the home it was given, and fails if they are not what
it set.

---

## §8 What moves at an implementation

- **Every site that authors an entity takes its format from the lead table's row, not from a default.** An
  implementation with a single *"default format"* setting will have the §1 defects. A closed list of the floor sites,
  enforced by a test, is the cheapest guard. **It cannot see a link minted under a default**, because a link is not a
  floor site: the second guard is that every link construction reads its parent's `content_hash` (a scan of every
  construction that names a parent). **And it cannot see a keep**: the third is that no site rebuilds a received
  entity from `{type, data}` and stores it under the recomputed hash.
- **A capability issued to another party is minted when it is handed over,** under that session's active format.
  Where the mint happens before the session is chosen, it moves after.
- **Re-mint-on-format-change logic may be removed.** It stays conformant (a new grant is always allowed), but each
  re-mint is a second capability to revoke.
- **A receiver accepts a carried chain in any format it runs.** The landed §4.5 *did* tell a receiver to refuse one
  (*"MUST NOT transmit an entity whose `content_hash_format` is outside the negotiated active value"*), and so did
  item 1a's *"the only entity that is"*. O7 removes both. A receiver that built either as a refusal must stop.

---

## §9 Review — the seven questions

1. **Rules added and removed.**

   | rule | replaces | |
   |---|---|---|
   | O1/O2 the one rule and its table | §4.5a item 1's list, item 2's list, §1.2's sentence | a restatement: every arm is a landed assignment, now keyed on one property |
   | **O3** a chain travels in its issued format | **§4.5a item 5** and §4.2's reuse condition | **a reversal**, argued in §3 |
   | O4 verify under the declared format | §1.8 item 1's *compute expected hash* | made explicit; three §1 defects read it the other way |
   | O5 the second §1.2 exception | §1.2's *one named exception* | a consequence of O3 |
   | O6 remove a false sentence | §5.5 | removal |
   | O7 the transmission prohibition becomes an authoring rule; relay is carried bytes | §4.5 *Single active value*, item 1a's 0.8.2.29 paragraph, item 3 | a narrowing: the landed text already contradicted item 2 for content |
   | **O8** an entity signed before it is stored takes the signer's format (DRAFT 3) | none: the case had no rule, and the landed text made it §1.2a's two-space price | an addition, derived from O1: the signer is the party that fixed the hash. **The alternative, the storer's format advertised so a signer can sign in it, is refused**: a floor-only signer could then never have a statement stored by a peer whose home is not the floor, which breaks `[MUST · reach]` (§1.2a) |
   | item 5's *before any session* root (DRAFT 3) | DRAFT 2's *"authored under the floor"* | a narrowing of DRAFT 2: the floor is the fallback, not the rule, by §4's own argument against pinning authority to the floor |

2. **Remove-one.** Without O3 a token minted for a later session has no rule, and a remote-rooted chain cannot be
   presented across a format change by anyone who holds it. Without O4 the re-derivation defects stay conformant on a
   plain reading. Without O1/O2 each site keeps choosing from five sentences. O5 and O6 follow from the text.
3. **Derivation.** No new primitive. O3 uses §1.2's existing self-describing hashes, §5.5's existing freeze, and §1.2's
   existing `unsupported_content_hash_format` refusal.
4. **Defect first.** §1.1: about twenty sites at three implementations, one of which failed every authenticated request
   from a non-floor home. §1.2: a case with no rule.
5. **The ledger.** One MUST removed (item 5's prohibition and its re-mint), one condition removed (§4.2), one sentence
   removed (§5.5). One MUST narrowed from transmitting to authoring (O7). One MUST made explicit (O4). One SHOULD
   added (O3: do not present a chain to a receiver that does not advertise its format). The table replaces two lists.
   **Net normative sentences: fewer.**
6. **Reduction verdict.** *Merge*: five format statements become one rule. *Drop*: item 5's prohibition. Searched:
   this document's §1.2, §1.5, §1.8, §4.2, §4.5, §4.5a, §5.1, §5.5 and §9. **DRAFT 1's search was by the rule's
   words inside §4.5a and missed three statements of its subject elsewhere**: §4.5's *Single active value* bullet,
   item 1a's 0.8.2.29 paragraph, and item 3. DRAFT 2 searched every sentence that says what may be *transmitted*,
   *relayed* or *carried* on a session, in this document and the extensions in §6; the proposals that introduced the freeze,
   the negotiation semantics, the identity pin and the floor; the extension corpus (`EXTENSION-NETWORK`,
   `-SIGNALING`, `-CONTINUATION`, `-ROLE`, `-IDENTITY`, `-COMPUTE`) for every statement of a chain's or a token's
   format.
7. **Band and regime.** Band A, authority invariants. §3 is the authority argument, and it is made on mechanisms, not
   on convention.
