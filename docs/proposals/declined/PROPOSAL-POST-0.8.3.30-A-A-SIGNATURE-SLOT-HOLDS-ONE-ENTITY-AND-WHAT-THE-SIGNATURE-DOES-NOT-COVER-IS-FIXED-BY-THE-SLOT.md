# PROPOSAL — post-`0.8.3.30`: a signature slot holds one entity, and what the signature does not cover is fixed by the slot

**Proposes:** an amendment of `0.8.3.30` §3.5, §6.5 and §7.3. **One mechanism, stated once:** the predicate that
decides whether a `system/signature` *verifies at* a slot, used by every site that binds, judges an occupant, or reads.

**Status:** **DECLINED 2026-10-23** `[operator]`. Replaced by `PROPOSAL-POST-0.8.3.30-C-A-SIGNATURE-MEANS-WHAT-ITS-MATH-SAYS-AND-THE-INVARIANT-POINTER-IS-WHERE-YOU-LOOK`. This proposal defended rules that gave the invariant pointer an authority role (*never displaced*, the write rule, the held pointer), and each draft closed one free field only for the next review to find another. The invariant pointer is a discovery convention. A signature is judged by its math, and a reader that does not find one asks for it. *"Signature slot"* is not a concept of this system. Kept as the record of the work. Was: **DRAFT 3, 2026-10-23** (§3b: the entity is the canonical encoding of its four fields; no tie-break between a signer's own signatures; a peer signs deterministically; a signature is located by signer and target, never by its own hash). DRAFT 2, 2026-10-22 (§3a: order no longer decides anything, and the term is *invariant pointer*). DRAFT 1, 2026-10-21: **Built at the reference implementation** (go `51dcc7d`, its full gate exit 0, row `security.signature_slot_takes_only_the_signers_own_entity`), read from go's packet `ROUTING-2026-10-21-c-entity-system-architecture-entity-core-keystone-go-s-reading-bank-the-channel-set-f173-is-built-and-the-core-goes-to-stable`; the second build has not measured it. **Built at DRAFT 3's predicate** at the reference implementation (go `f3af71e` canonical-entity check, `63bc19e` held arm removed; gate exit 0 at `20eec7d`), and driven against go's code by the conformance anchor (keystone `-22-a` §1). **Next:** the second build builds DRAFT 3 and measures. It folds when it is measured `0F` at both.
**Carries:** CS-5 (F169) from the banked `PROPOSAL-POST-0.8.3.29-B-THE-CHANNEL-IS-A-KNOB-PRICED-NOT-FORBIDDEN-AND-A-REQUEST-CARRIED-ALONE-IS-NOT-A-CONNECTION` §6 `[operator, 2026-10-22]`: §3.13's `protocol` and `system/connection.transport` comments, and the paragraph saying a binding runs inside the ordered byte stream its transport provides. Wording; nothing to build. **Not carried:** §6's sentence that `http` carries requests alone, which rests on CS-4 and stays banked with it.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, the extension authors whose handlers read signature slots.

**Requirement:** a statement *"P signed T"* that P made cannot be suppressed at any peer by a party that does not
hold P's key, and **a party that does not hold P's key cannot place any entity at P's invariant pointer.** *(DRAFT 2's
"one path, one hash" is withdrawn: it does not hold for the keyholder's own signatures, §3b.)*
**Origin:** F173, from the second build's measurement of `PROPOSAL-POST-0.8.3.29-A-SIGNATURE-CHECK-ACCEPTS-ANY-CANDIDATE-THAT-VERIFIES-AND-A-SCHEME-IS-NOT-A-SEGMENT`
DRAFT 3. Reproduced at two reference builds. **Widened here** to the second unsigned field and to verifier
strictness (F174, F175).

**Read at:** `ENTITY-CORE-PROTOCOL` `0.8.3.30`. Section and quoted words are the citation.
**Term:** relabel — a `system/signature` built from another's signature bytes with a field outside the signed message
changed; not a term of the spec.
**Term:** reference build — any of the three implementations written from the text; not a term of the spec.
**Term:** second build — the build that measures the reference implementation's; not a term of the spec.
**Term:** read recipe — §3.5's procedure for *"did B sign H"*; not a term of the spec.
**Term:** reference implementation — the build whose gate is the first fold criterion; not a term of the spec.
**Term:** smallest-hash rule — DRAFT 2's tie-break between several entities passing at one pointer; withdrawn in DRAFT 3; not a term of the spec.
**Term:** tie-break — a rule choosing between two entities that both pass the predicate at one pointer; DRAFT 3 has none; not a term of the spec.
**Term:** hedged scheme — a signature scheme under which one key can make several valid signatures over one message (randomized signing); not a term of the spec.

---

## §0 The verdict first

**The design holds, and one predicate was missing.** §7.3 signs the target's `content_hash` and nothing else. So of a
`system/signature`'s four fields, only `target` and `signature` are bound by the signature. `signer` and `algorithm`
are written by whoever builds the entity. Every check that *names* its signer from signed content is unaffected: a
request names `author`, a capability names `granter`, the session proof names the identity built from
`authenticate`. A relabel there names a different signer, and `signature_verifies` ignores it. **The slot is the one
place where nothing signed names the signer**, because §3.5 derives the slot from the signer. Today any entity whose
key derives `p` is admitted there.

| finding | what a third party does with public bytes | effect at the peer |
|---|---|---|
| **F173** | rewrites `signer` to a same-key `system/peer` with a further member, binds first | the slot keeps the relabel forever; §3.5's read recipe answers *P did not sign T* |
| **F174** | rewrites `algorithm` to any string, binds first | reads still answer *P signed T*. The third party chooses the slot's hash, and P's own `put` of S1 is `400 signature_path_conflict` (D-17's held slot) |
| **F175** | where a verifier admits a non-canonical Ed25519 `S` (`S ≥ L`), adds `L` to `S` | the slot holds bytes a strict peer refuses. Forwarded across the seam, they answer *P did not sign T* there |

**The fix is the slot's own definition.** A slot is `/{p}/system/signature/{hex(t)}`, so `p` and `t` are known
before the entity is read. A signature *verifies at* it only when every field the signature does not cover is the
value `p` and `t` fix, and the entity is the canonical encoding of those four fields and nothing else. **Then no party
without P's key can place any entity there.** P itself can make more than one (§3b), and each is P's own.

## §1 The mechanism — F173, from the text

- §3.5: the slot is `/{signer_peer_id}/system/signature/{hex(target)}`, and §6.5 derives `signer_peer_id` *"from the
  signer's `(public_key, key_type)`"*. **Any `system/peer` carrying P's key derives `p`.**
- §3.5's system/peer note and §4.5a item 1a: the identity entity is `{public_key, key_type}` and nothing else,
  authored at the floor. A `system/peer` with a further data member decodes (§2.10 ignores the member), derives the
  same `peer_id`, and has another content hash.
- §3.5's read recipe: *"verify `signer == bob_peer_hash`"*. `bob_peer_hash` is the identity entity's hash (§1.8,
  *Application — identity references*).
- §3.5: *"a verified binding is never displaced."*

**So:** S2 = S1 with `signer` set to the hash of `{public_key: P's, key_type, x: 1}`, carried with that entity, in any
operation the peer ingests before S1 arrives. S2 verifies, its signer derives `p`, and it binds. S1 never binds there
afterwards. The read recipe compares `signer` to the identity hash and answers no. **This is a permanent
third-party denial of a signed statement, which is the class S-10 and F160 exist to close.** The second build drove
it on its reference peer's store. Two reference builds drove it on a committed row.

**It is not new in `0.8.3.30`.** It is present wherever *"never displaced"* and the slot's derivation-by-key coexist,
from `0.8.3.26` on.

## §2 Two more doors of the same shape

### F174. `algorithm` is outside the signature and pinned nowhere

§7.3: *"a signature's verifier is dispatched from the signer's `key_type`"*. §4.6's pseudocode authors
`algorithm: key_type`, and no sentence requires it or refuses a mismatch. So S3 = S1 with `algorithm: "x"` verifies,
names the identity entity, and passes the read recipe. **It is not a denial of the statement.** It is two other
things:

- **The third party chooses which entity lives at P's slot**, so `tree = path → hash` holds a value P never authored,
  and two peers holding P's signature over T hold two hashes at one path. A subtree comparison sees a difference
  that is not one.
- **P's own write of S1 at its own slot is refused** `400 signature_path_conflict`, by D-17's held-slot arm. That arm
  is correct for a genuine second signature. It is wrong to let a relabel trigger it.

### F175. Ed25519 verification strictness is not pinned

The core names Ed25519 and does not say which verification equation or which encoding checks. RFC 8032 §5.1.7
refuses `S ≥ L`. A verifier that admits `S ≥ L` accepts `S + L`, a second encoding anyone can compute from public
bytes. At a lenient peer that is F174's shape, so the slot holds bytes P did not author. **At the seam it is F173's
shape:** a strict peer that fetches P's signature from the lenient one (§3.5, *Forwardable*) refuses it and answers
that P did not sign. The other strictness choices (cofactored versus cofactorless, small-order and non-canonical
`A`) are reachable only by a signer crafting its own signatures, which is a different property, and they are §5's
open question.

## §3 Ruled

1. **§3.5 gains the predicate `[MUST]`:**

   ```
   signature_verifies_at_pointer(sig, p, t, resolve):
     ; Whether system/signature `sig` may occupy /{p}/system/signature/{hex(t)}
     ; (0.8.3.31). Every field §7.3 does not sign is fixed by the pointer; the
     ; entity is the canonical encoding of its four fields. The one site for
     ; binding a signature, judging an occupant, and §3.5's read recipe.
     if sig.type != "system/signature": return false
     ; The entity is exactly these four fields, canonically encoded (§1.3):
     ; a further member (§2.10 would ignore it) or another encoding of the
     ; same four gives a second hash, and is refused. content_hash as §1.2
     ; computes it for this peer's content, never a re-hash in another format.
     if not hash_equals(sig.content_hash,
                        content_hash({type: "system/signature",
                                      data: {target:    sig.data.target,
                                             signer:    sig.data.signer,
                                             algorithm: sig.data.algorithm,
                                             signature: sig.data.signature}})):
       return false
     if not hash_equals(sig.data.target, t): return false
     signer = resolve(sig.data.signer)          ; included, or the content store
     if signer is null or signer.type != "system/peer": return false
     ; The identity entity, §4.5a item 1a: its hash is the content hash of
     ; its own {public_key, key_type}. A same-key system/peer with a further
     ; member is not it (F173).
     if not hash_equals(sig.data.signer,
                        content_hash({type: "system/peer",
                                    data: {public_key: signer.data.public_key,
                                           key_type:   signer.data.key_type}})):
       return false
     if peer_id_of(signer) != p: return false    ; §7.4
     if sig.data.algorithm != signer.data.key_type: return false   ; F174
     return verify_entity_signature(t, signer.data.public_key,
                                    sig.data.signature)            ; §7.3, strict
   ```

2. **§3.5, the binding sentence:** *"A signature is bound at its invariant pointer only after it verifies"* →
   *"… only when `signature_verifies_at_pointer` holds there"*. **The held-slot and reclaim rules use the same predicate**:
   an occupant for which it does not hold is reclaimed by a signature for which it does, and one for which it holds is
   never displaced. **D-17's arm** reads *"a slot already holding a different signature for which
   `signature_verifies_at_pointer` holds"*. **The read recipe** becomes: *get the entity at the path and evaluate
   `signature_verifies_at_pointer` on it*. It is the same test, and a reader and a binder can no longer disagree.
3. **§6.5, *Signature binding*:** ingestion binds a carried signature only when the predicate holds at the slot its
   signer derives. **One that does not is not bound, and the operation is not refused for it** (F167's rule,
   unchanged). It may still satisfy a check that reads `included` (§5.2 `signature_verifies`). That is where a
   pre-v7.65 chain's link signatures are verified (§3.5's composition note, §5.5), and none of them needs a slot.
4. **§7.3, the author's half `[MUST]`:** a peer authors `signature.signer` as its identity entity's hash (§1.8 already
   says so) and `signature.algorithm` as its `key_type` string. **Strictness `[MUST]`:** Ed25519 verification is
   RFC 8032 §5.1.7 and refuses `S ≥ L`. This applies at every verification, not only at a slot, because a peer that
   verifies more than another is a seam. **Deterministic signing `[MUST]` (DRAFT 3):** see §3b item 3.
5. **What the predicate buys, stated in §3.5 as the reason** *(DRAFT 3 wording, §3b)*: **a party that does not hold
   the signer's key cannot place any entity at the pointer.** The signer can make more than one valid signature over
   one target; every one of them is the signer's own, and the read recipe answers yes for each. **An existing store self-heals:** an occupant bound under `0.8.3.30`
   that fails the predicate is reclaimed by the first signature that passes.

**What does not change.** `signature_verifies` (§5.2): a check that names its signer from signed content already
excludes a relabel. §4.6 and §4.7: both already take the identity entity. Capability chains, pre-v7.65 links
included. The four-field shape of `system/signature`. No wire change and no new code.

## §3a DRAFT 2 — the pointer is decided by the math, never by who wrote first `[operator, 2026-10-22]`

**The operator's objection, and it is right:** this system's security comes from signatures, not from the order
in which bytes arrived. DRAFT 1 still carried `0.8.3.26`'s *"a verified binding is never displaced"*, and with it
the idea that the first valid entity to arrive holds the pointer. That rule is what let F173 and F174 be permanent.
A copy with an unsigned field changed arrived first and held the pointer for good.

**What the predicate already does to that rule.** Once every field the signature does not cover is fixed by the
pointer, a signer's own Ed25519 signature is the **only** entity that can pass there. Arrival order has nothing left
to decide. So the rule is dropped, not restated:

1. **§3.5:** *"a verified binding is never displaced"* → *"**The invariant pointer holds the entity for which
   `signature_verifies_at_slot` holds.** Under a deterministic scheme with strict verification there is exactly
   one, and it is the one its signer authored. An occupant for which the predicate does not hold is replaced by one
   for which it does. **If a scheme lets a signer make several, the pointer holds the one with the smallest content
   hash** (byte order), so every peer holds the same hash at the same path, whatever order they arrived in."* §6.5's
   copy of the sentence, and §6.2's `unregister` sentence (*"removes no signature — a verified signature binding is never displaced"*) follow
   it. `unregister` still removes no signature.
2. **D-17's held-pointer arm is removed.** A write of an entity that fails the predicate stays `400
   signature_path_conflict`. A write of one that passes is `200`, and the pointer then holds the smaller of the two.
   Under Ed25519 the second case cannot occur, so no peer's observable behavior changes. The smallest-hash rule
   gets its row when a hedged scheme is validated (§1.5), and not before. *(Superseded by §3b: there is no smallest-hash rule.)*
3. **Term:** the spec's own name for this address is the **invariant pointer** (§3.5), and the fold uses it
   throughout. `0.8.3.30`'s *"signature slot"* is replaced, and the predicate's pseudocode name follows:
   `signature_verifies_at_pointer`. An implementation's symbol names are its own.

**Why this is not §4's third rejected alternative.** That alternative let a *later, better* signature displace the
occupant, which is a race: whoever writes last wins. The smallest-hash rule is not a race. It has one end state,
and every order of arrival reaches it.

## §3b DRAFT 3 — the entity is canonical, and the pointer has no tie-break `[operator, 2026-10-22]`

DRAFT 2 rested on a sentence that is false: *"under a deterministic scheme with strict verification there is exactly
one"* entity at a pointer. It is false twice over.

- **A third party could still vary the entity.** The predicate fixed `signer` and `algorithm` but not the signature
  entity's own bytes. P's genuine signature with one further data member (§2.10 ignores it), or the same four fields
  in another key order, verifies and has another content hash. Under §3a's smallest-hash rule a third party tries
  member values until one hashes below P's own, and holds P's pointer on every peer. *(Found by the reference
  implementation building DRAFT 2; driven at the conformance anchor: 1 to 44 tries per key.)*
- **The keyholder can make more than one.** RFC 8032 makes Ed25519 *signing* deterministic. Verification cannot see
  the nonce, so P can make any number of valid signatures over one target. Strict Ed25519 is strongly unforgeable, so
  **nobody else** can. *(Driven at the anchor: two stores given P's two signatures in opposite orders end holding
  different entities, both correct.)*

**Why this field keeps coming back.** A capability, a request and an identity are each signed over their own content
hash, so every member they carry is covered. **`system/signature` is the only entity whose own bytes no signature
covers.** Every field and every encoding choice in it is free unless the pointer fixes it. F173 found `signer`, F174
`algorithm`, F175 the encoding of `s`, and DRAFT 2's hole the last two: further members, and the map's encoding.
**Stating the predicate as "the entity is the canonical encoding of the four fields" closes the class, not the next
field.**

Ruled:

1. **The predicate gains the canonical-entity line** (§3 item 1). It refuses nothing an honest peer writes: every
   reference build authors exactly the four fields.
2. **No tie-break.** §3a item 1's smallest-hash sentence and every *"exactly one"* sentence are dropped. **The pointer
   holds whichever entity satisfying the predicate the peer bound there.** An occupant that fails the predicate is
   replaced by one that passes; between two that pass, no rule orders them, and a write of either is `200`. §3a item
   2 (D-17's held arm removed) and item 3 (*invariant pointer*) stand. If several signatures by one signer over one
   target are ever needed, that is a multi-signature design of its own, not a pointer rule.
3. **§7.3, the author's half `[MUST]`:** *"A peer signs Ed25519 per RFC 8032 §5.1.6, deriving the nonce from its
   private key and the message, so that one key over one target yields one signature. A verifier holding one
   signature cannot tell whether its signer complied. Two different entities that both satisfy
   `signature_verifies_at_pointer` at one pointer show that the signer did not, because only a holder of the key can
   make either. Such a signature is valid and is the signer's own, and nothing in this protocol treats it
   differently."* **There is no conformance row:** the MUST is not observable on the wire, and no rule depends on it.
   It keeps honest peers' signature hashes equal, so a subtree comparison does not report a difference that is not
   one.
4. **§3.5, a signature is located by signer and target `[MUST]`:** *"A signature is located by its signer and its
   target — at the invariant pointer, or by a scan of `included` for `data.target` — **never by its own
   `content_hash`.** Two peers holding different signature entities at one pointer do not disagree about who signed
   what."* The core already works this way; nothing in it looks a signature up by its own hash or compares two peers'
   signature hashes (read at `ENTITY-CORE-PROTOCOL` `0.8.3.30`). The extensions are checked at the fold (§6a).

5. **§3.5, the predicate binds every writer `[MUST]`:** *"This holds for every binding at an invariant pointer,
   whatever operation or layer makes it — including one that writes the location index directly, such as a merge
   or the application of a snapshot. A binding that fails the predicate is not made; one that passes where the
   pointer already holds an entity that passes is not a conflict."* **Why it is needed:** `EXTENSION-TREE` §5.4's
   merge writes path → hash bindings *"below the protocol get/put level"*, with no check at a signature pointer, in
   both its empty-path and its `source-wins` branches. A merged snapshot or an ingested `source_envelope` can
   therefore place an entity at P's pointer that §3.5 would refuse, which is F173 through a door the core rule did
   not name. The core states the rule once, for every writer. Each extension's pseudocode follows it (§6a).

**Rejected: a unique-signature scheme** (BLS-style), which would make the keyholder's duplicates impossible rather
than harmless. New keys and identities, a pairing library in every language, slower verification and a draft-stage
standard, to stop the keyholder duplicating its own statement, which carries no more information than the first.

## §4 Fundamentals — why this and not the alternatives

- **Sign `signer` and `algorithm`.** It would close the class at the root. It changes §7.3's message, which is locked
  wire core (ADR-0002). It also invalidates every existing signature. Rejected.
- **Make the read recipe accept any same-key signer.** That fixes F173's reading half and leaves F174 untouched: the
  slot's hash is still a third party's choice, and P's own write is still refused. It also turns the slot into a
  set of spellings of one statement, which is the cross-peer seam collapse this repository names as its most common
  defect. Rejected.
- **Let a later, better signature displace the occupant.** It reintroduces the race S-10 closed. Whoever writes last
  wins, and *"verified"* stops being a fixed point. Rejected.
- **Fix the slot's free fields from the slot.** `p` and `t` are known before the entity is read, so the predicate
  costs one hash and two comparisons, and refuses nothing the signer would have authored. **Chosen.** It is the same
  move F170 made at §4.7: the candidate is the identity entity, defined rather than tie-broken.

## §5 Open, not ruled here

- **Cofactored or cofactorless Ed25519, and small-order or non-canonical `A` and `R`.** These are reachable only by a
  signer crafting its own signatures, so they bear on whether a signer can make one statement that verifies at one
  peer and not at another. That is equivocation by the keyholder, not denial by a third party. **The ask is a
  measurement first:** which rule each reference build's library implements. It is ruled from that measurement.
- **Ed448 and ML-DSA-65 strictness.** Both are *validation deferred* (§1.5). Each gets its strictness sentence when
  it is validated.

## §6 The test this draft rests on

Not yet built. Each refused input beside an admitted one (`GUIDE-CONFORMANCE` §2.4a):

- **F173.** S2 (same-key `system/peer` with a further member) carried first, then S1 → S1 is bound, and the read
  recipe answers yes. **Control:** S1 alone binds.
- **F173 self-heal.** A store whose slot holds S2 (seeded directly) → S1 carried later reclaims it.
- **F174.** S3 (`algorithm` rewritten) carried first, then S1 → S1 bound. `tree:put` of S3 at P's slot →
  `400 signature_path_conflict`. **Control:** `tree:put` of S1 at an empty slot → `200`.
- **F175.** S1 with `S + L` → does not verify anywhere: the request it signs is `401`, and it is not bound.
  **Control:** S1 verifies.
- **DRAFT 3, further member.** S4 = S1 plus data member `x` → refused at the pointer (`400 signature_path_conflict`,
  nothing bound); carried in `included` → `200`, nothing bound. **Control:** S1 binds.
- **DRAFT 3, non-canonical encoding.** S6 = S1's four fields in non-canonical key order → refused as S4.
  **Control:** S1 binds.
- **DRAFT 3, the keyholder's second signature.** S1′ (P re-signs T with a fresh nonce) after S1 → `200`, and the
  pointer holds one of the two; the read recipe answers yes either way. Not a row the core requires: it fixes no
  outcome. It is listed so no row is written asserting that S1′ is refused.
- **The ingestion row of the previous amendment** (*"an older verifying signature by the same signer"*) was buildable
  under Ed25519 only as a relabel. Under this draft that input fails the predicate, so the operation succeeds and the
  slot is unchanged, which is the same observable through a different arm. A held-slot row with two genuine
  signatures needs a hedged scheme.

## §6a The extensions — searched, and what follows from item 4 and item 5

Searched for any rule that locates, dedups or compares a signature by its own `content_hash`, or that writes or
compares bindings at an invariant pointer: all of the extension, SDK, application and bridge specifications and the
guides, plus the core's three specifications and test vectors. **No text locates a signature by its own hash.** Every
lookup is by pointer, or by `target` and `signer` in `included`. **What does not follow §3b is the code that writes
or compares bindings:** `EXTENSION-TREE` §5.4 merge (item 5's case), its §4 diff and §3 root comparison (a difference
at a pointer that is not a disagreement), and `EXTENSION-REVISION`'s merge and version-transcription operations.
These are corrected in their own extensions, in the proposal that carries item 5 to them. **The core fold does not
wait for those extension revisions.** Item 5 is the core rule they are measured against.

## Cell disclosure

**Read from:** `entity-core-keystone` `2293f5eb` `2026-10-21` — `tools/scope-cell-table.py` (no cell names a signature, a slot or a verifier).

**No cell:** signature-slot binding and signature verification are not scope cells.

## Amendment log

- **DRAFT 3, 2026-10-23.** §3b: the canonical-entity line in the predicate (the reference implementation's finding,
  measured at the anchor); no tie-break, so the smallest-hash rule and the *"exactly one"* sentences go and the
  Requirement's *"one path, one hash"* is withdrawn; deterministic signing is a MUST with no row; a signature is
  located by signer and target, never by its own hash. Pseudocode uses the core's `content_hash`, not `floor_hash`,
  which the core does not define. §6 gains S4, S6 and S1′. §3b item 5: the predicate binds every writer, the location index included (found by the
  extension sweep in §6a, at `EXTENSION-TREE` §5.4). §6a: the sweep's result.

- **DRAFT 2, 2026-10-22.** §3a: *"never displaced"* is dropped, because the predicate leaves arrival order nothing to
  decide. Several valid entities, possible only under a hedged scheme, are decided by smallest content hash. D-17's
  held arm goes. The term is *invariant pointer*. CS-5 is carried from the banked channel proposal. Built at go
  `51dcc7d` at DRAFT 1. DRAFT 2 changes no observable under Ed25519.
- **DRAFT 1, 2026-10-21.** F173, from the second build. F174 and F175 added from the text: the second unsigned field,
  and verifier strictness. One predicate, `signature_verifies_at_slot`, at every site that binds, judges or reads a
  slot. §5 opens the signer-side strictness question for measurement.
