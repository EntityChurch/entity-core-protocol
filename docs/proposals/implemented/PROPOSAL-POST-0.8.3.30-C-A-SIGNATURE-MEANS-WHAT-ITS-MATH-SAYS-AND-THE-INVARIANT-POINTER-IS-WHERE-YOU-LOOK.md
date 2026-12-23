# PROPOSAL — post-`0.8.3.30` C: a signature means what its math says, and the invariant pointer is where you look

**Proposes:** an amendment of `0.8.3.30` §3.3, §3.5, §6.2, §6.5, §6.8 and §7.3. It removes the rules that gave the
invariant pointer an authority role, pins how a signature is verified, restates the pointer as what it was
designed as: a convention for finding a signature, says who keeps a signature after the request that carried it,
adds the one operation through which a party other than the peer stores a signature, and removes the `algorithm`
field from `system/signature`.
**Status:** **FOLDED 2026-11-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.31`** (with `ENTITY-NATIVE-TYPE-SYSTEM` 4.11), at DRAFT 11. Built at the reference implementation and at both other reference implementations under its gate (exit 0 at every seat), and measured at the conformance anchor: `942 · 0F` on all five of its peers, executed set `1634746f…`. **Was:** **DRAFT 11, 2026-11-03.** DRAFT 11 says that §6.9a.1's canonicalization moves a retention and ends none, which is
what was built, and adds its row (amendment log). DRAFT 10 says when a retention ends, the core's own included: when the
authority it serves is no longer bound (amendment log). DRAFT 9 states Ed448's verification exactly: pure Ed448 with an empty context,
its own small-order points, and the Ed25519 bullet's rule for a mixed-order point (amendment log). DRAFT 8 is wording only: four phrases from before DRAFT 7's item 2 are
brought into line with it (amendment log). Nothing to build. DRAFT 7 answers the conformance anchor's build of DRAFT 5: a carried signature is
located by its type, `target` and `signer` and nothing else is a candidate, a pointer compares nothing including the
type, an encoding that is no point is refused, and `keep` judges `identity` as carried (amendment log). DRAFT 4's item 3c and the extension items are built at the reference
implementation. DRAFT 6 answers the conformance anchor's review of DRAFT 5: *held* is retention the protocol can
see, `keep`'s refusals have an order, an unverifiable key type answers §1.5's code, and a key type is verifiable only
once its exact verification is stated (amendment log). DRAFT 5 fixes the
three gaps that build found in `keep`'s request, what it stores, and what *held* means. DRAFT 3 is
built at the reference implementation; DRAFT 4 adds the operation that DRAFT 3's *who keeps a signature* assumed and
did not define (§2 item 3c), and its lifetime.
DRAFT 2 is built at the reference implementation and measured on the conformance anchor's five peers; DRAFT 3 is its
amendment from that round. **Supersedes** `PROPOSAL-POST-0.8.3.30-A-A-SIGNATURE-SLOT-HOLDS-ONE-ENTITY-AND-WHAT-THE-SIGNATURE-DOES-NOT-COVER-IS-FIXED-BY-THE-SLOT`
(DRAFT 3), which moves to `declined/`. Its findings (F173, F174, F175) are answered here by a different mechanism,
and its CS-5 carry moves here unchanged. DRAFT 2 answers the reference implementation's reading and the conformance
anchor's review of DRAFT 1 (F179, and the core items of their review). **Next:** the reference implementation removes its
fallbacks to DRAFT 5's item 3c, the other two reference implementations build the whole, and the conformance anchor measures. It folds with `PROPOSAL-POST-0.8.3.30-B-ONE-FLOOR-PEER-REACHES-EVERY-OTHER-AND-THE-CORE-STABILIZES-ON-IT` and
`PROPOSAL-POST-0.8.3.30-D-AN-ADDRESS-NAMES-A-PEER-OR-IS-REFUSED-AND-A-REMOVAL-OF-NOTHING-IS-NOT-FOUND`.
**Lands with:** the extension-tier companion `PROPOSAL-A-READER-THAT-DOES-NOT-FIND-A-SIGNATURE-ASKS-FOR-IT-AND-THE-VERIFIER-IS-THE-SIGNER-S-KEY-TYPE`
(`entity-system-architecture`), at the same time and not after. Removing the write rule exposes an extension lookup
that counts a signature at a pointer without verifying it over the hash it asks about (F178), and the companion
closes it.
**Carries:** CS-5 (F169), as A carried it: §3.13's `protocol` and `system/connection.transport` comments, and the
paragraph saying a binding runs inside the ordered byte stream its transport provides. Wording; nothing to build.
**Configuration space:** no change.
**Research:** the pre-split design record of the invariant pointer, v4.0 (*foundation: the entity tree as relation
space*, §39), and the v7.44 and v7.74 records quoted in §1.
**Term:** anchor review — the conformance anchor's review of a draft; not a term of the spec.
**Term:** read recipe — §3.5's procedure for *"did B sign H"*; not a term of the spec.
**Term:** finding — a defect a seat filed against the text, by its F-number; not a term of the spec.
**Term:** keeps signature — from *who keeps a signature*, §2 item 3a's paragraph title; plain English, not a term of the spec.
**Term:** conformance anchor — the implementation whose measurements other implementations compare against; not a term of the spec.
**Term:** signature means — from the title; not a term of the spec.
**Term:** small-order, mixed-order, cofactorless, cofactorless equation, equation — Ed25519 and Ed448 curve-point and
verification-equation terms of the cryptographic literature (RFC 8032 and its analyses; *the equation* is
`[S]B = R + [k]A`); used in §2 item 7, not terms of the spec.
**Term:** keep, kept signature — `system/signature:keep` (§2 item 3c) and a signature stored through it; the
operation's name.
**Term:** keeper, junk, path grant, stores signature, signature lasts, lasts — ordinary words: a party that keeps a
signature, an entity at a pointer that does not verify, a grant over paths rather than an operation, and phrases of
§2 item 3c; not terms of the spec.
**Term:** held — a target is held while it is bound at a path in the peer's tree or retained as an effect a
specification declares, apart from the request that asks (§2 item 3c); ordinary words.
**Term:** auto-binding — the removed §6.5 bullet that bound carried signatures; not a term of the spec.
**Term:** relabel — a signature entity whose unsigned `signer` or `target` was rewritten (F173); plain English.
**Term:** genuine signature, bytes verify, math — plain English for a signature whose bytes verify under the
signer's key; not terms of the spec.
**Term:** reference implementation — the implementation that builds a draft first; not a term of the spec.
**Term:** amendment log, five peers — this document's closing section, and the conformance anchor's five measured
peers; ordinary words, not terms of the spec.
**Term:** retention ends, extension companion — plain words: a declared retention that stops holding its targets
(item 3c), and `entity-system-architecture`'s companion proposal to this one; not terms of the spec.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, and extension authors whose handlers look up signatures.

**Requirement:** whether P signed T is decided by verifying a signature under P's key, the same way at every peer.
Where a signature is stored, and what its unsigned fields say, decide only whether a reader finds it.

---

## §0 The verdict first

**The invariant pointer was designed as a discovery convention, and three revisions turned it into an authority.**
The v4.0 design record: *"Without knowing if the signature exists, you know where it would be if it does. This is an
invariant pointer… Discovery without enumeration… Convention is the coordination."* v7.44 made it a MUST only so that a
signature could be **found** to carry a capability chain between peers. v7.74 chose one path for a grant's signature
*"for one read. No path-derivation… No security argument."*

`0.8.3.26` then made the first signature that verified at a pointer permanent (*"a verified binding is never
displaced"*). `0.8.3.30` added a write rule for the pointer (`400 signature_path_conflict`), a *held* pointer, and the
term *signature slot*. Each rule answered a real finding, and each one assumed the rule before it. F173 is what that
stack produces:
- the signature bytes are P's;
- a third party changes the unsigned `signer` field;
- the copy reaches a peer's pointer first and can never be replaced;
- §3.5's read recipe reads the one entity at the pointer and answers *P did not sign T*.

**Remove the permanence and correct the read recipe, and F173 has nothing left to act on.** An entity at a pointer
that does not verify is not P's signature, and a reader treats it as *not found here*. A reader that needs the
signature looks at what it holds, or asks for the same path. None of it needs a predicate that fixes what a pointer may
hold. A DRAFT 3 built that predicate, and it is withdrawn with the rules it defended.

## §1 Why each rule was there, and what replaces it

| rule (landed) | written against | replaced by |
|---|---|---|
| §3.5 *"bound only after it verifies; … never displaced"* (0.8.3.26, S-10) | junk planted at a pointer suppressing the genuine signature, under first-writer-wins | a reader treats a non-verifying entity as not found, and looks further (§2 item 2). Nothing is permanent, so a planted entity suppresses nothing |
| §3.5 *"a write at a signature slot … `400 signature_path_conflict`"*, the held slot (0.8.3.30, D-17, F168) | builds split between relocating a signature and refusing it | a write under `system/signature/` is governed by capability like any other path. A peer decides what its own tree holds |
| §6.5 *"an operation that binds an entity binds the verified signatures `included` carries over it"* (0.8.3.26) | a target-minted credential verified later by a tree lookup (F159) | **nothing.** The bullet is removed, and *carrying persists nothing* holds without exception. A party that needs a signature later keeps it as its own effect (§2 item 3a). The handler that stores authority for later already does (§6.5's second bullet) |
| §3.5 read recipe: *"get entity at path, verify `target == H`, verify `signer == bob_peer_hash`, verify"* | — | the bytes verified over H under B's key, and no field compared at the pointer (§2 item 2). A failure means *not found here*, never *B did not sign* |

**What stays.** The pointer as the place to store and look: a SHOULD in general, and a MUST for chain-participating
capabilities (v7.44), whose purpose is discovery. The defence §3.5's *"the `signer` field is normative"* was written
for, a signature by a different signer accepted in place of the expected one, stated directly (§2 item 2a): the key
is the expected signer's, never one the entity names. The dispatcher's checks of the peer's own grant signature (§6.2) and seed capability (§6.9a), which read the
peer's own pointer and fail closed. §5.2 `signature_verifies`, which reads `included` and already accepts any
candidate that verifies.

## §2 Ruled — the text

1. **§3.5, replacing the paragraph *"A signature is bound only after it verifies `[MUST]` (0.8.3.26)…"* through
   *"…no change of state lets the write succeed."*:**

   > **What a signature means is decided by verifying it, never by where it is stored `[MUST]` (0.8.3.31).** The
   > invariant pointer is where a signature is stored and looked for. What sits there is governed like any other path:
   > a peer decides what its own tree holds, and a write by another party is a write under the capability it was
   > granted. A peer that stores a signature at an invariant pointer SHOULD store one that verifies there. **Nothing
   > is permanent at a pointer**, and nothing in this protocol reads a difference between two signatures there that
   > both verify.

   The sentence after it stays: *"A signed entity counts as its signer's statement only when its signature verifies
   and the signer is one its type's specification entitles; presence in a tree or index is neither."*

2. **§3.5, the read recipe:**

   > To find whether Peer B signed an entity with content hash H: construct path `bob_id/system/signature/{hex(H)}`,
   > get the entity at the path, and verify its `signature` bytes over H under B's key, dispatched from B's `key_type`
   > (§7.3). **The fields locate; the math judges.** At a pointer no field of the entity is compared, its `type`
   > included: the path already names B and H, and the bytes verify over H under B's key or they do not. An entity
   > there with no `signature` bytes is not B's signature found there. In `included`, a candidate is a
   > `system/signature` whose `target` is H and whose `signer` is B, and nothing else carried is one `[MUST]`
   > (0.8.3.31). A reader verifies each candidate the same way, over the hash it is asking about under the key of the
   > signer it is asking about. **If the path is empty, or the bytes do not verify, B's signature was not found there.
   > That is not a finding that B did not sign.** A reader that needs it looks in what it holds (an envelope's
   > `included`, its own tree), or asks for the same path at B or at any peer that holds B's tree. It is an ordinary
   > `get`, and what it returns is verified the same way.

   **Why no field is compared.** The bytes cover H and nothing else; `target`, `signer` and `algorithm` are outside
   them, so anyone holding the entity can rewrite them. A comparison against a field a third party controls can only
   refuse a genuine signature (F173's relabel) and can never admit a false one, which the math already refuses. With
   the comparisons gone, a relabel at B's pointer is B's signature over H, and F173 has no effect to mitigate.

   **Why `included` is located by its fields and a pointer is not.** A reader must agree with every other reader on
   what it found, so each place has exactly one locator. At a pointer the path is the locator, and it already names B
   and H. `included` has no path, so the fields are the locator. A reader that verified every carried signature against
   every key it needs would find a relabel that a field-filtering reader does not, and the two would answer one chain
   `200` and `403`. It would also verify a number of pairs the caller chooses. A relabel carried in `included` is a
   signature filed under the wrong name, not one the reader must find: the caller that holds it can carry the honest
   copy, whose fields any holder can restore. Neither reading admits a false signature. Locating by the fields is the
   one that is bounded.

2a. **§3.5, *"The `signer` field is normative"*, replaced `[MUST]`:**

   > **The key is the expected signer's.** A verifier verifies a signature under the key of the identity it expects
   > (the EXECUTE's `author`, a capability's `granter`, the signer an extension names), never under a key a signature
   > entity names or carries. `target` and `signer` locate candidates in `included` (above); once a candidate is
   > located, they never decide whether it is the expected signer's signature: it is that signer's signature exactly
   > when its bytes verify under the expected key over the asked hash.

   An ingestion of a solicited response is the same rule: `signer` names whose pointer to store the entity at, and
   the entity is stored only if it verifies under that identity's key.

3. **§6.5 *Envelope.included*:** the first bullet (*"an operation that binds an entity binds the verified signatures
   `included` carries over it…"*) is **removed**. *"A signature persists only as part of an effect:"* becomes *"A
   signature persists only as the effect of a party that needs it later:"*, and the two remaining bullets follow it
   unchanged. **Why removed and not made a MAY:** auto-binding wrote at paths the caller's capability does not cover.
   A carried signature by signer S lands at `/{S}/system/signature/…`, in S's namespace, for any S the caller can mint
   a key for, outside every bound keyed to the caller's grant. A `put` of the same bytes is bounded by the capability
   that admits it; auto-binding had no capability behind it at all. Scoping it to signatures over the entity the
   operation binds does not change that, because the caller picks both the entity and the signers. A peer that
   solicited an envelope still keeps what it decides (the third bullet), and every other write is a write under a
   capability.

3a. **§6.5, new paragraph after the bullets — who keeps a signature:**

   > **Who keeps a signature.** A signature is kept by the party that needs it after the request that carried it, as
   > that party's own effect, for as long as what the signature means requires. The core consumes an envelope's
   > signature and a signed response's within the operation, and keeps neither. A peer keeps the signatures over its
   > own handler grants and seed capability (§6.2, §6.9a) at its own invariant pointers; `unregister` removes none
   > of them (§6.2), and each is collectable once its grant is no longer held (item 3c). The holder of a capability keeps its links' signatures while it holds the
   > capability, so that it can bundle them when the chain leaves it (§3.5). **The core decides nothing about an
   > extension's signatures:** an extension whose operation relies on a signature after the request says, in its own
   > specification, which signatures it keeps and over which targets, and keeps them through `system/signature:keep`
   > (§6.2). A kept signature lasts as long as the peer holds what it signs.

   The core can state only the rows whose meaning the core defines. What an attestation, a vote or an identity claim
   means, and so how long it matters, belongs to the extension that defines it.

3b. **§3.5, the v7.44 paragraph** (*"Convention, not requirement — except for chain-participating capabilities"*):
   *"(and that the receiver's resolver/`§2656` ingest expects)"* is removed, and *"(rather than receiving it via
   envelope ingest, which §2656 already binds correctly)"* becomes *"(rather than receiving it)"*. One sentence is
   added after *"…it MUST bind the signature at the invariant pointer path"*: *"A peer that receives such a capability
   and will present it onward keeps its links' signatures itself (§6.5, who keeps a signature): carrying them persisted
   nothing."* The MUST is unchanged. Its cite to an ingestion step went when carriage stopped persisting (0.8.3.26).

3c. **§6.2, a new system handler, after the Connection Handler `[MUST]` for a peer that hosts any handler that keeps a
   signature:**

   ```
   Signature Handler:
     pattern:    "system/signature"
     operations: {
       keep: {input_type:  "system/signature/keep-request",
              output_type: "system/signature/keep-result"}
     }

   system/signature/keep-request := {
     fields: {
       signature: {type_ref: "system/signature"}             ; the signature to keep
       identity:  {type_ref: "system/peer"}       ; the identity `signer` names
     }
   }

   system/signature/keep-result := {
     fields: {
       path:   {type_ref: "primitive/string"}  ; the invariant pointer
       stored: {type_ref: "primitive/bool"}    ; false when a signature that verifies was already there
     }
   }
   ```

   > **`keep` stores a signature at its invariant pointer, and stores nothing that does not verify `[MUST]`
   > (0.8.3.31).** The fields locate: the pointer and the key are the ones `signer` and `target` name. `signer` is a
   > content hash, so the request carries the identity it names: `identity` is required, and it is that identity only
   > when its `content_hash` equals `signer` and it is exactly `{public_key, key_type}` (§3.5). **Both checks are on `identity` as carried `[MUST]`
   > (0.8.3.31):** its members as received, and the `content_hash` of the `system/peer` entity whose `data` is the map
   > as received. A handler that decodes `identity` into a fixed shape and judges the rebuilt value has judged a
   > different identity. The handler derives
   > `signer_peer_id` from `identity` (§7.4) and verifies `signature` over `target` under its key (§7.3, strict).
   > **It checks in this order, and answers the first that fails:** the request against `keep-request`, including
   > `identity` against `system/peer` → **`400 invalid_params`**; `identity` is the identity `signer` names, in the
   > floor shape → **`400 signature_unverified`**; its `key_type` is one the peer verifies (§7.3) → **`400
   > unsupported_key_type`** (§1.5); the bytes verify → **`400 signature_unverified`**; the peer holds the entity
   > `target` names → **`404 target_not_held`**. Every check that reads only the request comes before the one that
   > reads the peer's state, so only a caller holding a genuine signature over T learns whether the peer holds T.
   > **A target is held** while it is bound at a path in the peer's tree, or retained as an effect a specification
   > declares (an extension's stored authority, a version a history extension retains, the peer's own grants and seed
   > capability, and the authority `register` and `configure` store for later, §6.5). **A retention ends when the
   > authority it serves is no longer bound `[MUST]` (0.8.3.31)**, however that happens: the operation that ends it
   > (`unregister`, a policy entry's removal), a plain removal of the binding, or a write that replaces it (a
   > `register` at the same pattern, a `configure` at the same key). The release follows
   > the write that ends the binding, never precedes it. It is decided per target: a target that an authority still
   > bound relies on stays held, so a replacement that relies on the same link releases nothing of it.
   > **§6.9a.1's canonicalization ends nothing: it moves the entry to its canonical key, and the retention moves with
   > it.** The rewritten entry is the same authority, relying on the same chain, so there is no point at which the
   > chain is not held. Content in the
   > content store for no declared reason is not held: when it is collected is the
   > implementation's choice (§6.3), and `keep` never reads it. **`keep` reads nothing from its envelope's `included`:** a target or an identity
   > carried only by the `keep` request is not held, and nothing the request carries is consulted in place of
   > `identity`. Otherwise it stores the entity at `/{signer_peer_id}/system/signature/{hex(target)}`, unless that
   > pointer already holds an entity that verifies, in which case it changes nothing and answers `stored: false`; in
   > both cases it stores `identity` in its content store. Where the signature came from (an envelope's `included`, a
   > fetch, a sync) confers nothing and is not checked: verification is the whole admission.
   >
   > **A kept signature lasts as long as the peer holds its target `[MUST]` (0.8.3.31).** It is retained while the
   > peer holds the entity it signs, in the sense above, and becomes collectable when the peer does not; when it is
   > then collected is the implementation's choice. Holding a signature is never a
   > reason to hold its target. No operation removes a kept signature at a keeper's request: two parties that keep one
   > signature keep one entry, and neither can remove it from under the other. **The identity `keep` stored lasts as
   > long as a kept signature names it**; holding an identity is never a reason to hold a signature or a target.
   >
   > **Authority is on the operation, not on paths.** A caller is authorized for `keep` by a grant naming the handler
   > and the operation, like any other operation (§5.2). The store at the pointer is the peer's own write, made under
   > `keep`'s contract (§6.8, peer-level writes), so no grant over any `system/signature/` path is issued for it, to
   > this handler or to any other. A handler in the peer's own process MAY reach `keep` through its execution
   > context (§6.8); the contract is the same. A peer SHOULD NOT grant tree write under any `system/signature/` path,
   > to its own handlers included: `keep` is how a party other than the peer stores a signature, and a handler of the
   > peer's own keeps one through `keep` as well.
   >
   > **A peer that hosts the handler at `system/signature` registers `system/signature/keep-request` and
   > `system/signature/keep-result`** at `system/type/*`, as §3's handler-op type convention says of every handler it
   > installs. Neither is in the §9.5 floor, which does not move.

   **§3.3, the `400` row:** `signature_unverified` (§6.2) is added to the code set.
   **§6.2, the sentence *"Implementations MUST provide the tree, handlers, connection, and capability handlers"*** is
   unchanged. The signature handler is required of a peer that hosts a handler that keeps a signature, and only of
   that peer.

   **Why a handler.** A signature is the one thing an extension keeps whose natural address is in **another party's
   namespace**: the signer's, not the keeper's. A path grant broad enough to reach every signer's pointer is a
   caller-independent write into every namespace, which is what §2 item 3 removed auto-binding for. A per-signer
   grant cannot be written in advance. Keeping signatures in each extension's own subtree works, but it gives every
   reader one layout per extension, stores the same bytes once per keeper, and repeats *"verify, then store"* in
   every extension. A signature can be stored safely by anyone **because it verifies itself**, so the one thing the
   store has to do is verify. That is one operation, in one place.

   **Why `identity` is required.** `signer` is a hash, and a hash yields no peer_id and no key, even for an
   identity-form key type. Without `identity`, the handler could only look the signer up in what the peer happens to
   hold, so the same request would be kept at a peer that had met the signer and refused at one that had not. With
   it, every peer scores the same bytes the same way. The same reasoning fixes *held*: a peer that counted the
   request's own `included` would accept what another refuses, and the target would be collectable the moment the
   request ended. Content-store presence fails the same test one step later. After a `delete`, a peer that has not
   collected T would keep and one that has would refuse, so *held* is defined by what a request can see (a binding)
   or a specification declares (a retention), never by collection timing. **Why `identity` is stored.** A reader at the pointer verifies under the key of the identity the
   pointer names. For a SHA-256-form key type the identity is the only source of that key, so a signature kept
   without it would pass `keep` and fail at every later reader that had not met the signer. **Why as carried.**
   `identity` is a data map inside `params`, not an entity the request binds, so nothing upstream of the handler
   preserves its members. A handler that drops a member it does not model, rebuilds the two-member identity and hashes
   it gets `signer`, and accepts what a handler that reads the map refuses. The identity it would store is not the one
   that arrived.

   **Why the peer's own handlers too.** A grant over `/*/system/signature/*` is a write into every namespace that
   verifies nothing, whoever holds it. Held by a handler, it reaches whatever that handler is made to write. The
   peer's own handlers have `keep` through their execution context, with the same contract, so they need no such
   grant.

   **Why this lifetime.** A pointer is fixed by signer and target, so it is shared by every party that keeps that
   signature. A keeper that removed it would break every other keeper silently, until a later verification failed.
   Tying the signature to its target needs no record of who keeps it: the peer already knows what it holds, and the
   extension decides how long it holds a target, which is the lifetime it already declares.

4. **§6.5 *Signature binding*, replaced:**

   > **Signature storage.** A peer that stores a signature stores it at the §3.5 invariant pointer
   > `/{signer_peer_id}/system/signature/{hex(target)}`, deriving `signer_peer_id` from the signer's
   > `(public_key, key_type)` (§7.4). A write that names a path is never relocated. The envelope's own signature, whose
   > `target` is the root entity, is consumed by `verify_request` and never persisted.

5. **§6.2, `unregister`:** *"removes no signature — a verified signature binding is never displaced (§3.5, 0.8.3.26)"*
   → *"removes no signature"*.
5a. **§6.8, after *"A grant that is present and fails any check is refused 403 `permission_denied`"*, one sentence, no
   rule:** *"The signature over a peer's own grant is protected by how the peer scopes write capabilities over its own
   `system/signature/`: a party granted a write there can replace it, and the handler then fails closed. It cannot make
   a grant verify that the peer did not sign."* The same holds for the seed capability (§6.9a).
6. **§3.3, the `400` row:** `signature_path_conflict` is removed from the code set. No condition raises it.
7. **§7.3, three sentences `[MUST]`:**
   - **Strict verification.** Ed25519 verification is RFC 8032 §5.1.7 with exactly these refusals, at every
     verification of a signature this protocol defines: `S ≥ L`; an encoding of the public key `A` or of `R` that is
     not canonical (its `y` is not below `p`, or `x = 0` with the sign bit set) or that decodes to no point on the
     curve; `A` or `R` of small order (`[8]P` is
     the identity); and a signature for which the cofactorless equation `[S]B = R + [k]A` does not hold. **Two peers
     must agree on whether the same bytes verify, so the set is exact:** a verifier that refuses more or fewer is
     non-conformant. A lenient verifier accepts `S + L`, which anyone can compute from public bytes (F175); two
     libraries that differ on small-order or mixed-order points split on bytes a third party can write (F181).
     **A mixed-order point is not refused for its order:** the cofactorless equation decides. A mixed-order `A` whose
     signature satisfies it verifies, and a verifier that also tests prime-order subgroup membership refuses more
     than this set. Only the holder of `A`'s key can make such a signature.
     **Ed448** (§1.5) is pure Ed448 with an empty context (RFC 8032 §5.2, not Ed448ph), verified per RFC 8032
     §5.2.7 with the same four refusals, each stated for Ed448: `S ≥ L`; an encoding of `A` or of `R` that is not
     canonical (its last octet has any of its low seven bits set, its `y` is not below `p`, or `x = 0` with the sign
     bit set) or that decodes to no point on the curve; `A` or `R` of small order, which for Ed448's cofactor of 4
     is `[4]P` the identity, the four points `(0, 1)`, `(0, −1)`, `(1, 0)`, `(−1, 0)`; and a signature for which the
     cofactorless equation `[S]B = R + [k]A` does not hold. **The mixed-order rule above holds for Ed448 unchanged:**
     an `A` with a torsion component that is not small-order is not refused for its order, and a verifier that
     tests prime-order subgroup membership refuses more than this set. **`S = 0` is not a refusal of its own:** the
     set refuses it where `A` or `R` is small-order, and elsewhere the equation decides. The set is exact for
     Ed448 as for Ed25519. **Scope:** a signature internal to a
     transport's own handshake (TLS 1.3's `CertificateVerify`, inside a channel binding) is the transport's and is
     verified by its library; this rule governs every signature a `system/signature`, a request, a response or a
     capability carries.
   - **Deterministic signing.** A peer signs Ed25519 per RFC 8032 §5.1.6. A verifier holding one signature cannot
     tell whether the signer complied. Two different signatures by one signer over one target that both verify show
     that it did not, because only the keyholder can make either. Such a signature is valid and is the signer's own,
     and nothing in this protocol treats it differently. **No conformance row:** the MUST is not observable on the
     wire. It keeps honest peers' copies equal.
   - **Located by signer and target.** A signature is located by its signer and target (the invariant pointer, or
     its `target` and `signer` fields in `included`, §3.5), never by its own `content_hash`.

   - **A key type is verifiable only once its verification is exact.** A peer verifies a `key_type` only when this
     specification states its exact verification, as the first bullet does for Ed25519 and Ed448. It does not
     advertise any other in `key_types` (§4.5), and refuses one wherever it must verify with `400
     unsupported_key_type` (§1.5). An allocated `key_type` whose verification is not yet stated (ML-DSA-65) can
     address and be addressed (§1.4), and nothing verifies a signature under it. Two conforming ML-DSA libraries may
     differ in pure or pre-hash mode and in the context string, so allowing one before that is stated would repeat
     F181 one key type over.

   The existing sentence stays: *"a signature's verifier is dispatched from the signer's `key_type`"*.

7a. **§3.5, `system/signature`: the `algorithm` field is removed**, from the type definition and from every example
   that shows it (§3.5's type, §4.6's proof-of-possession entity, and the worked envelopes that spell
   `"algorithm": "ed25519"`). The verifier is the signer's `key_type`, which the signer's identity binds. The signature
   does not cover the field, so anyone holding the entity can rewrite it, and any behaviour keyed to it is behaviour a
   third party controls (F174). A field no reader may act on is kept only as a trap: one reference build acted on it
   after DRAFT 2 said not to. A received `system/signature` that still carries the member is decoded under the core's
   MUST-ignore rule for unknown members; nothing reads it.
8. **The term *signature slot* leaves the core.** Its three uses are in the text that items 1 and 4 replace.

## §3 F173, F174 and F175 under this text

| finding | what happens now |
|---|---|
| **F173** (signer field relabeled) | no field is compared at a pointer (§2 item 2). The relabel's bytes verify over H under B's key, so it **is** B's signature over H. Nothing to look past |
| **F174** (`algorithm` rewritten) | the field no longer exists (§2 item 7a) |
| **F175** (`S + L`) | refused by strict verification at every peer (§2 item 7) |
| **F175 §5, F181** (small-order and mixed-order points, cofactored or cofactorless) | ruled: cofactorless, small-order `A` and `R` refused, canonical encodings only (§2 item 7). The one split measured between two codec libraries (identity point as `A` and `R`, `S = 0`) is refused at every peer |
| DRAFT 3's S4 and S6 (further member, non-canonical order) | an entity a reader resolves and verifies. It is B's signature, because only B's key makes the bytes. Nothing needs to refuse it |

## §4 Rejected

- **Fix what a pointer may hold** (A DRAFT 1–3). Each draft closed one free field and the next review found
  another, because it defended a permanence rule that should not exist. Withdrawn.
- **Keep auto-binding as a MUST and authorize it separately.** Storing what it verified is the peer's own record,
  made under its own authority. A MUST adds nothing a peer that needs the signature cannot get by keeping it or by
  asking for it.
- **Make auto-binding a MAY** (DRAFT 1), or a MAY scoped to signatures over the entity the operation binds. Either
  lets a caller choose what a peer stores, and with a fresh key per signature the growth is unbounded. The scope does
  not bound it, because the caller picks the entity. Removed in DRAFT 2.
- **Have the core keep every signature it verified, because someone may need it later.** The core does not know
  what an extension's signature means, so it cannot know how long it matters. A store kept for an unknown reader has
  no lifetime, grows without bound, and moves a duty the extension can discharge onto every peer that never installed
  it. Each row has a party that knows its meaning, and that party keeps it (§2 item 3a).
- **Keep the `signer` and `target` comparisons at a pointer** (DRAFT 2). They can refuse a genuine signature and
  cannot refuse a false one, so they add a denial and no defence. Removed in DRAFT 3.
- **Keep `algorithm` as an ignored field** (DRAFT 2). Removed in DRAFT 3 (item 7a).
- **Cofactored verification (ZIP-215 style).** Also deterministic, and it accepts small-order and mixed-order points
  that the cofactorless rule refuses. Either rule makes peers agree; the cofactorless set with small-order refusal is
  the one most libraries' strict mode already implements, and no peer's key is small-order, so refusing them costs
  nothing.
- **Unique-signature schemes (BLS-style).** These need new keys and identities, a pairing library in every language,
  and a draft-stage standard, and all they would do is stop a keyholder duplicating its own statement.
- **Each extension keeps its signatures in its own subtree.** It works, and the pointer is a convention, not a
  necessity: a known handler path could answer *"did S sign H"* from any storage it likes. It is rejected because
  the core already uses the pointer to find its own signatures (§6.2, §6.9a, the chain-participating capability), so
  per-extension storage adds layouts beside the pointer rather than replacing it. Each would also store the same
  bytes again and repeat the verification `keep` does once (§2 item 3c).
- **A path grant for `/*/system/signature/*`** to each extension that keeps a signature. It is a write into every
  namespace with no bound tied to the caller, which is what §2 item 3 removed. `keep` puts the authority on the
  operation instead.
- **Define *held* as presence in the content store** (DRAFT 5). Collection is implementation-defined (§6.3), so after
  a `delete` two peers answer one `keep` `200` and `404`. Removed in DRAFT 6.
- **Check *held* before the bytes.** It is cheaper, and it gives a caller with a junk signature a probe of what the
  peer holds, and makes a relabelled target answer `404` at one peer and `400` at another. Rejected in DRAFT 6.
- **Leave `identity` optional and resolve the signer from what the peer holds** (DRAFT 4). The outcome then depends
  on whether the peer has met the signer, so two conformant peers score one request differently. Removed in DRAFT 5.
- **Admit to `keep` only a signature the current request carried.** Where a signature came from confers nothing
  (§2 item 2), and the limit would refuse the signatures a party fetches or receives by sync, which are exactly the
  ones it needs to keep.
- **Record each keeper and remove the pointer when the last one releases it.** It is exact, and it is new state the
  peer must carry and keep consistent. Tying the signature to its target gives the same safety with nothing
  recorded.
- **Never remove a kept signature.** Its target's lifetime already bounds it, so keeping it longer stores signatures
  over statements nobody holds.
- **`keep` as the core keeping every signature it verified** (above). It is not: `keep` runs only when a party that
  needs a signature asks, and the signature lasts only while that party's target is held.

## §5 Open, not ruled here

Nothing. DRAFT 3's question (*can a capability express "signatures only, under every peer"?*) is answered by §2
item 3c: no path grant is needed, because the authority is on `keep`.

## §6 What a check set must drive

- **Strictness.** A request signed with `S + L` → `401`. A capability link whose carried signature is `S + L` →
  §5.2's chain refusal, `403`, the code any other link that fails its signature answers; strictness adds no code.
  **Control:** the same request and link with `S` → admitted.
- **Strictness, the exact set.** Each of: non-canonical `A`; non-canonical `R`; small-order `A`; small-order `R`; a
  mixed-order `A` or `R` that verifies only cofactored; the identity point as `A` and `R` with `S = 0` (F181); an
  `A` or `R` whose `y` is below `p` and that decodes to no point →
  refused. A mixed-order `A` whose signature satisfies the cofactorless equation → admitted. **Control:** a signature valid under every rule → admitted. The published Ed25519 edge-case vectors span
  these cases; the check set states which it drives.
- **Strictness, Ed448.** The same rows under an Ed448 signer, each with Ed448's inputs: a last octet with a low bit
  set; `y ≥ p`; `x = 0` with the sign bit set; each of the four small-order points as `A` and as `R`; `S ≥ L`; a
  `y` below `p` that decodes to no point → refused. **The row that tells the two readings apart:** a mixed-order `A`
  whose signature satisfies the cofactorless equation → admitted; a verifier that refuses it tests subgroup
  membership, which the set does not. **The context row:** a signature made under Ed448ph, or with a non-empty
  context, over the same bytes → refused. **Control:** a signature valid under every rule → admitted. No published
  Ed448 edge-case set spans these as the Ed25519 one does, so the check set builds its own and states which it
  drives.
- **A relabel is the signer's signature.** B's genuine signature over T with `signer` or `target` rewritten, at B's
  pointer → B's signature over T. **This row lives with the extension companion** (no core operation reads a pointer
  on a caller's behalf): `attestation:verify` drives it.
- **Not found is not unsigned.** Junk at B's pointer for T, and the genuine signature carried in `included` → the
  operation that needed it succeeds. **Control:** junk alone → not found. **Lives with the companion**, as the row
  above.
- **No write rule.** A `tree:put` of any entity at `/{p}/system/signature/{hex(t)}` by a caller whose capability
  covers that path → `200`. **Control:** a caller whose capability does not → `403`.
- **Carrying persists nothing.** A `tree:put` carrying N verifying signatures over the put entity, each by a fresh
  key, → `200`, and afterwards no signature and no identity from `included` is stored. **Control:** the same `put`
  with the signature written by the caller at its pointer, under a capability covering that path, stores it.
- **A leftover `algorithm` member is ignored.** A request whose capability's signature is carried with an
  `algorithm` member (any value) → verified the same as without it. Drives the server; a signed response's half is
  client behaviour and no row drives it.
- **`keep` stores what verifies.** `system/signature:keep` of a signature that verifies, over an entity the peer
  holds → `200`, `stored: true`, and a `get` at its invariant pointer returns it. **Controls:** the same signature
  with `S + L`, or over a target other than the one it signs → `400 signature_unverified`, and the pointer is
  unchanged; a genuine signature over an entity the peer does not hold → `404 target_not_held`.
- **`keep` repairs junk and leaves a genuine signature alone.** Junk at the pointer, then `keep` of the genuine
  signature → `stored: true`, and the pointer verifies. A verifying signature already there, then `keep` of the same
  → `stored: false`, unchanged. **Control:** a relabel (its `signer` or `target` rewritten) → `400
  signature_unverified`: `keep` locates by the fields, so it verifies against the signer and target they name.
- **`keep` is decided by the request, never by what the peer has met.** A `keep` whose `identity` is absent → `400
  invalid_params`. An `identity` whose `content_hash` is not `signer`, or one with a member beyond `{public_key,
  key_type}` → `400 signature_unverified`, and the pointer is unchanged. A genuine signature over a target carried
  only in the `keep` request's own `included` → `404 target_not_held`, and afterwards neither the target nor the
  signature is stored. **Control:** the same target stored first, then the same `keep` → `200`. Each row is run at a
  peer that has never met the signer and at one that has, and the two answer the same, within the `key_types` the
  peer declares.
- **`keep`'s order.** A relabel whose rewritten `target` the peer does not hold → `400 signature_unverified`, not
  `404`. An `identity` with no `key_type` → `400 invalid_params`. An `identity` that does not hash to `signer` and
  has an unsupported `key_type` → `400 signature_unverified`. `signer` is the hash of the two-member identity and
  `identity` arrives with a third member → `400 signature_unverified`, and nothing is stored.
- **A carried relabel is not located.** A chain link's genuine signature carried only in `included` with its `signer`
  rewritten, the pointer empty → §5.2's chain refusal, `403`, as for a link with no signature. **Control:** the same
  signature with its fields intact → admitted.
- **`keep`'s types.** A peer that registers the handler at `system/signature` → `get system/type/system/signature/keep-request`
  and `…/keep-result` return them.
- **An unverifiable key type.** A `keep` whose `identity` hashes to `signer` and has a Reserved `key_type`, or one
  the peer does not declare → `400 unsupported_key_type`. ML-DSA-65 is refused the same way.
- **Held is visible retention.** T bound at a path, then the binding deleted, then `keep` of a genuine signature over
  T → `404 target_not_held` at every peer, collected or not. **Control:** T bound at a second path as well → `200`.
- **A core retention ends at its event.** `register` of a handler whose grant chain contains a delegated link L that
  nothing else holds → `keep` of L's signature `200`; `unregister` → the same `keep` `404 target_not_held`.
  **Replacement:** a `register` at the same pattern with a chain that does not contain L → `404`; one whose chain
  contains L → `200`. The same three for `configure` at one policy key, with the entry's removal (CAP-3) as the
  ending operation. **This row fails a peer that never releases**, which every other row here passes.
  **Canonicalization:** `configure` at a policy key §6.9a.1 rewrites, with a chain containing L → after the rewrite,
  `keep` of L's signature `200`. This row fails a peer that releases at the rewrite.
- **`keep` is authorized by the operation.** A caller whose grant names `system/signature` and `keep` → `200`, with
  no grant over any `system/signature/` path. **Control:** a caller whose grant does not name the operation → `403`.
- **Profile.** A peer that registers no handler at `system/signature` passes every row above that drives `keep` as
  not declared. It still owes every other row, *a carried relabel is not located* among them.
  The lifetime rule is not observable from one request; the extension companion's two-keeper row drives it.
- **Retired:** every row asserting `400 signature_path_conflict`, a held pointer, or that a carried signature is bound
  by the operation that carries it (S-10's K-34 binding half).

## Cell disclosure

**Read from:** `entity-core-keystone` `785ef691` `2026-11-06`, `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134 live). The vector column is the table's own source read of check names, not an execution.

**No cell:** no cell names a signature, a pointer or a verifier. `keep` is a handler operation authorized by a grant like any other, and the cells that evaluate that grant are unchanged.

## Amendment log

- **DRAFT 1, 2026-10-23.** Written in place of A DRAFT 3: the pointer is a convention, a
  signature is judged by its math, storing one is the peer's choice, and a reader that lacks one asks for it.
- **DRAFT 2, 2026-10-25.** From the reference implementation's reading and the conformance anchor's review. Item 3:
  the auto-binding bullet is removed rather than made a MAY, because a MAY lets the caller choose unbounded storage.
  Item 3a: who keeps a signature (F179). The core states the rows whose meaning it defines and keeps nothing for an
  extension. Item 3b: §3.5's v7.44 paragraph loses its cite to an ingestion step that no longer exists. Item 5a: a
  sentence on a peer's own grant signatures. Item 7: `algorithm` is ignored, not just informative. Two new rows.
  *Lands with* the extension companion (F178). `check_creator_authority`'s single-signature branch, which verifies no
  signature, is pre-existing and is not changed here. It is tracked separately.
- **DRAFT 3, 2026-10-25.** From the reference implementation's build of DRAFT 2 and the conformance anchor's measurement
  of it on five peers. Item 2: **the fields locate, the math judges**; no field is compared at a pointer, and F173
  becomes a non-event. Item 2a replaces *"the `signer` field is normative"* with the defence it was for. Item 3's
  reason is corrected: auto-binding wrote where the caller's capability does not reach, which a `put` cannot. Item
  3a agrees with item 5. Item 7: the strict set is exact and ruled (F175 §5, F181: cofactorless, canonical, no
  small-order points), with its scope (not a transport's own handshake). Item 7a: **`algorithm` is removed.** §6: the
  strictness rows name the chain refusal's code, the exact-set row is added, the relabel and not-found rows move to the
  companion, and the leftover-`algorithm` row drives the server only.
- **DRAFT 4, 2026-10-25.** From the reference implementation's build of DRAFT 3, which held every extension site that
  keeps a signature because none could make the write honestly: the pointer is in the signer's namespace, and the
  only path grant that reaches it is a write into every namespace. Item 3c adds `system/signature:keep`. It verifies
  before it stores and stores at the pointer the fields name, whatever the signature's source. The authority is a
  grant on the operation, never a path. A kept signature lasts while its target is held, and no keeper removes one.
  Item 3a now names `keep`. §4 records the alternatives. §5's question is answered by item 3c. §6 adds the `keep`
  rows. The signature handler is required only of a peer that hosts a handler that keeps a signature, so the core
  floor does not move.
- **DRAFT 5, 2026-10-25.** From the reference implementation's build of item 3c. `keep-request`'s `identity` is
  required and must be the floor identity `signer` names, because `signer` is a hash and the request otherwise names
  no key, so DRAFT 4's *"identity-form"* branch had no input and the outcome turned on what the peer had met.
  `keep` stores the identity with the signature, and the identity lasts as long as a kept signature names it,
  because a SHA-256-form signer's key is found nowhere else. A target is held only apart from the `keep` request, and
  `keep` reads nothing from its own `included`. §4 records the optional reading; §6 adds the row that runs each case
  at a peer that has met the signer and one that has not.
- **DRAFT 6, 2026-10-25.** From the conformance anchor's text review of DRAFT 5, which found four inputs that still
  split two conformant peers (F184–F187). *Held* is a binding or a declared retention, never content-store presence,
  because collection is implementation-defined (F184); the lifetime rule uses the same definition. `keep`'s refusals
  are ordered, with request-only checks before the held check (F185). A key type the peer cannot verify answers §1.5's
  `400 unsupported_key_type`, which item 3c contradicted (F186). Item 7: a key type is verifiable only once its exact
  verification is stated, so ML-DSA-65 is allocated and not yet verifiable (F187). §4 and §6 follow.
- **DRAFT 7, 2026-10-26.** From the conformance anchor's build of DRAFT 5 on five peers (F188–F190 and two
  readings). Item 2: in `included` a candidate is a `system/signature` whose `target` and `signer` name what is asked,
  and nothing else carried is one; at a pointer nothing is compared, the type included (F188, F189). Item 2a no longer
  says a located candidate counts *whatever its fields say*, which read as a scan of everything carried. Item 3c:
  `identity` is judged as carried, because it is a data map and a decoder can drop a member; the peer's own handlers
  get no `system/signature/` grant either; the two `keep` types are registered and are not in the floor. Item 7: an
  encoding that decodes to no point is refused, and a mixed-order point is not refused for its order (F190). §6 adds
  the rows.
- **DRAFT 8, 2026-10-26.** From the conformance anchor's build of DRAFTs 6 and 7 on five peers (F192). Wording only,
  four phrases that predate item 2: the *Lands with* line no longer describes F178 as skipped field checks; §1's
  table says the read recipe verifies and compares no field at a pointer; item 7 locates in `included` by the two
  fields, not by a scan; §6's profile row names the `keep` rows rather than counting them, and says a peer with no
  `keep` handler still owes the carried-relabel row. A removal's answer (F191) is ruled in
  `PROPOSAL-POST-0.8.3.30-D-AN-ADDRESS-NAMES-A-PEER-OR-IS-REFUSED-AND-A-REMOVAL-OF-NOTHING-IS-NOT-FOUND`, which folds
  with this one.
- **DRAFT 9, 2026-10-29.** From the reference implementations' build of DRAFT 8: two implementations refused
  different Ed448 inputs, and *"the same four refusals"* did not say which was right. Item 7 now states each
  refusal for Ed448: the canonical encoding of RFC 8032 §5.2.3, small order as `[4]P` the identity (the four points
  named), and the mixed-order rule of the Ed25519 bullet, unchanged. `S = 0` is not a refusal of its own. Item 7 also
  names the variant, pure Ed448 with an empty context, which no text had stated: by item 7's last bullet a key type is
  verifiable only once its verification is exact, and a variant or a context is the same split as a pure or
  pre-hash ML-DSA. §6 adds the Ed448 row.
- **DRAFT 10, 2026-11-03.** From the conformance anchor's audit of its own build (F199). Item 3c counted the
  authority `register` and `configure` store (§6.5) as held, and nothing said when it stopped, so every re-registration
  grew what the peer holds and the signatures `keep` accepts over it. The end rule the extension companion gave
  extensions is the core's: a retention ends when the authority it serves is no longer bound, a replacement included,
  decided per target. Item 3a: the peer's own grant signatures are collectable once the grant is not held. §6 gains
  *a core retention ends at its event*.
- **DRAFT 11, 2026-11-03.** From the conformance anchor's review of DRAFT 10 and two implementations' builds of it
  (F201). Item 3c listed §6.9a.1's canonicalization among the writes that end a retention, while its per-target sentence
  kept the rewritten entry's chain held, because that entry relies on it. The per-target sentence is the rule: a
  canonicalization moves the entry and its retention, and ends nothing. Wording only. It matches what was built. §6's
  core-retention row gains the canonicalization case.
- **FOLDED 2026-11-06** as `0.8.3.31`. Carried CS-5 as written. `ENTITY-NATIVE-TYPE-SYSTEM` §10.2 and Appendix B lose `algorithm` with §3.5, so that a type-validating peer does not refuse every new signature.
