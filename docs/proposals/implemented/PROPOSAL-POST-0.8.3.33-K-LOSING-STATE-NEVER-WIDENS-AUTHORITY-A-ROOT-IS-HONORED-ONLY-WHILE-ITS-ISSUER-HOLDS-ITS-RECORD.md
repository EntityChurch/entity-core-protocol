# PROPOSAL — post-0.8.3.33 -K: losing state never widens authority, and a root is honored only while its issuer holds its record

**Status:** IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.34, with `EXTENSION-ROLE`, `EXTENSION-IDENTITY`,
`EXTENSION-NETWORK`, `APP-CONVENTION-SHARE` and five guides in `entity-system-architecture` (2026-11-25; §13). Folded as
DRAFT 3 with Amendments 1–5 (§12.1–§12.5). DRAFT 2 was built and gated at all three reference seats and at five keystone
peers; DRAFT 3 as amended was built at all three reference seats, and its §8 wire rows pass in one validator's gate at
all three (cohort-consistent). **Lands before the release** `[operator, 2026-11-17]`.
**Tier:** core.
**Requirement:** a peer that loses some or all of its state, by a crash, a restart without durable storage, eviction,
or a mirror that halted, honors at most what it honored before. **Nothing in the core must survive a restart. Not
surviving must be safe.**
**Origin:** `entity-core-keystone`, F271, driven by `tools/restart-probe/`: a revoked token is admitted again after a
restart under the same key with the tree in memory. Reported in
`ROUTING-2026-11-17-a-entity-system-architecture-persistence-is-just-another-consumer-holds-at-the-core-but-a-restart-that-loses-a-revocation-revives-the-capability`.
The mechanism is keystone's K-P-13, from
`ROUTING-2026-11-17-c-entity-system-architecture-correction-nothing-must-survive-a-root-is-honoured-only-if-its-issuer-holds-the-record-and-0-8-3-26-is-where-that-was-lost`.
Ruled in direction by `entity-system-architecture`'s internal `ANALYSIS-2026-11-17-d-the-store-round-intake-every-claim-from-five-seats-verified-and-sorted-by-where-its-fix-lives-and-a-lost-store-must-only-narrow` §4.
**Layer:** §1.10 · §1.12 · §3.3 (the `500` row) · §3.5 (the v7.44 paragraph) · §4.2 (authenticate) · §4.2b item 5 ·
§5.1 · §5.5 *Root trust* · §6.5 (the pinned order) · §5.10 · §6.2 (`request`, `revoke`, *Writing policy entries*,
CAP-4, *Self-namespace authorization*) · §6.9a (the L0 write-set) · §6.10 · §6.13(c) · §9.1.
**Supersedes:** in part, `0.8.3.26`'s *"a missing or rebound path is evidence of nothing"* (§5.1, §6.2), **as to root
trust only.** Markers remain the only revocation authority, unchanged.
**State:** adds one record and one lookup, and one optional field in `system/capability/token`, `nonce` (Amendment 2).
**No new type, no new status code.** Types are open (§2.10), so a verifier that predates the field accepts it.
**Term:** issuance record — the binding `system/capability/issued/{hex(h)}` → `h` by which a peer holds that it signed
root `h` (§3.2). New; declared in the glossary at the fold.
**Not dependent on** `-H` (post-release, under review) or `-I` (§6 states how they compose).

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **K1** | **The invariant is a property row: losing state never widens what a peer honors.** `once` and revocation are its two instances | §1.12 (P-12) |
| **K2** | **The issuer's own record of the root is required**, checked as its own step after revocation (§6.5). With no record, `403 capability_denied` | §5.5, §6.5 |
| **K3** | **Every presentable root the local key signs is recorded before it leaves the peer**, at `system/capability/issued/{hex(h)}`, handler grants included. A root the key signs outside any operation of the peer is recorded by the act that signs it. A record is not authority. A peer MAY drop one at any time: every presentation of those bytes is then refused here, without revoking anything | §5.1, §6.2, §6.9a |
| **K4** | **A record never un-revokes.** Markers stay the only revocation authority. *"Evidence of nothing"* is narrowed to revocation. A root with a held marker answers `capability_revoked` whether or not its record is held, because revocation is checked first | §5.1, §6.5, §6.2 `revoke` |
| **K5** | **Across a restart, one of two** (§4.2b item 5's shape): either every revocation marker the peer wrote survives, or nothing a lost marker could end does. **A restore from an earlier state is a restart.** On the second branch, **every root minted after the start is distinct from every root minted before it.** `once`'s *"the record survives"* means every admitted record | §5.1, §4.2b item 5 |
| **K6** | **The `request`, CAP-4, authenticate and self-namespace sentences** follow from K3 | §6.2, §4.2 |
| **K7** | **A registered Phase 1 consumer can signal a halt**, and a halt is `207` with the binding present, never a refusal of the write | §6.10, §6.13(c) |
| **K8** | Hygiene: `storage_error` names unbind; §3.5's and §5.10's references to text 0.8.3.26 deleted; a dangling §7a.2a in §5.5's pseudocode; §1.10's pointer | §3.3, §3.5, §5.5, §5.10, §1.10 |

## §1 The defect

**The chain carries its own evidence, and that is the whole problem.** At 0.8.3.33, root trust (§5.5) requires only that
the root's granter is the local peer. A handshake or `renew` token is a bearer credential (§6.2). Its signature, chain
and grantee are checked from the bytes the holder presents, and nothing the peer stores is consulted except revocation
markers (§5.1).

So a revoked token is refused only while its marker is held. **A peer that keeps its key and loses its tree loses the
markers and keeps the key that signed everything it issued.** After the restart every token it issued verifies again,
revoked or not, until it expires. With a policy entry that sets no `ttl_ms`, that is never (§4.4). Keystone drove it:

| step | restart, same key, tree in memory | restart, fresh key |
|---|---|---|
| present `T` before revoke | `200` | `200` |
| `revoke T`, then present `T` | `403 capability_denied` | `403 capability_denied` |
| restart, then present `T` | **`200`, the revoked token is admitted** | `403 capability_denied` |

**Where it is reached.** Every memory-only peer that keeps its key, which is the default posture of the keystone
cohort, and of the go reference by its code (`--storage` defaults to `memory` and `--name` keeps the key). Also any
mirrored peer whose marker write halted at its mirror (`207`), and any durable store that lost a write. **P-6 then fails
with no defect in any peer.**

## §2 How it was lost, and why 0.8.3.26's reason does not reach this

| when | text | what losing the store did |
|---|---|---|
| V2 §7.8 | *"Peers SHOULD store grants they make"*; `if not exists("/system/grants/{root_hash}"): DENY`; §7.8.4 *"Losing storage effectively revokes all grants (may be acceptable)"*; optional so that ephemeral peers stay valid | **failed closed**, for a peer that tracked grants |
| V7 review (2026-02-25) | *"The tree IS the Active Set … Absence from the tree = revoked"* | failed closed |
| v7.19–v7.61, V7 §5.1 | `unknown_root_policy`: *"Conservative … fail-closed. Permissive: return false"* | the first door: absence may admit |
| v7.62 | request and delegate tokens are inline-only; `grants/issued/{hash}` *"DROPPED. Nothing in the proposal writes there"* | most roots have no record, so admission is the common case |
| **0.8.3.26** | markers are the only revocation authority; *"a missing or rebound path is evidence of nothing"*; `capability_path_for` deleted | **fails open, by text** |

**0.8.3.26's reason was sound and applies to a different claim.** It removed *absence means revoked*, because
re-binding an unbound path un-revoked it. It also removed *absence means never issued*, and nothing argued for that
step. No text since V2 weighs a peer that restarts without its tree against what its key signed.

**This proposal restores only the second half.** Absence of a record means *not issued here*, so refuse. It never
means *revoked*. Re-binding a record cannot make a root with a marker live (K4). The soft-fail 0.8.3.26 closed stays closed.

## §3 The design

### §3.1 The invariant (K1)

*Losing state may narrow what a peer honors. It may never widen it.*

Two kinds of state differ in what their loss does:
- **Most state is positive**: grants a peer keeps, policy entries, handler grants. Losing it narrows.
- **A few things are stored negatives**: state whose presence refuses. Losing one widens.

The core has exactly two stored negatives: `once` records (§4.2b) and revocation markers (§5.1).
- **`once` is already safe** (§4.2b item 5): either the records survive, or the peer refuses until nothing it could
  have lost is live. It needs no persistence, only a rule.
- **Revocation is not.** This proposal gives it the same treatment, and does it by making the thing a marker protects
  **positive**: a root needs a record.

### §3.2 The record (K2, K3)

- **What.** A binding at `system/capability/issued/{hex(h)}` to `h`, the root's own content hash. The bound entity is the
  token itself, so the record costs one path in the tree; the content store already holds the token or deduplicates it.
- **When.** Written by the operation that signs the root, **before the root leaves the peer** (in a response, an
  `included` map, or any other road). **If the write fails, the mint fails** (`500 storage_error` / `507 storage_full`)
  and nothing is delivered. That is the commit rule everywhere else (§6.10).
- **By whom.** The peer writes the record as part of the minting operation. It is not a write under the minting
  handler's grant (§6.8), and it widens no handler's scope: a `request` handler whose grant does not reach
  `system/capability/issued/` still mints. *(DRAFT 3; DRAFT 2 left this unsaid.)*
- **Which roots.** By subject, never by list: **every root whose granter is the local peer, or whose multi-granter has
  the local peer among the signers who signed, that the peer would honor if presented to it.** Today that is:
  - the `authenticate` and `renew` tokens (§4.4);
  - `request` tokens (§6.2);
  - the seed capability entities at L0 (§6.9a);
  - every root an extension mints, at runtime or at startup (`EXTENSION-ROLE`'s role-derived caps, and
    `EXTENSION-IDENTITY` §6.0a's controller caps);
  - **the handler grants the peer mints on its own act** (§6.8), with no `minted_under`. Their grantee is the peer, and the peer does present
    them: `EXTENSION-NETWORK`'s self-execute sends one as an EXECUTE's capability, and its standing continuations
    spend one as a standing principal. *(DRAFT 1 excluded them. All three seats found that false.)* **A grant
    minted at a caller's request** (`register`, §6.2 rule 3) carries `minted_under` and is refused when presented, so
    the subject test excludes it, and recording it would retain the registrant's chain after `unregister`. *(DRAFT 2's
    §7 text said "the handler grants the peer mints for itself" and contradicted this test.)*

  **Not recorded:** children, because `delegate` signs a link under a parent, and the chain's root carries the record.
- **A root signed outside any operation of the peer's own.** The peer's key can sign with no operation of the peer running:
  an operator's act, an embedding application or SDK holding the key, a multi-sig co-signature (`GUIDE-MULTISIG` §5:
  every multi-sig road is the signer's own act, gathered by an application). **Such a root is recorded by the act
  that signs it**, through a tree write to its record path under the authority *Who may write it* names. Until it is
  recorded, it is refused here.
- **Who reads it.** Root trust, at the issuer, and only there. §5.2 already checks a chain at the peer it roots at, so
  the issuer is always where the record is. **Where root trust is relaxed, the check of the record goes with it.** On the
  presented-authority arm (§1.4 PD-2, which `-I` narrows to a provenance check) the sender verifies a root the target signed and cannot
  hold the target's record. The target checks the record on arrival.
- **A record is not authority.** A root needs its record **and** a verifying signature and chain. A record of a root
  this peer never signed authorizes nothing.
- **Dropping a record.** A peer MAY drop a record at any time, by eviction, garbage collection, a bound, or loss.
  **That is not revocation**, and it needs no marker. What it ends, exactly:
  - **Every presentation of those bytes, by every holder.** A record is keyed by the root's content hash, and equal
    fields are one entity. Two grants minted with the same fields are one token with one record, so a drop meant for one
    holder ends the other's too. **Every token minted at runtime carries a nonce (§3.4, Amendments 2 and 4)**, so two grants
    minted with the same fields are two tokens with two records, and a drop ends only the one it names. The same is true of a marker, and always was.
  - **Not authority already derived and stored from the root.** A stored entry carrying `minted_under` (§6.2 rule 3)
    reads its link's validity and revocation, not the root's record, so it outlives a dropped record while the peer
    runs. Nothing is widened by that: it was live before the drop. A marker still ends it, and across a restart K5
    does.
  - **When a record ends.** After `expires_at + S` a record decides nothing, because validity is checked before it
    (§6.5) and refuses the root `capability_expired` either way, and a peer **SHOULD** drop it. A root
    with no `expires_at` keeps its record for as long as the peer means to honor it. That is the cost of issuing a
    root that does not expire. A peer bounds its records by issuing expiring roots, or by dropping, which ends them.
- **A record holds its token**, as every binding does. A root stays held for as long as it is issued here, whatever
  else releases it. That is intended, and §6.2's held test needs no exception for `issued/`.
- **Who may write it.** A record re-admits a root the peer signed, so write authority over
  `system/capability/issued/` is authority to re-admit any unrevoked root the peer ever signed. **Grant it as you would
  grant administration**, as §6.2 already says of `policy/`, `grants/` and `revocations/`.

### §3.3 Revocation is unchanged (K4)

A marker at `system/capability/revocations/{hex(h)}` revokes, at every link, exactly as at 0.8.3.33. **A record cannot
un-revoke**: a root with a marker stays refused whether or not its record is bound. Removing a marker is still an un-revoke,
and it still takes the authority §6.2 names. *(Keystone's packet says markers "only grow". That is an exploration's
decision and is not landed. §6.2 says authority over `revocations/` restores what was revoked. This proposal does not
change that, and it does not rely on it.)*

**A root with a marker answers `capability_revoked`, whether or not its record is held.** That follows from where the
record is checked: **its own step in §6.5's order, immediately after revocation of every link** (DRAFT 3). Every
earlier step answers the same with or without the record, so no code the caller sees depends on record state, which
the caller cannot observe:
- a revoked root answers `capability_revoked`, because revocation runs first;
- an expired root answers `capability_expired`, because validity runs first;
- a root out of scope answers scope's code.

*DRAFT 2 checked the record inside the chain step and pinned one later answer (revoked) back over it. Building it found
a second answer the pin did not reach (expired, F277), a pin that moved an answer across scope (F278: an out-of-scope
revoked root answered `capability_denied` with its record and `capability_revoked` without it), and a pin whose prose
and pseudocode disagreed (F279). **The pin is deleted**, and the three go with it.*

**What the later step admits, and why it is safe.** Nothing DRAFT 2 refuses is admitted: an unrecorded root is still
refused before the handler's grant and before the handler runs. The steps it now passes first are resource admission,
handler resolution, scope, validity and revocation. Each answers from the presented bytes (whose dimensions, times and
link hashes the holder already reads), from a marker (which K4 surfaces anyway), or from handler existence, which the
floor already answers to any caller (§4.4, `system/handler/*`). The chain step's signature, linkage and *granter is
the local peer* checks are unchanged, so a root this peer never signed is still refused at the chain step.

*DRAFT 1 let `revoke` unbind a root's record before writing the marker. **Deleted.** It turned every revocation at
the seat that took it into `capability_denied`, and K5 already makes it unnecessary.*

### §3.4 Across a restart (K5)

> **Across a restart, one of two.** Either every revocation marker survives the restart, or none of the authority a
> marker can end does: no issuance record (§5.1), and no stored entry carrying `minted_under` (§6.2 *Mints at a
> caller's request*).

- **A memory-only peer** meets the second branch by starting with no records, so it honors nothing it issued
  before the restart, and its holders re-establish (§4.4). **Provided that nothing it mints after the start is a root
  it minted before** (below).
- **A durable peer** meets the first branch: records and markers are in the same store.
- **A mirrored peer** takes the first branch only if it can show that every marker write completed. Otherwise it takes
  the second. That is the same *"survives"* as `once`'s.
- **A store that acknowledges before the write is on its medium** (a write-behind tail, a relaxed-durability commit)
  is a mirrored peer for this rule. Committing records and markers in order in one store is not enough. A record is
  written at mint and its marker later, so losing a tail loses the marker and keeps the record.
- **A peer restored from an earlier state** (a backup, a snapshot, a rolled-back volume) has restarted. *Survives* is
  measured against every marker the peer **wrote**, never against the markers in the state it restored. A snapshot
  holds markers only as of its own point. A root issued before it and revoked after it comes back with its record and
  without its marker. **Restoring records and markers together does not meet the first branch.** Unless the peer can
  show that no marker was written after the restored point, it takes the second branch. Whether a deployment offers
  restore at all is its own choice. This rule is not.

**On the second branch, a root minted after the start is distinct from every root minted before it `[MUST]` (DRAFT
3).** A record is keyed by the root's content hash (§3.2). A peer that re-mints the same holder's root with the same
fields reproduces the pre-restart bytes, revoked or not, and the new record re-admits them. Then:
- the revoked root is live again, and
- **every child delegated from it before the restart verifies again**, because a child names its parent by hash. Those
  children are held by third parties who re-established nothing.

That is the widening K1 forbids, reached without any loss of a marker the peer could detect. The tokens differ only in
`created_at`, because §3.6 carried no other field the minter chooses freely. **The rule is met by a nonce (Amendment
2): every token the peer mints at runtime, a root or a child it delegates itself, carries a `nonce` of 16 bytes from a
cryptographically secure random source `[MUST]`** (§3.6; *a child* by Amendment 4). A post-restart root then differs from every earlier one with overwhelming probability, whatever any
clock reads.

**Why not the clock.** DRAFT 3 met the rule by `created_at`. That needs a time that never runs back across the restart
and that no other party can set back. A stepped clock, a restored virtual machine, a device with no real-time clock, or
a network time source an attacker can rewind each fail it, and a party that can rewind the minter's clock can revive a
revoked root. The property needed is **uniqueness**, not order, and a clock was only ever a proxy for it (Amendment 1's
two clock items are superseded). The nonce is read by no one. That is the difference from keystone's boot epoch, which
was a field only the issuer reads and which ended every root at once. Nothing verifies the nonce, and nothing about a
token's authority depends on it.

**Configured authority** that the peer re-issues at every start (§6.9a's seed policy; the handlers it installs itself)
MAY omit the nonce: it is re-derived by the peer's own act, and its revocation belongs in the configuration (below).
Its bytes then return unchanged at every start, so **on a store that keeps its markers, a revoked configured grant stays
revoked across every restart**, and granting that scope again is a change to the configuration (Amendment 3).
**The minter chooses the nonce, never the request `[MUST]`** (Amendment 3): a requester who could set it could ask for a
revoked token's bytes again.
*(keystone F280, found when ocaml's restart test went red on timing alone; the nonce is `entity-core-go`'s.)*

**`once`, made exact.** §4.2b item 5's *"the record survives the restart"* means **every admitted record**. A peer that
cannot vouch for one takes the quiet-period branch.

**Why `minted_under` is in the second branch.** A policy entry or handler grant minted at a caller's request is revoked
by a marker on its `minted_under` link (§6.2 rule 3). Restored without that marker, it is live again. That is the same
widening, reached through stored authority instead of a bearer root.

**What K5 does not reach, deliberately.** Authority the peer derives from its own configuration at every start (the
seed policy, §6.9a; the handlers it installs itself) is **re-issued by the peer's own act**, under its own records, on
each start. A revocation of configured authority that must outlive a restart belongs in the configuration.

## §4 Premise attack

**Strongest case against: this re-introduces state into a design that 0.8.3.26 made stateless.** It does not reintroduce
the soft-fail. A record can only make the peer refuse, and a marker still revokes (§3.3). The state it adds is
**positive and droppable**. Losing it is always safe, which is the property the operator asked for.

**Strongest case against, second: the record is a resource an unauthenticated stranger can make the peer write.** Every
`authenticate` from a fresh key (A3: identities are free) writes one record. Dropping a record is always safe for
authority (§3.2), so a peer may bound its records, and K1 holds under any bound. **It is not safe for availability:** a
bound filled by strangers' handshakes evicts what was there, including a non-expiring `request` root, which its holder
cannot re-establish without the issuer's operator. So a peer that bounds its records **SHOULD** drop first the records
a holder can re-establish by itself: a handshake token re-mints at the next `authenticate` (DRAFT 3, keystone F282).
§4.2's reuse rule (*"a granter MAY return a previously minted token"*) already lets a peer re-deliver one token per
identity, and §4.10's bounds are unchanged.

**Alternatives:**
- **(i) A start-time clock rule:** refuse every root whose `created_at` precedes the start, minus `S`. It refuses what a
  durable peer still legitimately holds, and it patches the symptom with a clock.
- **(ii) A fresh key at every start for a memory-only peer.** It closes F271 and destroys persistent identity, which is
  what `--name` and every peer manager exist for.
- **(iii) Require `ttl_ms` on every policy entry.** It bounds the window and does not close it.
- **(iv) A *Not provided* row.** It documents a hole in P-6 at the cohort's default posture.
- **(v) A clock rule for post-restart roots** (DRAFT 3, as its means). It needs a time no other party can set back, and
  it fails on stepped clocks, restored machines and devices with no real-time clock. Replaced by a nonce (Amendment 2).

**What breaks if K is not taken:** losing the tree un-revokes. That is the opposite of V2's design and of what every
reader of P-6 expects.

## §5 What it costs

- **Every seat:** one tree write per presentable root signed, and one lookup at root trust, at the issuer.
- **Extensions that mint roots** (ROLE, IDENTITY) write the record at mint. These are companion edits in
  `entity-system-architecture`, stated in §7.
- **A memory-only peer's holders re-establish after every restart.** Handshake tokens are re-minted at the next
  `authenticate` anyway, because no session survives a restart (§3.13). **Long-lived delegated chains and
  operator-issued roots are refused after such a restart.** That is the true answer from a peer that cannot tell a
  revoked root from a live one.
- **CAP-4 gets cheaper.** *"An implementation MUST be able to name the capability delivered to a given remote
  identity"* is met by the records, since each binds the token and the token names its grantee.

## §6 How it composes

- **With `-I`** (DRAFT 1, building): `-I`'s sender checks provenance only, through the presented-authority arm (§1.4),
  which relaxes root trust. The check of the record is part of root trust, so the sender does not make it, and cannot. The target
  makes it on arrival.
- **With `-H`** (post-release, under review): `-H`'s terms *token issued* and *durable root* name roots this proposal
  records. `-H` DRAFT 7 is re-read against K's landed text. K does not wait for it.
- **With `once`:** K5 states the restart rule once, for both stored negatives.

## §7 Proposed text

**§1.12, the property table.** Add:

> | P-12 | **Losing state never widens what a peer honors.** A peer that loses some or all of its state — a crash, a restart
> without durable storage, eviction, a mirror that halted — honors at most what it honored before (0.8.3.34) | the
> peer's own loss of state, and A6 | §4.2b item 5, §5.1 *Across a restart*, §5.5 *Root trust* |

**§5.5 *Root trust*.** After *"the granter's identity entity MUST have `peer_id == local_peer_id`"*, add:

> **A root the local peer signed is honored only while the local peer holds its issuance record of it (§5.1).** The
> record is checked as its own step, after revocation of every link (§6.5): with no record, `403 capability_denied`.
> For a multi-sig root, the local peer holds its record of having signed it. Where root trust is relaxed (the
> presented-authority arm, §1.4), the check of the record is relaxed with it: it is the issuer's, made where the chain
> is checked against the issuer.

**The admission pseudocode (§6.5).** After the revocation step and before the handler's grant:

```
    ; issuance record — its own step, after revocation (§5.1, §5.5; 0.8.3.34)
    ; applies where root trust names the local peer: a single-sig root it signed, or a multi-sig root it co-signed
    if root_trust_is_local(capability, ctx) and not holds_issuance_record(root.content_hash, ctx):
        return AUTHZ_DENY(capability_denied)
...
holds_issuance_record(h, ctx):
  record = ctx.entity_tree.get("system/capability/issued/" || hex(h))
  return record is not null and record.content_hash == h
```

`verify_capability_chain` is unchanged: the record is not part of the chain walk. A store failure on the read is `500
storage_error` (§3.3), never an absent record.

**§5.1, `marker_exists` (Amendment 1).** After *"`return ctx.entity_tree.get("system/capability/revocations/" ||
hex(h)) is not null`"*, add the comment line *"; a store failure on this read is `500 storage_error` (§3.3), never an
absent marker: an unread marker never reads as not revoked"*, and after the pseudocode block add the sentence: *"A store
failure reading a marker fails the operation with `500 storage_error`; it is never read as a marker that is absent."*

**§5.1, after the revocation model.** Replace *"A capability's storage path is an index: a missing or rebound path is
evidence of nothing."* with:

> A capability's storage path is an index, and **as to revocation** a missing or rebound path is evidence of nothing.
> One path is not an index: the issuance record.
>
> **Issuance records `[MUST]` (0.8.3.34).** Every root whose granter is the local peer, or whose multi-granter
> includes the local peer as a signer that signed, and which the peer would honor if presented to it, is recorded by
> binding `system/capability/issued/{hex(h)}` to its content hash `h`. The operation that signs the root writes the
> record **before the root leaves the peer**. If the write fails, the operation fails (`500 storage_error`, `507
> storage_full`) and delivers nothing. The peer writes the record as part of the operation, not under the minting
> handler's grant (§6.8). The handler grants the peer mints on its own act (§6.8), with no `minted_under`, are roots of
> this kind; a grant minted at a caller's request is not, because it is refused when presented (§6.2 rule 3). A
> root the peer's key signs outside any operation of the peer (an operator's or an embedding application's act, a
> multi-sig co-signature) is recorded by the act that signs it, through a tree write to its record path; until then
> it is refused here. Children are not recorded: their chain's root is. A record is not authority. A root also needs
> its signature and chain (§5.5).
>
> **A peer MAY drop a record at any time**, and **SHOULD** drop one after its root's `expires_at` plus `S`. Every
> presentation of the root's bytes is then refused at this peer (§5.5), and that is not revocation. A peer that bounds
> its records **SHOULD** drop first those a holder can re-establish by itself, such as a handshake token (§4.2). The same fields are
> one token with one record, so a peer that means two grants to end separately mints them distinct. A stored entry
> carrying `minted_under` (§6.2) does not read its root's record. **A record never un-revokes:** a root with a marker
> on any link of its chain is revoked whether or not its record is bound.
>
> **Across a restart, one of two `[MUST]` (0.8.3.34).** Either every revocation marker the peer wrote survives the
> restart, or none of the authority a marker can end does: no issuance record, and no stored entry carrying
> `minted_under` (§6.2). A peer whose store acknowledged a marker before its medium held it, or whose state is restored
> from an earlier point, takes the second branch unless it can show that no marker it wrote was lost. **On the second
> branch, every root the peer mints after the start MUST differ from every root it minted before**; every
> token a peer mints at runtime, a root or a child it delegates itself, carries a fresh random `nonce` (§3.6), which meets this on any clock. Authority the
> peer derives from its own configuration at every start is issued again by that act, under new records. Losing state
> is then always safe (§1.12 P-12).

**§3.6, `system/capability/token` (Amendment 2).** After `created_at`, add:

```
    nonce:               {type_ref: "primitive/bytes", optional: true}
                                                      ; 16 random bytes on every token a peer mints at
                                                      ; runtime (§5.1, 0.8.3.34). Read by no one: it makes
                                                      ; a root minted after a restart distinct from every
                                                      ; root minted before. Chosen by the minter, never
                                                      ; taken from a request. Configured authority the peer
                                                      ; re-issues at each start MAY omit it
```

**§6.5, the pinned order (*"The order `[MUST]` (0.8.3.27)"*).** After *"revocation of every link (`403
capability_revoked`, §5.1)"*, insert *"→ **the issuance record** (`403 capability_denied`: a root this peer signed
whose record it does not hold, §5.1, §5.5; 0.8.3.34)"*. Append to the paragraph: *"The issuance record follows
revocation so that no earlier step's code depends on whether a record is held, which the caller cannot observe."*

**§4.2b item 5.** After *"Either the record survives the restart"*, insert *"— every record it admitted —"*. Append:
*"A peer that cannot show that every admitted record survived takes the second branch."*

**§6.2 `revoke`.** Replace *"It unbinds nothing: a storage path is an index, and a missing or rebound path is evidence
of nothing."* with:

> It unbinds nothing: a marker revokes whatever is bound (§5.1), and a root's issuance record stays until the peer
> drops it.

**§6.2 *Writing policy entries*.** After *"over `system/capability/revocations/` is authority to restore anything
revoked"*, insert *", and over `system/capability/issued/` is authority to re-admit any unrevoked root this peer
signed"*.

**§6.2 CAP-4.** Replace *"A token `request` mints is not stored, so nothing but its `expires_at` ends it"* with:

> A token `request` mints is recorded (§5.1) and returned inline. `revoke` ends it, as does dropping its record.

**§6.2 *Self-namespace authorization*.** Replace *"`request` and `delegate` operations return tokens inline — no tree
writes."* with:

> `delegate` returns its token inline and writes nothing. `request` returns its token inline and writes its issuance
> record (§5.1).

**§6.2 `request` step 4.** Append: *"The handler writes the token's issuance record (§5.1) before it returns it."*

**§4.2, the authenticate-exchange bullet.** After *"A granter MAY return a previously minted token only if it is
unexpired, unrevoked,"* insert *"its issuance record is held (§5.1),"*. Add after the bullet: *"The token it
mints, at `authenticate` or `renew`, is recorded before the response is sent (§5.1)."*

**§6.9a, the L0 write-set, item 4.** Append: *"— each with its issuance record (§5.1)."*

**§6.10, after *"a Phase 1 consumer's error signal does not reverse the binding update"*.** Add:

> **A registered Phase 1 consumer can signal a halt `[MUST]` (0.8.3.34).** The registration primitive carries the
> consumer's failure back to the write. The write then answers `207` (§3.3) with the binding present. A consumer's
> failure after the commit is a halt, never a refusal of the write. Which consumer halted is carried by the
> composition's response envelope (SYSTEM-COMPOSITION.md §2.7A); the core requires the status.

**§6.13(c).** After *"the consumer-registration primitive (§6.10) MUST be reachable"*, insert *", and able to carry a
consumer's halt (§6.10),"*.

**§3.3, the `500` row.** Replace *"`storage_error` — a content-store or tree bind/read failed."* with *"`storage_error`
— a content-store or tree bind, unbind or read failed. A store failure is this code, never an answer of absence
(`404`), and never a listing missing what the store could not read."* *(Amended 2026-11-18, §11.1.)*

**§3.5, the v7.44 paragraph.** Replace from *"Revocation does **not** have this defect"* to *"…with no fail-open hole."*
with:

> Revocation does **not** have this defect, because it does not look for a path. `is_revoked` reads a marker at
> `system/capability/revocations/{hex(h)}` for each link's own content hash (§5.1), which any peer can construct from
> the chain alone.

**§5.10, *Revocation as a convergent Layer-1 input*.** Replace *"discoverable via the §5.5 reverse index"* with *"read
at a path constructed from each link's content hash (§5.1)"*. Delete *"A peer with `supports_revocation = false`
(§5.1) treats its observed revocation-entry set as empty."* and *"among peers of the same revocation-support tier"*.
Every peer checks markers (§5.1).

**`verify_capability_chain`'s precondition comment.** Replace *"§7a.2a's presented-authority arm"* with *"§1.4's
presented-authority arm (PD-2)"*. No §7a.2a exists in this document; the comment kept a pre-split number.

**§1.10.** Replace *"SYSTEM-COMPOSITION.md §6.6"* with *"SYSTEM-COMPOSITION.md §6.7"*.

**§9.1.** Add a row:

> - **Issuance records and the restart rule (§5.1, §5.5; 0.8.3.34).** A check set drives:
>   - a root presented with no record is refused `403 capability_denied`;
>   - a root with a marker is refused `403 capability_revoked`, with its record re-bound and with its record dropped,
>     including when the request is also out of the root's scope (the two-condition row);
>   - an expired root is refused `403 capability_expired`, with its record held and with it dropped;
>   - a root out of scope is refused with scope's code, with its record held and with it dropped;
>   - a restart that keeps the key and loses the tree refuses every root issued before it, and every child delegated
>     from one before it, also after the same holder has been issued a root again;
>   - a peer presenting its own handler grant to itself is admitted;
>   - a root the peer's key signed outside any operation of the peer is refused until its record is written, then admitted;
>   - a failed record write fails the mint and delivers nothing;
>   - a Phase 1 consumer's halt answers `207` with the binding present.

**Version.** Fourth component, 0.8.3.33 → 0.8.3.34, at the fold.

## §8 The checks this moves

| row | today | under K |
|---|---|---|
| restart under the same key, tree lost, present a revoked token | `200` | **`403 capability_denied`** |
| restart under the same key, tree lost, present an unrevoked token issued before it | `200` | **`403 capability_denied`**; the holder re-authenticates |
| present a root whose record was dropped | `200` | **`403 capability_denied`** |
| re-bind the record of a root with a marker, then present it | `403 capability_revoked` | **`403 capability_revoked`, unchanged** |
| drop the record of a root with a marker, then present it | `403 capability_revoked` | **`403 capability_revoked`** (DRAFT 2: never `capability_denied`) |
| the same, for a request outside the root's scope | scope's code | **scope's code, with the record held or dropped** (DRAFT 3, F278) |
| an expired root whose record was dropped (driven at a peer the validator does not run as an expired **child** of a live root whose record was dropped: validity judges every link before the record step, so both test the same order; Amendment 1) | `403 capability_expired` | **`403 capability_expired`** (DRAFT 3, F277; DRAFT 2 answered `capability_denied`) |
| restart under the same key, tree lost; the holder is issued a root again, then presents a child delegated before the restart | `200` | **`403 capability_denied`**: the new root differs from the old (DRAFT 3, F280; by its nonce, Amendment 2) |
| two roots minted in one run with identical fields other than the nonce; drop one's record, present the other | one token: both refused | **the other is admitted**: two tokens, two records (Amendment 2) |
| the peer presents its own handler grant to itself (NETWORK self-execute, a standing continuation) | `200` | **`200`**: the handler grant is recorded |
| a root co-signed with the peer's key outside any operation of the peer (the multi-sig accept controls), record not written | `200` | **`403 capability_denied`** |
| the same, after the key holder `tree:put`s its record under administration authority | `200` | **`200`** |
| `request` or `authenticate` when the record write fails | not specified | **`500 storage_error` / `507`, no token delivered** |
| a registered Phase 1 consumer fails after the commit | varies: void seams drop it, some peers answer `500` | **`207`, binding present** |
| `tree:delete` whose unbind fails | varies (go answers `404`) | **`500 storage_error`** |
| a listing (`system/tree:get` on a prefix) whose store read fails partway | varies (go returns the entries read so far) | **`500 storage_error`**, never a shorter `200` (§11.1) |
| every handshake, `request`, delegated-chain and revocation row that never restarts | as today | **unchanged**: every root a running peer issued has its record |

**Write these rows from the contract against an injected failure or an injected restart, never from one kernel's
observed behavior.** On storage failures the two reference kernels' defects are complementary: rust cannot refuse a
bind, and go cannot refuse an unbind. A row written from either one passes the other for the opposite reason.

## §9 Companion edits, in `entity-system-architecture` (route with the fold)

- `EXTENSION-ROLE` 2.9:
  - role-derived roots, at runtime and at startup, write their issuance record at mint;
  - §3's *"evidence of nothing"* restatement follows §5.1's narrowed form.
- `EXTENSION-IDENTITY` §6.0a: controller caps write their issuance record at mint.
- `GUIDE-CAPABILITIES` item 3, and `GUIDE-ROLE`: the narrowed form.
- `SYSTEM-COMPOSITION` §6.7.4 and `GUIDE-RESTART-AND-PERSISTENCE` §5: *"a fresh peer regardless of identity"* becomes
  true, and gains a sentence: *its holders re-establish, because it holds no record of what it issued before* (§5.1).
- `EXTENSION-NETWORK`'s `minted_capability` (the handshake token recorded per remote, for revocation and reuse) is an
  index beside the record, not the record. Its text names §5.1's record as what root trust reads.
- `GUIDE-PERSISTENCE`: the durable and mirrored readings of *"Across a restart, one of two"*, and the boot sweep
  `system/connection/*` already owes (§3.13). **Restore from an earlier state** is a restart, and it gets its own
  procedure: what a peer must show to take the first branch, and the second branch's sweep otherwise. So does a
  store that acknowledges before the write is on its medium.
- `APP-CONVENTION-SHARE` §1 and §3.1 *(added 2026-11-20, found from the application tier)*: the table row
  *"`request`-minted — not recallable … `revoke` cannot name it"* is false once §5.1 records every `request` token.
  The replacement is `PROPOSAL-APP-CONVENTION-SHARE-STOPPING-A-SHARE-REVOKES-WHAT-IT-DELIVERED-AND-UNDER-K-EVERY-TOKEN-CAN-BE-NAMED`
  (in `entity-system-architecture`), which lands with this fold. Two L5 hosts read that row today, and one built its
  *stop sharing* on it.
- `GUIDE-MULTISIG` §5 step 4: when the cap moves to its final path, each signing peer's record is written by that
  act, under administration authority (§5.1). Until then the cap is refused at that peer.

## §10 Open, for the attack

1. **Multi-sig roots. Answered (DRAFT 2).** Every road in `GUIDE-MULTISIG` §5 is the signer's own act, gathered by
   an application, and no operation of the peer signs one. So the local peer's signature is always made outside a peer
   operation, and §3.2's *signed outside any operation* sentence covers every multi-sig root. go measured the road:
   the key holder `tree:put`s the record, and the accept rows pass again.
2. **Roots the peer signs for verification away from itself** (§3.5 v7.44's *"transported and re-verified away from its
   issuer"*, `EXTENSION-CONTINUATION` §4.3). The record is checked only where root trust names the local peer. Confirm
   that no road verifies such a chain at the issuer through an arm that skips root trust. *No seat has found one.*
3. **K5's mirrored branch.** *"Can show that every marker write completed"* is the implementation's to establish.
   DRAFT 2 names the store that acknowledges before the write is on its medium as this case (§3.4). A store whose
   commit is relaxed, or write-behind, takes the second branch unless its marker writes are held when answered.

## §11 DRAFT 2 — what building DRAFT 1 found

Built at `entity-core-go`, `entity-core-rust` and `entity-core-py`. All three pass one validator's full gate, which
is cohort consistency, not independent convergence. Each change below is ruled from the invariant (K1), not from the
count of seats that read it one way.

| from | finding | DRAFT 2 |
|---|---|---|
| go R1, rust, py | §3.2 excluded the handler grant as *never presented*. NETWORK's self-execute presents it, and its standing continuations spend it | **The exclusion is deleted.** The by-subject sentence decides, and it already included them |
| go R2 | the peer's key signs with no operation of the peer running: multi-sig co-signing, an SDK or embedding application, an operator | **The signing act records**, through a tree write under administration authority. Unrecorded, refused (§3.2, §7 §5.1, §8) |
| go R3 | §3.3's optional *unbind the record before the marker* turns a revoked root's answer into `capability_denied`, because the chain step runs before revocation | **The MAY is deleted. The code is also pinned**, because *a peer MAY drop a record at any time* reaches the same answer with no `revoke` involved. A root with a marker answers `capability_revoked` whether or not its record is held (§3.3, §7 §5.5, §6.5) |
| go R4, rust | restore from a backup is a restart K5 did not name. rust read it as *restore records and markers together, or neither* | **Restore is a restart, and *together* does not meet the first branch.** A snapshot keeps the record of a root revoked after it and loses the marker. *Survives* counts every marker the peer wrote (§3.4) |
| go R5, rust | does a stored `minted_under` entry need its root's record? go and rust read it as no | **No.** A record gates a root's presentation. An entry already derived from it was live before the drop, so outliving a drop widens nothing. Its marker ends it, and across a restart K5 does. Requiring the record would make every record eviction silently end stored authority (§3.2) |
| rust R6 | equal fields minted in one millisecond are one token with one record. Dropping it for one holder ended every holder's authority | **That is what a record names, and a marker always did the same.** A peer that means two grants to end separately mints them distinct (§3.2) |
| py R7 | a record holds its root, and nothing ever ends a record | **A record SHOULD be dropped after `expires_at + S`.** A non-expiring root keeps its record for as long as the peer means to honor it. That is the cost of issuing one. **Holding is intended**, and §6.2's held test needs no exception (§3.2) |
| rust, browser stores | IndexedDB and OPFS acknowledge before the write is on the medium. A marker in an unflushed tail can be lost while an earlier record survives | **Named under K5's mirrored branch.** Committing in order in one store is not enough (§3.4, §10.3) |

### §11.1 Amendment before receipt (2026-11-18): a shortened listing is an absence too

**Not built at any seat; nothing in DRAFT 2 above moves.** DRAFT 2's §3.3 sentence makes a store failure
`storage_error`, *"never an answer of absence (`404`)"*. A listing whose read fails partway, and that answers `200` with
the entries read so far, is the same defect: an absence (*these are all the children*) answered for a read that did
not happen. go's `List` has the shape, as workbench-go's K-3 (`rows.Err()` is never checked). A listing that holds
fewer entries in memory, as a store paging a large index will, makes it likelier. **The sentence gains one clause, and
§8 gains one row.** It rides DRAFT 2's round: go and py build it with the deltas, and rust in the store round. It is
the core half of `entity-system-architecture`'s
`PROPOSAL-AN-ANSWER-ABOUT-A-WRITE-IS-TRUE-AND-WHAT-IS-IN-MEMORY-IS-NOBODY-S-BUSINESS-ABOVE-THE-STORE` DRAFT 2 §6.

## §12 DRAFT 3 — what building DRAFT 2 five more times found

Built and gated at `entity-core-go`, `entity-core-py` and `entity-core-rust` (one validator, 0 F at each), and at five
keystone peers of one generator. All of that is cohort consistency, not independent convergence. Keystone's restart probe
drove the defect at the reference before the build (every token issued before a restart admitted again, the revoked
one included) and its absence after. Each change below is ruled from K1 and §6.5's purpose, *one bad request gets one
code everywhere*, not from the count of seats that read it one way.

| from | finding | DRAFT 3 |
|---|---|---|
| keystone F277, F278, F279 | with the record checked inside the chain step, an answer depended on record state the caller cannot see: an expired root answered `capability_denied` once its record was dropped (F277); an out-of-scope revoked root answered `capability_denied` with its record and `capability_revoked` without it (F278); the pin's prose (*a held marker*) and pseudocode (`is_revoked`, also true at one seat for an unresolvable link) disagreed (F279) | **The record is its own step, immediately after revocation** (§3.3, §7 §5.5 and §6.5). **The pin is deleted.** No earlier step's code depends on the record. The one change besides codes: an unrecorded root's holder can learn whether a handler exists, which the floor already answers to anyone |
| keystone F280 | a memory-only peer that re-mints the same holder's root with the same fields reproduces the pre-restart bytes, and the new record re-admits them | **On the second branch, every root minted after a start differs from every root minted before** `[MUST]`, met by a `created_at` later than the start instant (§3.4). Arch's addition: the re-admitted root also revives every child delegated from it before the restart, held by third parties who re-established nothing. That is why this is K1's, and not a holder re-getting what policy grants |
| keystone F281 | *"the handler grants the peer mints for itself"* also caught a grant `register` mints at a caller's request, which carries `minted_under` and is refused when presented. Recording it kept the registrant's chain after `unregister` | **The handler grants the peer mints on its own act, with no `minted_under`** (§3.2, §7 §5.1). The subject test already said so |
| keystone F282 | *"a cache with an eviction policy"* lets strangers' handshakes evict a non-expiring `request` root | **A peer that bounds its records SHOULD drop first those a holder can re-establish by itself** (§4, §7 §5.1). K1 holds under any bound; this is availability |
| keystone F284 | K7's *"naming the consumer that halted"* had no carrier in core text | **The core requires `207` with the binding present.** Which consumer halted is the composition's envelope (SYSTEM-COMPOSITION §2.7A, `system/tree/partial-result`), as core §3.3's `207` row already points. A peer that composes it uses that envelope's members, not a field of its own |
| keystone F285 | under whose authority the minting operation writes the record | **The peer's, as part of the operation, not the minting handler's grant** (§3.2, §7 §5.1) |

**Not changed.** K1–K5's design, the record's path and type, *a record never un-revokes*, the restart rule's two branches,
and every §8 row that never restarts. Keystone's premise attack (a boot epoch instead of a record per root) was weighed
in their own packet and loses on the same grounds as §4's alternatives: it is a new capability field read only by the
issuer, and it cannot end one root without ending all. F283 is `-I`'s, and is answered there.

### §12.1 Amendment 1 (2026-11-19): `created_at` is the minter's clock, never later

> **Items 1 and 2 below are superseded by Amendment 2 (§12.2):** the rule is met by a nonce, not a clock. Item 3 stands.

From `entity-core-go` G-19d-1 (`ROUTING-2026-11-19-d-entity-system-architecture-k-draft-3-is-built-and-gated-at-go-k5-s-created-at-must-not-run-ahead-of-the-clock-and-a-67-is-live-at-go` §3).
§3.4 said the rule *"is met by giving every root minted after a start a `created_at` later than the start instant"*,
and justified it by *"every root minted before was minted no later than the stop"*. The justification holds only if no
`created_at` is later than the clock at the mint. The reading the first sentence invites, stamping `start + 1` while the
clock still reads `start`, breaks it: run 1 starts at `T`, mints with `created_at = T + 1` and stops at `T`; run 2 starts
at `T` and mints the same bytes. That is F280 again, with the stated precondition (a clock that does not run back) met.

**Changed:** §3.4 and §7's §5.1 sentence now say the rule is met by minting nothing until the clock reads later than
the start instant, with every `created_at` the clock at the mint and never later. That is go's build (the peer waits
on its clock before anything can mint). **Not changed:** the `[MUST]` itself (post-start roots differ from pre-start
roots), which any other means still meets. A seat that already waits for its clock has nothing to change.

**Also (§3.4): a peer whose clock does not survive the restart.** From `entity-system-architecture`'s survey of the
deployment shapes the corpus admits (2026-11-19): read as written, §3.4 leaves a device with no real-time clock and no
durable medium only a fresh key per boot, which §4 (ii) rejects for other peers because it destroys a persistent
identity. The invariant is that post-start roots differ from pre-start roots, and a clock is one means. Such a device
meets it by minting nothing until it has a time from a source that does not run back and that no other party can set
back. A peer that mints no roots, such as a sensor that only presents roots others issued, is not reached by the rule at
all. **No `[MUST]` changes.**

**Also (§7, §5.1): `marker_exists` gets the record's failure sentence.** From the same survey, reading
`entity-core-go`'s transcription: §5.1's pseudocode is `get(…) is not null` with no failure arm, so a reference that
maps a failed read to *"not bound"* answers *not revoked* for a revoked chain. -K already said a failed **record** read
is `500 storage_error`, never an absent record, and §3.3's `500` row (as amended here) says the same of every store
read. The marker read is the one where the collapse fails **open**. It now says so at its own site (L23's pseudocode
axis). Normatively this is §3.3's row applied, not a new rule.

**Also (§8, wording only):** the row *"an expired root whose record was dropped"* names how a validator drives it at a
peer it does not run, as an expired child of a live root whose record was dropped (go's §4). An expired root itself
can only be reached there by waiting out `expires_at + S`.

### §12.2 Amendment 2 (2026-11-19): a nonce, not a clock

From `entity-core-go` `ROUTING-2026-11-19-f-entity-system-architecture-a-hash-is-a-name-not-a-key-a-67-at-go-is-wider-than-merge-k-should-get-a-nonce-not-a-clock-and-a-subscriber-cannot-be-granted-its-own-markers` §2.
**The defect under F280 is that a token has no identity of its own.** It is the hash of its fields, and `created_at` was
the only field the minter varied, so every fix read the clock: this proposal's §3.4, ROLE's and IDENTITY's stepping,
and §3.2's shared drop. A clock gives uniqueness only on a trusted, monotone time. Amendment 1 had to add *"that no
other party can set back"*, which is the tell that the mechanism imports a trust dependency the property does not need.

**Changed:** §3.4 meets the rule by a 16-byte random `nonce` on every runtime root `[MUST]`; §3.6 gains the optional
field; §3.2's shared-drop sentence no longer needs ROLE's and IDENTITY's stepping; §4 records the clock as alternative
(v); the State line names the field. **Superseded:** Amendment 1 items 1 and 2. **Kept:** Amendment 1 item 3 (the marker
read) and §8's wording note. **Not changed:** K1–K5, the record, the `[MUST]` that post-start roots differ.

**Weighed against it:** one field in the core token type is a cross-impl change. It is the smallest one available:
types are open (§2.10), so no verifier changes and only minters do. A seat that waits for its clock (go's DRAFT 3
build) still meets the `[MUST]` on a trusted clock, but the specified means is the nonce, and rows are written to it.

**Companion edits (§9, at the fold):** ROLE's and IDENTITY's `created_at` stepping becomes unnecessary. It is
removed when those extensions take the fold, not before.

**The fold line:** two seats build DRAFT 3 **as amended**. Rust and py have not built DRAFT 3 yet, so for them this
changes nothing in cost. Go adds the nonce to its mint sites.

### §12.3 Amendment 3 (2026-11-20): the minter chooses it, and what a nonce-less configured grant means

From `entity-core-go` `ROUTING-2026-11-20-a-entity-system-architecture-m-l-and-k-reviewed-every-hole-has-a-red-test-and-the-wire-rows-are-open-at-all-three` §4,
the review Amendment 2 asked for.

- **16 bytes stands.** The only risk is an accidental collision, and 128 random bits make it negligible.
- **Added, `[MUST]`: the minter chooses the nonce, never the request.** A mint at a caller's request that took the nonce
  from the request would let the requester reproduce a revoked token's bytes, which is F280 again. §3.4 and §3.6 say so.
- **Named, not changed: a nonce-less configured grant is revoked for as long as its marker is kept.** Its bytes return
  unchanged at every start, so its old marker still matches. On a store that keeps markers, the scope comes back only by
  changing the configuration. On a store that loses them, §3.4's second branch already governs.
- **Nothing in the core relies on runtime tokens being byte-identical.** At the reviewing seat, one extension compared a
  re-applied grant's terms ignoring only `created_at`; it must ignore the nonce too, which is that seat's. Session reuse
  at all three seats reuses the stored token rather than minting again.
- **What the nonce lets a seat delete** (waiting for the clock at start, stepping `created_at`) is each seat's, and is
  removed when the extensions take the fold (§12.2).

**The fold line is unchanged:** two seats build DRAFT 3 as amended, and §8's rows agree.

### §12.4 Amendment 4 (2026-11-20): every token the peer mints at runtime, children included

From `entity-core-go` `ROUTING-2026-11-20-b-entity-system-architecture-steps-1-and-2-built-six-first-pass-rulings-do-not-build-as-written` §3 (K-1, K-2).

- **The MUST reads *every token the peer mints at runtime, a root or a child it delegates itself*.** An extension that
  delegates a child from a configured root at runtime (role-derived capabilities are the first case), with fields fixed
  by the parent and no time, mints the same bytes after a restart. A revoked child is then live again, which is F280
  reached one level down. §12.2's *"stepping becomes unnecessary"* holds only with this. A child a third party
  delegates is that party's bytes, and this rule does not reach it.
- **A step-back loop that returns its last candidate while it is still revoked** is the defect the nonce removes, at
  every seat that has one. Nothing in the text changes for it.

**The fold line is unchanged.**

### §12.5 Amendment 5 (2026-11-21): the order of a revoking sweep

From one reference kernel's question. **The marker is written before any index of the token is removed `[MUST]`.** A
marker that did not land is `500 storage_error`, and the token is neither unbound nor counted as revoked. The reverse
order fails open: unbind first and then fail to mark, and a live token is left that no index can find. **That is K1's
violation exactly, losing state widening authority.** The reverse failure, a marker with a stale index, is harmless
and is repaired by the next sweep. **Under core §6.5's order the first failing step answers.** A step never reached reads
nothing, so its store failure is never seen.

## §13 Folded — 2026-11-25

Folded as DRAFT 3 with Amendments 1–5. **Validated:** built at all three reference implementations, the nonce and
Amendment 4's children included; the §8 wire rows (`authz_revoked_record_dropped_still_revoked`,
`authz_out_of_scope_revoked_root_record_held_and_dropped`, `authz_expired_chain_root_record_dropped`: the three order
rows) pass in one implementation's gate against all three, on its frozen check set `85f9aaee`. That is
cohort-consistent, not independent convergence. A search of that validator for `issuance` and `record` names no row of
its own for the plain refusal (an unrevoked root in scope, record dropped, `403 capability_denied`). **Not driven across
implementations:** the restart rows (§8: a
restart that keeps the key and loses the tree; a child delegated before it; the re-issued holder), the failed record
write, and the Phase 1 halt. Each is driven in-process at the implementations that built it, and by one cohort's restart
probe, never by a check set against a peer it does not run. §9.1 names them as rows a check set drives, so they are
requirements on the check set, not discharged by this fold.

Points the draft did not spell out, found while folding (L23: every home of the rule, enumerated by its subject):

| point | what the text now says | why |
|---|---|---|
| §7 placed the record step in "the admission pseudocode (§6.5)" | It is step 4b of `verify_request` (§5.2), after `is_revoked`; `holds_issuance_record` is defined beside `marker_exists` in §5.1. §6.5's dispatch diagram names it in the verify node | §6.5 carries no admission pseudocode of its own: it calls `verify_request`, and §5.2's order paragraph says it is §6.5's chain |
| §7's `root_trust_is_local` predicate | Not added. Step 3 has already checked root trust, so in `verify_request` the root is always this peer's | The presented-authority arm calls `verify_capability_chain` directly and never `verify_request`, so the record is relaxed with root trust by construction, as §3.2 *Who reads it* says |
| §5.2a's enumeration had no row for the new refusal | A `§5.2 step 4b` row, `403 capability_denied` | §5.2a is the authoritative `(status, code)` table (§5.1); a refusal missing from it is a second rule |
| §6.2's `request`/`delegate` envelope paragraph said *"no tree writes occur"* | `delegate` writes nothing; `request` writes only its token's record | A third home of the sentence §7 replaced at *Self-namespace authorization*, not in §7's list |
| `request` step 4's rationale: *"the entry's `ttl_ms` is the withdrawal latency for tokens already issued"* | *"…already issued that nobody revokes"*, and the step writes the record | CAP-4 now says `revoke` ends a `request` token; the rationale said nothing could |
| §5.10's Layer-1 list named *"revocation entries discoverable via the §5.5 reverse-index mechanism"*, and its convergence paragraph a *"core-tier peer"* consistent with a *"full-tier peer"* | Markers read at a constructed path; the issuer's record is a Layer-1 input at the issuer; every peer checks markers | §7 deleted the `supports_revocation` sentence and the tier qualifier; the rest of the paragraph still spoke of tiers |
| §5.10's revocation-propagation bound: *"`supports_revocation`-tier-floor only (treats its observed revocation set as empty, above)"* | A peer that declares no bound still checks every marker it holds, and advertises no bound | *"above"* pointed at the sentence §7 deleted. Treating markers as empty contradicts §5.1 since 0.8.3.26 |
| §3.5's v7.45 discovery paragraph cited *"the §5.5 revocation reverse index"* as observational discovery | Revocation markers and issuance records are named under (B), the constructable path | The same stale index §7 removed from v7.44; revocation constructs its path |
| §3.5's v7.44 paragraph, after §7's replacement, still contrasted *"no observational fallback"* | Signature discovery constructs a path too, so a signature bound only at an extension-private location was invisible to it | The contrast it drew was with the index §7 deleted. The implementation function name it carried is gone |
| Amendment 5 had no §7 text | §5.1's revocation model: a revoking operation writes its marker before it removes any index of the token `[MUST]`, and a marker that did not land is `500 storage_error` | Amendment 5 is normative and was built; it needed a home |
| §9.1's *Root capability trust* row | Names the record | A restatement row that does not name the changed rule is the defect (§9.1's own rule) |
| §1.12's assumptions sentence named P-6…P-11 | P-6…P-12 | P-12 rests on the signature being unforgeable as the others do |

**Found after the fold (2026-11-25).** `EXTENSION-SIGNALING` §6.5's reciprocal grant is a root the dialer signs, and
§9 did not list it. It now writes its record before delivery (SIGNALING 1.5). All three reference implementations
already did.

## Cell disclosure

**Read from:** `entity-core-keystone` `95a7f7da` `2026-11-23` — `tools/scope-cell-table.py`. The table enumerates scope
matching: four layers of `check_*` call sites × grant dimensions × polarity × operand form.

**No cell:** this fold changes no scope-matching decision. The issuance record is a root-trust step after revocation;
it adds no dimension, operand, polarity or frame, and `check_resource_scope`, `check_permission` and `is_attenuated` are
unchanged. The rows that test its order against scope (F278: an out-of-scope revoked root, record held and dropped) read
scope's code through cells the table already holds, and that code does not move.
