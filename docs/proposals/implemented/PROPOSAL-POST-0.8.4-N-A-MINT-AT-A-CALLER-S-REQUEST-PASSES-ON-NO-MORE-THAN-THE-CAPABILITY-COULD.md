# PROPOSAL — post-0.8.4 -N: a mint at a caller's request passes on no more than the capability could

**Status:** **Folded 2026-12-21 at `ENTITY-CORE-PROTOCOL` 0.8.4.18 (§15), with Amendment 5 (§14).** DRAFT 1 — 2026-12-09. ⛔ **A security fix to landed text.** **For build.** N1 moves an obligation: a peer
that mints at a caller's request without reading the presented chain's delegation caveats issues authority those
caveats forbid. It folds when formalization has modeled §9's one open item, two implementations have built N1, and
§6's rows agree at them.
**Amendment 1 — 2026-12-10** (§10): §2 item 6 withdrawn, §4 governs; a hop is a holder, so a handshake token
stands where its entry stands and a handler's own mint one hop below its grant; the clamp binds what is held; a chain
that denies yields `max_delegation_depth: 0` at a handshake; a mint at a caller's request stands under the caller's
leaf whichever handler makes it; CAVEAT-MINT-7 and -8 added. **§10 governs where it replaces DRAFT 1.**
**Amendment 2 — 2026-12-10** (§11): five readings from building §10, ruled. Four are confirmed. One moves a
kernel: a denial read from the presented chain refuses the operation before its first write, a cascade's included.
CAVEAT-MINT-9 added.
**Amendment 3 — 2026-12-10** (§12): rule 4's clamp does not exempt a mint from landed rule 2; a mint at a caller's
request left with no lifetime is `403 capability_expired`. One clause of §4 struck; CAVEAT-MINT-10 added.
**Amendment 4 — 2026-12-20** (§13): formalization's model holds §9 item 1 (`D_j − (j + 1)` exact; both off-by-ones
fail), so that half of the fold condition is met; CAVEAT-MINT-5b added; `mint_caveats` tests before it subtracts.
**Amendment 5 — 2026-12-21** (§14): a chain that denies carries depth 0 at every caller that does not refuse;
`mint_caveats` returns `{denied, ttl, caveats}` and says so once.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** a rule 4 in §6.2 *Mints at a caller's request*, and the sentences that name its three rules; a step in
§6.2 `request`'s evaluation contract and a term in its step 4; one sentence of `configure`'s *Order*; two lines of
`register`'s pseudocode; one sentence in §4.4 after *A handshake mint's lifetime*; one paragraph and one function in
§5.7; one row of §5.2a; one clause of §6.2's capability-handler status codes.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.13`.
**Counterparty:** a caller presenting a caveated capability receives `403 capability_denied` where it received a
token, an entry or a grant (`request`, `configure`, `register`), and a peer receiving a handshake token under a caveated
entry receives one that carries `max_delegation_depth`; the harm prevented is to the grantor whose caveat a mint escaped
(a confused deputy).
**Contract:** DC-7 and DC-19 hold — delegation is the dimension a mint at a caller's request did not attenuate · DC-8
holds — an unreadable leaf caveat denies at a mint as at a link · DC-10 holds — every rule is a caller-visible verdict or
a harm to a grantor prevented · DC-13 holds — §5.7's function at one more site, no field · DC-17 holds — the verdict reads
the presented chain and the clock alone · every other principle holds.
**Requirement:** a capability's delegation caveats bind everything derived from it. Nothing a peer creates because a
caller asked passes authority on further, deeper or for longer than a child of the presented capability could.
- under `no_delegation`, an exhausted `max_delegation_depth`, or a caveat the peer cannot read, a mint at a caller's
  request is refused;
- under a `max_delegation_depth` that leaves hops, what is minted carries the hops that remain;
- under a `max_delegation_ttl`, what is minted lives within it;
- stored authority — a policy entry, a handler's grant — carries no restrictions of its own: a mint from it reads
  them from the chain its `minted_under` names, which the minting peer already keeps (rule 3);
- a mint whose `grants` is empty passes nothing on, and is never refused for a caveat.
**Rests on:**
- §6.2 *Mints at a caller's request*, its opening sentence (*"A token grants what it grants, so nothing a peer creates
  on its holder's behalf grants more"*) and rule 3 (*"`minted_under` is not a §5.5 chain link"*).
- §5.7 (*"Delegation caveats constrain how a capability may be further delegated"*; *"delegation is all a caveat
  restricts"*; `check_delegation_caveats`; the delegation depth example; *"cannot escape a parent's constraints
  because the chain verification checks every ancestor"*).
- §5.5 `verify_capability_chain` (`check_delegation_caveats(parent, current, i)`, its unannotated `DENY`, 403
  `capability_denied`).
- §4.4 (*"every later handshake and `renew` mints a bearer token from it"*, as §6.2 puts it; *A handshake mint's
  lifetime is its policy entry's*).
**Landed:** §5.7 `check_delegation_caveats` reads a parent's caveats against its child at each §5.5 link, and §6.2's three
landed rules read no caveat at a mint, so landed core binds delegation caveats on a delegation link and on nothing a
peer mints because a caller asked. It does not decide the case; it is the defect (§1).
**Model:** P-6 (§1.12). N1 adds a refusal and a restriction; it admits nothing refused today. No property row names
delegation caveats today; §9 item 2 asks whether one should.
**State:** no new type, field, code or operation. `[MUST]`s: +1 (rule 4).
**Origin:** `ROUTING-2026-12-09-a-entity-system-architecture-FOLDED-WORDS-MATCH-OUR-FOUR-GREEN-READINGS-PINNED-AT-0-8-4-13-NO-MODEL-DISAGREES-WITH-THE-NEW-ORDER-AND-M2-HOLDS-BEFORE-THE-FOLD`
§5.3 (FM-09a-3), routed as a question. Every point below was verified against `0.8.4.13`. The answer is a defect,
not an intention (§3, N-c).

---

## §0 The asks and the verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **N1** | **A mint at a caller's request is judged as a delegation from the presented capability.** `check_delegation_caveats` runs for every link of the presented chain with the minted authority in the child's place, at the depth it would have as a child of the presented leaf. Where it denies, the mint is refused **403 `capability_denied`**, before rule 1. A token the mint creates carries the depth that remains (`max_delegation_depth` reduced by the hops consumed), and its lifetime is clamped within the least `max_delegation_ttl` in force. Stored authority carries nothing of its own: a mint from a policy entry or a handler's grant reads the restrictions from the chain its `minted_under` names. A mint whose `grants` is empty is never refused for a caveat | §6.2 *Mints at a caller's request*; §5.7; §3.6; §4.4 | a peer that mints, at `request`, `configure`, `register` or an extension's mint, without reading the presented chain's caveats | moves an obligation |

| ask | to | what |
|---|---|---|
| **Q1** | formalization | model the depth arithmetic (§9 item 1) before the fold |
| **Q2** | the implementations | build N1 and drive §6's rows |

---

## §1 The defect

§6.2 *Mints at a caller's request* opens:

> *"A token grants what it grants, so nothing a peer creates on its holder's behalf grants more; `request` says so
> above (steps 3 and 4), and this paragraph says it of every other mint. **Whenever a peer creates or signs authority
> because a caller asked** — a handler's grant at `register`, a policy entry at `configure`, a token an extension
> mints on the caller's behalf — it is attenuated from the caller's presented capability:"*

It then bounds every such mint in three dimensions: **1. Scope**, **2. Time**, **3. Revocation**. Delegation caveats
are not among them.

§5.7 says what a caveat restricts: *"Delegation caveats constrain how a capability may be further delegated"*, and
*"delegation is all a caveat restricts"*. They are enforced *"per-link in the chain walk (§5.5) — each parent's
caveats are checked against its direct child at every step"*.

A mint at a caller's request is not a §5.5 link. `request` *"mints a **root** token (`parent: null`)"* (§6.2 step 4's
rationale). Rule 3 says *"`minted_under` is not a §5.5 chain link: no linkage is checked across it, and `parent` keeps
§5.5's meaning only."* So no chain walk ever puts the minted authority beneath the presented leaf, and no step reads
the leaf's caveats, or its ancestors', against it.

Three routes follow, each from a leaf carrying `no_delegation: true`, an exhausted `max_delegation_depth`, or a
`max_delegation_ttl`:

1. **`request`.** The leaf covers `system/capability:request`. The holder asks for a subset of its grants. Rules 1–3
   are met. The peer mints a root with no `delegation_caveats`. The holder delegates from it freely.
2. **`configure`.** The leaf covers `configure` on `system/capability/policy/{X}`. The holder writes an entry for
   another peer X. *"A policy entry is not spent once: every later handshake and `renew` mints a bearer token from
   it (§4.4)."* Every such token is a caveat-free root, issued to X.
3. **`register`.** The holder registers a handler whose grant scope its leaf covers. The handler's grant carries no
   caveat, and *"A handler that mints on its own behalf ... is bounded by and minted under its own grant ... by
   rules 1–3"*. It mints from that grant caveat-free.

**This is an escape by protocol mechanism.** The peer itself issues a transferable credential the caveat forbade.
That is different from proxying, where the holder keeps the authority and acts for another party on request. No
capability system prevents proxying, and this proposal does not try to.

**The rationale shows caveats were not considered.** Step 4's rationale says that without the time bound
*"temporal attenuation is the one dimension a requester can escape"*. It names time as the only escapable dimension.
Delegation is another.

**`-K`'s K1 widened the reach slightly.** K1, folded at `0.8.4.13`, made §5.7 say that an unknown or malformed caveat
*"denies every link delegated from it ... The carrier itself is not denied for its own caveats."* Before it, §5.7's
opening sentence read *"denies the link"*, and the reference oracle and every implementation it measured read that
as refusing the carrier. (`check_delegation_caveats` never read a link's own caveats; the prose and the measured
implementations did.) So a leaf carrying an unknown or malformed caveat was refused when presented at those
implementations. Under K1 it is presented, and it reaches the same three mints. Rule 4 closes that too:
`check_delegation_caveats` denies such a leaf as a parent.

---

## §2 From first principles

1. **What a caveat protects is the grantor's decision about who else may hold this authority.** A grantor who sets
   `no_delegation` decided that the authority stays with its grantee. That decision is about the authority, not about
   the mechanism the grantee uses to pass it on. A rule that binds one mechanism (§5.5 links) and not another (a mint
   that the peer signs) does not protect the decision. It protects only a form.
2. **A mint at a caller's request is a delegation in every respect that a caveat reads.** The minted authority's
   scope is bounded by the leaf (rule 1), its lifetime by the leaf (rule 2), its revocation by the leaf (rule 3). The
   only thing that differs from a §5.5 child is who signs it: the peer, not the holder. A caveat does not read the
   signer. So the honest reading puts the minted authority where a child would be, and asks `check_delegation_caveats`
   the question it already answers.
3. **The depth a child sits at is known.** A child of the presented leaf is one hop from the leaf and `j + 1` hops from
   the leaf's `j`-th ancestor. §5.5 calls `check_delegation_caveats(parent, current, i)` with `i` the child's index
   from the leaf of the chain being walked. In the chain `[minted, leaf, ancestor_1, ...]`, the parent `chain[j]` of
   the presented chain sits at index `j + 1`, and its child at index `j`. So the call is
   `check_delegation_caveats(chain[j], minted, j)`, for every `j`.
4. **What is minted is a root, so the chain that would carry the remaining restrictions is cut.** A real child of the
   leaf is checked against every ancestor on every later use, because its chain is walked. The minted root's chain is
   one link. Whatever restriction must survive has to be in the minted authority itself. That is why rule 4 carries
   them, and why it carries the depth that *remains*: from ancestor `j`, the minted authority is `j + 1` hops in, so
   `D_j − (j + 1)` hops are left. The least of these over every ancestor is what the minted authority carries.
5. **Time is clamped, not refused, as rule 2 already does.** §6.2 step 4: *"The mint **succeeds** — an over-long
   request from a bounded caller returns `200` with the clamped `expires_at`, **not** an authorization failure;
   rejecting it is non-conformant."* The reason holds for the ttl caveat: at a mint the peer sets the lifetime, and
   *"the peer sets it, the caller does not"* (rule 2). §5.7's ttl arm refuses because at a §5.5 delegation the
   delegate chose the child's lifetime and signed it; the verifier cannot change it. At a mint the peer chooses, so
   it clamps. With the clamp, the ttl arm of `check_delegation_caveats` passes by construction, and rule 4 refuses
   only on properties of the presented chain: `no_delegation`, depth, and an unreadable caveat. Its verdict depends
   on nothing the caller asks. A ttl of `0` gives an `expires_at` equal to `created_at`, which rule 2 already refuses
   (`403 capability_expired`).
6. **A policy entry and a handler grant are not the end of the line.** Both are stored authority from which further
   tokens are minted. If rule 4 bound only the entry, the first handshake would mint a caveat-free token from it. So
   the entry carries the restrictions, and every token minted from it carries the entry's. A handler's grant is
   already a `system/capability/token`, and its own mints read it as their presented capability. Carrying the
   restrictions in its `delegation_caveats` makes rule 4 bind those mints with no further rule.
7. **The code is the chain step's.** A caveat denial at §5.5 is an unannotated `DENY`, **403 `capability_denied`**,
   and §5.7 names the same code for an unknown key. `scope_exceeds_authority` names a different cause: the ask is
   wider than the capability. Here the ask may be narrow and the capability may cover it. What forbids the mint is
   the chain. So the code is `capability_denied`, as §5.5 gives it.
8. **Order.** Rule 4 refuses on the presented chain alone (item 5). §5.2 puts the chain step before scope. Rule 4 runs
   before rule 1 and rule 2, so a mint both caveat-forbidden and over-wide answers `capability_denied` at every peer.
9. **Most mints are unaffected.** A chain with no `delegation_caveats` on any link imposes nothing and carries
   nothing. The handshake roots a peer issues carry none unless their policy entry does.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| N-a | refuse every mint at a caller's request under any caveat | rejected: over-broad. A `max_delegation_depth: 3` leaf has hops to spend, and a `max_delegation_ttl` leaf has a lifetime to spend; refusing them makes a caveat a ban on the mint operations, which no grantor asked for |
| N-b | carry the caveats into what is minted, never refuse | rejected: under `no_delegation`, a policy entry for another peer is itself passing authority on, and every handshake from it delivers that authority to the other peer. Carrying `no_delegation` into the entry stops the next hop, not this one. The same holds for `request` minting a root whose grantee is the caller: carrying stops a further delegation, but under an exhausted depth the mint is already one hop too many |
| N-c | declare it intended: *"a caller who holds `request` is trusted to mint"* | rejected: it voids every caveat for any holder of a mint operation. The floor grants `system/capability:request` to every connecting peer (§4.4), so `no_delegation` would bind nothing on any peer serving the floor |
| **N-d** | **judge the mint as a delegation from the presented leaf; refuse where a delegation would be refused; carry what remains** | **adopted** |
| **N-e** | **as N-d, and a mint whose `grants` is empty is exempt (it passes nothing on)** | **adopted, with N-d.** Without it, a holder whose leaf carries `no_delegation` cannot write the withdrawal form (`grants: []`) at `configure`. A restriction is never an escalation. §5.5's refusal of an empty child costs nothing because an empty token does nothing, while an empty policy entry withdraws |
| N-g | give `system/capability/policy-entry` a `delegation_caveats` field, and copy it into every token minted from the entry | rejected: the entry already names the chain it was minted under (`minted_under`, rule 3), and the minting peer keeps that chain to check its validity and revocation at every mint. The restrictions are a function of that chain, so a stored copy is a second home that can disagree with it |
| N-f | mint the floor and the policy entry's grants as two handshake tokens, so an entry's restrictions do not bind the floor | rejected: §4.4 delivers one token, and splitting it changes the handshake's wire. A restriction that also binds the floor narrows; it never widens (§2.10) |

---

## §4 Proposed text

**N1.**

- **§6.2 *Mints at a caller's request***, the opening sentence's colon clause, *"it is attenuated from the caller's
  presented capability:"*, is unchanged. After rule 3, add rule 4:

  > 4. **Delegation.** It is judged as a delegation from the presented capability `[MUST]`: `check_delegation_caveats`
  >    runs for every link of the presented chain with what is minted in the child's place, at the depth it would have
  >    as a child of the presented leaf (§5.7 `mint_caveats`). Where it denies, the mint is refused, **403
  >    `capability_denied`**, before rule 1. What is minted carries the delegation restrictions that remain, so that
  >    nothing derived from it is passed on further than a child of the presented capability could be. A token it
  >    mints carries `max_delegation_depth`: the least, over the chain, of each link's `max_delegation_depth` less the
  >    hops from that link to what is minted. Its `expires_at` is no later than its `created_at` (the mint time) plus
  >    the least `max_delegation_ttl` in force. The peer clamps it, as rule 2 does, and does not refuse. **Stored
  >    authority carries none of this itself.** For a policy entry or a handler's grant, the chain this rule reads is
  >    the one its `minted_under` names, which the minting peer keeps (rule 3), with the stored authority as that
  >    chain's child. So every token minted under a policy entry (§4.4), and every mint a handler makes on its own
  >    behalf, is bounded by the caveats of the caller whose request created that authority. **A mint whose `grants` is
  >    empty passes nothing on, and this rule does not refuse it.** A presented chain no link of which carries
  >    `delegation_caveats` imposes none.

- **§6.2 *Mints at a caller's request***, the paragraph after the rules: *"its mint is bounded by and minted under its
  own grant, the authority its access runs under (§6.8), by rules 1–3."* becomes *"... by rules 1–4."* The
  `configure` paragraph's *"**`configure`** obeys 1–3: the entry carries `expires_at` and `minted_under` (§3.6)."*
  becomes *"**`configure`** obeys 1–4: the entry carries `expires_at` and `minted_under` (§3.6)."*

- **§6.2 *Evaluation contract for `request`***, after step 2, add:

  > 2a. Judges the presented capability by rule 4 of *Mints at a caller's request*. Where it denies, returns
  >     **403 `capability_denied`**, before step 3.

  Step 4's `MIN_DEFINED` gains a fourth term, `created_at + ttl_in_force` (rule 4's least `max_delegation_ttl`; absent
  when none is in force). After *"**A minted token MUST NOT outlive the capability that authorized the request, nor
  the `ttl_ms` declared by the policy entry that ceilinged it.**"*, add: *"It carries the `delegation_caveats` rule 4
  gives it."*

- **§6.2 `configure`'s *Order***, *"then this `403`, then *Mints at a caller's request*'s `403
  scope_exceeds_authority`"* becomes *"then this `403`, then *Mints at a caller's request*'s rule 4 (`403
  capability_denied`), then its `403 scope_exceeds_authority`"*.

- **§6.2 *Handlers handler — write authorization***, *"in scope, time and revocation (*Mints at a caller's request*,
  below)"* becomes *"in scope, time, revocation and delegation (*Mints at a caller's request*, below)"*.

- **§6.2 `register`'s pseudocode**, the `if not own_act:` block becomes:

  ```
      if not own_act:
        carried = mint_caveats(chain_of(presented), now())      ; rule 4 (§5.7)
        if carried is DENY and grant_scope is not empty:       ; an empty grant passes nothing on
          return error(403, "capability_denied")
        if not scope_subset(grant_scope, presented.grants):    ; Mints at a caller's request, rule 1
          return error(403, "scope_exceeds_authority")
        expires = MIN_DEFINED(presented.expires_at,
                              now() + carried.ttl if carried.ttl is not null)   ; rules 2 and 4
        if expires is not null and expires <= now():
          return error(403, "capability_expired")              ; rule 2: never store an empty grant
  ```

  and the grant's `expires_at` line becomes `expires_at: expires if not own_act else absent`. The grant carries no
  `delegation_caveats` of its own: a later mint by the handler reads them through its `minted_under` (rule 4).
  `chain_of(presented)` is the chain this access's authority was verified with: the request's (§5.5), or, when a
  handler registers on its own behalf, its grant followed by the chain the grant's `minted_under` names.

- **§6.2 *Capability handler operation status codes***, the `403 capability_denied` bullet gains: *", or a delegation
  caveat of its chain forbids the mint (*Mints at a caller's request*, rule 4)"*.

- **§4.4**, after the paragraph *"**A handshake mint's lifetime is its policy entry's `[MUST]`.**"*, add:

  > **A handshake mint is bounded by the caveats of the chain its live policy entry was minted under `[MUST]`**
  > (§6.2 *Mints at a caller's request*, rule 4), `renew` included: the token carries the `max_delegation_depth`
  > §5.7's `mint_caveats` gives that chain with the entry as its child, and its lifetime is clamped within the chain's
  > least `max_delegation_ttl`. The floor rides in the same token and is restricted with it. An entry with no
  > `minted_under` (the peer's own configuration) imposes none. A dead entry, like its `expires_at`, bounds nothing it
  > no longer grants.

- **§5.7**, after *"Delegation caveats are enforced per-link in the chain walk (§5.5) ..."*'s paragraph, add:

  > **A mint at a caller's request is judged as a delegation from the presented leaf `[MUST]`** (§6.2 *Mints at a
  > caller's request*, rule 4). The minted authority is read as a child of the leaf: its `created_at` is the mint
  > time and its `expires_at` the one the mint gives it. Each link of the presented chain is its parent at the depth
  > it would have in the chain `[minted, leaf, ...]`:
  >
  > ```
  > mint_caveats(chain, created_at):
  >   ; chain: the presented capability's, [leaf, ..., root] (§5.5); for stored
  >   ; authority, the authority followed by the chain its minted_under names.
  >   ; Returns DENY, or what the minted authority carries. The caller does not
  >   ; refuse a mint whose grants are empty (§6.2 rule 4).
  >   depth = null
  >   ttl = null
  >   for j in 0 .. len(chain) - 1:          ; what remains, read before the test
  >     c = chain[j].data.delegation_caveats ; a value not understood denies below
  >     if c is a map:
  >       if c.max_delegation_depth is a primitive/uint:
  >         depth = MIN_DEFINED(depth, c.max_delegation_depth - (j + 1))
  >       if c.max_delegation_ttl is a primitive/uint:
  >         ttl = MIN_DEFINED(ttl, c.max_delegation_ttl)
  >   child = {created_at: created_at,
  >            expires_at: created_at + ttl if ttl is not null else null}
  >            ; the ttl bound alone: the mint's own expires_at is no later (§6.2)
  >   for j in 0 .. len(chain) - 1:
  >     if not check_delegation_caveats(chain[j], child, j):
  >       return DENY                        ; 403 capability_denied
  >   ; depth >= 0 here: a link at which it would be negative has denied
  >   return {ttl: ttl,                      ; clamps the lifetime; not carried
  >           caveats: {max_delegation_depth: depth} if depth is not null else absent}
  > ```
  >
  > The ttl test passes by construction, since the peer sets the lifetime: what this refuses is a property of the
  > presented chain alone — `no_delegation` on the leaf, a depth exhausted at any link, a caveat not understood on
  > the leaf. A minted authority with `max_delegation_depth: 0` may be used and not delegated.

- **§5.2a**, a row after the `scope_exceeds_authority` row: *Request-time (§6.2) · A mint at a caller's request that a
  delegation caveat of the presented chain forbids (*Mints at a caller's request*, rule 4), judged before scope · 403
  · `capability_denied` · authz*.

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §5.5 `verify_capability_chain` | `check_delegation_caveats(parent, current, i)` per link | unchanged; rule 4 calls the same function with the same depth convention |
| §5.7 `check_delegation_caveats` | reads the parent's caveats against the child | unchanged; its well-formedness arms deny an unreadable leaf caveat at a mint, as K1 meant at a delegation |
| §5.7 *A delegate cannot choose its own lifetime* | the ttl arm refuses | unchanged at a §5.5 link; at a mint the peer chooses, and clamps (§2 item 5) |
| §6.2 rule 3, §6.8 item 5 *Provenance* | readers re-check a `minted_under` chain's validity and revocation | unchanged; caveats are in the hashed bytes of each link and cannot change after the mint, so the verdict is the mint's and is not re-read |
| §6.2 `delegate` | *"bounded as below by its parent link, and needs no further rule"* | unchanged; its child is a §5.5 link, and the chain walk reads the caveats |
| §5.5a surface 4 | the frames of a mint's subset check | unchanged; scope only |
| §6.2 `request` step 3, the policy entry as ceiling | the entry bounds scope and time | unchanged; the authority a `request` passes on is the presented capability's, and that is what rule 4 reads |
| §6.2 *The peer's own acts* | *"carry no `minted_under`, and are bounded by what they declare"* | unchanged; rule 4 reads a presented capability, and the peer's own act has none. An entry the peer writes itself has no `minted_under`, and imposes none (§4.4) |
| §3.6 *Optional field defaults* | absent `delegation_caveats`: unrestricted | unchanged; a minted authority under an uncaveated chain carries none |

---

## §6 Conformance — requirements a check set must meet

| row | input | expected | control |
|---|---|---|---|
| **CAVEAT-MINT-1** | a two-link chain: the root the peer issued at the handshake, and a leaf the test delegates from it, carrying `delegation_caveats: {no_delegation: true}`, whose grants cover `system/capability:request`; a `request` for a subset of them | `403 capability_denied`; no token, no issuance record | the same leaf without `delegation_caveats` → `200`, a token |
| **CAVEAT-MINT-2** | a peer whose policy grants the test's identity `system/capability:configure` on `system/capability/policy/{X}`; a leaf delegated from that root carrying `{no_delegation: true}`; `configure` for X with grants the leaf covers | `403 capability_denied`; nothing written at the path | the same leaf without caveats → `200`, the entry written |
| **CAVEAT-MINT-3** | as CAVEAT-MINT-1, the leaf carrying `{max_delegation_depth: 2}` | `200`; the token carries `max_delegation_depth: 1`. A request presenting a child the test delegates from the token is admitted; one presenting a grandchild is `403 capability_denied` | the leaf carrying `{max_delegation_depth: 1}` → `200`, the token carries `max_delegation_depth: 0`, and the first child is `403 capability_denied` |
| **CAVEAT-MINT-4** | as CAVEAT-MINT-1, the leaf carrying `{max_delegation_ttl: 60000}` and expiring a day after the mint; a `request` with `ttl_ms: 3600000` | `200`; the token's `expires_at` is exactly its `created_at + 60000`, and it carries no `max_delegation_ttl` | the leaf without caveats → `expires_at` exactly `created_at + 3600000`, no `delegation_caveats` |
| **CAVEAT-MINT-6** | as CAVEAT-MINT-2, the leaf carrying `{max_delegation_depth: 2}`; `configure` for X succeeds; then X completes a handshake | X's token carries `max_delegation_depth: 1`, and the entry holds no member it did not hold before | the leaf carrying `{no_delegation: true}`, and `configure` for X with `grants: []` → `200`, the withdrawal entry written |
| **CAVEAT-MINT-5** | a three-link chain: the handshake root, a link carrying `{max_delegation_depth: 2}`, and a leaf delegated from it with no caveats; `request` | `200`; the token carries `max_delegation_depth: 0` (from the link two hops away: 2 − 2) | that link carrying `{max_delegation_depth: 1}` → the presented chain itself is admitted (the leaf is one hop down), and the mint is `403 capability_denied` |

**Satisfaction mode:** on the wire, at the request path. The test delegates and signs the links beneath the handshake
root with its own identity key. CAVEAT-MINT-2 needs a policy granting `configure`; it is **not applicable** at a peer
whose deployment grants no such policy, with that named. CAVEAT-MINT-3 and CAVEAT-MINT-5 are where an off-by-one in
the depth arithmetic shows.

---

## §7 What moves, per peer

- **N1** moves any kernel that does not already read the presented chain's caveats at a mint. Kernel state is
  unmeasured here; no claim is made about any implementation's current behavior.
- A peer's handshake and `renew` read the entry's `minted_under` chain for the depth and the ttl clamp. It already
  reads that chain for validity and revocation (rule 3).
- A handler's own mints read the chain its grant's `minted_under` names.
- The reference oracle adds §6's five rows.

**Fold condition.** Formalization has modeled §9 item 1 and either agrees with `D_j − (j + 1)` or names the off-by-one;
two implementations have built N1, and §6's rows agree at them.

---

## §8 Review — the seven questions

1. **Rules added and removed.** One added (rule 4). The `request`, `configure`, `register` and §4.4 sentences say
   where rule 4 lands; the §5.7 function states its arithmetic once.
2. **Remove-one.**
   - Without rule 4's refusal, `no_delegation` binds §5.5 links only, and any holder of a mint operation passes the
     authority on through the peer.
   - Without the carry, the minted root's chain is one link and every restriction above it is lost on the next hop.
   - Without the derivation through `minted_under`, the first handshake from an entry re-opens what `configure`
     closed.
   - Without the empty-grants exemption, a `no_delegation` holder cannot withdraw a peer's policy.
   - Without the clamp, rule 4 and rule 2 would answer an over-long request two ways.
3. **Derivation.** §6.2's opening sentence; §5.7's *"cannot escape a parent's constraints"*; §5.5's depth convention.
4. **Defect first.** §1: three routes, each from text verified at `0.8.4.13`.
5. **The ledger.** `[MUST]`: +1 (rule 4; §4.4's and §5.7's `[MUST]`s state it at their homes). No field. Normative
   sentences: about six added, four rewritten, one function.
6. **Reduction verdict.** No new concept: rule 4 is §5.7's function applied at one more site. The carry is derived from
   `minted_under`, which rule 3 already keeps.
7. **Band and regime.** Band A: what a peer refuses and what it issues.

---

## §9 Open items

1. **For formalization, before the fold: the depth arithmetic.** Proposed: the minted authority carries
   `max_delegation_depth = min over j of (D_j − d_j)`, where `D_j` is link `j`'s `max_delegation_depth` and
   `d_j = j + 1` is the hops from link `j` (the leaf is `j = 0`) to what is minted. The mint is admitted iff every
   `d_j − 1 < D_j` (`check_delegation_caveats(chain[j], minted, j)`), so every term is ≥ 0. The claim to model: a
   descendant `k` hops below the minted root is admitted under its carried depth iff it would be admitted `d_j + k`
   hops below every link `j` of the presented chain.

   **Worked example, on §5.7's:** `root → child (max_delegation_depth: 1) → grandchild`.
   - The holder of **child** presents it (`j = 0`, `d = 1`): `check_delegation_caveats(child, minted, 0)`, `0 >= 1`
     no, admitted. It carries `1 − 1 = 0`: it may be used and not delegated. It stands where the grandchild stands,
     and the grandchild may delegate nothing either.
   - The holder of **grandchild** presents it. Child is `j = 1`, `d = 2`: `check_delegation_caveats(child, minted, 1)`,
     `1 >= 1`, **denied**. The minted authority would stand where the great-grandchild stands, which §5.7's second
     diagram denies.

   The off-by-one candidates are `D_j − j` (carries one hop too many) and `D_j − (j + 2)` (one too few). The model
   should distinguish them; CAVEAT-MINT-3 and -5 are the rows that would.
2. **A property row.** §1.12: *"A specification that relies on a security property cites its row. A property with no
   row is not provided."* No row names delegation caveats. P-6 is about execution under held authority. A row such as
   *"A capability's delegation caveats bind everything derived from it, by delegation or by a mint at a caller's
   request"* would let this rule be cited. Not proposed here.
3. **The empty mint (N-e): adopted.** A mint whose `grants` is empty passes nothing on, so rule 4 does not refuse it.
   A `no_delegation` holder can still write the withdrawal form at `configure` (CAVEAT-MINT-6's control).
4. **The ttl carry: dropped.** A minted root's `expires_at` is clamped within the least ttl, and §5.6 nests every
   descendant's `expires_at` inside it, so every descendant's lifetime is already within the ttl. Carrying
   `max_delegation_ttl` too would state one bound twice.

---

## §10 Amendment 1 — 2026-12-10: a hop is a holder, a chain that denies yields depth 0, the clamp binds what is held, and who asked decides where a mint stands

Three kernels built DRAFT 1 and read it where it named one mint and was silent on its neighbours: go `-09-h` §4
(R-A1…R-A6), rust `-09-e` §6 item 2 (A-64-1 (3), (4)), py `-09-c` §3 item 5 (SA-PY-167). Each was ruled once. **Where
§10 replaces DRAFT 1's text, §10 governs; everywhere else DRAFT 1 stands.** §9's two open items are unchanged.

### §10.1 §2 item 6 is withdrawn; §4 governs (SA-PY-167)

§2 item 6 says *"the entry carries the restrictions, and every token minted from it carries the entry's"*, and that a
handler's grant carries them in its `delegation_caveats`. That was the shape N-g rejected. §4 says stored authority
carries none of them and reads them through its `minted_under` chain, and py built §4. Item 6 becomes:

> 6. **A policy entry and a handler grant are not the end of the line, and they carry nothing themselves.** Both are
>    stored authority from which further tokens are minted. If rule 4 bound only the first mint, the first handshake
>    would mint a caveat-free token from the entry. So each mint from stored authority reads the restrictions through
>    the chain its `minted_under` names, which the minting peer already keeps (rule 3), never from a copy stored on it
>    (N-g).

### §10.2 A hop is a holder (R-A2)

**Go's observation**, asked of us by formalization (FM-09f-1): a handshake token sits where its policy entry sits
(CAVEAT-MINT-6: a leaf with depth 2 gives X's token depth 1), and a handler's own mint sits one hop below its grant
(`register`'s `chain_of`). Consistent with DRAFT 1's text, and asymmetric. **The asymmetry is right, and this is its
reason: a hop is a holder.** A policy entry is policy for minting to its subject; nothing holds it or exercises it. A
handler's grant is held and exercised by the handler.

Rule 4's sentence *"For a policy entry or a handler's grant, the chain this rule reads is the one its `minted_under`
names, which the minting peer keeps (rule 3), with the stored authority as that chain's child."* becomes:

> **A hop is a holder.** A policy entry is not held by anyone: it is policy for minting to its subject. So a token
> minted under it stands where the entry stands: the chain this rule reads is the one the entry's `minted_under`
> names, with the token in the child's place (§4.4). A handler's grant is held, and exercised, by the handler. So a
> mint the handler makes on its own behalf stands one hop below the grant: the chain this rule reads is the grant
> followed by the chain its `minted_under` names.

### §10.3 The clamp binds what is held, and an overflowing bound drops out (R-A3, R-A5)

**Go clamps `register`'s grant and not `configure`'s entry**, reading rule 4's *"a token it mints"*. Confirmed, by
§10.2: the clamp binds what is held. Rule 4 gains, after the sentence on the clamp:

> The clamp binds what is held: a token, and a handler's grant. A policy entry is not held (above). It is bounded by
> its `expires_at` (rule 2), and each token minted from it is clamped at its own mint (§4.4). A `created_at +
> max_delegation_ttl` that is not representable is a term of §5.6's minimum, and drops out (§5.6 rule 3), as `request`
> step 4's terms do.

### §10.4 A chain that denies yields depth 0 at a handshake (R-A1, A-64-1 (3), SA-PY-167)

**The case DRAFT 1 left open:** a handshake mints under an entry whose `minted_under` chain denies a child. It is
reachable only for an entry with empty `grants`, which rule 4 does not refuse at `configure` (N-e). The handshake is
not a mint at a caller's request (X presented nothing), so it cannot refuse: the floor still rides in its token. All
three kernels carry `max_delegation_depth: 0`. **Ruled: that is the rule, and it is monotone.** A chain with no hops
left gives depth 0. A chain that denies outright is stricter, so what it yields cannot be more delegable than that.

§4.4's added paragraph gains, after *"The floor rides in the same token and is restricted with it."*:

> Where `mint_caveats` denies for that chain (reachable only for an entry whose `grants` is empty, which rule 4 does
> not refuse at `configure`), the token carries `max_delegation_depth: 0`: a chain with no hops left gives 0, and one
> that denies outright cannot yield more.

**`register` with an empty grant scope under a denying chain** stores a grant that carries nothing. That follows from
§4 and needs no text: the grant carries no caveats of its own, and an empty grant mints nothing (rule 1).

### §10.5 Who asked decides where a mint stands (R-A6, A-64-1 (4))

**Go's open question:** where a token an extension mints at a caller's request sits relative to the caller's chain,
when it is minted under the extension handler's grant. Go's reading made it a child of that grant. **Ruled: it is a
root minted at the caller's request, so it stands where `request`'s token stands, a child of the caller's presented
leaf.** The handler's grant bounds it as §6.8 bounds every access the handler makes; it is not the mint's parent for
rule 4. A handler's grant positions only what the handler mints on its own behalf (§10.2).

Rule 4 gains, after §10.2's paragraph:

> **Who asked decides where a mint stands.** A mint at a caller's request stands as a child of the caller's presented
> leaf, whichever handler makes it: `request`'s token, and an authority an extension's handler mints because a caller
> asked. The handler's own grant bounds such a mint as every access the handler makes is bounded (§6.8); it does not
> position it.

**Under a `max_delegation_ttl`, what is minted lives within it** binds every holder's authority an extension mints at
a caller's request (rust's A-64-1 (4); go and py do not apply it to one such mint today, §10.7). Where an extension
reuses a held authority instead of minting again, *the same terms* are the terms the caller sets (grants, grantee,
link); an authority still within its own clamped bound is reused, never re-clamped. That is the extension's wording to
state, and it does not move this rule.

### §10.6 Rows

| row | input | expected | control |
|---|---|---|---|
| **CAVEAT-MINT-7** (new; §10.4) | CAVEAT-MINT-6's control: the leaf carrying `{no_delegation: true}`, and `configure` for X with `grants: []` (`200`); then X completes a handshake | X's token carries `max_delegation_depth: 0` and the floor's grants | X's handshake with no entry for X: no `delegation_caveats` |
| **CAVEAT-MINT-8** (new; §10.3) | the leaf carrying `{max_delegation_ttl: 60000}` and expiring a day after; ① `register` of a handler whose grant scope the leaf covers; ② `configure` for X, then X completes a handshake | ① the stored grant's `expires_at` ≤ its `created_at + 60000`. ② the entry's `expires_at` is not clamped to 60000; X's token's `expires_at` ≤ its own `created_at + 60000` | the leaf without caveats: neither is clamped |

**Satisfaction mode:** CAVEAT-MINT-7 on the wire, as CAVEAT-MINT-6. CAVEAT-MINT-8 ① on the wire where the check can
read the stored grant (§6.2 `register` stores it in the peer's tree), otherwise in process.

**What the rows already show (§9 item 1).** Py measured both off-by-one candidates against its CAVEAT-MINT rows:
`D_j − j` and `D_j − (j + 2)` each turn twelve rows red, in process and on the wire. That shows the rows
discriminate. Which formula is right is still formalization's to model (§9 item 1); an implementation agreeing with
the draft is not that evidence.

### §10.7 What moves, per kernel, and the fold condition

Read in the three packets named in §10; the source is re-read at the fold.

| kernel | moves |
|---|---|
| go | the ttl clamp at an extension's mint for a holder (§10.5; go's IDENTITY controller caps); a mint at a caller's request made by an extension handler stands under the caller's leaf (§10.5; go's ROLE-derived caps, not built); rule 4 at a result delivery token minted at a caller's request (not built at go) |
| py | the ttl clamp, as go |
| rust | nothing from §10 |
| all | nothing for §10.2, §10.3's `configure`, or §10.4: all three already do it |

**Fold condition**, unchanged in kind: formalization has modeled §9 item 1; two implementations have built N1 and §10;
§6's rows and §10.6's agree at them.

### §10.8 Review — the seven questions, for the delta

1. **Rules added and removed.** Added: *a hop is a holder*; *who asked decides where a mint stands*; depth 0 under a
   denying chain. Restated: §2 item 6 (to §4's shape); the clamp's reach. Removed: nothing.
2. **Remove-one.** Without *a hop is a holder*, the two positions read as an inconsistency to fix, and fixing either
   moves a token one hop. Without *who asked decides*, an extension's mint at a caller's request escapes the caller's
   caveats by standing under the handler's uncaveated grant. Without depth 0, a denying chain's handshake token is
   freely delegable, more than an exhausted one.
3. **Derivation.** §2 items 3 and 4 (the depth a child sits at), applied to who holds each authority.
4. **Defect first.** Each change answers a reading a kernel built (§10's heading).
5. **The ledger.** `[MUST]`: none added; three sentences inside rule 4 and §4.4's paragraph. Rows +2.
6. **Reduction verdict.** Merge: the asymmetry and the extension mint become one rule's two cases.
7. **Band and regime.** Band A, authority.

## §11 Amendment 2 — 2026-12-10: five readings from building §10, ruled

Origin: go `-10-b` §3 item 2 (arch B-513 ②), from building §10. Each is ruled once against §4 and §10. **§10 stands;
§11 adds one sentence to rule 4 and one row.**

| | go's reading | ruling | moves |
|---|---|---|---|
| **(a)** IDENTITY reuses a held controller cap | *"still within its own clamped bound"* (§10.5) means: unmarked, unexpired, and `expires_at` **equal to** the clamp computed at its own `created_at`. Without the equality, a renewed certificate would keep a shorter-lived cap | **Confirmed.** The bound's terms are among *"the same terms"* §10.5 requires for reuse: a cap whose `expires_at` is not what the clamp gives at its own `created_at` was minted under other terms. §10.5 leaves the wording to the extension, and `EXTENSION-IDENTITY` owes it (arch B-516) | nothing |
| **(b)** ROLE `re-derive` under a presented chain that denies | refused `403 capability_denied` up front; §5.5's skip-and-continue covers per-assignee RL2 failures, and this denial comes from the request | **Confirmed.** It is §4's rule: *"Where it denies, the mint is refused 403 capability_denied, before rule 1."* | nothing |
| **(c)** ROLE `define`'s cascade under a presented chain that denies | the cascade skips every assignee, who keep `T_old` | **Not so. `define` refuses `403 capability_denied` before its first write, as (b) does.** A denial read from the presented chain does not depend on the assignee: every child of the presented leaf sits at the same depth. So it is the request's denial, as in (b), and §4 refuses it before rule 1. Skip-and-continue (`EXTENSION-ROLE` §5.5) is for a failure that is one assignee's, such as a peer-specific template. Read the other way, `define` writes a definition that no token carries, and every assignee keeps `T_old` indefinitely. `EXTENSION-ROLE` says that must not happen: *"Existing tokens are NOT silently left valid"* (§8.2). Py read (c) as go did (py `-10-a` §4 item 2). Two kernels agreeing on a reading does not make it right, and the two sentences above decide it | **go, py** |
| **(d)** ROLE `re-derive`'s new token | stands under the re-deriver's leaf, because the assigner's chain is not available later | **Confirmed, and it is not a gap.** §10.5: *who asked decides where a mint stands*. The re-deriver asked. The assigner's chain would be the wrong one even if it were kept | nothing |
| **(e)** CONTINUATION's result `deliver_token` minted at an advance | rule 4 reads the `dispatch_capability` as the caller's, since the installer's presented capability is not kept, so the token stands one hop deeper than a child of the installer's leaf | **Confirmed.** At an advance, the caller capability **is** the `dispatch_capability` (`EXTENSION-CONTINUATION` §3.6b), and it is attenuated from the installer's authority (§3.2). §10.2 applies: the continuation handler holds it and exercises it, so it is a hop. The mint stands below it, one hop deeper and so no less restricted. `EXTENSION-CONTINUATION` §3.6a's *"attenuated from the installer's presented capability"* is true at `install` and should say what it reads at an advance (arch B-516) | nothing |

### §11.1 Proposed text

Rule 4, after §4's *"Where it denies, the mint is refused **403 `capability_denied`**, before rule 1."*, add:

> A denial read from the presented chain is the request's: it does not depend on what is minted to whom, since every
> child of the presented leaf stands at one depth. An operation any of whose mints it would deny is refused before
> its first write, a cascade's mints included. An extension's per-target skip covers only a failure that is one
> target's.

### §11.2 Row

| row | input | expected | control |
|---|---|---|---|
| **CAVEAT-MINT-9** (new; (c)) | a role with one assignee; then `system/role:define` of that role, changing its grants, presenting a leaf that carries `{no_delegation: true}` and covers the new grants | **`403 capability_denied`**; the definition is unchanged and the assignee's token is the one it held | the same `define` presenting the leaf without caveats → `200`, and the assignee holds a token of the new grants |

**Satisfaction mode:** on the wire at a peer that installs `EXTENSION-ROLE`; not applicable elsewhere, with the
extension named.

**Fold condition:** §10.7's, with CAVEAT-MINT-9 among the rows that agree.

## §12 Amendment 3 — 2026-12-10: rule 4's clamp does not exempt a mint from rule 2

Origin: an implementation's reading from building §10 (SA-PY-172): with a presented chain carrying
`max_delegation_ttl: 0`, rule 4's clamp gives `expires_at == created_at`, and rule 4 says *"and does not refuse"*.
**§10 and §11 stand. §12 strikes one clause of this proposal's own text and adds one row.**

**Landed:** §6.2 *Mints at a caller's request* rule 2, read whole, decides it: *"A mint whose `expires_at` would not be
later than its `created_at` (the mint time) is refused, **403 `capability_expired`**; a peer never stores a grant that
is already empty."* The conflict is in this draft. Its rule 4 says the clamp *"does not refuse"*, which reads as an
exemption from landed rule 2. Nothing in the landed text needs to change.

**Ruled.** Rule 4's clamp is not itself a refusal: the peer sets the lifetime, and the caller does not. Rule 2 then
reads the lifetime the peer set, as it reads any other, and a mint at a caller's request left with none is refused
**403 `capability_expired`** before the operation's first write (§11.1). That is landed rule 2, applied to a lifetime
rule 4 produced. **The handshake is not a mint at a caller's request and does not refuse** (§10.4). Its token is
minted with `expires_at == created_at`, as an entry's `ttl_ms: 0` already gives it (§5.6 `MIN_DEFINED`: *"`0` is a
defined value: it yields `expires_at = created_at`"*). So a configurer whose chain carries `max_delegation_ttl: 0` can
do to a subject's handshake token only what writing `ttl_ms: 0` already does.

**Proposed text.** In §4's rule 4, *"The peer clamps it, as rule 2 does, and does not refuse."* becomes *"The peer
clamps it, as rule 2 does."*

| row | input | expected | control |
|---|---|---|---|
| **CAVEAT-MINT-10** (new) | `system/capability:request` for grants the presented leaf covers, presenting a leaf that carries `{max_delegation_ttl: 0}` | **`403 capability_expired`**; no token is minted | the same `request` presenting a leaf carrying `{max_delegation_ttl: 60000}` → `200`, and the token's `expires_at` ≤ its `created_at + 60000` |

**Satisfaction mode:** on the wire at every core peer. An extension's mint at a caller's request (a role-derived
token, a controller capability) is the same landed rule at another site, and is driven by that extension's check set.

**What moves.** A kernel that mints the empty token at a caller's request moves to rule 2's refusal. As read on
2026-12-10, `register` already refuses at all three kernels, and two extension mints (IDENTITY's controller capability,
ROLE `assign`) mint the empty token at all three. Core `request` with this input was not measured.

**Not here.** The reading's companion (a child that ROLE `delegate` issues to another holder) has only extension
instances, so the rule that answers it belongs to `EXTENSION-ROLE`, not to this proposal.

**Fold condition:** §10.7's, with CAVEAT-MINT-10 among the rows that agree.

## §13 Amendment 4 — 2026-12-20: the model holds, a row that separates both off-by-ones, and the depth is computed after the test

Origin: formalization's model of §9 item 1 (`tla/MintDepth.tla`, and `lean/lemmas/MintDepth.lean` for any chain
length). **§9 item 1 is answered: `D_j − (j + 1)` is exact.** Both off-by-one candidates fail, `D_j − j` unsound and
`D_j − (j + 2)` incomplete, and §10's hop rule, the empty-mint exemption and §10.4's depth 0 hold with it. Two small
changes follow from the model. **§10, §11 and §12 stand.**

**Landed:** §5.7 `check_delegation_caveats` tests each link against its child and computes no depth to carry, and
§6.2's three landed rules read no caveat at a mint (FM-09a-3, the defect this draft fixes). `mint_caveats` and §6's
rows are this draft's own text, so landed core decides neither change. Both are amendments to the draft.

### 13.1 CAVEAT-MINT-5b: a row that no saturating subtraction can pass

CAVEAT-MINT-5 expects `0`, and `0` is where an unsigned subtraction that saturates lands. Under `D_j − (j + 2)` its
term is `2 − 3`, and a kernel that clamps that to `0` passes the row with the wrong formula. CAVEAT-MINT-3 still
catches that candidate, but §6 names -5 as one of the two rows that discriminate, and for this candidate it does not.

| row | input | expected | control |
|---|---|---|---|
| **CAVEAT-MINT-5b** (new, beside -5) | as CAVEAT-MINT-5, the link two hops above the mint carrying `{max_delegation_depth: 3}` | `200`; the token carries `max_delegation_depth: 1` (3 − 2) | as CAVEAT-MINT-5: that link carrying `{max_delegation_depth: 1}` → the mint is `403 capability_denied` |

`D_j − j` gives 2 and `D_j − (j + 2)` gives 0, so the row separates all three with no floor in the way. CAVEAT-MINT-5
stays, and its control is the refusal. **§6's last sentence becomes:** *"CAVEAT-MINT-3 and CAVEAT-MINT-5b are where an
off-by-one in the depth arithmetic shows."*

### 13.2 `mint_caveats` tests before it subtracts

§4's first loop computes every link's `max_delegation_depth − (j + 1)` before the second loop denies. The model shows
that a term is negative exactly when its link denies, so no negative value is ever carried. But the subtraction still
runs, and in unsigned arithmetic it wraps or traps before the denial is reached. **From first principles, the value is
needed only for an admitted mint**, so it is computed only for one. That needs no signed arithmetic and loses nothing.

**Proposed text.** §4's `mint_caveats` is replaced by:

```
mint_caveats(chain, created_at):
  ; chain: the presented capability's, [leaf, ..., root] (§5.5); for stored
  ; authority, the authority followed by the chain its minted_under names.
  ; Returns DENY, or what the minted authority carries. The caller does not
  ; refuse a mint whose grants are empty (§6.2 rule 4).
  ttl = null
  for j in 0 .. len(chain) - 1:
    c = chain[j].data.delegation_caveats ; a value not understood denies below
    if c is a map and c.max_delegation_ttl is a primitive/uint:
      ttl = MIN_DEFINED(ttl, c.max_delegation_ttl)
  child = {created_at: created_at,
           expires_at: created_at + ttl if ttl is not null else null}
           ; the ttl bound alone: the mint's own expires_at is no later (§6.2)
  for j in 0 .. len(chain) - 1:
    if not check_delegation_caveats(chain[j], child, j):
      return DENY                        ; 403 capability_denied
  ; Admitted: at every link, j + 1 <= max_delegation_depth where it is
  ; present, so no term below is negative.
  depth = null
  for j in 0 .. len(chain) - 1:
    c = chain[j].data.delegation_caveats
    if c is a map and c.max_delegation_depth is a primitive/uint:
      depth = MIN_DEFINED(depth, c.max_delegation_depth - (j + 1))
  return {ttl: ttl,                      ; clamps the lifetime; not carried
          caveats: {max_delegation_depth: depth} if depth is not null else absent}
```

### 13.3 §9 item 2, read

Formalization reads the property row (*"a capability's delegation caveats bind everything derived from it"*) as
carried by two models together for depth and `no_delegation`, and not for `max_delegation_ttl`, whose mint half is not
modeled. **It stays not proposed here.** If it is written, it names depth and `no_delegation` only.

**What moves.** 13.1 adds a row, and a kernel with the right formula passes it. 13.2 is wording. A kernel that tests
first, or subtracts in signed arithmetic, already behaves this way, and the observable behaviour is unchanged.

**Fold condition:** §10.7's, re-read at the fold, with CAVEAT-MINT-5b, -9 and -10 among the rows that agree.
Formalization's half is met.

## §14 Amendment 5 — 2026-12-21: a chain that denies carries depth 0 at every caller that does not refuse, and `mint_caveats` says so once

Origin: an implementation's reading from building §13 (G-20i-1). `system/role` `assign` and `reassign` do not refuse a
mint whose derived grants are empty (rule 4's exemption, N-e), and one kernel minted into that token the partial depth
its first loop had computed before the denial. A token with empty grants authorizes nothing, so this shows only in the
token's bytes, and no row drives it.

**Landed:** nothing. `mint_caveats`, §10.4 and rule 4's exemption are this draft's own text, so landed core does not
decide what a denial carries.

**Ruled: §10.4's rule is not the handshake's alone.** §10.4 says a chain that denies outright cannot yield more than one
with no hops left. That is a property of the chain, not of the caller, so it holds wherever a mint is not refused: the
handshake (§10.4) and a mint at a caller's request whose `grants` is empty.

**The change, stated once.** §13.2's `mint_caveats` returns `DENY` and leaves each caller to know what a denial carries.
It now returns `{denied, ttl, caveats}`, and a denial carries `max_delegation_depth: 0` and the ttl bound. A caller that
refuses refuses on `denied`; a caller that does not takes the caveats and clamps by the ttl as it would for an admitted
mint, so a denying chain can never yield a longer life or more hops than an admitted one. §10.4's sentence at §4.4 and
rule 4's empty-grants sentence each point at it. `register`'s pseudocode reads `carried.denied`.

**Two corrections to the function's text, found folding it:**
- Its header comment said that for stored authority the chain is *"the authority followed by the chain its
  `minted_under` names"*. That is a handler's grant only. §10.2 put a token minted under a policy entry in the entry's
  place, so the comment now defers to rule 4, which says which chain each reads.
- DRAFT 1's §4.4 paragraph said *"with the entry as its child"*. §10.2 replaced it with *"with the token in the child's
  place"*, and the fold carries §10.2's.

**Rows.** None added: the value is visible only in a token that authorizes nothing. CAVEAT-MINT-7 drives the handshake
case.

## §15 Fold record — 2026-12-21, at `ENTITY-CORE-PROTOCOL` 0.8.4.18

- **Folded:** N1 as §4 states it, read through §10–§14: §6.2 *Mints at a caller's request* rule 4 (with §10.2's *a hop
  is a holder*, §10.3's clamp, §10.5's *who asked decides*, §11.1's request-level denial, §12's struck clause and §14's
  depth 0), *by rules 1–4*, `configure` *obeys 1–4*; `request` step 2a and step 4's fourth term; `configure`'s *Order*;
  the handlers handler's write authorization; `register`'s pseudocode and the grant issuance contract; the capability
  handler's `403 capability_denied` bullet; §4.4's paragraph with §10.4's sentence; §5.7's paragraph and `mint_caveats`
  (§13.2 as §14 amends it); the §5.2a row. `CHANGELOG.md` carries the entry.
- **Step 2a** is a sub-step of step 2, so that `request`'s step numbers, which other text cites, do not move. It defers
  to rule 4 (*"where rule 4 refuses"*) rather than restating it, so the empty-grants exemption is read in one place.
- **Not folded:** §9 item 2 (the property row), not proposed here (§13.3).
- **The fold condition** (§10.7, §11, §12, §13): formalization's half met (§13); the rows CAVEAT-MINT-1 to -10 and -5b
  P at go, rust and py on one `check_set_digest`, `sha256:cc1558c790c301412d837fbfca7e43afdf8266f44eab9ff1d1778d08befe1251`,
  36 checks, 0 W, 0 F, 0 S, with ROLE Am. 3's `ROLE-CHAIN-DENY-1` in the same set.
- **Counterparty:** as the header says.


## Cell disclosure

**Read from:** `entity-core-keystone` `113d699f` `2026-12-20` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's 138 cells are the relations of `check_permission` (42), `check_path_permission` (32) and
`scope_subset` (64) over the four scope dimensions, and no cell names a delegation caveat. N1 adds `check_delegation_caveats`
at a mint, before rule 1's `scope_subset`, and changes no scope relation: rule 1's subset check reads what it read. Its
answers are driven by CAVEAT-MINT-1 to -10 and -5b, which are outside the table.
