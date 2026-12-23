# PROPOSAL — post-0.8.4 -R: a key pair is its key type's, Ed25519 is the floor's form, and the path example names whose view it is

**Status:** **R1–R3 and R5 folded 2026-12-20 at `ENTITY-CORE-PROTOCOL` 0.8.4.17 (§7). R4 is open, so the proposal stays in `active/`.** DRAFT 1 — 2026-12-20. **For review, not yet for build.** R1–R3 are editorial and describe what every
implementation already does. R4 changes a rule for future allocations, and is a choice for review.
**Amendment 1 — 2026-12-20** (§6): R5, §1.2a's identity sentence says what it is for — a reach guarantee between floor
peers, not a requirement on every peer — and the reach cost of another identity type is stated beside the hash
format's. Wording: no rule moves. **R1–R3 and R5 move nothing a counterparty observes, so they need no build and may
fold as wording; R4 waits on its choice.**
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** §1.4's peer-namespacing example (R1); §1.2a's floor paragraph and its *Restricted reach* item (R5); §1.5's `KeyPair` (R2); §3.5's `system/peer.public_key` comment and
§8.1's table (R3); §1.5's size cutoff for a future allocation's peer-id form, and two rationale cells (R4).
**Target:** `ENTITY-CORE-PROTOCOL`, the next fourth-component revision after `0.8.4.16`.
**Requirement:** the text never implies a lock-in the protocol does not have. A reader learns that an identity's key
pair is its `key_type`'s, that Ed25519's form is the floor's, and whose view a path example shows.
**Landed:** §1.2a makes Ed25519 the floor (*"Every peer verifies Ed25519 … A floor peer's identity key is Ed25519"*).
§7.3's `sign_entity` dispatches on `key_type_of(private_key)`, and says *"The algorithm is the signer's key_type's, never
fixed here."* Ed448 is validated with a 57-byte key. Yet §1.5 writes `KeyPair` as two `bytes[32]` fields commented
*Ed25519*, with nothing saying that is one key type's form. §1.4's example labels two rows `/local_id/` and three
`/alice_id/` or `/bob_id/`, and calls `/bob_id/` *"Alice's knowledge of Bob's data"*, without saying that the local
peer is Alice.
**Depends:** none. The research behind it, and the post-quantum path it opens, is
`EXPLORATION-POST-QUANTUM-WHERE-THE-PROTOCOL-STANDS-WHAT-THE-FIELD-CONVERGED-ON-AND-THE-ORDER-TO-MOVE-IN`
(`entity-system-architecture`), §1.1–§1.2 and §4 step 0.
**Counterparty:** R1–R3, R5: n/a. A key pair never leaves its peer, and the example is informative, so no counterparty
observes either. R4: a future `key_type` allocation's canonical peer-id form, which every peer that addresses that
identity reads.
**Contract:** DC-10 holds — R1–R3 and R5 add no rule. R4 changes what a counterparty observes only for codes that are not yet
usable, and it makes the rule they will be read by agree with the forms already fixed for them · DC-13 holds — no
mechanism is added. R2's `key_type` field names what §7.3's `key_type_of` already reads · every other principle holds.

## §0 The defect

A reader of the core protocol reported both, reading it as an implementer would.

1. **§1.4's example does not say whose tree it is.** The rows `/local_id/system/…` are *"the local peer's"*. The rows
   `/alice_id/local/…` are *"Alice's own data"*, and `/bob_id/…` is *"Alice's knowledge of Bob's data"*. Read as
   written, `local_id` and `alice_id` are two peers, and the `/bob_id/` rows are a third peer's view of a fourth's. The
   sentence after the example (*"`/bob_id/system/type/...` on alice's peer is alice's cache"*) shows that the view is
   Alice's and `local_id` is Alice. The example never says so.
2. **§1.5's `KeyPair` is Ed25519's.** Two fixed 32-byte fields, commented *Ed25519 seed* and *Ed25519 public key*,
   read as *the* key pair. Every other allocated key type has a different form: Ed448's seed and key are 57 bytes,
   ML-DSA-65's public key is 1,952 bytes. The floor is Ed25519, but the text never says that this is the floor's form.

While reading §1.5 for this, two inconsistencies came to light (R4).

## §1 Proposed text

### R1 — §1.4, the example

Replace the sentence before the example and the example with:

> **Peer namespacing.** All paths are peer-namespaced. The entity tree on any peer holds data organized by peer
> identity. On Alice's peer, where Alice is the local peer:
>
> ```
> /alice_id/system/handler/system/tree        → H1 ; Alice's handler index entry   (authoritative)
> /alice_id/system/type/primitive/string      → H2 ; Alice's type definition       (authoritative)
> /alice_id/local/files/readme.md             → H3 ; Alice's own data              (authoritative)
> /bob_id/local/files/readme.md               → H4 ; Alice's copy of Bob's data    (cached; Bob is its authority)
> /bob_id/system/type/custom/thing            → H5 ; Alice's copy of Bob's type    (cached)
> ```
>
> The same tree on Bob's peer would hold `/bob_id/…` as authoritative and `/alice_id/…` as cached. *Local* is a role
> (whose peer this is), never a separate identity.

*Local view* below keeps its generic `/local_id/…`, which the last sentence now defines.

### R2 — §1.5, `KeyPair`

Replace the block with:

> ```
> KeyPair := {
>   key_type:    string          ; §1.5's string for the key type (e.g. "ed25519")
>   private_key: bytes           ; the key type's canonical private-key form (§8.1)
>   public_key:  bytes           ; the key type's public key, as system/peer carries it (§3.5)
> }
> ; The floor's form (§1.2a), key_type "ed25519" (0x01):
> ;   private_key: bytes[32]     ; RFC 8032 seed
> ;   public_key:  bytes[32]     ; RFC 8032 public key
> ```
>
> A key pair never leaves its peer. Its form is its `key_type`'s, and Ed25519's is shown because it is the floor's:
> every peer verifies it, and a floor peer's identity key is Ed25519 (§1.2a). §7.3's `key_type_of(private_key)` reads
> `key_type`.
> However large a key type's public key, its peer-id stays short: a key too long for identity form takes SHA-256 form
> (the table below), so a 1,952-byte ML-DSA-65 key has a 34-byte peer-id.

### R3 — §3.5 and §8.1

- §3.5, `system/peer.public_key`'s comment becomes: *"Raw key bytes, of the length §8.1 gives its `key_type` (32 bytes
  for Ed25519, the floor; 64 bytes for `0xFE` experimental-test)."*
- §8.1's table gains a **Private key** column: Ed25519 *32 bytes (seed)*, Ed448 *57 bytes (seed)*, ML-DSA-65 *32 bytes
  (seed ξ, FIPS 204)*. Its caption adds: *"A key pair's form is its `key_type`'s (§1.5)."*

### R4 — §1.5, the size cutoff (a choice, for review)

**The inconsistency.** The rule for future allocations says identity form for *"short keys (raw public_key ≤ 32
bytes)"*. The table already fixes identity form for secp256k1 (`0x09`) and P-256 (`0x0A`), whose compressed keys are
33 bytes. Ed25519's rationale says *"below 46-Base58 floor"*, and Ed448's calls 46 an *informative floor* its key would
*exceed*. But §5.4's `is_peer_id` says *"46 is the minimum — no supported algorithm produces fewer bytes"*. 46 is the
**shortest** peer-id, never a ceiling. Both codes are reserved, so nothing built is affected. The rule a future
allocation reads disagrees with forms fixed in advance *"so that allocation needs no second decision."*

**Lean: restate the rule to match the table.** The cutoff becomes *"raw `public_key` ≤ 33 bytes"*. Ed25519's rationale
cell becomes *"Fits identity-form (raw pubkey ≤ 33 B). The digest IS the public_key."*, and Ed448's becomes
*"Identity-form would give a 59-byte id; SHA-256-form keeps it at 34 bytes."* **Why this and not the other way:**
identity form keeps the public key recoverable from the id, the property *Why canonical form is mandated* calls
universal. The substrate limits the cutoff exists for (a 255-byte path segment, URL and index ceilings) are far above
a 35-byte id. Moving the two codes to SHA-256 form would also be consistent, and would cost that property for the two
curves most hardware keys use.

## §2 Why R1–R3 are editorial

Nothing in R1–R3 is observable by a counterparty. A key pair is local, and the example is informative. §7.3 already
dispatches signing and verification on the key type, and every implementation that validated Ed448 already holds a
57-byte key pair. The text is behind what is built. It does not lead it.

## §3 Premise attack

- *"Ed25519 in `KeyPair` is a deliberate statement of the floor."* Then the text should say *floor*. As written, a reader
  cannot tell whether it is the floor or the only form, and the reader who reported it took it for the only form.
- *"R2's `key_type` field is a new field."* A key pair is not an entity and has no wire form. The field names the input
  §7.3's `key_type_of` already reads.

## §4 Conformance

None. R1–R3 move no rule. R4 binds only key types that are not yet usable, and a check for it belongs with the
allocation that makes `0x09` or `0x0A` usable.

## §5 Not changed

- §1.2a's floor. Raising it to a post-quantum key type is a separate proposal, the exploration's step 4. It depends on
  that type's verification being stated (§7.3) and validated.
- §1.12's *Not provided* reference to §1.5 (*"§1.5 reserves them"*): `PROPOSAL-POST-0.8.3.33-N-…` N5b corrects it.

## §6 Amendment 1 — R5: the floor's identity sentence says what it is for

**The defect.** §1.2a: *"Every peer verifies Ed25519 and includes `ed25519` in its `key_types`. A floor peer's identity
key is Ed25519."* Its list of what a peer MAY do then reads *"omit SHA-256 or Ed25519 — a peer that omits SHA-256 or
Ed25519 is conformant and not floor-conformant."* Read quickly, the first says every peer's identity is Ed25519. Read
closely, the second says it need not be. Neither says what the identity sentence is for, and *omit Ed25519* does not
say whether it means not verifying Ed25519 or not identifying with it. The reader who reported §0 read the floor as a
lock-in.

**Ruled from what breaks.** The identity sentence stays. `hello` admits a peer only if its `key_type` is one the other
side verifies (§4.5, §4.7 step 7), and Ed25519 is the one type every peer verifies. So *a floor peer's identity is
Ed25519* is exactly what makes any two floor peers reachable to each other; drop it and two floor peers can refuse each
other with `400 unsupported_key_type`. What it does not do is bind a deployment: §1.2a already lets a peer leave the
floor and stay conformant. R5 says both, and states the reach cost of an identity type beside the one §1.2a already
states for a hash format.

**R5a — after *"A floor peer's identity key is Ed25519."*, add:**

> That sentence is the floor's reach guarantee: any two floor peers verify each other's identity (§4.5). It fixes no
> deployment's choice. A peer whose identity key is another type is conformant, still verifies Ed25519, and reaches
> the peers that verify its type.

**R5b — the MAY list's second item becomes two:**

> - run its identity on another key type, while still verifying Ed25519 — conformant and not floor-conformant (below,
>   (a));
> - omit SHA-256, or omit verifying Ed25519 — conformant and not floor-conformant;

**R5c — *(a) Restricted reach* gains a sentence after its first:**

> A peer whose identity key is a type a counterpart does not verify is refused by it (`400 unsupported_key_type`,
> §4.7 step 7).

**Why it is wording.** Every consequence R5 states is already a rule: §1.2a's MAY list, §1.5's refusal *"where a
verdict rests on verifying that identity alone: a `peer_id` field at `hello` or `authenticate`"*, and §4.5's
accept-set. No peer's bytes or verdicts change.

**Not changed.** Which key types the floor verifies. Moving the floor to include a post-quantum type is the
exploration's step 4, after that type's verification is stated and validated.

## §7 Fold record — R1–R3 and R5, 2026-12-20, at 0.8.4.17

- **Folded verbatim:** R1 (§1.4's example and the sentence after it), R2 (§1.5's `KeyPair`, set as its own block before
  `PeerID`, with its two paragraphs between them), R3 (§3.5's comment; §8.1 gains a *Private Key* column beside *Key
  Size* and the caption sentence), R5a–R5c (§1.2a). `CHANGELOG.md` carries the entry.
- **Not folded: R4**, which changes the rule a future allocation reads and is a choice. This record makes no claim
  that the proposal is complete.
- **Cells crossed:** none. R1–R3 and R5 add no rule and change no answer (§2, §4); every sentence R5 adds restates
  §1.2a's MAY list, §1.5's refusal and §4.5's accept-set.
- **Counterparty:** n/a, as the header says for these four.


## Cell disclosure

**Read from:** `entity-core-keystone` `378eeb1a` `2026-12-13` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are the relations of `check_permission`, `check_path_permission` and `scope_subset` over
the four scope dimensions (`handlers`, `resources`, `operations`, `peers`). R1–R3 and R5 change no scope match and no
answer: R1 is an informative example, R2 and R3 describe a key pair, which never leaves its peer, and R5 restates rules
§1.2a, §1.5 and §4.5 already hold.
