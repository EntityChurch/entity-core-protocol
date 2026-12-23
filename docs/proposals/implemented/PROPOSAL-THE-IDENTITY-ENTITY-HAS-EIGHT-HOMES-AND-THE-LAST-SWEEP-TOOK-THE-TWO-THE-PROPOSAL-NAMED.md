# PROPOSAL — the identity entity has eight homes, the last sweep took the two its proposal named, and a `peers:` exclude nobody could canonicalize excluded nobody

**Status:** **FOLDED 2026-09-16 as `0.8.2.29`** (`ENTITY-CORE-PROTOCOL` `0.8.2.29`,
`ENTITY-NATIVE-TYPE-SYSTEM` `4.3`). Reference proposal, written with the fold.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §1.5, §2.8, §3.6, §3.13, §4.4, §4.5a item 1a,
§4.6 step 3, §4.7, §4.11, §5.2 (`matches_scope` call sites, new `resolve_peer_scope`), §6.2;
`specs/ENTITY-NATIVE-TYPE-SYSTEM.md` §10.1, §4.4's bootstrap note, Appendix B.
**Filed here per operator ruling, 2026-09-09:** core-protocol changes are tracked in this repo,
whoever guides them. An authoring copy lives in the architecture repo; the two are one change.

**Provenance.**

| item | ask | filed by | packet (full stem) |
|---|---|---|---|
| `CQ-23` | fold v7.65 Amendment 7, or declare it unfolded | `entity-system-conformance` (`F28`) | `ROUTING-2026-09-12-e-entity-system-architecture-peer-canonicalization-authored-three-documents-sign-three-messages` |
| `CQ-24` | re-sync `system/peer` across four documents | `entity-system-conformance` (`F29`) | as above |
| `CQ-25` | non-canonical `authenticate.peer_id` — `401` or accept-and-canonicalize | `entity-system-conformance` (`F31`) | as above |
| `CQ-26` | are `peers:` references flat or path-shaped; the unverifiable `exclude` | `entity-system-conformance` (`F32`) | as above |
| `CQ-27` | may a strict deployment refuse a lazy mint | `entity-system-conformance` (`F35`) | as above |
| `CQ-29` | does item 1a's "derives" bind verifiers against §5.5's lookup | `entity-system-conformance` (`F39`) | as above |
| `A` | fold §4.11 row (5a) to §6.3's any-depth scope | `entity-core-go` | `ROUTING-2026-09-16-e-go-closed-the-live-dr3-tag-gap-and-the-relay-was-wrong-about-go` |
| `B` | whole-decoded hash/key refusal — close (N4) or continue (§4.9(c)) | `entity-core-go` | as above |

---

## 1. `CQ-24` — one entity, three declared shapes, eight homes

§3.5 is the normative home and has been since v7.65: `system/peer`'s data is
`{public_key, key_type}`, and `peer_id` is **not** in the hashable basis. Because a content hash
covers the whole canonical encoding of `{type, data}`, *not in the hashable basis* and *not a
field* are one statement — there is no shape in which the entity carries the value without
hashing it.

**Three different shapes were declared across the corpus:**

| shape | where | status |
|---|---|---|
| `{public_key, key_type}` | §3.5, §1's ECF example, §4.5a item 1a, §4.6's `peer_entity` | correct |
| `{peer_id, public_key, key_type}` | type system §10.1 + Appendix B | the pre-v7.65 shape |
| **`{peer_id}`** | core §3.13, twice | **a shape no section ever specified** |

The eight homes, and what each one was:

| # | home | what it said |
|---|---|---|
| 1 | type system §10.1 CDDL + field table | three-field declaration |
| 2 | type system Appendix B | three-field declaration |
| 3 | type system §4.4 bootstrap note | cites `system/peer.peer_id` as its worked example |
| 4 | core §2.8 | "`peer_id` on `system/peer` entities" |
| 5 | core §3.13 conformance note | "the entity content is `{peer_id}`, deterministic from peer_id" |
| 6 | core §3.13 foreign-peer note | "the `system/peer` entity content (`{peer_id}`)" |
| 7 | core §3.13 disambiguation table | "`{peer_id}` keypair-bearing entity" |
| 8 | **core §4.4's `Normative wire example`** | three-field `data` block |

### Why it mattered

The `content_hash` of this entity is `signature.signer`, a capability's `granter` and `grantee`,
and the `{peer_id_hex}` path segment — all at once. A third field yields a second `content_hash`
for one identity, so §5.2's `signer == author` / `grantee == author` byte equalities fail **at
connect, on a correct signature with a correct key**. In the other direction, a receiver
*validating* an arriving identity entity against the three-field declaration rejects every
conformant one. The two failures are produced by two implementers each conformant to a document
they read.

Homes 5 and 6 also made a derivation that holds only for **identity-form** peer-ids read as
unconditional: `(public_key, key_type)` is recoverable from an identity-multihash directly and
from a SHA-256-form peer-id only after prior contact (§3.5's own derivation note).

### ⛔ The transferable half — `L23`, and this is the sweep that produced it

**`0.8.2.15` corrected this exact rule and swept two homes.** Its proposal —
`PROPOSAL-THE-SYSTEM-PEER-HASHABLE-BASIS-IS-PUBLIC-KEY-AND-KEY-TYPE`, in this directory — named
§4.5a item 1a and §4.6's `peer_entity` pseudocode as its targets, fixed both, and stopped. It even
enumerated further sites in its own table — `SPECIFICATION-FORMAT` §8.4.6 and `EXTENSION-ROLE` §3.6
— and swept those, in the architecture repo, correctly. **Six homes in the two documents it was
editing were not in its list and were therefore not looked for.**

That is `L23` verbatim: *a rule has every normative home it is stated in, not the one the proposal
names.* Two of the misses are worth naming individually because they defeat the two sweeps anyone
would actually run:

- **Home 8 is a fenced code block labelled `Normative wire example`.** It shares none of the
  rule's vocabulary — no "hashable", no "basis", no §3.5 citation — so *enumerate-by-subject*
  misses it and *grep-the-literal* misses it. It is the pseudocode axis on an example block, and
  it is the single most-copied site of the eight.
- **Homes 5–7 declare a third shape**, so a sweep looking for the *known wrong* shape
  (`{peer_id, public_key, key_type}`) does not match them either. The wrong answer was not the one
  anybody was grepping for.

**What this earns:** not a new rule. `L23`'s pseudocode axis already covers home 8 and its
enumeration shape already covers homes 5–7. What it earns is the standing pre-fold step being
applied to **example blocks**, not only to pseudocode blocks — a normative example is a block that
an implementer *executes* by copying, which is the same argument, and `spec arms` is already the
instrument shape for it.

---

## 2. `CQ-26` — the `peers:` dimension was written path-shaped, and the matcher is literal

§3.6's *Cap-pattern peer-reference canonicalization* block opened: *"Peer references in cap
patterns (`peers:` IdScope: `"/{peer_id}/path"`)"*. §6.2's namespace-disambiguation note used the
same form.

**That form predates the F40 id-scope grammar in the same section**, which matches id-scope values
as literal strings with no path transforms. So a path-shaped `peers:` pattern matches **no** bare
peer-id value at all — silently:

- in `include`: grants nothing (fail closed, invisible, and the operator believes they granted);
- in `exclude`: **excludes nobody** — the peer the author excluded is admitted.

Both §3.6's own field table and §5.2's reachability rule already described flat values, and the
pseudocode already passed `target_peer` into a literal matcher. **The prose was the drifted half
and the executing code was right**, which is the mirror of the usual polarity and is why no
implementation reported it.

### The half that needed a new rule, not a correction

A capability that arrives over the wire is **signed**, so its stored bytes cannot be rewritten —
the mint-side canonicalization rules (§3.6 rules 1 and 3) do not reach it. Nothing anywhere said
what a *verifier* does with a received non-canonical `peers` value, and under the literal matcher
the answer was: nothing, and the `exclude` silently fails open.

New **rule 4** canonicalizes at comparison, and the dispositions are deliberately asymmetric:

| position | unresolvable value | why |
|---|---|---|
| `include` | drop it | grant is narrower than written — authority withheld |
| `exclude` | refuse the grant | we cannot tell whether the value under test *is* the named peer, and "cannot tell" treated as "does not match" carves out nothing |

**This is `0.8.2.21`'s scope-position asymmetry arriving on the id-scope surface** — same argument,
different dimension: the safety of a value that matches nothing is not uniform over the position it
sits in. `PROPOSAL-THE-SENTINEL-IS-SAFE-IN-ONE-DIRECTION-AND-THE-EXCLUDE-IS-THE-OTHER` is the
precedent and it was ruled for path-scope only, and explicitly so (`0.8.2.24` scoped `NEVER_MATCH`
out of id-scope, correctly — the sentinel is a §5.4 artifact). **The asymmetry generalized; the
sentinel did not.** Reading the narrowing as settling the whole surface is what left this open.

### ⛔ The pseudocode axis fired on this fold, against this fold

The prose rule was written first. `scope_value_matches`' id-scope arm does a literal comparison and
performs **no §1.5 form canonicalization**, so the new rule 4 had no executing home — exactly the
defect `L23`'s pseudocode axis names, caught by running the standing pre-fold sweep on our own
edit before committing it. `resolve_peer_scope` is the arm, called from both `check_permission`
sites.

**And the distinction it encodes is the actual content of `CQ-26`(c):**

- **§1.5 FORM canonicalization** — one wire-form of a peer-id normalized to the canonical form of
  the *same* identity. Applies to `peers` values. Required.
- **§5.4 PATH canonicalization** — leading-`/` universal scope, interior peer-wildcards,
  peer-relative qualification. Forbidden on id-scope; applying it is the F40 over-grant.

**Neither is a reading of the other, and each failure mode is the other's mirror:** an
implementation that skips the first *because the grammar forbade the second* has the exclude
fail-open; one that applies the second *because the first was required* has the F40 over-grant.
Both were reachable from the text as written.

⚠ **`scope_subset` was examined and deliberately not changed.** Comparing a non-canonical child
against a canonical parent (or the reverse) fails the subset test and refuses the delegation, which
is fail-closed in both directions. It is noted here so a later session does not "fix" it into a
fail-open.

---

## 3. `CQ-23` — Amendment 7 is four-sixths folded, and the amendment's own spec edit was the wrong shape

**The ask was "fold it or declare it unfolded." Neither is the answer.**

v7.65 Amendment 7 (`PROPOSAL-V7-PEER-ENTITY-CANONICALIZATION-AND-V1-CONTRACT` §8, in the pre-split
archive) carries six norms under the heading *"The six normative SHOULDs"*, and §8.3's spec edit
instruction is *"V7 §5.1a (new subsection, Mutability norms) — [six SHOULDs verbatim, with
cross-references to §4, §5, §6, §7]"*. That subsection never landed.

**Read whole, four of the six describe themselves as restatements:**

| norm | amendment's own words | landed home |
|---|---|---|
| 1 canonical form per identity | *"the operator-facing restatement"* of §4 | §1.4 / §1.5 canonical-form mandate ✅ |
| 3 canonicalize on acceptance | *"§5 storage rule restated as a peer-facing norm"* | §1.5 wire-acceptance carve-out ✅ |
| 6 cap patterns use canonical form | *"the operator-facing restatement of §6"* | §3.6 ✅ |
| 2 SHOULD NOT switch forms | — | §1.5's experimental multi-form note, partially |
| **4 per-connection form cache** | — | ⛔ **nowhere** |
| **5 MUST NOT auto-correlate forms** | — | ⛔ **nowhere** |

**So §8.3's instruction was to create a fifth home for three rules that already had one.** Building
it would have manufactured exactly the competing-home drift this corpus removes on sight — and
declining to build it was right, whether or not anyone decided it deliberately. **What went missing
is the residue**: the two norms that were not restatements of anything, which had no home to land in
and no section that would have noticed their absence.

⛔ **Norm 5 is a `MUST NOT` carried under a heading that says "six normative SHOULDs".** It forbids
an implementation inferring that two peer-id forms name one identity before a handshake reveals a
public key — a guess that merges two identities on a coincidence and resolves one peer's grants for
another. **It was mis-levelled at its only source**, so a reader who found it read it as advisory.
Folded to §1.5 at `MUST NOT`, with norms 2 and 4 beside it at their stated levels.

**This is the answer to the seat's second question — *"the level needs ruling too"* — and the answer
is that the heading was wrong, not the norms.** Norm 3 is likewise a MUST in a SHOULD list, and it
landed as a MUST in §1.5 years ago, which is the corroborating instance.

⚠ **On the two cohort checks:** `peer_mut_1_…` scores norm 1, which **is** landed — in §1.4/§1.5,
never as "norm 1", which is why citing the proposal's numbering made it look unfindable.
`peer_mut_2_…` scores norm 5, which was landed **nowhere** until this fold. So the seat's finding —
*"a floor category scoring text that is in no specification"* — was **half right, and the half that
was right is the one carrying the MUST NOT.** `F33`'s wording item (every `peer_canonicalization`
check cites the retired v7.65 proposal numbering) is the reason both looked alike from outside.

---

## 4. `CQ-25` — the step tests the binding; the carve-out governs the spelling

§4.6 step 3 and §1.5's wire-acceptance carve-out gave **opposite outcomes on one input, both
keyworded**: the step reads as though any non-canonical presentation is a `401 identity_mismatch`,
the carve-out reads as though acceptance is the default. Two conformant implementations answer
`401` and `200` to the same hello.

**They are about different properties.** Step 3 asks *which key* — does the claimed peer-id resolve
to the presented public key. The carve-out asks *which spelling* — is this the canonical wire form
of that identity. A non-canonical but well-formed peer-id that decodes to the presented
`public_key` **binds correctly**: the identity it claims is the identity it proves.
`identity_mismatch` is reserved for a peer-id resolving to *different key material*, which is the
attack the step exists to stop; spending it on a presentation form tells an honest caller that their
key does not match itself.

⇒ Derivation runs **in the `hash_type` the presented peer-id declares**. Accept, then canonicalize
on acceptance per §1.5.

**The half the ask got right and we had not allocated:** a strict deployment refusing the form under
§1.5's MAY had **no conformant code**. Now: `400 unsupported_key_type` where the form is one the
peer does not implement, otherwise `400 invalid_request` — whose remedy, *re-present in canonical
form*, is the one the caller can act on. `401 identity_mismatch` is non-conformant there.

**Strictness itself is local policy and NOT a conformance surface** — a check set MUST NOT assert
acceptance and MUST NOT assert refusal on that input. This follows `0.8.2.26`'s treatment of the
consecutive-refusal bound, deliberately. **What IS drivable, and is asserted, is the
canonicalize-on-acceptance obligation for a peer that accepts** — which is the part a check set can
actually observe and the part that breaks interop when skipped.

---

## 5. `CQ-27` — "MUST accept the mint" made every strict deployment non-conformant

§3.6 rule 3 read *"the impl MUST accept the mint with the non-canonical form"*. §1.5 reads *"MAY
refuse non-canonical form at construction or handshake under stricter local policy"*. **A direct
contradiction at MUST level**, and the seat's guess — *"probably intent vs text"* — is right.

The obligation is on an implementation that has **chosen to accept**; the carve-out is the prior
question. Reworded to say so. The seat's other half — that an Ed25519 SHA-256-form handle for an
uncontacted peer cannot be a conformant **policy path key** — is correct and is *not* fixed by this
edit: §1.4 requires canonical stored paths and canonicalization needs a public key that does not
exist yet. **Rule 3's `pending-canonicalization` mechanism is scoped to `peers:` cap patterns and
has no analogue at a policy path.** That gap is real, is not a contradiction (nothing says you may
use one), and is **not closed here** — it needs a mechanism, not a wording fix. Carried as an open
item rather than ruled, so the absence does not read as settled.

---

## 6. `CQ-29` — a property, read as a prohibition

Item 1a's *"every consumer derives its hash rather than fetching it"* is rule-shaped and sits inside
a normative numbered item, so it read as an obligation — and a verifier built on that reading
refuses every legacy chain and every envelope that carries an identity entity, because §5.5's
algorithm resolves `included[current.data.grantee]`.

It is a **property**, stated to justify why pinning this entity's format costs nothing. It
constrains the FORMAT the value is derived under, never the ROUTE by which the entity is obtained.
Said so.

**The second half of `F39` was a real gap and the ask found it.** Item 1a pins the identity entity
to the `0x00` floor unconditionally, while item 2 and §4.5 forbid transmitting an entity whose
format lies outside the connection's negotiated active value. A floor-authored identity entity on a
BLAKE3 connection is exactly that shape — **and the handshake requires sending it.** Item 1a
declared itself "the single exception to §1.2" and named no other rule, so read literally it made
every non-floor connection unestablishable. The exemption now reaches the transmission prohibition
explicitly, and is stated to reach **no other entity**.

---

## 7. `A` — the tag member's scope, and a restatement that dropped its bound

`ENTITY-CBOR-ENCODING` §6.3 is unambiguous and always has been: *"Detection covers any CBOR
major-type-6 item appearing anywhere within an entity's `data` field at any nesting depth
(top-level, inside nested arrays/maps, inside `included` entities' data fields, etc.)"*, with tag
55799 forbidden on the wire by its own exception clause.

**Every restatement of that member in `ENTITY-CORE-PROTOCOL` carried §6.3's four-word shorthand —
*"in a data-field position"* — and none carried the sentence that defines it.** So the narrow
reading (a tag only at the top level of `data`) was available to an implementer who read the
enumeration instead of the detection rule.

All three ground-up implementations drive the wide reading, including depth-nested tags and tag
55799 wrapping a whole `data` value. **The narrow reading described no implementation**, which is
what makes this a text defect rather than a cohort divergence. §4.11's row now carries the scope and
names §6.3 as sole authority.

⭐ **This is `0.8.2.28`'s enumeration shape inverted, one week later.** There a home omitted a
member and manufactured a false absence. Here the homes carried the member and dropped its **bound**
— the reader consults the right home, finds the right member, and gets a narrower rule than the one
that binds. **Both polarities come from the same act: restating a rule in fewer words than it
takes.** A restatement is entitled to be shorter than its authority only where it names the
authority for the part it dropped.

---

## 8. `B` — the close is a choice about the connection, not about admitted requests

§4.11 says the close is a **CHOICE** where the frame was consumed whole. Four paragraphs later its
Conformance clause says a pre-admission refusal arriving while an admitted request is in flight
**MUST NOT** cost that request its response. **Neither sentence referenced the other**, so an
implementation reading the choice sentence alone can close a multiplexed connection and believe
itself conformant.

The ruling: where any admitted request is in flight, §4.9(c) owes each of them a response and §4.10
forbids degrading service to them, so the peer MUST NOT close. This binds **every whole-decoded
member of the class identically** — forbidden tag, root-hash failure, mis-keyed `included` entry —
because the property that makes continuation possible is the same in each case: the length prefix
completed, the stream is synchronized on the next frame boundary, and the *cause* of the refusal
says nothing about the peer's ability to read the next frame.

⇒ **Continuing is the only disposition conformant on every connection.** A peer that closes must
first establish that nothing admitted is outstanding.

**The reporting seat had reached three dispositions for three members of one class** — continue on
undecodable, continue on tag, close on hash — and identified the third as the odd one without a rule
to settle it. It was odd. There was no rule; the rule that governs does not distinguish the three,
and nothing in the corpus ever said the hash arm closes. **N4 pinned the code, not the disposition**,
and a disposition inherited from the code's fold is how the third arm got there.

---

## 9. What was NOT ruled, said plainly

| item | why |
|---|---|
| **`CQ-28`** — floor rows for the nine unrowed identity-surface obligations | Rides **`CQ-36`**'s read-whole pass, for the reason we gave that seat and applied to our own worklist: *the diff selects where to start reading; it must never select where to stop.* Answering floor-or-non-floor from this revision's diff is the thing `CQ-36` was held back from doing |
| **`CQ-27`'s policy-path-key half** | A real gap needing a mechanism, not a wording fix. Named in §5 above so it is not read as settled |
| **`CQ-46`/`CQ-47`/`CQ-48`** (round 8) | Rowed, not worked. ⚠ This fold is an *instance* of `CQ-46`'s subject — `ENTITY-NATIVE-TYPE-SYSTEM` changed normative content and its version header moved, `4.2.1 → 4.3`, which is the behaviour round 8 asked whether we follow. **One conformant instance is not an answer to the question** |
| **A sweep of `specs/` for other unmarked restatements** | Not run, not claimed. The eight homes here were found by enumerating *this* rule's subject |

## 10. What this fold obliges of readers

**Consumers of the `system/peer` shape**, by tier: the three ground-up implementations, the
conformance anchor, the generation seat's emitted peers, and every check that constructs a
`grantee`/`granter`/`signer`. `EXTENSION-ROLE` §3.6 in the architecture repo already carries the
correct preimage and explicitly warns about this confusion — it needs no edit and is the model for
how a restatement should name what it dropped.

**Consumers of the `peers:` form**: any implementation that stores or matches a `peers` scope. The
`exclude` disposition is new behaviour, not a clarification — `resolve_peer_scope` did not exist.

**Consumers of `ENTITY-NATIVE-TYPE-SYSTEM` §10.1**: a type-validating receiver rejects conformant
identity entities until this lands. That is the one item here with a live interop consequence in
both directions.
