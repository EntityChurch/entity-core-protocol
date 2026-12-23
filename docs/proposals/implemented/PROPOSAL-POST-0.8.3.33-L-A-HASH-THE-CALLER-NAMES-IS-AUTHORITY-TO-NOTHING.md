# PROPOSAL — post-0.8.3.33 -L: a hash the caller names is authority to nothing

**Status:** IMPLEMENTED — the core rule folded at `ENTITY-CORE-PROTOCOL` 0.8.3.35 (2026-11-25; §13), as DRAFT 1 with
Amendments 1–5. **Its extension instances fold separately and are not complete**: two landed with it (`EXTENSION-REVISION`
3.17 §9.2, `EXTENSION-COMPUTE` 3.39 §4.2), and the rest stay in the extension half until a check drives them.
**Tier:** core.
**Requirement:** knowing an entity's hash never lets a principal read, bind, or learn anything about it that it could not
already. **Holding the hash is not a read grant.**
**Origin:** `entity-system-architecture` A-67 (found 2026-11-06): `EXTENSION-TREE` §5.4 `merge` binds every hash of a
caller-written trie after checking only `put` at the target, so a caller with `put` anywhere binds, then reads, an entity
the peer holds for someone else. Its first draft
(`entity-system-architecture` `PROPOSAL-A-BINDING-ADMITS-ONLY-WHAT-ITS-CALLER-SUPPLIED-OR-COULD-ALREADY-READ` DRAFT 1)
put the rule at the binding and failed its independent review: the class is **every** dereference of a caller-named
hash, not only binding. A survey of the landed corpus (2026-11-19) found about thirty sites in nine documents. Its DRAFT 2
carries the extension instances and rests on this.
**Layer:** §1.12 (a property row) · §6.2 (*Derivation is not the discriminator*, the hash form beside the path form) ·
§6.5 (*a capability that is not carried and is named only by hash is not presented*, restated as an instance).
**State:** one rule, stated once. **No new type, no new wire field, no new status code.** Two landed sentences become its
instances.
**Term:** none new. *Principal* is §6.8's; *supplied* and *readable* are defined in the rule.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **L1** | **A hash the request names admits nothing by itself `[MUST]`.** A handler that, in service of a request, binds, serves, follows or answers about an entity it reaches by a hash the request names (directly, or inside an entity, trie, envelope, version or capability the request supplied or named) treats it as admitted only when the principal **supplied** it in this operation or **may already read** it | §6.2, beside *Derivation is not the discriminator* |
| **L2** | **Inadmissible answers as not held `[MUST]`**, with the same status, code and body, and at the same step of the operation as a hash the peer does not hold | §6.2 |
| **L3** | **Holding is never admission.** That the content store holds an entity, for whatever reason, admits it for no principal | §6.2 |
| **L4** | The property row: knowing a hash grants nothing | §1.12 (P-13) |
| **L5** | `keep`'s held rule and §6.5's *named only by hash is not presented* are restated as L1's instances, unchanged in effect | §6.2 *the signature handler*, §6.5 |

## §1 The defect

The core already holds this rule in two places and never states it generally:
- **`keep`** answers *held* only at a path the caller may read: *"the last answer is exactly the one `get P` would already
  have given"* (§6.2).
- **§6.5:** *"A capability that is not carried and is named only by hash is not presented."*

The extensions never got the general form. The path form is in §6.2: *a path the handler derived is still the caller's
access*, and *"a merge expansion"* is named there. **The hash form is missing,** and every extension that takes a hash
took the shortcut: `content_store.has(h)` and then act. A survey of the landed extension and bridge corpus finds four
shapes:
1. **binding** a caller-named hash after checking only `put` at the target;
2. **pointer writes** with no check at all;
3. **answering or serving** by *held* alone;
4. **following** a hash inside an entity a caller put, or a remote trie, under the handler's own grant.

Each is a read grant manufactured from a hash.

## §2 The rule, from first principles

**A content hash is a name, and names are public.** It appears in listings, in references, in signatures, in other
people's records. If holding a name let a principal act on the bytes, every reference anyone ever published would be a
read grant to everything it names. The security of every capability in this protocol rests on the reverse: authority is
a capability over a path (§5), and content-addressing is how bytes are named, never how access is decided.

**So a principal holds an entity in exactly two ways:** it sent it, or it can already read it. Anything else is the
handler spending the peer's possession on the caller's behalf, which is the substitution §6.2 forbids for paths (*"a
handler MUST NOT substitute its own grant for the caller's capability on a path whose result reaches the caller"*).

**And the refusal must not be an oracle.** If *held but not yours* answers differently from *not held*, the check
itself tells any caller what the peer holds. `keep` already pins this.

## §3 Proposed text

**§1.12, the property table.** Add:

> | P-13 | **Knowing an entity's hash grants nothing.** A principal reads, binds, or learns whether a peer holds an entity
> only as far as it supplied that entity or may already read it | A3 (any caller may name any hash) | §6.2 *A hash
> the request names* |

**§6.2, after the *Derivation is not the discriminator* block and its table.** Add:

> **A hash the request names is authority to nothing `[MUST]`.** The rule above is stated for paths; this is
> the same rule for hashes. When a handler, in service of a request, **binds** an entity at a path, **serves** its bytes,
> **follows** a reference from it, or **answers whether it is held**, and it reaches that entity by a hash the request
> names — directly, or inside an entity, trie, envelope, version or capability the request supplied or named — the
> entity is admitted only when one of these holds for the request's principal (§6.8):
>
> 1. **Supplied.** Its bytes arrived in this operation, from the principal or from the source the operation names under
>    a read the principal is authorized for there, and the peer computed its hash. An entity the peer computes from
>    admitted entities (a merged record, a trie node over admitted bindings) is admitted.
> 2. **Readable.** The principal may already read it: it is bound at a path the operation names and a `get` of that path
>    by the principal would pass `check_caller_path` (§6.3); or it is reachable from such a binding by the structure the
>    operation reads (a trie under it; a version reachable from any reference kept by a history the principal may
>    read, not only from its head, Amendment 2).
>
> **Nothing else admits it.** In particular, **that the content store holds it admits it for no one**: the store holds
> entities for every principal at once, and dedups across them.
>
> **The path is the one the operation names; the peer never searches for one `[MUST]`** (Amendment 1). *Readable* is
> decided against a path the request names, or the operation's own declared anchor (a sync's prefix, a content
> namespace, a version's history), never by looking for some path at which the hash happens to be bound. An operation
> that names no path admits by *supplied* alone. **The rule fixes the answer, not the method** (Amendment 2): a peer
> may decide reachability from the anchor by walking from it, or from an index it keeps, provided the index gives the
> answer the walk would give now.
>
> **An inadmissible hash is answered as a hash not held `[MUST]`**: the same status, code and body, at the same step of
> the operation, so that the check tells no caller what the peer holds. The signature handler's *held* rule and §6.5's
> *a capability named only by hash is not presented* are instances of this rule.
>
> A peer's own act, exercising no principal's authority (row 2 above), is not judged by it. But **a hash a principal
> placed is never made a peer's own act by being followed later under a handler's grant**: a handler that follows a
> reference out of an entity a caller wrote follows it for that caller.

**§6.5, after *"A capability that is not carried and is named only by hash is not presented."*** Append: *"(§6.2, *A
hash the request names*.)"*

**Version.** Fourth component at the fold. It is not taken in this draft.

## §4 What a core-only peer changes

**Nothing in the core's own operations.** `put` binds only the entity it was supplied and follows no reference inside it.
`keep` is already conformant. No core operation fetches by hash. **This proposal changes what the extensions may do**,
and the extension half lists every instance: `entity-system-architecture`
`PROPOSAL-A-BINDING-ADMITS-ONLY-WHAT-ITS-CALLER-SUPPLIED-OR-COULD-ALREADY-READ` DRAFT 2.

## §5 Premise attack

**Strongest case against: content addressing exists to deduplicate, and this makes a peer re-fetch bytes it already
holds.** True on one road: a cross-peer pull whose remote trie names an entity this peer holds for another principal now
fetches it (or skips it only when the principal may read it locally). That costs bandwidth, never storage: the store
still dedups. The alternative is that a remote party can make this peer bind anything it holds by naming its hash,
which turns every pull into a read of the local store.

**Alternative: secret hashes.** Treat a hash as a capability, as some content systems do. Rejected: hashes here are
public by construction (references, listings, signatures), and §5's capability model is the access model. Two access
models would be the defect.

## §6 Conformance

Requirements for a check set, driven in the extension half (each instance has a row there). The core row:
- **A principal that names a hash it was never given and cannot read**, at every operation that takes one, gets the
  answer a hash not held gets, **byte-identical**, and gains no binding, no bytes and no answer.

## §7 Review — the seven questions

1. **Rules added and removed.** One rule (L1–L3) and one property row. **No landed sentence is replaced**; two become
   its instances. It is an addition, argued by the survey: about thirty sites.
2. **Remove-one.** Without L1, each extension writes its own admission, and the survey shows what that gave: `has` and
   act. Without L2, the check is an oracle. Without L3, dedup is a read grant.
3. **Derivation.** It is §6.2's path rule (*derivation is not the discriminator*) applied to hashes, and `keep`'s rule
   generalized. No new mechanism.
4. **Defect first.** `EXTENSION-TREE` §5.4 as landed. Read in one kernel's merge handler: it binds every incoming hash
   after only a `put` check. Not yet driven at a peer.
5. **The ledger.** +1 MUST rule (three sentences) and +1 property row; −0.
6. **Reduction verdict.** **Merged:** `keep`'s held rule and §6.5's capability sentence become instances instead of two
   separate rules. Searched `ENTITY-CORE-PROTOCOL` for an existing general statement: §6.2 has the path form only.
7. **Band and regime.** Band A: an authority invariant.

## §8 Amendment 1 (2026-11-19): the path is named, never searched for

From `entity-core-go` `ROUTING-2026-11-19-f-entity-system-architecture-a-hash-is-a-name-not-a-key-a-67-at-go-is-wider-than-merge-k-should-get-a-nonce-not-a-clock-and-a-subscriber-cannot-be-granted-its-own-markers` §1.
Go read *"may already read it"* as a search for some readable path where the hash is bound, which a peer cannot do
cheaply, and proposed an anchor instead: the request names a path the caller may `get`, and the hash is reachable from
its binding. **That is what *Readable* already says** (*"bound at a path the operation names"*). The amendment states
the negative so it cannot be read the other way: no search, and an operation naming no path admits by *supplied* only.
Go's `KeepAtCallersRequest` (`callerMayGet(path)` and the target bound there) is the shape.

**Go's prior-art citations are recorded for the review:** proof-of-ownership for cross-user deduplication (Halevi,
Harnik, Pinkas and Shulman-Peleg, ACM CCS 2011), and the confirmation side channel (Harnik, Pinkas and Shulman-Peleg,
IEEE S&P 2010). The second is why L2's byte-identical refusal matters even when no new bytes leak: a guessed hash
confirms what the peer holds.

**CONTENT's anchor already exists.** `EXTENSION-CONTENT` §6.4.2 resolves a namespace-scoped `get` through the
namespace's binding of the hash. Its §6.2 pseudocode does not, which is the site go built. The extension half carries
that row.

## §9 Amendment 2 (2026-11-20): the anchor, its references, and no exception for wielding by reference

From `entity-core-go` `ROUTING-2026-11-20-a-entity-system-architecture-m-l-and-k-reviewed-every-hole-has-a-red-test-and-the-wire-rows-are-open-at-all-three` §3.
One reference seat drove the class at about 45 sites and wrote a failing test for 27. **The core floor holds by
construction:** `put` takes the entity, and no core operation fetches by hash. Every road is an extension operation that
takes a hash in place of an entity. Four rulings follow.

1. **Readable is decided from the anchor the request names, never by a search (G-20a-3).** Amendment 1 already says the
   peer never searches. The seat's cost table shows where that bites: an operation that takes a version or a snapshot
   by hash must answer whether it is reachable from the anchor, and over a long history that is a walk. **The rule fixes
   the answer, not the method.** A walk from the anchor, or an index the peer keeps (for example, maintained in the
   commit that moves a reference), are both conformant if they give the answer a walk would give now. **No operation is
   ever asked whether a hash is bound or reachable anywhere in the store**, and an operation that cannot name its
   anchor gains one in its request or admits by *supplied* only. Each instance is the extension half's.
2. **A history's anchor is every reference it keeps, not its head (G-20a-4).** Walking from the head alone broke ten
   ordinary tests at the reviewing seat, fetch-then-merge among them: a fetched version is held, and is in no local
   history until a merge. The fetch already records it under a reference, written under the principal's read at the
   remote. **So reachability starts at every reference the history keeps.** Nothing needs to carry a version from one
   operation to the next as *supplied*, and nothing is admitted that a reference the principal may read does not reach.
3. **An exemption from path checks is a claim about its inputs, and it does not exempt them from this rule (G-20a-5).**
   An operation exempt from path checks because it computes on entities the caller already holds still reaches those
   entities by hash. A snapshot is a small entity naming a trie root, and anyone who knows a root can build one. Such an
   operation admits its inputs by *supplied* or *readable* like every other.
4. **Wielding a capability by reference is not presented, and there is no exception (G-20a-6).** One extension lets the
   grantee of a capability the peer minted name it by hash, and the peer supplies the bytes from its own side. The
   grantee check and the chain walk still run, so it is not a hole. **It is a second presentation model, and §6.5's
   sentence (L5) stands.** A capability is presented by being carried. The extension's instance is corrected in the
   extension half: the grant is delivered as an entity, and the grantee carries it like any other. Its cost is a
   capability's bytes on each request that wields it, which every other capability already pays.

**What does not change:** L1–L5, the property row, the byte-identical refusal. Items 1–3 sharpen *Readable*. Item 4
removes nothing from this proposal and keeps one presentation model.

## §10 Amendment 3 (2026-11-20): a history's references are the handler's, a version admits no trie by itself, and readable is per path

From `entity-core-go` `ROUTING-2026-11-20-b-entity-system-architecture-steps-1-and-2-built-six-first-pass-rulings-do-not-build-as-written` §2 (L-1) and its addendum (L-7, L-8, L-9).
The reviewing seat built the version rows and found that Amendment 2 item 2 rests on a false premise. Four rulings.

1. **Amendment 2 item 2's premise is withdrawn: in the landed text, `fetch` writes no reference.** `EXTENSION-REVISION`
   §9.5 lists every reference write, and only `push` writes a remote-tracking reference, naming the local head. The
   item's rule stands: **a history's anchor is every reference it keeps.** Its road changes: `fetch` gains the
   remote-tracking write, which the extension half states. A fetched version is admitted only once its trie is (item 2).

2. **Admitting a version never admits its trie by itself `[MUST]`.** A version is a small entity naming a snapshot root,
   and anyone who knows a root can build one. Reachability from a reference admits a version's trie only because every
   operation that writes a reference first admitted the trie it names: a commit computes it from bindings the principal
   wrote, a merge from admitted inputs, and a `fetch`, `pull` or receiving `push` from nodes received under the
   principal's read at the source. **A trie node a remote names and this peer holds for someone else is fetched, never
   skipped**, unless the principal may read it locally. That closes the remote road. A remote that names, inside a
   version it supplies, a root held here for another principal gains nothing.

3. **A reference written by a direct `tree:put` is the administrative road, and this rule does not reach past it.** The
   core already makes a direct `tree:put` into a handler's managed namespace an administrative act. It bypasses the
   handler's validation, and nothing it writes is guaranteed to hold that handler's invariants (§6.2, *tree-handler
   access is kernel-level*). A principal that holds `put` over a history's references administers that history. Through
   them it can make any version reachable, and through a version, any trie. **No peer can tell a reference its handler
   wrote from one a direct `put` wrote, because both are the same binding.** So the rule's protection is stated, not
   implied: **a grant of `put` over a handler's managed namespace carries everything that handler's own grant can
   reach by following what is written there `[MUST]`**, and a peer that shows a person their grants shows it that way.
   Application grants already SHOULD name the handler's operation rather than raw `put` there (§6.2), and that is the
   road every non-administrative principal takes.

4. **A version no reference reaches is outside the history, even if this prefix's own operation wrote it.** Admitting
   it would need a record of every version the prefix's operations ever wrote. That record is a second history, and
   naming a version by hash would then admit it by a lookup of that record. A version the caller means to name again
   is kept under a branch or a tag, as a detached commit must be kept anywhere else.

5. **Every node an operation reads is admitted like a leaf `[MUST]`.** A supplied root's interior nodes are entities the
   operation reaches by hash, so each one is *supplied* (received in this operation) or *readable* (reachable from the
   anchor). Nodes an envelope omits because they are unchanged from the target are nodes of a trie the principal reads
   at the target, so they are readable. **A node that is neither answers as a node not held**, at the same step. A
   refusal for *held, not admitted* beside a different answer for *not held* is the oracle L2 forbids.

6. ***May read the history* means `get` over the bindings, per path.** A version's binding at `{prefix}/x` is readable
   to a principal exactly when a `get` of `{prefix}/x` by that principal passes `check_caller_path` now. A capability for
   the history handler's own operations (`log`, `diff`) decides whether the operation may be dispatched. It never makes
   a byte readable. A principal whose `get` excludes `{prefix}/private/` reads every version of the prefix except
   what is bound under that subtree.

**The fold line is unchanged.**

## §11 Amendment 4 (2026-11-21): the test gates the OPERATION, including the work it would cause off-peer

`entity-core-go` asked (`G-20f-1`) whether *Readable* binds the storage-substitute chain. `CONTENT`
`get` answers a refused leaf *"exactly as not held"* — and a hash that is **not held** goes to the
substitute chain, which may fetch it and return it. Go skips the chain for a refused leaf
(`c8dc206c`) and asked whether that is required or merely conservative, observing that *"the answer
looks the same; only the chain's `try` traffic differs."*

**It is required, and the traffic is the whole of it. One ruling, stated generally.**

1. **An operation refused by `L1` does no work on anyone's behalf, including work that is only
   observable to a third party `[MUST]`.** A local-miss path, a substitute chain, a fetch, a dial or
   any other off-peer act that the operation would have caused is **not** reached for a hash the
   principal may neither supply nor read. The refusal is not *"the same bytes, eventually"*; it is
   the same bytes **at the same step**, which `L2` already says — and the step is before the
   local-miss path.

2. **Why "re-apply the test to the chain's result" is not an equivalent design.** It leaks
   *existence* through timing: an unauthorized caller learns whether the chain **found** the content
   from how long the refusal took, so the answer is distinguishable from *not held* by a reader who
   measures rather than parses. And it is the reflector shape already refused one layer over —
   `EXTENSION-NETWORK` §6.7 rules that dial-back targets only the observed source because *"a
   body-supplied target makes every dial-back peer a DDoS reflector"*. A caller with no authority
   over a hash, able to make a peer emit fetches for it, holds the same primitive.

3. **And it puts one check in two places.** Under the rejected design the test must be applied
   again to whatever the chain returns, and a chain implementation that omits it fails open **with
   the content in the response**. Under this one there is a single check at a single step.

**`L2` is not widened — it is read correctly.** *"At the same step of the operation as a hash the
peer does not hold"* was always the operative clause; this amendment says so for the case where the
later step is an outbound one, because that is the case where a reader took the clause to be about
response bytes alone.

**Conformance.** An unauthorized `get` of a hash the peer does not hold locally but a substitute
source does: the caller is answered as *not held*, **and no substitute source receives a request.**
The negative control is the one that matters, and it is observed at the *source*, not at the
caller — a check that only inspects the response passes under both designs.

**The fold line is unchanged.**

## §12 Amendment 5 (2026-11-21): what a reference reaches, the history's anchor, the frame of a read, and what "structure" admits

From three reference kernels' builds and one kernel's ten text questions. Each item sharpens *Readable*; none adds a
new road.

1. **An operation that writes a reference, or persists a version entry a reference reaches, first admits the trie of
   every version it makes reachable `[MUST]`**, ancestors included, and not only the head's. Otherwise a remote can
   name, in a parent version, a root held here for another principal, and the reference then makes that parent
   readable. Amendment 3 item 2's *"after that version's trie is admitted"* is read as *every* version.
2. **A history is readable only to a principal whose `get` of the history's prefix passes `check_caller_path`**, the
   anchor of Amendment 1. Within an admitted history, bindings are readable per path (Amendment 3 item 6). A version
   entity is metadata about the whole prefix (its time, message, parents, and a root over every path), so a principal
   with `get` only under a subtree would otherwise learn that a commit touching only paths it cannot read happened. **A
   principal with `get` under a subtree reads that subtree's states through a history anchored there.**
3. **"Would pass `check_caller_path` (§6.3)" is read in the frame of the handler that owns the read.** §6.3's frame rule
   already says so (*"`EXTENSION-CONTENT`'s `get` passes `system/content`, which is conformant"*). For content, an
   entity is readable when it is bound at `{namespace}/{hex(H)}` and `get` of that leaf passes in `system/content`'s
   frame. A tree-`get` reading would erase `EXTENSION-CONTENT` §6.4.3's landed *probe by hash* row.
4. **"Structure the operation reads" admits only the hops whose admission was guaranteed when they were written**: a
   trie under a binding, and the versions reachable from a history's references. **Any other hash inside an entity
   admits nothing by itself.** The core `put` follows no reference, so a hash an entity carries is the author's claim,
   not an admission.

## §13 Folded — 2026-11-25 (the core rule; the extension instances partially)

**Validated:** the rule is built at all three reference implementations. The instances that a cross-implementation check
drives agree at all three, each in one implementation's gate on its frozen check set `85f9aaee`: the history gate and
per-path `diff`/`status` (`diff_answers_per_path_under_an_exclude`, `branch_list_needs_get_on_the_prefix`), COMPUTE
Tier 1 (`tier1_held_literal_bound_only_where_excluded_is_not_found`), and LOCAL-FILES content-mode `write`
(`write_content_mode_held_not_admitted`). That is cohort-consistent, not independent convergence.

**Partial, and so no completeness marker.** Of the extension half's sites, most are built at two or three kernels and
**driven by no cross-implementation check**. By the rule that a claim about what a route returns is not validated until a
cross-implementation test exercises it, they stay in the extension half (its §17). **Three of them are built wrong at one
kernel**, and those ride the tag (the extension half, §17.3).

Points the draft did not spell out, found while folding:

| point | what the text now says | why |
|---|---|---|
| §3 placed the rule in §6.2, *"after the* Derivation is not the discriminator *block"* | §6.8, after that block | The block and its table are in §6.8 *Handler Authority Model*, not §6.2 |
| §3's *"A peer's own act, exercising no principal's authority (row 2 above), is not judged by it"* | A peer-root dispatch (row 3) is not judged. An access a handler makes on its own behalf (row 2) judges *readable* under the handler's own grant | The extension half's §16.4 read §6.8's rows this way after this draft was written. Row 2 is the handler's own grant, not no check; row 3 is the unchecked one |
| Amendment 3 item 3 (`put` over a managed namespace) | Stated in §6.8 as its own `[MUST]` | It is about any handler's managed namespace, not only a history's |
| Amendment 3 item 5, Amendment 5 items 3 and 4 | In the rule's *Readable* and *every node* sentences | They sharpen the core predicate |
| Amendment 2 item 2, Amendment 3 items 1, 2, 4, 6, Amendment 5 items 1, 2 | `EXTENSION-REVISION`'s: item 6 and Amendment 5 item 2 landed at REVISION 3.17 §9.2; the rest stay in the extension half | They are about a history's references, which REVISION owns. The core names the hop (*versions reachable from the references its history keeps*) and leaves the rest to the extension |
| Amendment 4 | §6.8: an inadmissible hash causes no work off the peer, with the reason in one sentence | Normative, and §9.1's row names the source-side observation |

## Cell disclosure

**Read from:** `entity-core-keystone` `95a7f7da` `2026-11-23` — `tools/scope-cell-table.py`. The table enumerates scope
matching: four layers of `check_*` call sites × grant dimensions × polarity × operand form.

**No cell:** this fold decides admission of an entity reached by hash, which the table does not enumerate. It uses
`check_caller_path` as it stands and changes no scope-matching decision.
