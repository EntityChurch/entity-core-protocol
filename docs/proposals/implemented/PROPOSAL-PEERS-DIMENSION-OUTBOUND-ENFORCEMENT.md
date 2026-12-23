# PROPOSAL — where the `peers` dimension is enforced: the outbound sub-dispatch call site

**Status:** **RULED + FOLDED 2026-09-09 as `0.8.2.17`.** Gate 1a resolved as **γ** — neither the
carve-out (α) nor the per-connection scope (β), but a split on **what the sub-dispatch spends**:
Dimension 4 binds **ambient** authority, and a capability **minted by the target naming this peer as
grantee** authorizes on its own dimensions. Edit A narrowed to the ambient case accordingly; §9.1
carries the two-arm row. **γ was proposed by the conformance-anchor seat and is theirs**; it is
better than both options this proposal reached, and the reason is in §6b.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` (§5.2, §6.2, §9.1).
**Landed as:** `0.8.2.17`. *(This line read `0.8.2.3 → 0.8.2.4` until 2026-09-09 — stale by twelve
revisions, which is what a version pin in a proposal header does while the spec moves under it. Cite
the target section, not the arithmetic.)*
**Finding ID:** **PD-2**. Successor to **PD-1**, which specified *where the dimension does its work*
and did not state *where the check runs*.
**Absorbs:** `entity-core-py` **SA-PY-29** (2026-09-01) · `entity-core-go` **`2026-08-23-a`**
(2026-08-23) · PD-1's own **PD-1d #2**, recorded by `entity-core-go` as unconstructible from the wire.

---

## 0. Motivation — PD-1 knew this and the folded text does not say it

PD-1 §0 states the joint fact outright:

> *"The `peers` dimension is reachable on exactly one of §1.4's three dispatch classes — **internal
> dispatch (handler sub-requests)** — and **no measured peer runs `check_permission` on that path.**
> … The dimension is not dead. It is **ungated**."*

**That sentence did not survive the fold.** What landed at `0.8.2.2`/`0.8.2.3` states, in four places,
where the dimension *does its work* — and in none of them that the check *runs* at the outbound call
site. §6.2 goes further and describes the effect as achieved:

> *"…and **is still checked** (§5.2 Dimension 4). A default-scope handler consequently **cannot**
> dispatch at a foreign peer, which is the escalation that matters."*

Two seats then measured their own trees and filed the same gap independently, a week apart, neither
seeing the other. This proposal states the obligation the fold left implicit.

---

## 1. The measurement — three ground-up trees, arch, by source read, 2026-09-01

All three return on the remote branch **before** the dispatching handler's grant is consulted. The
dimension cannot fire on the one class §1.4 says it exists for.

| Seat | Commit | Returns at | Ceiling check at | Verdict |
|---|---|---|---|---|
| `entity-core-go` | `50f2140` | `core/protocol/local.go:316` — `return d.RemoteExecute(...)` | `:337` — *"Level 1 capability check on the child handler pattern"* | 21 lines below the return; unreachable for a cross-peer URI |
| `entity-core-rust` | `b754508` | `core/peer/src/connection.rs:2969` — `if is_remote { … }` | `:3320` — *"§5.2 resource dimension"* | unreachable; the exemption is **documented** at `:3309` (§5, below) |
| `entity-core-py` | `bac0244` | `packages/entity-core/src/entity_core/peer/peer.py:4648` — `if self._is_remote_uri(uri): return await self._remote_execute(...)` | `:4676` — `target_peer = extract_peer(uri, self.peer_id)` | `target_peer` is computed **below** the return, so its only reachable value is the local peer |

**Observation mode:** source read by arch in each tree at the commit named, plus `entity-core-py`'s own
live measurement — a handler holding exactly the ruled default grant, sub-dispatching at
`entity://{foreign}/system/tree`, returns **`502` "no live transport profile"**. The peer went looking
for a *route*; it had already decided the dispatch was permitted.

**This is not three seats agreeing (L18).** It is one absence with three independent causes, and each
seat found it in its own tree. `entity-core-rust` had not been read on this point when
`entity-core-py` filed; arch read it for this proposal, and it is the third instance.

---

## 2. What the spec already says — every home, enumerated by subject (L23)

| § | Text | What it settles |
|---|---|---|
| **§1.4** (0.8.2.2) | *"**This is the class the `peers` dimension exists for**: it scopes which peers a grant may be used against on an outbound sub-dispatch"* | which class |
| **§1.4** (0.8.2.2) | *"Implementations **MUST NOT** conclude from the inbound path's invariant that the dimension is inert and **MUST NOT skip the check** on an absent `peers` field"* | absent ≠ skip |
| **§5.2** `peers` row | *"**Reachability (0.8.2.2):** … can differ from `local_peer_id` only on §1.4's internal-dispatch class … The default is therefore not dead weight"* | why the default exists |
| **§6.2** | *"is still checked … consequently **cannot** dispatch at a foreign peer"* | the intended effect |
| **§6.5** step 3 | *"Dimension 4's work is done on §1.4's **internal-dispatch** class, not here"* | not inbound |

**Four homes state where the dimension does its work. None states that the outbound sub-dispatch is
authorized against the dispatching handler's grant before it leaves the peer.** The obligation is
derivable from §1.4's MUST NOT plus §6.2's ceiling model — and a rule that must be derived is a rule
each seat derives differently or not at all. Three did not.

**This is L17's shape on the call-site axis.** L17: a normative MUST naming a value or a capability
does not land without a declared site a peer can carry and a check that reads it. Here the *rule* has
a home and the *enforcement point* has none.

---

## 3. The question

> **Does §5.2's `check_permission` run against the dispatching handler's grant before a
> locally-originated cross-peer sub-dispatch leaves the peer — yes or no?**

`entity-core-py` put the two answers precisely, and either is adoptable:

1. **Yes — Dimension 4 binds the outbound sub-dispatch.** Makes §6.2's *"cannot dispatch at a foreign
   peer"* true. Needs a check that can drive it.
2. **No — the dimension is inbound-only.** Then §6.2's justification describes an effect that does not
   exist and is re-derived; the shape may still be right, but *"a grant should not claim authority it
   never exercises"* is a different argument from *"this closes the escalation."*

**Answer 2 makes the field inert.** On the inbound path §1.4 already guarantees
`target_peer == local_peer_id` (§6.5 step 3), so if the outbound call site does not check, `peers` is
compared against a constant on every path that exists. `entity-core-keystone`'s F51 said exactly this
from the wire — *"a default whose only purpose is to deny a case that can never arrive"* — and PD-1 §4
answered that the premise was false. **The premise was false about the specification and true about
every implementation, including all three ground-up trees.** That half was never said back to them.

---

## 4. Derivation — from the spec's own text, before any cohort evidence (L18)

1. **§6.2/§6.8 fix the deputy rule:** *"the dispatch decision is made on the executing handler's grant,
   never on the propagated caller capability."* The dispatching handler's own authority is the ceiling.
2. **On the outbound branch that ceiling is consulted by nothing**, and the EXECUTE leaves under the
   **host peer's** connection identity, not the handler's.
3. **The receiver cannot reconstruct it.** It authorizes what arrives, against the presented capability
   and its own grants — and the host peer is legitimately itself. The sender-side handler grant is not
   on the wire and is not recoverable from anything that is.
4. **Therefore a handler whose grant is scoped to the local peer can cause its host to act at a foreign
   peer**, which is precisely the escalation §6.2 names — *"sub-dispatch at foreign peers' handlers
   under a grant nobody minted for that purpose"* — and §1.4's MUST NOT is satisfiable **only** at the
   sender.

**Answer 1, and it does not depend on what any implementation does.** The operative test (L18): if all
three trees had shipped the outbound check, the argument would be unchanged.

---

## 5. The counter-argument, stated at full strength — `entity-core-rust`, in the tree

`core/peer/src/connection.rs:3309`, beside the local-branch check:

> *"Scoped to the local branch on purpose: the remote branch sends an EXECUTE that the receiving peer
> authorizes through its own `dispatch_request` check, so the dimension binds there already."*

**It is a real argument and it is answered by §4 step 3.** It holds for what the *receiver* is entitled
to allow — the receiver's own policy over its own store — and does not reach the deputy case, because
the receiver never sees the sender's handler grant and cannot distinguish a handler acting within its
ceiling from one exceeding it. **The two checks bind different things at different ends**; the receiver
bounds *what may be done to it*, the sender bounds *whose authority is being spent*.

Worth recording: the same rust file states the confused-deputy principle in full for the resource
dimension (`:3298`–`:3306`) and then scopes it to the local branch. **The principle and its exemption
are four lines apart in one comment block** — which is why this needs a spec sentence rather than three
independent readings.

---

## 6. The check — this is what blocks the fold (L17, L19)

`entity-core-go` recorded PD-1d #2 (`authz_peers_dimension_subdispatch`) as **unconstructible from an
external wire probe** once PD-1h's gate exists, and declined to write a skipping check because their
gate scores a skip as FAIL. **That disposition is correct and it is the finding, not an exclusion.**

Per `GUIDE-CONFORMANCE` §7.0, name the class from the section that owns the surface, and state the
ownership split:

| Option | Class | Reaches it? | Cost |
|---|---|---|---|
| (a) Two-peer **`validate-peer` behavioural** check | over the wire | **only if a conformance client can install a handler that sub-dispatches cross-peer** | needs that surface to exist |
| (b) **Impl-internal** unit/property test, three seats | in-tree | yes | cross-impl unobservable — three seats can pass while diverging |

**Arch's lean is (a), and the prior question is whether the surface exists.** If a conformance client
cannot install a sub-dispatching handler, then per L19 the missing surface is the real finding — the
same shape §6a.9.2 already records for issuer-policy, where an unconstructible check turned out to be a
capability that named an act the corpus never defined. **That question is open and is the first work
item, ahead of the edits.**

---

## 6a. AMENDMENT 2026-09-09 — the class question is answered, and Edit A as drafted breaks a core check on every peer

**Raised by the conformance-anchor seat, verified here in the trees before amending.** Three
consequences, in increasing order of importance.

### (1) The surface exists, so gate (i) is discharged and the class is (a)

§6 held the fold on *"can a conformance client install a handler that sub-dispatches cross-peer?"*
**It already does, in a core category, today.** `system/validate/dispatch-outbound` takes a
**caller-supplied target URI and operation** and passes them to the context's `Execute`, which routes
cross-peer URIs outbound — **the exact call site §1 names as unguarded.** The validator drives it at
`entity://<validator-peer-id>/…`, a foreign peer.

**So option (a) — the two-peer `validate-peer` behavioural check — is constructible now**, with no
dependency on the extension-host install seam. §6's table stands; its "reaches it?" cell for (a)
resolves to **yes**.

### (2) §8's "Generated peers: none" was FALSE, and the section made the fold look cheap

**Measured 2026-09-09: 41 of 47 generated peer trees carry the handler in source.** The claim that
the class *"requires a handler performing a cross-peer sub-dispatch"* is true and was read as if no
such handler had been generated — but the conformance scaffold **is** that handler, and it shipped
across nearly the whole population. Corrected in §8.

### (3) ⛔ Edit A as drafted is unsatisfiable by any statically-minted handler grant

**This is the finding, and it inverts the fold's risk.** Edit A requires `check_permission` against
the **dispatching handler's grant** with all four dimensions applied and
`target_peer = extract_peer(uri, local_peer_id)`.

A handler's grant is minted at **bootstrap — before any caller exists**, so it cannot name a peer it
has not met. §5.2 defaults an absent `peers` scope to `{include: [local_peer_id]}` **and requires it
be checked**. Measured in `entity-core-go`: the only occurrence of `peers` in any grant context is
the **type registration** declaring the field optional (`core/types/core.go`); **no minted grant in
`core/` or `ext/` carries a `peers` scope at all.**

> **⇒ Edit A denies the reentry probe on every peer.** It takes
> `concurrency/t1_2_concurrent_reentry` — **a core-category check** — red across **46 generated peers
> and all three ground-up trees**, on peers that are conformant today.

**So the fold gate is not §6's class question. It is a semantic one, and it is the first work item:**

> **Does Dimension 4 bind reentry to the caller on the connection the request arrived on?**

Two ways out, and they are genuinely different designs, not phrasings:

- **(α) A carve-out.** Reentry to the peer that originated the inbound request, on that connection,
  is outside Edit A — the target is not a peer the grant had to anticipate, it is the counterparty
  already authenticated on the connection.
- **(β) A per-connection `peers` scope.** Handler grants gain a `peers` scope naming the connected
  peer, minted or narrowed per connection rather than at bootstrap. This is a real mechanism change
  and it reaches further than this proposal.

**§9 item 3 flags `RELAY` and subscription as unexamined and does not flag reentry — which is the
one already inside the gated check set.** That omission is why this surfaced at fold time rather
than at derivation time, and it is the correction worth keeping: *the enumeration of what a new
enforcement point might break has to include the checks that already drive the call site, not only
the features that might.*

**Fold gate, restated:** ~~(i) §6's class question answered~~ **discharged 2026-09-09** ·
**(i-bis) the reentry question above answered (α or β)** · (ii) a check that reads Edit A exists or
its missing surface is filed · (iii) the three ground-up seats measure the cost.

---

## 6b. THE RULING — γ, and why neither α nor β `[2026-09-09]`

**Gate 1a asked: does Dimension 4 bind reentry to the caller on the inbound connection?** The two
options §6a offered were **α** (carve out reentry) and **β** (per-connection `peers` scope). **Both
are keyed on the wrong variable.** The conformance-anchor seat proposed a third and it is the ruling:

> **γ — Dimension 4 binds the dispatching handler's grant on a sub-dispatch that spends AMBIENT
> authority. A sub-dispatch presenting a capability minted by the TARGET peer, naming this peer as
> `grantee`, is authorized by that capability's own four dimensions, and the handler's `peers` scope
> is not consulted.**

**The variable is what the sub-dispatch spends, not where it is going or over which connection.**

**Why γ is right rather than merely convenient.** §4 step 3 — this proposal's own case — is that *the
receiver cannot reconstruct the sender's handler grant*, so the sender must check. **When the target
minted the credential that reconstruction is unnecessary: the receiver is the granter.** It knows
exactly what it authorized, to whom, and for which handler and operation. The confused-deputy
escalation §6.2 names is **structurally unavailable** — a caller can steer the handler only toward
peers that have already granted this peer something, and only within what they granted.

**And §6.2's prohibition does not reach it.** That rule forbids falling back to the **propagated
`caller_capability`** — the inbound EXECUTE's authority, re-spent. A target-minted capability passed
as an explicit parameter is a different object with a different granter, and the rule's own wording
(*"the propagated caller capability"*) says so.

**Why not α.** It keys an **authority** question on a **transport** predicate, and it is wrong at
both edges: a fresh dial back to the same peer is the identical authority question and would be
refused, while reusing an inbound connection to reach a **third** peer would be wrongly exempted.

**Why not β.** Handler grants are minted at bootstrap, before any caller exists — measured in
`entity-core-go`, no grant in `core/` or `ext/` carries a `peers` scope at all. β makes every peer
re-mint or augment grants on connect: a larger mechanism change than the rule it serves, propagated
across 46 generated peers and three ground-up trees.

**What γ costs.** Nothing existing goes red. The `t1_2_concurrent_reentry` probe already presents a
target-minted capability (`MintReentryCapability`: *granter = validator identity, grantee = target
peer identity, scoped to `system/validate/echo:echo`*), so it passes under the presented arm
unchanged. **The negative arm is new** — ambient authority at a foreign peer MUST be refused — and
peers will go red on it until they implement, which is the enforcement point landing rather than a
regression. **That is the difference from α and β, which would have taken a passing core-category
check red on 46 peers.**

**γ also answers §6's check-class question**, which was blocking six other rulings: the class is
**(a) two-peer `validate-peer` behavioural**, two-armed and constructible today — negative arm drives
`dispatch-outbound` at a foreign peer with ambient authority only and requires refusal; positive arm
is the existing reentry probe. **A check that discriminates two arms is a check; one arm alone is
not.**

**One thing γ needs stated or it is forgeable, and it is a composition rather than new machinery:**
the presented capability's `granter` must resolve to the target peer, its `grantee` to the local
peer, it must be chain-valid, and its own dimensions must cover the request. Folded into §1.4.

***Attribution: γ is the anchor seat's, and it is better than either option this proposal reached.***
The proposal had framed the question as *which exemption*, and the answer was that the exemption was
the wrong shape — the split is on the authority being spent. **Recorded because the framing of a
question is the thing a second reader is most able to correct, and least likely to be thanked for.**

## 7. Proposed edits — folded 0.8.2.17, Edit A narrowed

| # | § | Delta |
|---|---|---|
| **A** | §5.2 | State the call-site obligation: an implementation **MUST** evaluate `check_permission` against the **dispatching handler's grant** before a locally-originated sub-dispatch leaves the peer, with all four dimensions applied and `target_peer = extract_peer(uri, local_peer_id)` |
| **B** | §6.2 | Keep the shape and its rationale; re-derive the one sentence so it states the **authorization semantics** (*"a grant with `peers` omitted does not authorize sub-dispatch at a foreign peer"*) and cites Edit A for the enforcement point, rather than asserting the effect as achieved |
| **C** | §9.1 | Conformance row for the check ruled in §6 |

**Fold gate:** (i) §6's class question answered; (ii) a check that reads Edit A exists or its missing
surface is filed; (iii) the three ground-up seats measure the cost. **Not before all three.**

---

## 8. Cohort impact

**Building against this draft is welcome and expected (2026-09-02).** This corpus discovers by
implementing — PD-2's own constructibility question was answered by a seat tracing a driver this
proposal had not imagined. What the draft owes you is a clear statement of what is still unknown,
which is §6's check-class question and nothing else. The coordination note below is about *landing
the behaviour change together*, which is `entity-core-py`'s reasoning and not a request to hold off.

- **The three ground-up trees change together, in one cycle, or not at all.** `entity-core-py`
  declined to add the check unilaterally — *"adding an outbound Dimension 4 check unilaterally would
  refuse a sub-dispatch go permits, manufacturing a cross-impl divergence out of a spec gap"* — and
  **that was the right call**, the same trade SA-PY-24 declined and was vindicated on.
- **`entity-core-py` pinned the gap as behaviour rather than prose**
  (`tests/integration/test_peers_dimension_outbound_gap.py`): rows that **fail when the enforcement
  point lands**, each carrying its retirement condition in the assertion message, including a
  structural row asserting `target_peer` is still read below the remote branch. **That is the model for
  the other two seats** — a reviewer reading the call site alone sees a correct four-dimension check
  and cannot see that one of its arguments is a constant.
- ~~**Generated peers: none.** The class requires a handler performing a cross-peer sub-dispatch.~~
  **CORRECTED 2026-09-09 — this was false, and it is the sentence that made the fold look cheap.**
  The class does require such a handler, and **the conformance scaffold is one**:
  `system/validate/dispatch-outbound` is generated into **41 of 47 peer trees** and is driven by a
  **core-category** check. Under Edit A as drafted those peers do not merely *become in scope* —
  they **go red**, per §6a(3). The original sentence was not a miscount; it reasoned about which
  *applications* would sub-dispatch and never asked whether the *test apparatus* already did.
  ~~`entity-core-keystone`'s 46 are unaffected and their `0.8.2.3` sweep is not gated on this.~~
  **Also corrected 2026-09-09: the 46 are affected, per §6a(3).** Their current sweep is at
  `v0.8.2.11`, so the *sweep* is indeed not gated on this — but the peers are, the moment Edit A
  lands.

---

## 9. Open items

1. ~~**§6's class question** — can a conformance client install a sub-dispatching handler?~~
   **ANSWERED 2026-09-09 — yes, it already does. §6a(1). No longer blocks the fold.**
1a. ⛔ **Does Dimension 4 bind reentry to the caller on the inbound connection?** **THIS is what
   blocks the fold now** — Edit A as drafted takes a core-category check red on 46 peers and three
   trees (§6a(3)). Answer is (α) carve-out or (β) per-connection `peers` scope. Owner: arch.
   **Cheaper and narrower than the question it replaces, and answerable without new measurement.**
2. ~~**`2026-08-23-a`'s status**~~ — **stale as written and corrected 2026-09-09.** The spec-issue's
   `resources`/`peers` half was absorbed and ruled at `0.8.2.2`/`.3`; this item described it as still
   reading *"open"* in a tree that has moved twelve revisions since. Its **enforcement-point** half is
   this proposal and remains genuinely open — that part was always the live half and is item 1a now.
3. **Does anything else read `peers`?** `EXTENSION-RELAY` forwarding and subscription delivery both
   dispatch outbound; whether Edit A binds them is unexamined and is deliberately not ruled here.
   **⚠ This item's framing is what let §6a(3) through:** it enumerated *features that might* reach
   the call site and never asked which checks *already do*. **Reentry was inside the gated set the
   whole time.** When an enforcement point is proposed, enumerate the drivers of the call site
   first — they are a finite, greppable list — and the speculative consumers second.
