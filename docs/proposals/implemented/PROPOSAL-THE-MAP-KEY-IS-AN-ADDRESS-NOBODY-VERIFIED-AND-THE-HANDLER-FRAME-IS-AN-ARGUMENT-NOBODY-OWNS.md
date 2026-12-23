# PROPOSAL — the map key is an address nobody verified, and the handler frame is an argument nobody owns

**Status:** **RATIFIED and FOLDED — `specs/ENTITY-CORE-PROTOCOL.md` v`0.8.2.23`, 2026-09-13**, with `ENTITY-CBOR-ENCODING` §5.4 at v1.7 and the extension-tier half in `entity-system-architecture`. Six deltas — `K1`–`K6`. **Signed off by `entity-core-keystone`**, whose review corrected `K1.7` and four counts before the fold.

> ⚠ **The fold commit `f126126` does not name this proposal by stem, so `spec provenance` reports it `normative-edit-without-proposal` and will keep doing so. The finding is a FALSE POSITIVE about L1 and a TRUE one about the commit** — both proposals existed, were reviewed by a second seat, and were folded from their own deltas. **This is the second occurrence of exactly this defect** (`6987e87`, the `0.8.2.20` fold, carries the same note). ⭐ **A second occurrence in a different shape is the promotion trigger, and the remedy is NOT another habit** — the first one was *"name the proposal in the commit message"*, which is what just failed again. It earns a **mechanical enforcement point**: a `prepare-commit-msg` hook, or a pre-push check that runs `spec provenance --since @{u}` and refuses a `specs/` edit whose message resolves no proposal stem. Filed in `entity-system-architecture` `docs/COHORT-OPEN-ITEMS.md` §0kb as `KB-12`.

**Sequencing.** `0.8.2.22` (`PROPOSAL-THE-ARM-WE-SCORED-CLEAN-…`, four deltas `J1`–`J4`) is DRAFT and
unfolded; the spec header is still `0.8.2.21`. **This proposal folds after it.** `K4`/`K5` edit §6.3,
which `J2` also edits — the two are disjoint paragraphs and the ordering is stated in §7 so neither
fold has to guess.

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §1.8 (entity fidelity), §3.1 (the envelope's `included`
map), §5.2 (`verify_request`), §5.5 (`verify_capability_chain`), §6.3 (`check_path_permission`'s
`handler_pattern` parameter). Extension-tier half in `entity-system-architecture`:
`EXTENSION-QUERY` §5.2, `EXTENSION-COMPUTE` §3.3.

> ⛔ **`K1` is a live, driven capability/identity forgery, unfixed at one of three seats at the time
> of writing.** It is the reason this proposal is not batched into `0.8.2.22`.

## Provenance

| finding | filed by | packet (full stem) |
|---|---|---|
| `K1` the `included` map key is not bound to the entity under it | `entity-core-rust`, found while sweeping the boundary of a routed item; driven in their tree, read-at-the-line in go's | `ROUTING-2026-09-13-a-snapshot-filter-landed-and-a-capability-forgery-in-the-included-map` |
| `K1` confirmed live in go **by drive**, not code-read | `entity-core-go` | `ROUTING-2026-09-13-a-to-arch-consolidated-cohort-packet` |
| `K2` `K3` §1.8 and §3.1 state the half that does not bind | arch, this session, re-deriving `K1` against the landed text rather than accepting the routed framing | — |
| `K4` §6.3 names `handler_pattern` and never says who chooses it (`SA-PY-58`) | `entity-core-py` | `ROUTING-2026-09-13-a-the-nine-arms-audited-q2-was-ours-and-the-matrix-cannot-see-two-dimensions` |
| `K5` an omitted `handler_pattern` disables handler filtering — the widening arm of `K4` | `entity-core-py`, measured at `EXTENSION-COMPUTE` §7.2 in their tree | as `K4` |
| `K6` the query bulk-read frame: pseudocode and prose disagree (`SA-PY-57`) | `entity-core-py` and `entity-core-go`, all-two-differ, consolidated by go | as `K1` (go) |

**Two of these were filed against the cohort's own consolidation and would have been lost by it.**
`K4`/`K5` reached arch inside py's document; the consolidated packet that carried the round records
the same investigation and concludes *"`Q2` needs no ruling — arch owes nothing here."* That is
correct about `Q2` — the pattern-subject question py withdrew — and wrong about what the
investigation found underneath it. **`L2`: read the filing seat's own document.**

**No seat's implementation is evidence that a ruling below is right** (`L18`). `K1` is adjudicated
from landed text; `K4`/`K6` are adjudicated from a census of the corpus's own call sites.

---

## 0. The thesis, because the two halves are one defect

An authorization decision in this protocol reads two inputs that arrive from outside and that
**nothing in the landed text obliges anyone to validate**:

- **the address** — the `included` map key an authority lookup resolves through (`K1`–`K3`);
- **the frame** — the `handler_pattern` argument that selects which grants are even considered
  (`K4`–`K6`).

Both are specified *descriptively*: the corpus says what they are and never says who checks them.
Both failed the same way, in the same week, at different seats, and neither was reachable by any
existing conformance vector — because **every vector supplies both inputs correctly.** A check set
built from well-formed requests cannot see an unvalidated input; that is `F73(c)`'s single-oracle
residual in its structural form, and `K4` is its first **measured** instance (py's §1).

---

# Part A — the address

## 1. `K1` — ⛔ SECURITY: the `included` map key is not bound to the entity it addresses

### 1.1 The defect

`envelope.included` is a map from hash to entity, populated from wire-supplied keys. Every authority
lookup in the protocol resolves **by key** out of that map. In §5.2 and §5.5 alone:

| site | the lookup |
|---|---|
| §5.2 step 2 | `author = included[execute.data.author]` |
| §5.2 step 3 | `capability = included[execute.data.capability]` |
| §5.5 root check | `root_granter = included[root.data.granter]` |
| §5.5 multi-sig root | `candidate_identity = included[candidate]` |
| §5.5 per-link | `granter = included[current.data.granter]` |
| §5.5 per-link | `grantee_identity = included[current.data.grantee]` |
| §5.5a resolver | `ctx.included[hash] ?? ctx.content_store.get(hash)` |

**Nothing in the landed text requires the key to be the hash of the value.** An attacker who knows a
victim's identity hash — the **public `grantee` field of any capability the victim presents** — files
their own `system/peer` entity under the victim's hash key. The peer then verifies the attacker's own
signature against the attacker's own key, and attributes it to the victim.

**Self-consistency does not catch it, and this is the whole reason it survived review.** The
substitute entity hashes to its own content; it is a perfectly valid entity. It is wrong only *under
the key it was filed at*. And `content_hash` rides the wire (§1.1), so the entity's own claim about
its identity is attacker-controlled too. The two checks are independent, and the corpus mandates
only one of them.

### 1.2 Driven, at two seats

`entity-core-rust` (`included_key_binding.rs`): V is the local peer and legitimately issued `P` to B.
A holds no key of B's and no identity entity of B's — only B's identity **hash**. A mints `L`
(`parent: P`, `granter: hash_B`, `grantee: hash_A`, grants ⊆ P), signs with **A's own key**, sets
`sig.signer = hash_B`, and files **A's own `system/peer` entity under key `hash_B`**. Every per-link
check in §5.5 passes on its own terms; the root link is genuine; attenuation holds because A wrote
`L ⊆ P`. **Pre-fix, `verify_capability_chain` returns `Ok(())`.**

`entity-core-go` confirmed it live **by drive rather than code-read**
(`TestVerifyRequest_IncludedMapKeyBindingForgery`): a request authored by the attacker, attributed to
the victim, wielding the victim's own capability, verified `nil` pre-fix.

**The consequence:** an observer of any capability chain can mint a leaf off it, up to the parent's
own scope, without the grantee's key. Read authority, write authority, delegation — whatever the
parent held.

### 1.3 ⭐ The corpus already states this rule — five times, and never as an obligation

This is not a missing sentence. It is a sentence in the wrong mood.

| home | text |
|---|---|
| §3.1 (`ENTITY-CORE-PROTOCOL`, line 763) | *"`included`: Map of supporting entities **keyed by their content hash**"* |
| `ENTITY-CBOR-ENCODING` §5 | *"`included`: { hash-bytes => entity, … } ; optional, **keyed by content hash**"* |
| `ENTITY-NATIVE-TYPE-SYSTEM` §1057 | *"The `included` map contains supporting entities **keyed by content hash**"* |
| `EXTENSION-QUERY` §473 | *"included = matched entities **keyed by content hash**"* |
| `EXTENSION-REVISION` §938 | *"The envelope's `included` map SHOULD contain the corresponding version entities, **keyed by content hash**"* |

Five statements of the invariant, all **indicative**. Not one imperative. The shape was always
specified; the **check** never was — so three independent implementations read the same five
sentences as a description of how senders build the map, which is exactly what they say.

### 1.4 ⭐⭐ And the check is already normative in this corpus — on the path with the weaker consequence

`EXTENSION-CONTENT` §6.3 (`ingest`), landed and live:

```
    for (hash, entity) in envelope.included:
      if content_hash(entity) != hash:
        return error(400, "hash_mismatch", "included entity hash does not match key")
      ctx.content_store.put(entity)
```

with its error row in that document's Appendix A — *"An `included` entity's computed hash does not
equal the map key that addresses it"* — and a matching `put` row in `EXTENSION-TREE` Appendix A.

**So the corpus enforces key-binding where a violation corrupts a content store, and omits it where a
violation forges an identity.** The ingest path got the check because ingest is *about* the map; the
authority path did not, because there the map is a background fact that other rules look through.
`K1` is therefore a **generalization of a rule this corpus already ratified**, not a new invariant —
which is why it needs no new error code, no new status, and no design argument.

### 1.5 The ruling — bind the address, and state it as a PROPERTY

> ⛔ **The naive wording is wrong, and it would make the one structurally-immune seat
> non-conformant.** The routed ask proposed: *"an entity resolved from an envelope's `included` set
> by hash MUST hash to the key it is filed under."* `entity-core-py` has no keyed map to check —
> `protocol/envelope.py` drops the wire keys at the decode boundary
> (`included = list(included_raw.values())`, the same `.values()` that *was* rust's bug) and
> addresses entities by their own already-validated `content_hash`. The forged key never
> participates in a lookup: the attacker's entity, filed under `hash_B`, is re-addressed under its
> own true hash, so the lookup for `hash_B` misses. **Discarding the key — the operation that caused
> the defect in rust — is what prevents it in py.** A mechanism-shaped MUST would spec a refactor of
> the seat that got it right by construction.

**The obligation is on the ADDRESS, not on the map.**

> **Resolution integrity `[MUST]`.** An implementation MUST NOT resolve an entity used for any
> authority decision — author identity, capability, chain granter, link signer, grantee, or any
> identity consulted by §5.2, §5.5 or §5.5a — through a hash it has not verified against that
> entity's content. Equivalently: **every address through which authority is resolved is a verified
> address.**
>
> Two mechanisms are conformant, and an implementation MUST implement at least one:
>
> 1. **Bind the key.** On accepting a received `included` map, reject any entry whose key is not
>    equal to `content_hash({type, data})` of the entity under it. *(`entity-core-go`,
>    `entity-core-rust`.)*
> 2. **Discard the key.** Drop wire-supplied keys at the decode boundary and address entities
>    exclusively by a `content_hash` validated per §1.8 item 1. *(`entity-core-py`.)*
>
> **Non-conformant:** retaining the wire-supplied key as the address without binding it. This is the
> shape that shipped at two of three seats.
>
> ⚠ **Mechanism 2 carries a precondition and it MUST be stated with it `[keystone, 2026-09-13]`.**
> Addressing by `content_hash` is safe **only because that field has itself been validated at every
> ingress.** In the seat that implements it, the lookup explicitly does *not* recompute — the
> resolver's own docstring records the safety as an assumption — and the property is held by a
> separate validation pass over every included entity at decode. **Drop that pass and mechanism 2
> silently becomes the defect**, because the address is then an unvalidated wire field again, one
> level down. A specification that offered mechanism 2 without its precondition would be handing an
> implementer a fail-open with a conformance blessing.

Mechanism 1 is the stronger of the two under composition and is RECOMMENDED for new implementations:
it fails the envelope closed at one site, whereas mechanism 2's property must hold at *every*
resolution site and is re-established by each one.


### 1.6 Where the check goes, and why two sites are not enough

Primary site is **the envelope boundary** — wherever a received `included` map is constructed or
accepted (§1.8's *validate on receipt* home). That is one site per implementation and it covers
paths no verification function is on: `ctx.included` **outlives `verify_request`**, handlers address
it by hash, and `verify_capability_chain` does not run at all on an EXECUTE carrying no capability.

§5.2 and §5.5 restate it as an explicit precondition because **both are reachable standalone**:

- §5.5's `verify_capability_chain` is called **directly** by the §7a.2a presented-authority arm, with
  a bundle merged from a parent envelope's `included`. That arm deliberately relaxes root-trust to
  accept a target-minted credential, and in doing so loses the local-rooted check that incidentally
  blocked this. **It is the site that matters most for the cohort** and it is the one a fix placed
  only in `verify_request` misses.
- §5.2 resolves the author at step 2, before any chain walk.

### 1.7 ⛔ The disposition follows the RESOLUTION SITE, not the check `[corrected 2026-09-13 — the first cut of this section was wrong]`

> **This section previously ruled a flat `AUTHZ_DENY` (403) for every mis-keyed entry and declared
> `AUTH_DENY`/401 non-conformant. That ruling contradicted landed normative text, and
> `entity-core-keystone` caught it in review** — which is the one ruling in this proposal arch flagged
> as least certain and asked to have shot at. **It is corrected here rather than quietly rewritten,
> because the reasoning failed in an instructive way and the failure is the same class the proposal
> is about.**

**What was wrong.** §5.2a — *Verdict-to-status enumeration (**normative**, v7.73)* — already carries:

| Surface | Failure | Status | Code | Class |
|---|---|---|---|---|
| Request-time (§5.2 step 2) | **Author not in envelope `included`** | **401** | `authentication_failed` | auth |

**Under mechanism 2 that row is not adjacent to the forgery — it IS the forgery.** A key-discarding
peer re-addresses the attacker's entity under its own true hash, so the lookup for the victim's hash
**misses**, and a miss at step 2 is precisely that row. **So the flat ruling specified the
structurally-immune seat into non-conformance — the identical defect §1.5 corrects, re-committed one
section later in a different currency.** Mechanism in §1.5, disposition in §1.7; the proposal caught
the first and reproduced it in the second.

**And the reasoning was wrong, not just the conclusion.** §1.7's first cut argued from §5.2 step 1's
comment — *"not strictly an authentication failure since the envelope's signer is not yet probed."*
**Step 2 is also before the signer is probed and returns `AUTH_DENY`.** So *"signer not yet probed"*
is not the discriminator and never was; §5.2a states the real one — **auth-class when the EXECUTE
itself cannot be authenticated.** A forged *author* entity is the textbook case of that. Reading one
step's rationale as a principle, without reading the enumeration that governs the surface, is **L8's
shape applied to our own specification**: an artifact was treated as a conclusion about the thing.

**The ruling.**

> **The disposition follows the resolution site whose lookup a mis-keyed entry would corrupt, not the
> check that detects it.**
>
> | placement / site | disposition |
> |---|---|
> | refused at the **decode boundary** (mechanism 1's natural placement) | `400 hash_mismatch` — the envelope never becomes a request. §3.3 and the two Appendix A rows |
> | resolution of the **author** (§5.2 step 2) | `AUTH_DENY` → **401 `authentication_failed`** |
> | resolution of the **capability** (§5.2 step 3) | `AUTHZ_DENY` → **403 `capability_denied`** |
> | resolution of a chain **granter** or link **signer** (§5.5) | `AUTHZ_DENY` → **403 `capability_denied`** |
> | resolution of the **grantee** (§5.5) | **401 `unresolvable_grantee`** — the existing PR-3 carve-out, unchanged |
>
> A **map-wide precondition** inside `verify_request` is conformant **provided it preserves these
> classes.** It is the one placement that can manufacture a verdict the enumeration does not assign,
> so a peer that guards the whole map at a single point MUST still answer auth-class for an author
> forgery and authz-class for a capability or chain forgery.

**`entity-core-go` already satisfies this and needs no change.** Its two guards land on the two
classes: `VerifyRequest` returns `ErrAuthenticationFailed` (auth) and the chain guard returns
`ErrCapabilityDenied` (authz) — **and its test asserts the classes precisely in order to discriminate
between the two guards** (`included_key_binding_test.go:79`). The first cut of §1.7 would have deleted
the discriminator that test is built on. ⛔ **The `KB-2` row asking go for a status change is
WITHDRAWN**; it was arch's error and go's disposition was right on the merits and right against the
enumeration.

**What survives is the thing worth keeping: an unspecified disposition.** Three seats detect one
forgery at three placements, and the divergence is real and on the wire. The fix is to **state which
row each placement takes**, not to collapse them — so this lands as **rows in §5.2a**, the document's
existing answer to *which surface routes to which row*, rather than as a step 0 minting a uniform
verdict beside it. A step 0 with its own verdict would be a second normative home for a fact §5.2a
already owns (**L23**).
### 1.8 Delta

*(Revised 2026-09-13 — the first cut opened with a step 0 carrying its own verdict. Per §1.7 that is
a second normative home for a mapping §5.2a owns, so the obligation and the disposition are now
stated separately: the property on the function, the dispositions as §5.2a rows.)*

1. **§5.2 `verify_request`** — a **precondition on the function**, stated ahead of step 1: no lookup
   into `envelope.included` resolves through an unverified address (§1.5's property, both
   mechanisms). **It carries no verdict of its own** — each failure takes the §5.2a row of the
   resolution it corrupts.
2. **§5.5 `verify_capability_chain`** — the same precondition on the function, with the §7a.2a
   standalone-caller note as its justification: that arm calls it directly, relaxes root-trust, and
   is the site a fix placed only in `verify_request` misses.
3. **§5.2a** — **three new rows**, which is where the disposition lands:

   | Surface | Failure | Status | Code | Class |
   |---|---|---|---|---|
   | Request-time (§5.2 step 2) | Author resolved through an unverified address | **401** | `authentication_failed` | auth |
   | Request-time (§5.2 step 3) | Capability resolved through an unverified address | **403** | `capability_denied` | authz |
   | Request-time (§5.5) | Chain granter or link signer resolved through an unverified address | **403** | `capability_denied` | authz |

   …plus one sentence recording that a **decode-boundary** refusal is `400 hash_mismatch` and never
   reaches this table, and that the grantee arm is the existing `401 unresolvable_grantee` carve-out
   unchanged.
4. **§5.5a** — the resolver `ctx.included[hash] ?? ctx.content_store.get(hash)` gains a sentence
   distinguishing the two arms: the content store is content-addressed locally and its address is
   verified by construction; the `included` arm's is not, and is covered by the §5.2/§5.5
   precondition.
5. **§1.8 / `ENTITY-CBOR-ENCODING` §5.4** — `K2`'s addition, which is where mechanism 2's
   precondition is stated so it cannot be adopted without it.

---

## 2. `K2` — §1.8 item 1 states exactly the half that does not bind

**The sentence, landed:**

> 1. **Validate on receipt**: Compute expected hash from `{type, data}`, compare with `content_hash`,
>    reject on mismatch.

That is **self-consistency** — the check `K1` demonstrates is insufficient, stated as the whole of
the receipt obligation, in the section named *Entity Fidelity* that every implementer reads for
exactly this. **An implementer who follows §1.8 item 1 literally and completely builds the
vulnerable peer.** Two of three did.

It is worth being precise about why this is the expensive line rather than merely an incomplete one:
item 1 is **not wrong**, it is **complete-looking**. It names an input (`{type, data}`), an operation
(compute), a comparison (`content_hash`) and a disposition (reject). There is no dangling clause to
notice. The only way to discover the gap is to ask a question the section never raises — *validated
against what address?*

**Delta.** §1.8 item 1 gains the addressing half, stated as the property from `K1.5` with both
mechanisms and a pointer to §5.2/§5.5 for the authority-path obligation. `ENTITY-CBOR-ENCODING` §5.4
is the canonical home of the fidelity contract and the short form in §1.8 must not diverge from it —
so the same addition lands there, and §1.8 keeps its *"the list above is the short form"* relation.

---

## 3. `K3` — §3.1 describes the map's shape where it should oblige it

§3.1's *"Map of supporting entities keyed by their content hash"* is the definitional home of the
`included` map and is the sentence all five restatements in `K1.3` echo. It is the right place for
the obligation to live, and today it is the place the reader is most likely to take as settling the
question.

**Delta.** §3.1's `included` paragraph states the key–value binding as a requirement on both
directions — a sender MUST key each entry by the entity's content hash; a receiver MUST NOT resolve
authority through an unverified key (§5.2) — and cites `EXTENSION-CONTENT` Appendix A's
`hash_mismatch` row as the already-ratified precedent so the code is not re-minted.

---

# Part B — the frame

## 4. `K4` — §6.3 names `handler_pattern` and never says who chooses it

### 4.1 The parameter

§6.3, line 3712:

```
check_path_permission(operation, path, authority, handler_pattern, local_peer_id):
```

`handler_pattern` filters the authority's grants **before** their `resources` scope is read. Get it
wrong and the correct grant is discarded unread — the check then answers DENY with no dimension to
attribute the refusal to.

**§6.3 documents the parameter and never says who supplies it.** It reads as a property of the
dispatch, and an implementation not told otherwise supplies **the dispatching handler** — the
handler currently running. `entity-core-py` did, at three of four sites, for years.

### 4.2 The measured cost, and why the diagnosis was harder than the bug

py's `include_payload_overlapping_exclude` measured **403/403** where go and rust measured 403/200.
The arm mints a *split* capability (`{system/subscription: subscribe}` + `{system/tree: get}`); py
passed `system/subscription` as the frame, so the `tree:get` grant was discarded unread and py
refused **both** the overlapping subject and the non-overlapping control. Measured in py's tree with
nothing else moving:

```
check_path_permission(cap, "get", "data/*", PEER, handler_pattern="system/tree")        -> True
check_path_permission(cap, "get", "data/*", PEER, handler_pattern="system/subscription") -> False
```

It was routed to arch as a **§2.3 pattern-subject question** with two candidate causes, both
dimension-level. Neither was the cause. **A 403 is all the wire shows, and the frame runs upstream of
every dimension** — so a peer with a perfect matcher and the wrong frame is indistinguishable, from
the outside, from a peer with a broken matcher. The seat that authored the arm encoded its own
(correct) reading; the outlier seat failed it; the cause was guessed from outside and guessed wrong.
**py found it in their own tree in one grep.**

### 4.3 ⭐ The ruling — and it is a landed MUST elsewhere, not a vote `[census corrected 2026-09-13]`

> **`[MUST]` The handler frame is the handler that OWNS the operation being authorized, not the
> handler performing the check.** When a handler authorizes an access whose operation belongs to
> another handler's surface — a tree read, a tree write — it passes **that** handler's pattern.

**⭐ The strongest support is a landed normative sentence this proposal's first cut did not use.**
`EXTENSION-SUBSCRIPTION` §2.3 (`:217`), normative today:

> *"the subscribe handler **MUST** additionally verify the caller's capability covers the tree read —
> `check_path_permission("get", resource_path, caller_capability, **"system/tree"**, local_peer_id)`"*

…with the matching conformance row at `:1010`. **That is `K4`, at MUST, for a handler that is not the
tree handler** — and the paragraph argues the security reading directly: subscribing and reading are
distinct authorities, and the read is a `system/tree` read wherever it is reached from.

**So `K4` has exactly `K1.4`'s structure and should be stated the same way: the corpus already
ratified this rule on one path and omitted it where the consequence was a false refusal rather than a
disclosure.** Not *arch rules on a vote* — **arch generalizes a landed MUST.** *(Found by
`entity-core-keystone` in review; the first cut argued from the tally alone.)*

**The corrected census.** The first cut listed **5 sites and called the split 4–1**; recounted with a
multi-line-aware scan there are **13 pseudocode call sites across 7 documents**, 9 carrying a frame
and 4 omitting it (`K5`), plus 4 prose statements:

| site | frame passed | checking handler | discriminating? | vote |
|---|---|---|---|---|
| `EXTENSION-TREE` §1083 | `system/tree` | tree | no — owner == runner | — |
| `EXTENSION-TREE` §1671 | `system/tree` | tree | no — owner == runner | — |
| `EXTENSION-CONTENT` §1030 | **`system/content`** | content | no — owner == runner | — |
| `EXTENSION-HISTORY` §419 | `system/tree` | **history** | **yes** | **owning** |
| `EXTENSION-COMPUTE` §847 | `system/tree` | **compute** | **yes** | **owning** |
| `EXTENSION-COMPUTE` §1391 (§7.2) | `system/tree` | **compute** | **yes** | **owning** |
| `EXTENSION-SUBSCRIPTION` §420 | `system/tree` | **subscription** | **yes** | **owning** |
| `EXTENSION-QUERY` §601 | `system/query` | **query** | **yes** | running |
| `EXTENSION-QUERY` §607 | `system/query` | **query** | **yes** | running |

**The discriminating split is 4 sites for / 2 against — three handlers against one** — not the
2-for/1-against the first cut implied. `EXTENSION-SUBSCRIPTION` §420 and `EXTENSION-COMPUTE` §847
were both missing.

> ⚠ **`EXTENSION-CONTENT` §1030 passes `system/content` and is CONFORMANT.** The access lands in the
> content handler's own namespace, so owner == runner. **It must be named in the ruling**, because
> every worked example here is `system/tree` and a reader sweeping for deviations will otherwise read
> *"tree is the only legal frame"* — which `K4` does not say and which would make a correct site look
> like a defect forever. This is the case that broke the first cut's enforcement grep (`K6`).

The security reading is what should carry the rule rather than the tally: **the frame answers "which
handler's authority is being spent," and the answer is the handler whose namespace the access lands
in.** A caller granted `system/tree: get` has been granted a tree read; whether it is reached through
history, compute, subscription or query is the caller's route, not a second authority they must hold.

**Delta.** §6.3's `check_path_permission` parameter documentation states the rule, cites
`EXTENSION-SUBSCRIPTION` §2.3 as the landed precedent, carries the discriminating sites as worked
examples **including `EXTENSION-CONTENT` §1030 as the owner-==-runner case**, and names the failure
mode in both directions: supplying the *running* handler refuses a conformant caller; supplying
nothing widens (`K5`).
---

## 5. `K5` — an absent frame MUST NOT mean an unfiltered one

py's fourth site, `EXTENSION-COMPUTE` §7.2's tree lookup, passed **nothing**. In that implementation
`None` disabled handler filtering entirely — so **a grant scoped to any handler at all authorized a
compute tree read.** `K4`'s other direction: not a refusal, a widening.

**The corpus taught it.** `EXTENSION-COMPUTE` §3.3 writes the call in a **three-argument** form
beside the five-argument form in the same section — and the shorter one omits precisely the argument
that selects which grants are considered. An implementer reconciling them has to decide what the
omission means, and "no filter" is the reading that makes the short form work.

### 5.1 ⛔ The sweep is EIGHT sites, not three — and half of them are normative prose `[corrected 2026-09-13]`

The first cut named three (`EXTENSION-COMPUTE` §3.3 `:812`, `:827`, `:831`). A multi-line-aware
recount across `specs` and `guides` finds **eight**:

| site | form | kind | in the first cut? |
|---|---|---|---|
| `EXTENSION-COMPUTE` `:812` `:827` `:831` | 3-arg | pseudocode | ✅ |
| **`EXTENSION-TRANSACTION` `:324`** | 3-arg | **pseudocode** | ❌ |
| **`EXTENSION-COMPUTE` `:258`** | 3-arg | **normative prose** | ❌ |
| **`EXTENSION-COMPUTE` `:2178`** | 3-arg | **normative prose — `MUST`** | ❌ |
| **`EXTENSION-COMPUTE` `:2196`** | 3-arg | **normative prose — `MUST`** | ❌ |
| **`EXTENSION-REVISION` `:3966`** | 3-arg | **normative prose — `MUST`** | ❌ |

⛔ **Three of the five misses are MUST sentences, and the moment `K5` folds they become MUSTs that
mandate a call `K5` forbids.** Verbatim, `EXTENSION-COMPUTE` §2178: *"The compute handler **MUST**
verify the caller's capability … using `check_path_permission("put", path, capability)`"* — three
arguments, no frame. Landing `K5` without these leaves the corpus self-contradicting at MUST level in
two documents.

> ⭐ **This is `L23` in the mirror, and it is the third occurrence in one week.** `L23`'s pseudocode
> axis was ratified 2026-09-09 because a **sentence-shaped** sweep could not find a **block-shaped**
> restatement. Here a **block-shaped sweep could not find the sentence-shaped restatements** — same
> defect, opposite polarity. *(Found by `entity-core-keystone`, who filed the original axis against
> us four days earlier.)*
>
> **The transferable rule, and it belongs in the charter: a corpus sweep runs over BOTH MOODS.** The
> same call is written as **pseudocode where it is implemented** and as **prose where it is
> obliged**, and a fold that corrects one leaves the other contradicting it. Neither
> *enumerate-by-subject* nor *grep-the-literal* finds both: the first finds documents that argue
> about a rule, the second documents that state it, and a block executes it — **the mood is a third
> axis and it is the one that keeps being missed.**

**The ruling.** `handler_pattern` is **REQUIRED**. An implementation MUST NOT treat an absent, null
or empty `handler_pattern` as "match all handlers"; the parameter has no permissive default, and a
call site that cannot name its frame is a defect at that call site. Where an authority genuinely
authorizes handler access with no path component, §5.2's existing `{include: []}` construction is the
declared way to say so — a shape the corpus already defines, at the *grant*, where it is auditable,
rather than at the call, where it is invisible.

**Delta.** §6.3 states `handler_pattern` REQUIRED with the fail-closed rule; **all eight** sites in
§5.1's table are corrected to the five-argument form (`K6`) — four pseudocode, four prose, across
`EXTENSION-COMPUTE`, `EXTENSION-TRANSACTION` and `EXTENSION-REVISION`.

---

## 6. `K6` — the extension-tier corrections `K4`/`K5` force

These land in `entity-system-architecture`. They are the same change and fold together (`L21` — a
fold is a delivery to every seat that reads the corpus).

1. **`EXTENSION-QUERY` §5.2** — the two `check_path_permission` calls at §601/§607 pass
   `"system/query"`; corrected to `"system/tree"`. This is **`SA-PY-57`**, a genuine
   all-two-differ divergence: go implements `system/tree`, py implemented `system/query` from this
   pseudocode.

   > ⚠ **The consolidated packet attributes go's behaviour to §5.5.2's prose — *"Capability
   > filtering uses `check_path_permission` per result — same pattern as tree listing"* — and that
   > attribution does not hold.** "Same pattern as tree listing" is about the filtering **approach**;
   > it reads as normative here only because the word *pattern* collides with the parameter name
   > `handler_pattern`. **go is right and its stated authority is not the reason.** The reasons are
   > `K4`'s rule and the 4–1 census. Recorded because a ruling that adopts a seat's wrong reason
   > ratifies the reason too (`L10` — check the framing of a routed finding, not only the finding).

   §5.5.2's sentence is reworded to remove the collision.

2. **`EXTENSION-COMPUTE` §3.3** — the three three-argument calls (`"get"`/`"put"` on
   `ctx.caller_capability`) gain `"system/tree", ctx.local_peer_id`, matching §7.2 and line 847 in
   the same document.

3. **`EXTENSION-HISTORY` §4.2 and `EXTENSION-COMPUTE` §7.2** — already correct; **no edit**. Named
   here so the sweep is reviewable as complete rather than partial, and so a later reader does not
   re-open them (`L3`).

### 6.1 ⛔ The enforcement point — the grep proposed here first does NOT work `[withdrawn 2026-09-13]`

The first cut proposed `grep -rn "check_path_permission(" specs guides | grep -v "system/tree"`,
stating *"post-fold this returns only §6.3's own definition and `filter_listing`'s parameterized
call."* **`entity-core-keystone` ran it. It returns 13 hits today and roughly 9 post-fold, and
neither named survivor can ever appear. Arch re-ran it and confirms both numbers.** Three independent
defects, and the third is arch's own ruling contradicting arch's own gate:

1. **It is a per-line scan over a construct that WRAPS.** Four of the nine frame-bearing call sites
   put the frame on the *continuation* line — `EXTENSION-QUERY` `:601`/`:607`,
   `EXTENSION-SUBSCRIPTION` `:420`, `EXTENSION-COMPUTE` `:847`. **They fire forever, including after
   `K6` fixes them**, because the matched line contains no frame at all.
2. **Wrong tree.** The command runs over `entity-system-architecture`; §6.3's definition and
   `filter_listing` live in **`entity-core-protocol`**. The stated postcondition describes a union of
   two trees the command never sees.
3. ⛔ **It hard-codes `system/tree` as the only legal frame, which `K4` explicitly denies.**
   `EXTENSION-CONTENT` `:1030` passes `system/content` and is **conformant** (owner == runner). A
   gate built on this grep accuses a correct site in perpetuity — **the rule and its enforcement
   point disagreed inside one document**, which is the defect `spec charter` exists to catch one tier
   up.

**A gate whose stated postcondition is 2 and whose real output is 9 gets switched off in a week.**
That is this toolkit's most-repeated lesson and the first cut walked into it while citing it.

> ⭐ **And the noise was signal:** the grep's false positives are *exactly* the set of deltas the
> proposal was missing — `EXTENSION-TRANSACTION` `:324`, the four prose sites, `EXTENSION-CONTENT`
> `:1030`. The broken gate found `K5`'s missing five before any human did.

**Replacement — a `spec check` rule, not a grep**, owed to `entity-system-arch-tools` in the same
session as the fold (`L7`):

- **join continuation lines** and recover the line number from the match offset, rather than scanning
  per line *(keystone records this as the fifth time a per-line scan has mis-read a wrapped construct
  across our two trees)*;
- **classify** each hit as *definition · parameterized call · concrete call · prose statement*, and
  score only the last two;
- for a concrete call, compare the frame against the **owning handler of the operation**, not against
  the literal `system/tree` — the owner-==-runner case (`EXTENSION-CONTENT`) is then conformant by
  construction rather than by exemption;
- scan **both trees**, since the definition and the call sites are in different repositories;
- **assert every silence case in the self-test** — an exemption nobody can audit is not an exemption.

**And requirement 5's site list is generated by this rule rather than transcribed** (§8) — *publish
the surface a count ranges over*, which is the rule that would have caught all four of this
proposal's miscounts.

---

## 7. What is NOT in this proposal

**Recorded deliberately, because deliberately-not-here is invisible from the other side and reads
identically to forgotten.**

- **"Which handlers must bind the per-entry listing filter" (go's packet §5, `Q1`).** **Already ruled
  — `0.8.2.22`'s `J2`**, drafted 2026-09-12, which replaces §6.8's three-row authority table with the
  *in service of the caller's request* discriminator and names a listing entry as a row-1 case.
  Editing the same paragraph from two unfolded proposals is how a fold conflict is manufactured.
  **One residual belongs to `J2`, not here:** §6.3's listing-filter `MUST` is still written as *"When
  the **tree handler** returns a listing"*, while `J2`'s discriminator is general over handlers — so
  a domain listing is covered by the rule and not by the sentence. **Recommend it land as `J5` in
  `0.8.2.22`.**
- **Which `system/revision` operations are path-authorized (`SA-PY-59`).** A real gap — confirmed by
  reading `EXTENSION-REVISION`, which has exactly one `check_path_permission` sentence (§3966,
  covering binding writes) and never enumerates. Both seats authorize **16 of 19**, and the same
  three are unauthorized at both: `find-ancestor`, `config`, `merge-config`. *(Counted independently
  in py's tree this session: 16 `check_caller_permission` call sites; the three absent are those.)*
  **It is an extension-tier authoring job in a different document with no security urgency**, and
  attaching it here would hold a forgery fix behind an enumeration exercise.
- **The frame/canonicalization reduction.** HELD at `acf9378`; trigger is tranches A/B/D green plus
  cohort convergence on `0.8.2.22`. **`K4`'s "handler frame" and the held proposal's "frame" are
  different nouns** — `K4` is the `handler_pattern` argument, the held proposal is peer-relative
  pattern canonicalization. Nothing here moves that trigger.
- **go's four re-key sites.** `core/peer/http_connection.go:198,239` and
  `core/peer/connection.go:1310,1420` build `entity.Entity{…, ContentHash: h}` from a wire key rather
  than checking it. **An implementation finding, not a spec delta** — it routes to go, not into this
  document. (They are currently safe: both authenticate paths run `validateRecv` → `ValidateAll`, so
  the map they copy is already bound. Safe by a **non-local** argument that nothing at those sites
  enforces, which is the shape that produced `K1`.)
- **Test vectors.** Not arch's to author (`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 0/Stage 4). §8
  states the requirements a check set must satisfy; the set is a byproduct of the seats running
  against each other.

---

## 8. Conformance — what a check set must satisfy

Stated as requirements, not as vectors (§7). **`K1` is the case where "all three seats green" was
true while the defect was live at two of them**, so the requirements name the shapes that were
invisible.

**For `K1`:**

1. A chain in which one `included` entry is filed under a hash that is not its own MUST be refused —
   **for each of `author`, chain `granter`, link signer, and `grantee` independently.** A fix at one
   lookup does not cover the others, and the four have different callers.
2. The refusal MUST be driven through **`verify_capability_chain` called directly** (the §7a.2a
   presented-authority arm), not only through `verify_request`. This is the arm that relaxes
   root-trust, and a fix placed only in `verify_request` passes a vector that enters at the top.
3. A **control**: a correctly-filed delegation chain still verifies. Not optional — the check
   compares two hashes and getting it backwards refuses every well-formed envelope in the system.
4. The disposition MUST be observed, not just the refusal — **and asserted PER RESOLUTION SITE, not
   as one verdict** (`K1.7`, corrected). A vector asserting only *"refused"* cannot see the
   401/403/400 divergence that is on the wire today; a vector asserting **one** status **fails a
   conformant mechanism-2 peer on the author arm**, which is what the first cut of this requirement
   did. The assertion table is §5.2a's, extended by `K1.8`:

   | arm | expected |
   |---|---|
   | mis-keyed **author** | **401** `authentication_failed` |
   | mis-keyed **capability** | **403** `capability_denied` |
   | mis-keyed chain **granter** / link **signer** | **403** `capability_denied` |
   | mis-keyed **grantee** | **401** `unresolvable_grantee` |
   | refused at **decode** (peer's choice of placement) | **400** `hash_mismatch`, and the request never reaches `verify_request` |

   **The decode row is a permitted alternative to the first four, not a sixth case** — a peer that
   binds at decode never reaches the resolution, so a check set MUST accept either the decode
   refusal or the per-site row, and MUST NOT require both.

**For `K4`/`K5`:**

5. A **split** capability — one grant naming the dispatching handler, a second naming the **owning**
   handler — driven through **every site in the enumerated list**, which is **13 pseudocode call
   sites across 7 documents**, not the four the first cut named. The list is **generated by the §6.1
   check rule, not transcribed** — a requirement stated as a count silently excludes whatever the
   count missed, and the first cut's four omitted `EXTENSION-CONTENT` `:1030` and
   `EXTENSION-TRANSACTION` `:324`, **the latter being a `K5` widening arm with no requirement
   pointing at it.** A single-grant capability cannot distinguish a correct frame from a wrong one:
   this is why nine narrow-cap arms and a 1653-check three-way sweep all passed while the defect was
   live.

   > **The general form, sharpened in review and worth keeping:** *a well-formed request is one in
   > which every input's correct value and its attacker-chosen value coincide.* So for **every**
   > parameter, the check set needs one input **where the right value and the plausible-wrong value
   > differ** — which is what a split capability is for the frame and a mis-keyed entry is for the
   > address. That is a test-design rule, not a spec rule, and it is the same fix as the narrow-cap
   > rule one level down.
6. A **control** with a non-overlapping subject under the same split capability. py's frame bug
   refused the subject *and* the control; **an arm with no control reports an inconclusive
   measurement as a clean divergence.**
7. A capability granting `{some-other-handler: get}` and nothing on `system/tree` MUST be refused at
   a compute tree lookup (`K5`'s widening arm).

### 8.1 ⭐ The coverage instrument — an ARGUMENT-PROVENANCE table, not a call-site axis on the cell census

The scope-cell census enumerates the cells a matcher must answer. **A peer can be 146/146 green and
ship both defects in this proposal**, because neither is a wrong answer — one is a wrong **address**
into the authority set, the other a wrong **argument** selecting it. Both are upstream of every cell.

**Arch's first ask was to add a call-site dimension to that census. `entity-core-keystone` declined
it and is right to.** The matcher is a pure function of its arguments and therefore provably
call-site-independent, so a call-site axis multiplies 146 cells by a site count and every new cell is
a duplicate — **and it still would not contain the defect**, because the question at a call site is
not *does the matcher answer correctly here* but *is this argument the right one*, which is one
question per **parameter**, not one per cell.

**Adopted instead: a second, much smaller table — the argument-provenance census.** Keyed on
`(call site, parameter)`, three columns: **who supplies it · what validates it · what happens if it
is wrong.** Every parameter with no validator is either a defect or an undocumented trust assumption,
and the table cannot be filled without deciding which.

**It is retroactively falsifiable and it was checked before being proposed** — every non-matcher
finding of this arc lands in it, six of six, across four seats, three filed before the table was
conceived:

| finding | call site | parameter | supplier | validator |
|---|---|---|---|---|
| `K1` | every §5.2/§5.5/§5.5a lookup | the `included` **address** | wire | **none** (pre-fix) |
| `K4` | 9 frame-bearing handler sites | `handler_pattern` | call site | **none** |
| `K5` | 8 sites (§5.1) | `handler_pattern`, absent | call site | **none** |
| `F72` | `matches_scope` | `scope.type` | received entity | **none** |
| `F68` | dispatch | the effective-target **subject** | caller | partial (`0.8.2.20`) |
| `J2` / §6.8 | handler sub-dispatch | `authority` | §6.8 discriminator | **the open question** |

⭐ **The sharpest form of it, which arch did not have:** `F72` came out of *building* the cell table,
not out of the table itself, and what found it was asking of each cell **"what decides this, and who
supplies it?"** — **the cell table only asks the first half. That question is the instrument.**

**Arch's answer on siting: build it in `requirements/`, not in this proposal's tree.** It is not
§5-specific — it spans §5.2, §5.5, §6.3 and §6.8 — and a table that indexes four sections should not
live under one of them.

---

## 9. Impact on implementations

*(Revised 2026-09-13 after `entity-core-keystone`'s review — `entity-core-go`'s row previously owed a
status change that arch had ruled in error.)*

| seat | `K1` | `K4`/`K5`/`K6` |
|---|---|---|
| `entity-core-go` | check landed (`3067ec1`), three sites, mutation-verified per site. ✅ **Its dispositions already satisfy `K1.7` as corrected** — `VerifyRequest` auth-class, chain guard authz-class, the two classes its own test discriminates on. **Owes only the four re-key sites (§7)**; the status-change ask is **withdrawn** | correct at all four call sites verified this session (`subscription/handler.go:133`, `history/handler.go:258`, `compute/eval.go:221`, `query/handler.go:605`). **No change** |
| `entity-core-rust` | check landed (`0fc01ad`), decode boundary + `verify_capability_chain`; the strongest placement, and the decode arm maps cleanly to `K1.7`'s `400 hash_mismatch` row | not measured this session |
| `entity-core-py` | **structurally immune by mechanism 2** — `K1.5`. ⚠ **A code read, not a drive** (`protocol/envelope.py:86`, `find_included`, `framing.py:422`); **py still owes the probe.** ⛔ **And `K1.7`'s first cut would have outlawed py's author-arm `401`** — the row §5.2a already assigns it | fixed at `fdc6085` (subscription) and the history/compute sites; **`K6` moves py's query site** to `system/tree` |
| `entity-core-keystone` | ✅ **signed off `K1`–`K6`** and requirements 1/2/3/5/6/7; declined requirement 4 as written (now corrected) and the call-site-axis ask (now replaced — §8.1). **Owes: the 46-peer `K1` probe**, which turns their source survey into a measurement and gives a second lineage | as `K1` |
| `entity-system-conformance` | downstream; receives the requirement set at fold, not before | as `K1` |

⭐ **A cohort measurement that arrived with the review and bears on `K3`:** at least **33 of 46**
generated peers already bind the key at the decode boundary — mechanism 1 — **and most cite §3.1 in
the source while doing it.** Thirty-three implementations read *"keyed by their content hash"* as a
constraint; three ground-up implementations read the same sentence as a description. **The mood
decided nothing — what decided it was whether the reader was building a DECODER from the schema or a
VERIFIER from §5.2.** That is direct evidence for putting the obligation in §3.1 (`K3`) and not only
in §5.2: the decoder-builders were already right, and a §5.2-only fix gives them no reason to look.
*(Limits, stated by the measuring seat: a source read not a drive; one generation lineage, so
cohort-consistent rather than independent convergence; 10 peers unclassified, which is could-not-look
and not absent; and their survey under-reported itself three times in one sitting — filenames, then
two different error-string phrasings — each pass printing a confident answer.)*

**`K1` is the only item here that is urgent.** Everything else is a correctness and clarity fix on a
surface behaving acceptably at two of three seats today. ⚠ **Which is the sequencing risk worth
naming: do not let the forgery fix wait on the disposition debate.** If §5.2a's rows need another
round, `K1.8` items 1/2/4/5 land without them.

---

## 10. Provenance of the corrections this proposal makes — including four to itself

Recorded because a ruling that silently repairs its input teaches nobody, and a proposal that
silently repairs *itself* teaches less.

**Corrections to the inputs:**

1. **The routed `K1` wording would have made py non-conformant** (`K1.5`). The packet's ask was
   mechanism-shaped; the invariant is a property with two mechanisms.
2. **The consolidation concluded arch owed nothing on the `Q2` investigation** — `K4`/`K5` were in
   the filing seat's own document and not in the packet that carried the round (`L2`).
3. **go's cited authority for `SA-PY-57` does not support it** (`K6`); the conclusion stands on a
   different argument.
4. **`Q1` was reported open and is already drafted** as `0.8.2.22`'s `J2` (§7). Arch's own prior
   response also called it unproposed; that was wrong and is corrected here.

**Corrections to THIS proposal, found by `entity-core-keystone` in review `[2026-09-13]`:**

5. ⛔ **`K1.7` ruled a flat `AUTHZ_DENY` and declared `401` non-conformant, contradicting a landed
   normative row of §5.2a — and it specified the structurally-immune seat into non-conformance,
   which is the exact defect `K1.5` had just corrected, re-committed one section later in a different
   currency.** The reasoning was wrong too: it argued from step 1's *"signer is not yet probed"*, and
   **step 2 is also before the signer is probed and returns `AUTH_DENY`.** Corrected in place with
   the failure named.
6. **`K4`'s census was 5 sites; it is 9 frame-bearing sites of 13.** Two discriminating sites were
   missing, one of them a fourth handler voting for the rule — **and the rule turned out to be
   stated in the imperative, landed, at `EXTENSION-SUBSCRIPTION` §2.3**, which is a stronger argument
   than the tally the first cut used.
7. **`K5`'s sweep was 3 sites; it is 8, and three of the misses are `MUST` sentences** that would
   have mandated what `K5` forbids. **`L23` in the mirror** — a block-shaped sweep missing
   sentence-shaped restatements, four days after the opposite polarity was ratified against us.
8. **`K6`'s enforcement grep does not work** — 13 hits against a claimed 2, from a per-line scan of a
   wrapping construct, the wrong tree, and a hard-coded `system/tree` that `K4` itself denies.
   Withdrawn and replaced (§6.1).

> **The pattern across 6–8 is one thing and it is worth more than the three fixes: every one is a
> COUNT, and every one was produced by a sweep whose shape was invisible in its output.** *"5 sites",
> "3 sites", "returns 2"* are each unfalsifiable by inspection; `9 of 13, here is the table` is not.
> **Publish the surface a count ranges over, never the count alone** — the rule was already ratified
> here, was cited in the packet that requested this review, and was broken four times in the document
> making the request.