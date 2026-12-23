# PROPOSAL — post-0.8.3.33 -N: a marker outlives what it cancels and nothing longer, and a sealed statement is classical

**Status:** DRAFT 1 — 2026-11-21, **Amendment 1 — 2026-11-25 (§9): composed with `0.8.3.34`** — N3's code is the landed one, N3 keeps only *never evict*, and N1's discard is not a lost marker under the restart rule. For build. It folds when two seats have built N1–N3 and agree on the discard
condition; N4 and N5 are scope statements and fold with them.
**Tier:** core.
**Requirement:** revocation state is bounded by the authority it cancels, never by the clock alone; and the threat
model says which attacker each path answers, for every path it names.
**Origin:** `entity-core-papers` `ROUTING-2026-11-04-a-entity-system-architecture-REVOCATION-WHAT-THE-MARKER-FOLD-GAVE-UP-AND-WHAT-THE-PAPERS-HAD-PROMISED`
(items R1a, R1b) and
`ROUTING-2026-11-04-b-entity-core-protocol-THE-SECURITY-FOLD-READ-FROM-THE-LEAF-FOUR-ITEMS-AND-THE-AGILITY-PICTURE`
(item 2). Both were filed against the `0.8.3.26` marker fold (proposal `0.8.3.25-A` item S-7) by a seat that consumes
the spec and authors none of it, and both were found by reading the landed text as an outside implementer, not by any
fold diff.
**Layer:** §5.1 (the marker's lifetime, and why a storage path is not authority) · §6.2 *the capability handler* (a
marker that cannot be persisted) · §1.12 *Not provided* (two rows).
**State:** no new type, no new wire field, no new status code except the one refusal N3 needs, and that reuses an
existing code. One new MUST, one new MAY, one recorded rationale, two scope rows.
**Term:** none new.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **N1** | **A revocation marker's necessary lifetime is the lifetime of the authority it cancels `[MAY` discard`]`.** A peer MAY discard the marker for a chain every link of which carries an `expires_at` that is past, judged on the same clock and skew `S` it enforces `expires_at` with. A marker for a chain any link of which carries **no** `expires_at` MUST be kept indefinitely | §5.1, after the `is_revoked` algorithm |
| **N2** | **A monotone marker set is the accepted cost of unbounded grants, and is not a resource bound `[informative]`.** A deployment bounds its revocation state by issuing `expires_at`, never by evicting markers | §5.1 |
| **N3** | **A `revoke` whose marker cannot be persisted is refused `[MUST]`**, `503`, and the capability keeps authorizing. Full means refuse, never evict — §4.2b item 4's rule for the `once` record, for the same reason | §6.2 *the capability handler* |
| **N4** | The recorded reason the storage-path check was dropped at `0.8.3.26`: **a capability's identity is its content hash, so authority keyed on its location is not well-defined** | §5.1, one sentence beside *a storage path is an index* |
| **N5** | Two *Not provided* rows: **post-quantum confidentiality of a sealed statement**, and a corrected reference to §1.5's allocation state | §1.12 *Not provided* |

**What this proposal does NOT do.** It adds no generation-pool, epoch or counter mechanism. §6 explains why that is a
refusal on the merits and not a deferral, because the filing seat asked for it to be weighed rather than dropped
silently.

---

## §1 N1 — the defect, which is a rule that protects nothing

`0.8.3.26` made markers the only revocation authority and kept them for good. The recorded reason is that discarding
one *"revives that chain if the clock is set back."* That reasoning is sound **and it is not a reason to keep the
marker**, because the thing it protects is already not protected.

Trace the authority of an expired, revoked capability under a clock that has been set back:

| | marker kept | marker discarded at `expires_at` |
|---|---|---|
| correct clock | refused — and **`expires_at` alone would have refused it** | refused by `expires_at` |
| clock set back | refused by the marker | **authorizes** |

The second row's right-hand cell is the whole cost of discarding. Now read it beside the row above: under a clock set
back, an **unrevoked** capability past its `expires_at` also authorizes, and §1.12 *Not provided* already says so —
*"correct lifetimes under a wrong clock — started and expired are judged on the verifier's clock, and an adversary who
moves it moves those judgements."*

⇒ **Discarding a marker at the expiry of what it cancels makes revocation exactly as strong as expiry, and never
weaker.** It introduces no exposure class the core does not already declare. Keeping the marker past that point buys a
guarantee **only** for capabilities whose unrevoked siblings do not have it, which is not a coherent security property
to pay unbounded storage for.

**And the corpus had already reasoned this way, one section over.** §5.10's revocation-propagation bound states the
exposure window for a capability verified at a peer as `min(TTL_granularity, B)`. That formula is only meaningful
because a capability's TTL **terminates** the need to know about its revocation. §5.1 kept markers forever while §5.10
computed with the opposite premise.

### §1.1 The discard condition, stated exactly

A peer MAY discard the marker at `system/capability/revocations/{hex(h)}` for a hash `h` when, for the chain `h`
names, **every** link carries an `expires_at` and the latest of them is past `expires_at + S` — the same `S` §5.5's one
validity predicate applies. Three properties make this the right boundary:

1. **Every link, not the root.** A chain is refused if any link is expired, so the *latest* expiry in the chain is when
   the chain stops authorizing by time alone. Discarding on the root's expiry alone would discard while an
   intermediate still authorized a different chain.
2. **The same clock and skew.** A discard judged on a looser clock than the expiry check creates a window where
   neither mechanism refuses. The condition is deliberately *not* independently parameterized.
3. **No `expires_at` anywhere in the chain ⇒ keep.** §5.5's optional-field defaults say an absent `expires_at` means
   *"no expiration — capability valid indefinitely."* Such a chain has no terminator but the marker, so the marker is
   its only terminator and MUST be kept. **This is the honest answer to "is the set monotone?": it is monotone exactly
   to the extent the deployment issued authority that never ends.**

**Discarding is a MAY, not a SHOULD.** A peer that keeps every marker forever stays conformant: it is strictly more
refusing, and the storage is its own.

## §2 N2 — why this is not a §4.10 resource bound

The filing seat asked whether the marker set is *"a declared resource like §4.10's."* **It is not, and the distinction
is the point.** Every §4.10 bound is an *admission* bound: the peer rejects over-limit input cleanly and keeps serving.
A marker store cannot be governed that way in either direction — **evicting** a marker fails open, and **refusing** a
revocation leaves authority standing. Neither is "reject cleanly and carry on."

The correct analogue is **§4.2b item 4**, the `once` record: *"The record is bounded, and full means refuse, never
evict. Evicting a live record would reopen the replay it promised to stop."* Marker storage is the same shape, which is
what N3 states.

## §3 N3 — a revocation that was not recorded did not happen

§6.2's capability handler writes the marker and `revoke`'s success says the capability is revoked. The spec does not
say what a peer does when that write cannot be persisted. The two available behaviours are not close:

- **Accept and drop** — the revoker is told the capability is revoked, and it still authorizes. A fail-open with a
  success receipt, and the revoker has no way to learn it.
- **Refuse** — the revoker learns revocation did not happen and can act: retry, escalate, withdraw the policy entry,
  take the peer out of service.

**`revoke` MUST refuse rather than accept a marker it cannot persist**, `503` (the status §4.2b's `once_record_full`
already uses for the same condition on the same kind of store), and the caller MUST be able to distinguish it from a
denial. A peer MUST NOT return success for a `revoke` whose marker is not durable at return.

⚠ **This is a refusal the revoker can act on, not a guarantee the capability stops working** — nothing a full peer can
do makes it stop. That is why it is `503` and not a silent best effort.

## §4 N4 — the reason the path check was dropped, recorded

`0.8.3.26` replaced *"a chain whose root entity is no longer bound in the tree is revoked"* with *"a storage path is an
index: a missing or rebound path is evidence of nothing,"* and recorded no reason. The filing seat guessed at one (a
path an attacker or a rebind can change should not decide authority) and asked for ours instead of citing a guess. The
reason is more basic than the attack, and it follows from the substrate:

> **A capability is a content-addressed entity: its identity is its content hash.** An entity has no canonical
> location — it may be stored at many paths, at none, or arrive in a request's `included` and never be stored at all
> (§6.5). So *"the path"* of a presented capability is not a well-defined quantity at the verifier, and a revocation
> check keyed on it asks a question that often has no answer. The marker is keyed on the hash because **the hash is
> the only thing every presentation of that capability shares.**

The attack is a corollary, worth one clause: path-keyed authority would also mean whoever may write the tree at that
path can revoke or restore a capability without holding revocation authority — authority following write permission
rather than the granter's intent.

**This is a rationale, not a rule**, and one sentence of it belongs in §5.1 because the reader who needs it is the one
implementing `is_revoked` and wondering why the cheap check is forbidden. The rest stays here.

## §5 N5 — the threat model answers A1 on one path and says so on the other

§1.12 names **A1** — a passive observer *"including one that records traffic to decrypt it with a future quantum
computer."* **P-2** answers A1 over a secure binding, and the `ecs` floor is hybrid post-quantum. Confidentiality of a
statement held by a relay or store (**A4**) is, per *Not provided*, *"the statement's, sealed by
`EXTENSION-ENCRYPTION`."*

`EXTENSION-ENCRYPTION` §3.1: `enc_key_type` `0x01` X25519 is **PRODUCTION** and the v1 floor; `0x03` ML-KEM-768 and
`0x04` X25519+ML-KEM-768 are **Allocated**, *"allocated in v1 even if no impl ships it."* ⇒ **a sealed statement is
classical today**, and A1 is the attack it is exposed to: captured once from a store, readable later. §1.12 lists
post-quantum **authentication** under *Not provided* and does not list this.

**N5a — one row.** Under *Not provided*: **post-quantum confidentiality of a sealed statement** — a statement sealed
by `EXTENSION-ENCRYPTION` is protected by the suite its recipient's encryption key names, and the v1 floor
(`enc_key_type 0x01`) is classical; a post-quantum `enc_key_type` is allocated and not in production, so a sealed
statement captured today is exposed to A1. A secure channel binding's own confidentiality is unaffected (P-2).

**N5b — the neighbouring row's reference is wrong.** It reads *"identity keys are classical until an identity uses a
post-quantum key type (§1.5 reserves them)."* §1.5's table has `0x03` ML-DSA-65 as **Allocated — cross-impl validation
deferred**, not Reserved, with `0x04`–`0x07` Reserved. The row should read **"§1.5 allocates or reserves them; none is
verifiable yet,"** which is true of both states and does not go stale when one is promoted.

**Both are scope statements and change no behaviour.** They are in this proposal rather than going direct because a
threat model's coverage claim is normative in the way that matters: a reader builds on it.

## §6 Generation pools: a refusal on the merits

The filing seat recorded that O(1) scoped mass revocation was presented as a strength of the security model, was never
normative (V7's production-readiness amendments list *"cap-token revocation propagation, generation pools"* as out of
scope because *"Workbench scenarios don't yet require"* them — a deferral, not a rejection), and that **the operator's
view is that the property is worth keeping.** It asked whether a pool-like mechanism should come back as an extension.

**The property is kept. The second carrier for it is refused, and here is the derivation.**

A generation pool is a mutable counter that every capability in a class is checked against; bumping it invalidates the
class in one write. Compare it with the landed answer — a marker on a common parent, which every-link checking makes
invalidate the whole subtree in one write.

**The claimed difference is that pools group at revoke time and parents group at issue time. That difference does not
exist.** For a counter to invalidate a capability, the capability must *name the pool it belongs to*, and it can only
carry that name if the issuer put it there. So a pool requires exactly the design-time decision a common parent
requires — *the issuer must have decided, at issue, which class this belongs to* — and buys no revoke-time freedom.
Revoking an arbitrary set chosen after issuance costs one marker per member under either design, because with
content-addressed chains the only sets nameable without enumeration are the chains' own ancestors.

**And the carrier is strictly worse on the one axis the core cares about.** §5.10 makes revocation a *convergent*
Layer-1 input: markers are content-addressed, so observing one is monotone and a peer that has not synced it is simply
behind. A generation counter is a value where **ordering matters**: a peer holding generation 4 cannot distinguish *"no
bump since 4"* from *"has not synced the bump to 5"*, so the fail-closed reading refuses the whole class on every sync
gap and the fail-open reading is the one that ships. Markers have no such ambiguity — absence of a marker and absence
of sync are the same state, and that is safe because the marker only ever *removes* authority.

⇒ **Nothing is added. What is owed is guidance, not mechanism:** a deployment that expects to revoke a class of access
as a class **issues that class from one parent capability**. That is a design-time obligation on the issuer, it is the
whole of pattern 1, and it is `entity-system-architecture`'s to write into the authority guide — recorded here so the
refusal is not mistaken for an oversight a third time.

## §7 Conformance

| what | driven how |
|---|---|
| **N1** | A chain whose links all expired, marker discarded, re-presented: refused by `expires_at`, not by the marker. **And the negative control that matters: a chain with one link carrying no `expires_at`, marker discarded — this MUST NOT be conformant**, and a peer that discards there fails open permanently |
| **N3** | `revoke` against a peer whose marker store cannot accept the write: `503`, and the capability still verifies afterwards. Requires a peer that can be put in that state |
| **N4, N5** | Nothing to drive — rationale and scope |

⚠ **N1's negative control is the one to write first.** The positive case (discard an expired chain's marker) is
indistinguishable from a peer that never discarded, because `expires_at` refuses either way — so a check set that
drives only the positive case cannot tell a conformant implementation from one that discards on the **root's** expiry,
or from one that discards markers for never-expiring chains. **The discard rule is testable only through what it
forbids.**

## §8 What the filing seat is owed back

R1a and R1b are answered by N1–N4. R2 is answered by §6 — a refusal with its derivation, which is what was asked for.
R3 (re-target the formal models to every-link revocation, with a negative control reading only the root's marker) is
`entity-core-formalization`'s and is routed there; the negative control it names would have caught the S-7 defect and
is the same shape as N1's. R4 is answered without a change here: **core §9.1 carries *"Revocation at every link (§5.1,
0.8.3.26)"* as a MUST** and §9.2 carries the no-opt-out line, so the floor row exists and is correctly tiered. What
the seat found grading revocation SHOULD is `entity-system-conformance`'s derived `ECP-R` index, generated from a
`v0.8.2.21` snapshot five revisions before the marker fold, and that staleness is routed separately because it is not
confined to revocation.

## §9 Amendment 1 (2026-11-25): composed with `0.8.3.34`

`0.8.3.34` folded `PROPOSAL-POST-0.8.3.33-K-LOSING-STATE-NEVER-WIDENS-AUTHORITY-A-ROOT-IS-HONORED-ONLY-WHILE-ITS-ISSUER-HOLDS-ITS-RECORD`
after this draft was written. Two of its sentences now govern ground this draft covers. **The landed text wins on what it
already says**, and this draft is narrowed to what it adds.

1. **N3's code is the landed one, not `503`.** §5.1 (0.8.3.34) says an operation that revokes writes its marker before it
   removes any index of the token, and *"a marker that did not land is `500 storage_error`, and the token is then neither
   unbound nor counted as revoked"*. §3.3 has `507 storage_full` for a full store, and `-K` uses the pair for its own
   record write. One condition gets one code everywhere. **N3's refusal is `500 storage_error`, or `507 storage_full`
   when the store is full.** `503` is withdrawn. `once_record_full` is `503` because the `once` record is a bound the peer
   declares (§4.2b). A marker store is the tree, and the tree's full answer is `507`.
2. **N3 keeps only what the landed text lacks: full means refuse, never evict `[MUST]`.** A peer MUST NOT discard a marker
   to make room, for a marker or for anything else, except under N1's condition. *Refuse on a failed write* is already
   landed. **N3's *"not durable at return"* is withdrawn.** A marker a store acknowledged before its medium held it is
   honored while the peer runs, and across a restart §5.1's *Across a restart, one of two* governs it: such a peer takes
   the second branch unless it can show that no marker was lost. Requiring durability at return would forbid every
   write-behind store that the restart rule already makes safe.
3. **N1's discard is not a lost marker.** §5.1's first branch reads *"every revocation marker the peer wrote survives the
   restart"*. A marker discarded under N1's condition ends nothing that is live: every link of its chain is past
   `expires_at + S`. **Proposed text, appended to §5.1 *Across a restart*:** *"A marker discarded under the discard
   condition (below) is not a marker that was lost."* Without it, a peer that uses N1's MAY could never take the first
   branch.
4. **N1 against a clock set back, with the record.** The issuance record (§5.1) adds a second terminator at the issuer.
   §5.1 says a peer SHOULD drop a record after its root's `expires_at + S`, and a root with no record is refused
   `capability_denied` at the issuer whatever the clock reads. So a peer that discards a marker and has dropped the
   root's record does not revive the chain under a clock set back. One that kept the record is exactly as strong as
   expiry, which is N1's argument. **No text changes for this**, and N1 stays a MAY.

**§7 changes.** N3's row expects `500 storage_error` (`507` when full), and adds the negative control: a full marker
store refuses a `revoke` and evicts no existing marker. N1's rows gain one: after a restart, a peer that discarded a
marker under the condition still takes the first branch.

**The fold line is unchanged:** two seats build N1–N3 as amended and agree on the discard condition.
