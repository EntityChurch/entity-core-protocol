# PROPOSAL — post-0.8.3.33 -H: a peer signs a root only on a root's authority, and what a delegate causes is a chain

**Status:** DRAFT 7 — 2026-11-25. **Held: not for build before the next release, and worked with the identity and role redesign after it.** It folds when two implementations have built it and the rows
in §9 drive at them. DRAFT 7 carries the ruling of 2026-11-16 (`entity-system-architecture`
`RULING-2026-11-16-g-h4-and-h8-are-kept-a-peer-signed-mint-for-a-caller-escapes-the-caller-s-delegation-caveats-and-a-delegator-revokes-what-it-signed`):
**H4 and H8 are kept, H3 removes rule 3, and H8's MAY widens to a dead parent.** It rebases every edit from 0.8.3.33
onto 0.8.3.38. That adds the three homes 0.8.3.34 gave rule 3 (H3), the record 0.8.3.34 gave `request`'s token (H1),
and the skew window H8's MAY must wait out (H8). It also takes the analysis
`ANALYSIS-2026-11-16-e-how-authority-moves-the-pieces-the-four-roads-what-a-carried-bundle-can-do-and-where-the-text-is-wrong`
W3–W5 as H10–H12. H2 stays withdrawn (DRAFT 6). §12 has the history; §0.4 says what moved.

> **Amendment 1 to DRAFT 7 (2026-11-25), read before building H9.** H9 has two extension homes §6 did not name:
> `EXTENSION-CONTINUATION` §4.2 (iii)'s sentence *"Granting to the installer (the self-wielded form) is wrong whenever
> the installer identity is not the host peer's identity"*, and §8.1's restatement of it. **Both are scoped to a remote
> target, and the fold says so.** (iii) is already conditioned on a target that *"resolves to a remote peer B's
> handler"*, and §8.1 heads it *"Cross-peer / remote-target dispatch"*. Read alone, the sentence generalizes to a local
> target, where landed §6.8 row 1 and CONTINUATION §3.6b make the `dispatch_capability` the armer's standing
> capability. **For a local target the armer's own token is admitted, today and under H9.** For a remote target the
> grantee is the host peer, because the target checks `grantee == author` (§5.2). **H9's refusal (a leaf granted to
> anyone else, `403 capability_denied`, at arming) is decided by the leaf's grantee and granter alone, so it runs at
> every target, `target_extract` included.** The use-time check re-verifies the chain, its validity and its
> revocation; it does not re-derive H9's cases and does not refuse a leaf for naming its armer. §6's CONTINUATION row is
> corrected to match. Also measured for H8: no reference kernel drops a revocation marker today, on any path, so H8's
> MAY is new permission and not a description of practice.
**Tier:** core.
**Requirement:** revoking a capability ends everything whose authority came from it. The core already says so,
as DC-6 (*"every durable write names the authority that caused it, and lives no longer than that authority"*)
and DC-16 (*"revocation has one mechanism: a marker on a content hash, read at every link"*). The 0.8.3.33 text
breaks both wherever a core operation has the peer's key sign a capability because a delegate asked. It does so because the chain model it already has is unfinished in two places (§0.2). This proposal finishes
the chain and removes what was built in its place.
**Origin:** keystone `ROUTING-2026-11-13-b-entity-system-architecture-entity-core-go-g-and-ff-1-are-driven-at-six-peers-a-revoked-source-leaves-a-live-root-and-configure-asks-the-necessity-question-next`
and `ROUTING-2026-11-13-a-entity-system-architecture-entity-core-go-g-holds-f-is-needed-and-misses-rotation-and-the-own-acts-door-ff-1-is-real-ff-2-is-a-choice`.
DRAFT 3 answered the falsification round; DRAFT 4 answers the scenario walk; DRAFT 6 answers DRAFT 4's review and the
operator's ruling on the store (§13).
**Layer:** core, §3.5, §3.6 (operation summary; `delegate-request` comment; `policy-entry` and `capability/token`
fields), §4.4 (the floor, *The two-trigger-point story*, the worked example, *A handshake mint's lifetime*), §5.1,
§5.2 (*The order*, step 3; the three slots), §5.2a, §5.5, §5.8, §6.2 (`request`, *Mints at a caller's request*,
`configure`, `register`, *Authorization on `revoke`*), §6.8 (row 1, dispatch-time grant validation items 1–2), §6.9a, §6.9a.0,
§9; `ENTITY-NATIVE-TYPE-SYSTEM` §9.12; the design contract's DC-20.
**Scenario set:** `entity-system-architecture` `docs/agents/AUTHORITY-SCENARIOS.md`, walked in §11.
**Supersedes:** `-E`, `-F`, `-G` (declined). From `-C`, E4a is withdrawn (§5), and E4(b) and E7 are superseded: E4(b)
restates rule 3, which H3 removes, and E7's write rule is the kind H2's withdrawal declined. `-C` DRAFT 3 follows this
draft.
**State:** removes one operation (`request`) and every rule that reads `minted_under`; keeps `minted_under` as the
name DC-6 requires. States two things the chain model already permits but the text never states (H7, H8). Closes one
open list (H4), and applies the landed grantee slot to a standing capability wielded at this peer (H9). **Adds no rule
about who may write which tree path.**
**Changes verification:** §5.2 step 3 loses its `minted_under` loop. `revoke` gains a second way to be authorized (H8).
**Rests on:** §5.5 linkage, §5.1 per-link revocation, §5.2 verification and the three slots, §6.8 rows 1 and 2.
No new mechanism.

**Term:** delegated administrator — a party holding a child of a durable root of this peer that covers granting; what it grants is children of that child, which die with it (§1)
**Term:** co-administrator — a party the owner granted write over `system/capability/policy/*`; what it writes stands until someone removes it (§1)
**Term:** durable root — a root of this peer issued without `ttl_ms`, which a delegated administrator is anchored on (§1)
**Term:** signs a child, sign a child — the grantee of a token signs a new token whose `parent` is it (§5.5 linkage); for a third party, H7
**Term:** landed text — the specification text at 0.8.3.38, against which every edit here is read
**Term:** token issued — a root the peer signs from a policy entry at connection setup or `renew` (§4.4); named because it, not the entry, is what a marker reaches
**Term:** armer — the author of the request that arms a standing capability for later use (§6.8 row 1, H9)
**Term:** owner client — the owner's or a co-administrator's own software, holding its own key (§6)
**Term:** scenario set — a file of named authority scenarios, each a step table ending in a revocation probe
**Term:** standing set — the authority scenario set named in the header, which every authority proposal walks
**Term:** scenario walk — this proposal's row-per-scenario verdicts against the standing set named in the header (§11)
**Term:** owner's decision — local configuration, or a write the owner's grants allow
**Term:** result token — `EXTENSION-CONTINUATION` §3.6a's result delivery token, which the servicing peer presents at the host's inbox

---

## §0.0 In plain terms

**What a capability is here.** A signed note: *"the holder of key K may do X on this peer."* The peer's own key signs
the first note in any chain (a **root**). Whoever holds a note may sign a narrower note for someone else (a **child**).
A child can never do more than its parent, and if any note in the chain is revoked, every note below it stops working.

**The tree is the tree.** Policy, grants, revocation markers and signatures live at ordinary paths
(`system/capability/*`, `system/signature/*`). A write there is allowed or refused by the grants on that path, exactly
as for any other path. If someone is given write over policy, that someone can add people or lock the owner out.
That is what was granted. Making such grants hard to get wrong is the job of tools — UIs, warnings, defaults, helpers —
and the guide companion says how (`entity-system-architecture`
`PROPOSAL-GUIDE-CAPABILITIES-WHO-SIGNS-WHAT-HOW-AUTHORITY-MOVES-AND-HOW-TO-HAND-IT-OUT`).

**What this proposal changes, in plain terms.**

- **H1:** remove `request`, the one core operation that has the peer's key sign a fresh root for whoever asks. The
  token it issues is stored nowhere, so nothing can revoke it early (CAP-4). A holder that wants a narrower token signs
  one itself (H7).
- **H3:** stop reading `minted_under` as authority. The field stays, as the landed record of what wrote an entry.
- **H4:** list the places the peer's key signs, so a reader can see every one.
- **H7:** say that a holder may sign a child for anyone. Verifiers already accept it.
- **H8:** say that presenting a token lets you revoke a child of it — so you can take back what you gave without a
  grant that revokes everything.
- **H9:** a capability stored for later use (a continuation's, an installation's) must name its user as grantee, as a
  presented one already must.
- **H10–H12, wording:** *bearer* gets one sense; §6.8 defines the words it already uses (*principal*, *armed*,
  *standing capability*, *presented*, *stored authority*); and the core states the one-token-per-request rule, which
  only ROLE says today.

**Lending onward from a remote device (S9, S11).** Any holder delegates with its own key, remotely, with no peer
involved. The core has no wire operation that makes **the peer's key** sign a child of something the peer holds. Local
configuration does it; an implementation's tooling can too. The usual pattern needs it once: the peer delegates to
the owner's own device, which lends onward from then on. Operational, not a security matter.

## §0 The model

### §0.1 There is one mechanism

A capability is a signed statement: *granter lets grantee do X*. Every token is one of two kinds.

- **A child** (`parent` set). Its granter is its parent's grantee, who signs it (§5.5 linkage), and it grants at
  most what its parent grants. The verifier walks it back to a root, and at every link it reads scope (§5.6),
  expiry (§5.6), delegation caveats (§5.7) and the revocation marker (§5.1). A marker on any link, at the peer that
  roots the chain, ends that link and everything under it at its next presentation there.
- **A root** (`parent: null`). It is signed by the peer whose resources it covers, or by K of N signers that include
  that peer (§3.6 M3). A peer honours only roots it signed (§5.5 *Root trust*; DC-18). **A root's authority is the
  decision that caused the peer to sign it.**

**The invariant (I).** *A peer's key signs a capability — a root or a child — only on its owner's decision or on its
own behalf. What a principal causes is signed by that
principal, and is carried by a chain.*

(I) is stated over every signature, not only roots. The peer holds tokens whose grantee is itself — the `self` owner
capability (§6.9a.0), every handler grant (§6.2 `register`), and every token another peer issued to it. §5.5 lets a
grantee sign a child of what it holds. A child of any of them, signed because a principal asked, answers only to a
token the peer holds, so a marker on the principal's token does not reach it (P-H-3, F4).

**What (I) buys.** If (I) holds, everything whose authority came from a token T is a descendant of T, and
`is_revoked` reads every link (§5.1), so a marker on T ends every descendant at the peer that roots the chain. Where
(I) fails, some object is derived from T without being T's descendant. **That object is the counterexample. §2 lists
every site in 0.8.3.33 that produces one.**

**What (I) does not cost.** No global log, no consensus, no history beyond the chain the token already carries.
Markers are local to the peer that roots the chain (load-bearing invariant 3). Verifying costs one signature check and
one marker read per link, and depth is bounded (§4.10).

### §0.2 Why the defect kept coming back: the chain model is unfinished in the text

Two things a chain needs are not stated as general rules in 0.8.3.33:

- **A holder giving authority to someone else.** A child for a third party verifies today, because §5.5 linkage
  requires only `parent.grantee == child.granter`. It is driven: admitted for the third party, and ended by a marker on
  its parent, at six peers (§13). The core never says so in general, and the `delegate-request` comment says
  third-party delegation *"is deferred"*.
- **A delegator taking it back.** `revoke` is authorized only by a grant over the marker path. A marker path is
  `revocations/{hex(target)}`, and a hash says nothing about its chain, so no grant can say *"what I gave"*. A
  delegated administrator who must revoke one member at a time needs `revocations/*`, which is authority to revoke
  everything at the peer, the owner capability included (F5).

Every time a design needed one of these, the chain road looked closed, so the design had the peer sign instead:
`request`, then the `minted_under` rules, then the `mint` drafts, the ROLE-derived root and IDENTITY's controller
capability. **H7 and H8 state both rules.** Neither adds a mechanism.

### §0.3 Where the core's rules end

The core states how capabilities are signed, verified and revoked. **It does not police how an owner runs their tree.**
Writes under `system/capability/*` and `system/signature/*` are gated by grants, like every path. An owner who hands out
a careless grant has made a configuration choice; the core makes the choice visible (§1) and does not forbid it. **A
misconfiguration is not an attack on the system** (G-H-3). An extension is handlers installed on a peer; its handlers
do what their grants allow, on these paths as on any other.

### §0.4 What moved between 0.8.3.33 and 0.8.3.38, and what it does to this draft

Read at `entity-core-protocol` `4c87f26` (0.8.3.38), by subject: *mint*, *minted_under*, *request*, *record*, *marker*,
*bearer*, *armed*, *principal*.

| fold | what it does here |
|---|---|
| **0.8.3.34** (issuance records) | **Three new homes of rule 3** (H3). §5.1 exempts from the record *"a grant minted at a caller's request … because it is refused when presented (§6.2 rule 3)"*. Under H3 such a grant is honored as a parent like any handler grant (H5, H7), so the exemption would have every own-behalf child of a caller-registered handler's grant refused at root trust, and H4 makes the subscription and result tokens exactly such children. **CAP-4 gained a sentence about `request`'s token** (H1) |
| 0.8.3.35 (a named hash is authority to nothing) | consistent with H8: T's bytes are supplied in `included`, so the caller supplied what it names |
| 0.8.3.36 (`patterns_overlap`) | nothing here |
| **0.8.3.37** (a target-minted credential) | §11 S5: what `T` covers is now the target's to decide on arrival; the sender no longer reads `T`'s dimensions |
| **0.8.3.38** (a replaced handshake token is revoked) | every replacement writes a marker, so H8's drop rule now bounds a steady stream of markers. A handshake token issued without `ttl_ms` has no `expires_at`, and its marker stays (§5); CAP-4's *"SHOULD set `ttl_ms`"* is the bound |

**No fold since 0.8.3.33 adds a site where the peer's key signs.** §2's census stands; 0.8.3.34 gives each listed root a
record, and H3 makes that every root.

## §1 Choosing a root, deliberately

(I) does not forbid giving someone authority that outlives the person who arranged it. It requires that choice to
be **the owner's, and visible**. An owner who wants an administrator chooses one of two:

- **A delegated administrator.** It holds a child, signed on the owner's decision, of a **durable** root of this peer:
  a detached-signature owner capability (§6.9a.0 shape 1), the token issued from the `self` entry, or an administrator key's
  root issued without `ttl_ms`. The owner's own act signs it (H4). It admits people by signing children for their keys
  (H7) and revokes each one by presenting its own token (H8). Revoke the administrator and everything it granted dies
  with it. It cannot name an unknown key: a `default` entry, or an entry for a peer not yet seen, cannot be written as a
  chain, because a child needs a grantee. The chain-native form of an invitation is two steps: the invitee sends its
  key, and the administrator signs a child (A-H-3). **A tree-as-trust-root owner capability (§6.9a.0 shape 2) is not a
  token and cannot be a parent**; nor should the anchor be a token issued with `ttl_ms`, whose children die at every
  renewal.
- **A co-administrator.** The owner grants the administrator write over `system/capability/policy/*` — a client's
  policy entry, a handler's grant, any grant that covers it. It writes as the owner would, and what it writes remains until an administrator removes it. Landed §6.2
  already says *"Grant it as you would grant administration"*. **Revoking a co-administrator is a policy edit, not a
  marker:** a marker on its issued token is undone at its next connection setup, which issues again from the same
  entry.

## §2 Every site in 0.8.3.33 where a peer signs authority, and what caused it

Region searched (DRAFT 2): `specs/ENTITY-CORE-PROTOCOL.md` and `specs/ENTITY-NATIVE-TYPE-SYSTEM.md` at
`entity-core-protocol` `30188c6`, re-read at `4c87f26` for DRAFT 7 (§0.4); arch `specs/` for `parent: null`, `granter = local`, *mints*, `minted_under`.
DRAFT 3 added †; DRAFT 4 adds ‡ (from the scenario walk).

| site | what is signed | caused by | (I) |
|---|---|---|---|
| §6.9a bootstrap, both §6.9a.0 shapes | owner capability, seed policy | the owner | holds |
| §4.4 connection setup, `renew`; SIGNALING §6.5 reciprocal grant | a root, from the matched policy entry | whoever wrote that entry | **holds iff the entry's writer held a root** (V2) |
| §3.6 M3 multi-signature root | a K-of-N root | its signers, this peer among them | † the core states no cause for this peer's co-signature (P-H-5). H4 states one |
| `delegate`; a holder's client-built child (§5.5) | a child | the parent | holds |
| **V1. `request` with no policy entry** | a root bounded by L alone | **L** | **fails** (F239) |
| **V2. a write to `policy/*` under a delegated L**, by `configure` or raw `tree:put` | a policy entry; then roots from it | **L** | **fails** (FF-1; raw `put` can exceed L) |
| **V3. `register` under a delegated L** | a handler grant, manifest and code | **L** | **fails** (FF-2, F250, K-H-2: the code outlives L) |
| **V4. removing a marker under a delegated L** | the end of a revocation | **L** | **fails** |
| † **V5. a store write by a handler under its own grant, for a principal** | a policy entry, grant or marker removal | the principal | **fails.** Every handler grant is a root, so a guard reading the presented capability sees a root (K-H-1) |
| † **V6. a child of a peer-held token, signed while serving a principal** | a child of a handler grant, of `self`, or of a token another peer issued here | the principal | **fails** (P-H-3, F4) |
| ‡ **V7. a marker on a root this peer signed, or a write to that root's signature, under a delegated L or a handler grant** | the end of the owner's own authority | **L**, or whatever reaches the handler | **fails: lockout.** Marker creation was outside DRAFT 3's guard, and the signature path was never inside one (SC-2, N3) |
| the peer's own handler grants (§6.2, §6.9a.4) | a handler grant | the owner | holds |
| *"a token an extension mints on the caller's behalf"* (§6.2) | a root | the caller's L | **fails.** V1, handed to every extension |
| ROLE 2.9 `role:assign`; IDENTITY 3.14 §6.0a phase 3 controller capability | a root | the assigner's or caller's L | **fails** |
| † SUBSCRIPTION §1.1, a peer's own subscription | a root for the publisher | the peer's own handler | holds in cause, but is a root outside H4; becomes a child of the subscribing handler's grant (H7) |
| ‡ CONTINUATION §3.6a result delivery token | a root for the servicing peer, over the host's own inbox | the continuation handler, at an installer's request | holds in cause; becomes a child of the continuation handler's grant, on its own behalf (H4) |
| ‡ NETWORK §6.5.6 `serve_scope` | a root the publisher uses as the read routes' effective capability | the owner's configuration | holds; named in H4's list |

## §3 Exposure today

Read from the 0.8.3.33 text; V1's mechanism and FF-1 were driven at six peers.

- **V1, V3, and V2 by `configure` do not escalate.** The issued authority is within L in scope and expiry. What is
  lost is early revocation, plus L's caveats.
- **V2 by raw `tree:put`, V4, V5 and V7 escalate or lock out**, for a party the owner gave a delegated capability that
  reaches `system/capability/*`, directly or through a handler whose grant covers it. Landed text already calls that
  administration, and it stays the owner's choice: DRAFT 6 adds no guard (§0.3).
- **Who is exposed:** an owner who delegates `request`, `configure`, `register`, any write under `system/capability/*` or
  `system/signature/`, or a call to a handler whose grant covers them, and later revokes early.

## §4 Edits

### H1 — remove `system/capability:request`

Removed: the operation; `system/capability/request` (`ENTITY-NATIVE-TYPE-SYSTEM` §9.12); the evaluation contract; CAP-5
step 4; *Subset-validation, not intersection*; *Never widens*; and `request` from every list of capability operations.
§6.2's *"all four operations"* becomes three. The policy-entry `ttl_ms` comment loses *"§6.2 request step 4"* and
*"on the `request` path"*. **And, named because they are the wire-visible part** (K-H-4; P-H-8):

- the §4.4 SHOULD floor's `system/capability:request` item, and §6.9a.0's `default` text that repeats it. **This changes
  the token in every authenticate response at every peer**, and every check that pins floor contents;
- §4.4 *The two-trigger-point story*, *Why handshake is `union` and runtime-request is `subset-validation`*, and the
  worked example ending in `request {grants: [...]}`: §4.4 then has one trigger point;
- §6.9a's closing *"Subsequent `capability:request` operations resolve via SUBSET"*;
- CAP-4's *"A token `request` mints is recorded (§5.1) and returned inline. `revoke` ends it, as does dropping its
  record (0.8.3.34)"*. 0.8.3.34 gave that token a record; it goes with the operation.

*Why:* `request` takes `{grants, ttl_ms}` and names no grantee, so it only ever re-issued a narrower token to the
caller: within a matched entry, a subset of what `renew` issues; with none, V1. The caller can sign the token it wants
as a child of what it holds (H7). No case needing `request` was found (R-H-3, A-H-3; §11 S4, S24).

### H2 — withdrawn (DRAFT 6)

DRAFTs 2–5 added a guard on the capability paths: who or what kind of authority could write them. **Withdrawn.** Those
paths are ordinary tree paths, gated by grants as landed. The three landed sentences DRAFT 4 rewrote (§6.2 *Writing
policy entries*, *Self-namespace authorization*, *Handlers handler — write authorization*) stay as landed.

### H3 — `minted_under` is attribution, and nothing reads it as authority

DC-6 requires every durable write to **name** the authority that caused it. For policy entries and handler grants,
`minted_under` is that name today, and the one record of which capability wrote an entry (N7). DRAFT 3 removed the
field; DRAFT 4 onward keeps it and removes every rule that reads it:

- **Kept:** the field on `policy-entry` (§3.6) and on the handler grant (§6.2 `register`), set as landed by `configure`
  and `register` to the hash of the presented capability. **No verification step reads it.** On an entry written by raw
  `tree:put` it is the writer's own claim. Whether an implementation keeps the named token's bytes, so the hash can be
  resolved later (S22), is its own choice (go `-14-a` G-H4-2: go's only retention is the rule removed below).
- **Removed:** *Mints at a caller's request* rule 3, and its *"stored authority, never a bearer credential"* sentence;
  §5.2 step 3's loop; §5.2 *The order*'s *"a presented link carrying `minted_under`"*; the §5.2a row; §4.4 *A handshake
  mint's lifetime*'s *"or whose `minted_under` is expired or revoked"*; the same clause in `configure`; `register`'s
  *Grant issuance contract* sentence and the paragraph after the five writes, which keeps only *"A handler with an
  `expression_path` always receives its grant"*; §9.1's restatement row.
- **Removed, the three homes 0.8.3.34 added (DRAFT 7):**
  - §5.1 *Issuance records*: *"The handler grants the peer mints on its own act (§6.8), with no `minted_under`, are
    roots of this kind; a grant minted at a caller's request is not, because it is refused when presented (§6.2
    rule 3)"* becomes **"Every handler grant is a root of this kind, whatever caused its `register`."** With rule 3
    gone, the grant a caller's `register` wrote is honored as a parent (H5, H7), so §5.1's first sentence already
    makes it a root the peer would honor, and it is recorded. Without the edit, every child H4 has a caller-registered
    handler sign on its own behalf would be refused at root trust.
  - §5.1: *"A stored entry carrying `minted_under` (§6.2) does not read its root's record."* Nothing reads it.
  - §5.1 *Across a restart*: *"and no stored entry carrying `minted_under` (§6.2)"*. Under H3 a marker on the writer's
    token does not end the entry it wrote (§1, co-administrator), so the entry is not authority a marker can end.

Rules 1 and 2 (scope and time) stay, for a root holder writing a record. **Cost falls:** no type changes shape, so no
hash-pinned descriptor moves for H3.

### H4 — §6.2: close the list of what the peer's key signs

Replace *"The peer's own acts — startup, local configuration, the handlers it registers itself — … are bounded by
what they declare"* with the following. Delete *"a token an extension mints on the caller's behalf"* at all three of
its homes, and the *"through its capability management logic"* clause in §5.5 *Root trust*.

> **The peer's key signs a capability at exactly these sites `[MUST]`.**
>
> - **Roots:** the owner capability and seed policy at bootstrap (§6.9a); a token that connection setup or `renew`
>   issues from a policy entry, in either direction (§4.4); a handler grant written at `register` (§6.2); a
>   root local configuration directs the peer to sign for its own serving (for example `EXTENSION-NETWORK`'s
>   `serve_scope`); and a multi-signature root this peer co-signs, only on the owner's decision (§3.6 M3).
> - **Children:** a child of any token whose grantee is this peer — the owner capability, a handler grant, or a token
>   another peer issued to it — signed either on the owner's decision (local configuration) for any grantee, or on a handler's
>   own behalf (§6.8 row 2) under that handler's own grant.
>
> **A capability the peer's key signs while serving a principal (§6.8 row 1) is non-conformant: what a principal
> causes, the principal signs (§5.5).** An extension's handler acts under its grant and under the capabilities presented
> or armed for it.

*Why the children are a closed list too:* S9 (a peer lending part of what another peer gave it) and S11 (a delegated
administrator) are the owner's decisions, and DRAFT 3's list had no site for either (SC-1, N4). Owner-decided children
and handler-own-behalf children are the two causes (I) allows; *serving a principal* is the one it forbids.

*No core operation has the peer sign such a child over the wire* (F259, G-H4-1). Landed `delegate` signs only for the
local peer, and its grantee is the caller. **That is a missing convenience, not a security limit.** Local configuration
does it, or an implementation's own tooling. The usual pattern needs it once: the peer delegates to the owner's own
device, which then lends onward with its own key (§0.0). A core `delegate` that names a grantee is an additive
proposal when two implementations need to interoperate on it.

**Conformance:** which row a signature served is not visible on the wire, as §6.8 already says of the same
distinction. The observable consequence is: after a marker on L, nothing a request under L caused verifies at L's root
peer. That is driven per operation and per extension (§11, §9). Code control of a handler is control of what its
own-behalf children say (§11 S16).

### H5 — §6.2 and §6.8: say what a handler grant proves

Delete §6.2's *"its grant is the only evidence that the code came through `register`"*. Restate §6.8 dispatch-time
grant validation item 1's rationale as: *"the grant is evidence that a handler was registered at this pattern, not
of what code runs there"* — the refusal it explains still prevents making a **new** pattern dispatchable without
`register` (P-H-7, K-H-3).

Item 2 gains: *"A cross-peer grant copy is a category error as a handler grant. A handler grant is still a parent like
any other in a chain presented back to this peer (H7)."* Landed text does not refuse such a chain; the sentence
prevents the misreading.

### H6 — design contract, DC-20

DC-20's list drops `request`.

### H7 — §5.5, new paragraph after linkage: a holder may grant to anyone

> **A holder may sign a child for any grantee, and a verifier `[MUST]` accept it.** Linkage requires
> `parent.grantee == child.granter`, and nothing else about the child's grantee. A child a holder signs for a third
> party verifies as any child does, provided it is within its parent (§5.6) and the parent's bytes and signature travel
> with it. A handler grant is a parent like any other, and its holder is this peer. This is how one party gives another
> authority it holds, and the only way, because the peer's key signs only at the sites H4 lists. The `delegate`
> operation stays self-attenuation at the local peer; that is a statement about the operation, not about what the chain
> admits.

**§5.8:** one general row, *"a holder-signed child for a third party (§5.5 H7)"*, carrying §5.2's three slots, §3.5
discoverability and chain inclusion. SUBSCRIPTION §1.2 and ROLE §5.6 become instances. The `delegate-request` comment
loses *"Third-party delegation … is deferred"*.

**Already true on the wire:** driven at six peers, five of one generated lineage, so consistent and not independent;
two more ground-up verifiers accept it from source (§13).

### H8 — §6.2 *Authorization on `revoke`*: presenting a token authorizes revoking its children

> **Presenting a token authorizes revoking its children `[MUST]`.** `revoke` of a target T is also authorized when
> the presented capability is T's parent: T's bytes and signature travel in `included`, `T.parent` is the presented
> capability's hash, T verifies as the presented capability's child (§5.5 linkage and signature), and the presented
> capability verifies at this peer (§5.2) to a root of this peer. **This
> satisfies the dispatch check on `revoke`'s resource** (`revocations/{hex(T)}`) whatever the presented capability's
> scope. The marker ends T and its descendants here, which is only authority the caller gave. A root has no parent, so
> this never reaches a root.

This keeps *"no carve-out, no granter-identity check"*: the decision is made on the token presented, as for every
operation. The grant-over-the-marker-path road stays as landed. Delete *"A delegator revokes at the root peer only if
the root peer's grant to it covers `revoke`; otherwise it bounds what it delegates by `expires_at`"*.

> **A marker is a write like any other `[MUST]`.** A peer MAY drop a marker once its target is dead by a rule that does
> not read that marker, and only where it holds the target's bytes: when `now` is past the target's `expires_at`
> plus `S`, or when the target's parent is revoked by a marker this peer holds or is past its own `expires_at` plus
> `S`. Where it does not hold the bytes, the marker stays.

*Why `plus S`* (DRAFT 7): §5.5's validity predicate admits a token until `end + S`. A marker dropped at `end` un-revokes
a token that still verifies for `S`. *Why the parent case is safe:* §5.2 checks validity and revocation at every link,
so a child whose parent is dead fails without its own marker. The parent's marker is itself dropped only under this
rule, so the chain stays dead.

*Resource limits on markers are implementation state, not a conformance row* (F262, K-H4-5). A peer should count
markers against the caller that wrote them (§4.10) and never refuse the owner's revocation for another caller's
markers. Which caller wrote a marker is not in the marker type, and **no type changes shape** for it: the core
legislates only what a counterparty observes.

*Failure prevented:* a delegated administrator cannot revoke one member without a grant that revokes everything
(§0.2), so it designs around the chain; and a dispatch check on the marker path would refuse H8 before the handler
runs (N2). Counting markers per caller keeps a delegate signing children offline and revoking them in bulk from
refusing the owner's own revocation (§11 S30); it is implementation state, as above.

*Why it is safe:* presenting T's parent proves the caller is the parent's grantee (§5.2 authorship), hence T's signer
(§5.5 linkage). A stolen parent cannot be presented. A self-named granter needs a parent whose grantee it is, and a
self-signed root fails root trust (A-H-8, F5).

**Today:** refused at every peer measured or read (§13). **New code at every seat.** The existing drive, with its
expectation flipped, is the conformance row.

### H9 — §6.8 row 1: a standing capability belongs to whoever armed it, or to this peer

> **A standing capability wielded at this peer belongs to its armer or to this peer `[MUST]`.** A capability armed for
> later use as a row-1 principal at this peer — an installation grant, a continuation's `dispatch_capability` — has a
> leaf grantee that is either the arming request's author, or this peer **in one of two cases only**: the leaf's
> granter is the armer, or the peer arms on a handler's own behalf (§6.8 row 2) and the leaf is that handler's own
> grant or a descendant of it. Its chain verifies as presented authority does (§5.2), checked when it is armed and each
> time it is used. Any other capability is refused at arming, **`403 capability_denied`**, persists nothing, and is
> never a principal. The install-time creator-authority check (§5.5,
> *in-chain granters*) is unchanged. A capability this peer presents to **another** peer is governed there, by §5.2's
> `grantee == author`, not by this rule.

*Failure prevented:* a handler arms a token it saw for someone else — a token issued to another party and carried in
`included`, a third party's child — and then acts on row 1 as that party's principal. When the peer itself arms, the
creator check passes trivially, because the peer is the granter of every root it signed, and this rule then requires
the leaf to name the peer. Under H7, third-party children are ordinary, so the gap widens (F7). **And the peer's
own owner capability names this peer too** (§6.9a.0), as does every handler grant: without the two cases, a handler
that can read the owner capability arms it and gains its whole serve bound with no principal behind it (F258). The
cases bind to the token, so they hold under either reading of who authored a sub-dispatch (G-H4-5).

*Rests on:* §5.2's three slots (*grantee = the wielder*). The armer is the wielder's principal, so its own token is
admitted (COMPUTE's `installation_grant`, a local caller-created continuation); so is a child it signed for this peer
(CONTINUATION §4.2 case 3). DRAFT 3's single-branch form refused both (N8).

### H10 — one sense of *bearer* (analysis W3)

§4.0 uses *bearer* for *possession is enough* and says no core value is one. §6.2 also uses it for *made to be
presented*. Keep §4.0's sense. **§6.2 *The consequence is largest at `configure`*:** *"mints a bearer token from it"*
becomes *"mints a token from it"*. Rule 3's *"never a bearer credential"* goes with H3. No other use in 0.8.3.38.

### H11 — §6.8: define the words row 1 uses (analysis W4)

After §6.8's table, add:

> **Terms.** A **principal** is the party whose authority an access exercises: the author of the request it serves, or
> the armer of a standing capability. A **standing capability** is one a principal **armed**: handed to a handler by a
> request, the **arming** request, verified then, and exercised at this peer later without the principal signing each
> access, such as an installation grant or a continuation's `dispatch_capability`. A **presented capability** is the
> one a request names in its `capability` field, verified by §5.2. **Stored authority** is what the peer records and
> reads at its own acts, a policy entry or a handler grant; no holder presents it as its own. A handler grant can still
> be the parent of a chain the handler signs (§5.5).

### H12 — §5.2: one token per request (analysis W5)

After §5.2's three slots, add:

> **One token per request.** A holder may hold several tokens at a peer. For each request it presents one that
> covers the request, and the verifier decides on that token's chain alone. No verifier unions a holder's
> tokens.

`EXTENSION-ROLE`'s *multi-role token presentation* becomes an instance (arch's companion).

## §5 Withdrawn and declined

- **`-E`, `-F`, `-G`:** declined (DRAFT 2).
- **`-C` E4a:** withdrawn. H7 is the chain-native form.
- **A marker on a root whose issuance record is dropped: kept** (DRAFT 7, considered and declined). The root is refused
  at root trust either way. But write authority over `system/capability/issued/` re-admits any *unrevoked* root this
  peer signed (§6.2, 0.8.3.34). With the marker dropped, an administrative write to the record path would re-admit a
  *revoked* one. The marker is what keeps that write from un-revoking.
- **`ANALYSIS-2026-11-16-e` W2 (i), narrowing rule 3 to records: withdrawn** (the 11-16 ruling §2). It keeps a
  presentable mint for a caller, which escapes the caller's delegation caveats.
- **G-H-1 (drop H8, revoke as landed): declined.** Landed revoke cannot express *"what I gave"*: a marker path names a
  hash, so per-member revocation needs a grant over all of `revocations/*` (§0.2). The objection to DRAFT 2's identity form is right, and H8
  is now in K-H-5's form, which decides by the token presented.
- **G-H-2 (H2 judges the request's principal):** moot; H2 is withdrawn.
- **G-H-1's handler road for revoking an admission:** not cited. The handler can admit only by a child of its own
  grant, which is not a descendant of the administrator's token (F4, P-H-2). Under H4 that signature is non-conformant.
- **K-H-1(b), K-H-2b(ii), K-H-5(a):** withdrawn by their author.
- **H2, the guard on the capability paths (DRAFTs 2–5): withdrawn at DRAFT 6** by the operator. The core
  does not police how an owner runs their tree; those paths are gated by grants like any other (§0.3). DRAFT 4's form
  (*no extension writes them*) and DRAFT 5's (*only root-level authority writes them*) were both rules about who may
  write a path, which is what a grant already says. keystone and go agreed with DRAFT 4's form; that agreement was
  cohort-consistent, not independent, and the ruling is the operator's.

## §6 What this means for the extensions and guides (arch's, in its own proposals)

| case | under H |
|---|---|
| GROUP admitting a member, DISCOVERY admitting a candidate, SDK `create_grant`, IDENTITY's agent to its contacts | **Standing policy:** written by whoever the owner's grants allow — the owner's client by `configure`, or the extension's handler under its grant. **At a delegate's request:** the delegate signs a child (H7) and revokes it (H8) |
| GROUP's governance-gated admission (K-of-N votes) | a GROUP handler applies the vote under its own grant (§6.8 row 2): by a child of its grant (H4), or by a policy entry if its grant covers policy. Ruled row 2 (G-H4-6) |
| RELAY §5.5 self-poll default, DISCOVERY's install defaults | the extension writes its declared defaults under its grant, or the installing client does by `configure`. RELAY's *"namespace = the requester's own `peer_id`"* is not expressible as a policy entry today either (§8) |
| ROLE `role:assign` | a delegated assigner signs a child (H7); a ROLE handler compiles roles into entries under its grant. A role-derived root the peer's key signs at a principal's request is non-conformant (H4) |
| ROLE re-derive on a definition change; IDENTITY issuance on attestation arrival | under the handler's own grant, or redesigned |
| IDENTITY 3.14 controller capability; `peer-config`'s own `minted_under` | a child the authorizing principal signs (H7); the field becomes attribution, as in H3 |
| SHARE to a third party (SHARE-6, SHARE-10); a group agent lending to members | the holder signs a child (H7); a group agent's own lending is the owner's decision (H4) |
| SDK-OPERATIONS §11.2 `delegate_grant` | the application holds the parent's key and signs, or the peer signs on the owner's decision (H4) |
| CONTINUATION, SUBSCRIPTION delivery tokens; CONTINUATION §3.6a result token | at a local target, the installer's own token or a child it signs for this peer; at a remote target, a child the installer signs for the wielding peer (H7, H9). §4.2 (iii)'s *"wrong whenever the installer identity is not the host peer's"* and §8.1's restatement are scoped to a remote target (Amendment 1). The peer's own subscription and the result token are children of the handler's own grant (H4), which must cover the inbox path. F247's §4.2 edit is owed |
| COMPUTE `installation_grant` | the caller's own token or a child for this peer (H9). The SDK signs nothing extra |
| `GUIDE-MULTISIG` §5's continuation moving a cap under `grants/multi-sig-root/` | decided by the continuation's capability over that path, as landed |
| NETWORK §6.5.6 `serve_scope` | in H4's list |
| SIGNALING §6.5 reciprocal grant | connection setup from policy, in H4's list |
| SDK §11.2B rotation re-issue | the core has no key rotation: a peer's id is derived from its key, so a new key is a new peer (§6.9a). The helper runs at the owner's client |

## §7 What is given up

- **Nothing about tree writes.** Writes under `system/capability/*` and `system/signature/*` stay gated by grants as
  landed. A grant over them is administration, lockout included (S16, S18, S35, S36), and that is the owner's call.
- **`request` goes** (H1): a holder that wants a narrower token signs it (H7).
- **No core operation has the peer's key sign a child of a token the peer holds for someone else over the wire**
  (H4, F259). Local configuration or implementation tooling does it.
- **H7 chains renew with their root.** A child of a token issued with `ttl_ms` dies when that instance expires; anchor
  a delegated administrator on a durable root (§1).
- **One principal served by several peers configures each**, unless something is granted write over policy at
  each. A capability rooted at one agent peer does not verify at another. A K-of-N root is the shared form.
- **Breaking, by seat:** H1 at every seat and the oracle, and the floor token in every authenticate response. H8's
  revoke path and H9's arming check at every seat. H3 removes rules, and adds one write: `register` at a caller's
  request records its grant (0.8.3.34's exemption goes). H7 nowhere. H10–H12 none.

## §8 Not in this proposal (filed)

- **An owner that is a quorum** — a peer whose owner's decision is a K-of-N signature. The identity cluster's.
- **A policy pattern for *"the requester's own namespace"*.** RELAY §5.5 needs it; 0.8.3.33 cannot express it either.
- **A convention for asking for more access** (§11 S24): app tier.
- **FF-3**, a standing capability laundered by a direct write to `system/subscription/*` or `system/continuation/*`.
  Plausible, not driven. H9 narrows it.
- **`SA-PY-127`:** §5.7 contradicts itself on unknown caveat keys. Matters more under H7. Its own correction.
- **Hygiene, swept with H1/H3:** §3.6's operation summary says `revoke` *"unbinds the token"*, against §6.2's *"It
  unbinds nothing"* (`SA-PY-128`); §3.5 says the marker is read at `revocations/{root_hash_hex}`, against §5.1's
  every-link read.
- **Implementation defects against landed text** — on §6.8 row 1 and `revoke` unbinding — stand against 0.8.3.33
  whatever happens here. They are each implementation's own. **ROLE's reading of the caller's capability is not one
  of them** (corrected 2026-11-15): RL2 is §6.2 *Mints at a caller's request* rule 1, which requires it. **Narrowing
  extension dispatch is not a single-seat fix either:** it is the present-and-gate half of the subscription change,
  which no seat makes before all three mint conformant `deliver_token`s.

## §9 Asks

**For build.** Say how each answer was checked.

- **A-H6-1 (H1, H3, H4).** A flow that needs `request`, a rule that still reads `minted_under`, or a site where the
  peer's key signs that H4 does not list.
- **A-H6-2 (H8, H9).** A legitimate revoke or arming these refuse, or one they admit that they should refuse.
- **A-H6-3 (the walk).** A scenario §11 does not cover, walked. Additions go into the standing set.
- **A-H7-1 (the IDENTITY cascade).** IDENTITY's controller capability dies with the configuring caller's token today
  through `minted_under` (go's §6.0a rows). Under H3 and H4 the chain carries it: the caller signs a child (H7).
  Confirm at a seat that the rows hold when rewritten that way.

**Conformance rows:** `request` is not served (`501`) and not in the floor; a link carrying `minted_under` is judged on
its own scope, expiry and markers alone; a granter presenting C's parent, holding no `revoke` grant, revokes C, and C is
refused at its next presentation; a `revoke` presenting a capability that is not T's verified parent refused; arming a
capability whose leaf names a third party refused, arming the caller's own admitted, and a handler arming the owner
capability refused; a `register` at a caller's request writes its grant's issuance record, and a child the handler
signs under that grant verifies (H3); a marker on a token past `expires_at` but within `S` is still read (H8).

## §10 Grading

- **DC-6, DC-16:** restored for every capability the peer's key signs. Nothing a core operation signs at a delegate's
  request outlives the delegate. What a grantee writes to the tree is governed by the grant, as for any path.
- **DC-12:** H4, H7, H8 and H9 each name their failure. H1 is a removal; H3 removes rules.
- **DC-13:** the core loses an operation and every `minted_under` rule. It gains one closed list and three statements
  of what the chain and §5.2 already imply.
- **DC-18, DC-19, DC-20:** unchanged; H4 makes DC-18 a closed list.

## §11 Scenario walk

Walked against the standing set at its 2026-11-14 revision (36 scenarios). Each row is this draft's verdict. **A
*cost* that says *configuration* is a granting choice the core leaves to the owner (§0.3), not a defect.**

| id | verdict | rests on / note |
|---|---|---|
| S1 | holds | local configuration |
| S2 | holds | the operator's policy-issued root covers `configure`; the grant decides |
| S3 | holds | floor loses `request` (H1), wire-visible |
| S4 | holds | a child for the sandbox key (H7); `request` never named a grantee |
| S5 | holds | `T` on H4's list; what `T` covers is the target's to decide on arrival (§1.4, 0.8.3.37); H's grant in the local frame |
| S6 | holds, cost | co-administrator; recovery reads `minted_under`, resolvable where the implementation keeps the bytes (H3) |
| S7 | holds | the engine's grant covers the inbox; child within it, bytes and signature bundled |
| S8 | holds | H9, the armer as the leaf's granter; CONTINUATION §4.2 case 3 |
| S9 | holds, cost | H4 child of `T` by local configuration or tooling; H8 by presenting `T`; no core wire operation (F259) |
| S10 | holds | a carried request is verified as any request; the grant decides |
| S11 | holds, cost | durable anchor (§1); first link as S9, or through an administrator key's own durable root; H8 |
| S12 | holds | policy edit plus revoke of the issued token |
| S13 | holds | stored road by whoever's grant covers policy (the owner's client or a ROLE handler); lent road per assigner (H7, H8) |
| S14 | holds | GROUP's handler writes under the grant the owner gave it |
| S15 | holds, cost | decided by the delegate's chain: delegating write over policy or `register` is delegating administration, and what it writes stays. Configuration (§0.3) |
| S16 | holds, cost | code control of a handler is control of its grant; unregister ends it. Configuration |
| S17 | holds | H9 |
| S18 | holds, cost | replicating `system/capability/*` is a grant of administration, lockout included. Tools refuse it by default |
| S19 | holds | §5.2 authorship |
| S20 | holds, cost | anchor on a durable root |
| S21 | holds | no core rotation; a new key is a new peer |
| S22 | holds, cost | `minted_under` names the capability that wrote a `configure` entry; raw puts carry the writer's claim |
| S23 | holds | a co-signed root, as landed (§1.4) |
| S24 | holds | no protocol op ever widened; convention filed (§8) |
| S25 | holds | INBOX §3.2a admission verifies the carried request; the grant decides |
| S26 | holds | row 2: GROUP's handler admits on a vote under its own grant (G-H4-6) |
| S27 | holds | H9, the armer's own token |
| S28 | holds | the extension writes its defaults under its grant, or the client configures them; self-namespace pattern filed |
| S29 | holds | a phone's approval is its owner's decision |
| S30 | holds | H8; per-caller marker counting is implementation state (F262) |
| S31 | holds, cost | each agent configured, unless something is granted write over policy at each |
| S32 | holds | result token = child of the continuation handler's grant (H4) |
| S33 | holds | `serve_scope` in H4's list |
| S34 | holds | an owner UI inside the peer is local configuration, or acts under the grants it holds |
| S35 | holds, cost | a grant over `system/signature/` can lock the owner out; granted as administration |
| S36 | holds, cost | a wide `default` makes every authenticated stranger an administrator; landed behaviour. Test refusals against a floor-seeded entry (K-H4-7) |

## §12 History

- **DRAFT 1 (2026-11-13).** Replaced `-E`, `-F` and `-G` with the invariant each was patching one instance of. Not routed.
- **DRAFT 2 (2026-11-13).** After a hostile read: V4, H2 over the whole store, H7 and H8, the handler-code finding.
- **DRAFT 3 (2026-11-13).** After the falsification round: (I) and H4 over every signature; H2's boundary form; H8 in
  K-H-5's form; H1 names the floor; H5; H9; the granting guidance.
- **DRAFT 4 (2026-11-13).** After the first walk of the standing scenario set (§13): H4's children opened to every token
  the peer holds, on the owner's decision; H2 adds root markers and root signatures to the store, names inbox
  admission and in-process calls, says no dispatch reaches local configuration, and rewrites the three landed
  sentences it contradicts; H3 keeps `minted_under` as attribution; H8 satisfies the dispatch check and gains a
  budget rule; H9 admits the armer's own token; §0.3 rules out store-writing handlers on DC-20; the granting guidance
  moves to its own guide proposal in `entity-system-architecture`.
- **DRAFT 5 (2026-11-14).** Replaced §0.3's extension rule with a rule on the form of the authority writing the
  capability paths. Committed, never routed; superseded the same hour.
- **DRAFT 6 (2026-11-14).** **H2 withdrawn** by the operator: the capability paths are ordinary tree paths,
  gated by grants, and the core adds no guard. §0.0 states the proposal in plain terms. From DRAFT 4's review: F258 in
  H9; H8 requires `T` to verify as the parent's child; marker counting is implementation state (no type moves); S9/S11's
  missing wire road stated as a convenience gap; S26 ruled row 2; S36 added. F260, F261, F263 and G-H4-2/3/4 are moot
  with H2 gone.
- **DRAFT 7 (2026-11-25).** The 11-16 ruling: H4 and H8 kept, H3 removes rule 3, H8's MAY widened to a dead parent.
  Rebased onto 0.8.3.38 (§0.4): H3 takes 0.8.3.34's three homes of rule 3, H1 its `request` record, H8's MAY waits
  out `S`, S5 follows 0.8.3.37. H10–H12 from the analysis's W3–W5. The release deferral is gone; for build.

## §13 Evidence

**The falsification round behind DRAFT 3:**

| packet | verdict | what was taken |
|---|---|---|
| keystone `ROUTING-2026-11-13-c-entity-system-architecture-entity-core-go-h-s-model-holds-and-h7-is-already-on-the-wire-h2-misses-the-handler-door-and-its-register-exception-breaks-dc-6` | model holds; H7 6/6, H8-today refused 6/6, driven | V5, the `register` exception's removal, K-H-4, the costs |
| keystone `ROUTING-2026-11-13-d-entity-core-go-entity-system-architecture-h-in-plain-terms-core-only-five-asks-and-what-we-withdrew-from-13-c` | supersedes `-13-c`'s asks | K-H-1 in direction, K-H-2 … K-H-5 |
| go `ROUTING-2026-11-13-b-entity-system-architecture-entity-core-keystone-h-holds-without-h8-h2-judges-the-principal-and-the-rest-is-granting-guidance` | holds without H8 | G-H-3, G-H-4, G-H-5; G-H-1 declined, G-H-2 in direction |
| rust `ROUTING-2026-11-13-a-entity-system-architecture-entity-core-go-h-holds-but-g-h-2-refuses-every-delegated-revoke-and-a-handler-picks-its-own-principal` | holds; G-H-1 and G-H-2 contradict | F1 … F7 |
| py `ROUTING-2026-11-13-a-entity-core-go-entity-system-architecture-h-holds-only-if-revoking-a-child-is-a-token-rule-g-h-2-refuses-go-s-own-revoke-road-and-h4-misses-what-the-peer-key-signs` | holds; same two central findings | P-H-1 … P-H-8 |

**The scenario walk behind DRAFT 4:** the standing set's first walk of DRAFT 3 (SC-1 … SC-5), then two independent
reviews of that walk — one verifying each step against the landed text (N1 … N8), one searching the extension, SDK and
guide corpus for flows the set missed (eleven scenarios added, S25 … S35). Recorded in the set's §8 and §9.

**DRAFT 2's asks, answered:** A-H-1 — V5, V6, V7, the M3 cause, the subscription, result and serving roots. A-H-2 — a
record written under a root outlives that root's revocation, which is §1 applied to the owner. A-H-3, A-H-4 — none.
A-H-5 — none beyond ROLE's and IDENTITY's roots. A-H-6 — not driven. A-H-7 — the five-writes MUST goes. A-H-8 — the
token form holds.

**The DRAFT 4 review behind DRAFT 6** (both text reviews, neither driven):

| packet | verdict | disposition |
|---|---|---|
| keystone `ROUTING-2026-11-13-e-entity-system-architecture-entity-core-go-h-draft-4-holds-and-the-ruling-is-right-but-h9-lets-the-peer-arm-its-own-owner-capability` | holds; agreed with DRAFT 4's §0.3 | F258 taken (H9); F259 stated as a convenience gap (H4); F261 taken for H8 (`T` verifies as the child); F262 no type moves, counting is implementation state; S36 added. F260, F263 moot (H2 withdrawn) |
| go `ROUTING-2026-11-14-a-entity-system-architecture-h-draft-4-holds-but-an-owner-decided-child-has-no-wire-road-and-h3-s-attribution-points-at-a-token-nothing-keeps` | holds; agreed with DRAFT 4's §0.3 | G-H4-1 as F259; G-H4-5 as F258; G-H4-6 ruled row 2 (S26); G-H4-2, -3, -4 moot (H2 withdrawn); Part A pitfall 2 scoped in the guide companion |

**H2, withdrawn at DRAFT 6.** Both reviewers agreed with DRAFT 4's form. The operator ruled that the core does not
police tree writes (§0.3), which makes F260, F261, F263, G-H4-2, G-H4-3 and G-H4-4 moot: each refined the guard.

**DRAFT 7.** `entity-system-architecture` `ANALYSIS-2026-11-16-e-…` (the four roads; W2–W5), go
`ROUTING-2026-11-16-b-entity-system-architecture-the-four-roads-hold-at-go-two-carried-roads-skip-the-deadline-only-its-own-rows-need-the-refusal-and-no-host-need-mint-a-deliver-token`
(the result token's chain form, confirmed against go's code), and the ruling `RULING-2026-11-16-g-…`, which read go
`ext/role` at `89eeb7a9`: `assign` signs a root for the assignee and never reads `delegation_caveats`, so a caller
holding `no_delegation` has the peer sign for a third party. That is the defect H4 closes, conformant to landed text
at the seat.
