# PROPOSAL — the `peers` dimension: where a foreign-namespace URI is refused, and what the default handler grant scopes

**Status:** **IMPLEMENTED (2026-08-31)** — folded as `0.8.2.2`. §10.2's fold gate is **discharged**:
the three ground-up implementations were measured **on the wire**, and the result **inverted this
proposal's own impact assessment** (§10.2a). Edits A–G all landed, plus one home this proposal missed
(§6.5) and one it mis-described (§9.1, which already carried the row).
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` (§1.4, §3.3, §3.6, §5.2a, §6.2, §6.5, §9.1).
**Would land as:** `0.8.2.1 → 0.8.2.2` (the arch-managed fourth component; the operator sets
`MAJOR.MINOR.PATCH` at the cut).
**Finding ID:** **PD-1**. Absorbs `entity-core-keystone` **F51** and `entity-core-go`
**`2026-08-23-a`**, which are two halves of one question, filed a week apart, neither seat seeing the
other.

---

## 0. Motivation — two seats, one dimension, and the sentence neither could write

- **`entity-core-keystone` F51** (2026-08-30) — *"the §5.2 `peers` dimension is structurally
  unreachable in 40 of 46 peers."* Marked **blocked on arch, do not fix here.**
- **`entity-core-go` `2026-08-23-a`** (2026-08-23) — *"the default per-handler self-grant's `peers`:
  absent, or `*`?"* Marked **open — measured divergence, routed. go is NOT converging by count.**

Neither references the other. Both are correct about what they measured. **Neither could state the
joint fact:**

> The `peers` dimension is reachable on exactly one of §1.4's three dispatch classes — **internal
> dispatch (handler sub-requests)** — and **no measured peer runs `check_permission` on that path.**
> keystone measured the *inbound* path and concluded the dimension is dead. go measured its own
> *outbound* path and found the ceiling is not run there either. The dimension is not dead. It is
> **ungated**, and it looks dead from both directions for two different reasons.

That composition also fixes the order: **F51's question is upstream of go's.** Whether the default
grant carries `peers` is only answerable once we know whether `target_peer` can differ from
`local_peer_id` where the check runs — and go's filing says exactly that: *"Dimension 4 of this grant
is not a live decision in go today."*

Filed on arch's ledger as **§1r**. Both findings were routed to arch and **neither was ever registered
here** — L13's fourth axis again, and this proposal is the discharge.

---

## 1. The spec already answers keystone's question — §1.4 states three dispatch classes

F51 says *"the spec answers this nowhere we can find."* It answers it in §1.4, in three consecutive
paragraphs, one of which is a `MUST`.

### 1.1 Inbound dispatch — refuse, before resolution

> **§1.4 *(URI and Path Model)*, Inbound dispatch (wire listener).** *"When a peer receives an EXECUTE
> over the wire, the path MUST target the local peer's namespace. If the peer ID does not match the
> local peer, the peer **MUST reject with status 400 (`invalid_request`)**. Synced remote peer data may
> include `system/handler` entities (e.g., `/{remote_peer_id}/system/tree`) — these are cached data
> describing the remote peer's handlers, not locally dispatchable handlers."*

And immediately after:

> **§1.4.** *"All handlers are peer-local. **A peer processes only requests targeting itself.**
> Cross-peer request forwarding is provided by the relay system extension or other domain-specific
> handlers — in those cases, the caller explicitly targets the relay handler's path, not the remote
> peer's URI directly."*

### 1.2 §6.5's dispatch chain confirms the ordering

> **§6.5 *(Dispatch Chain)*.** *"All other inbound requests follow the same path: verify integrity,
> canonicalize URI path (§1.4), **reject if peer ID is not local (§1.4)**, resolve handler (tree walk),
> check permission (all four grant dimensions), resolve handler grant, build execution context,
> dispatch."*

The refusal is **step 3 of 8**, before handler resolution and before `check_permission`. So on the
inbound path `target_peer == local_peer_id` always holds by the time Dimension 4 runs — **which is
exactly what keystone measured**, and it is the specified behaviour, not an accident of forty
implementations.

### 1.3 Internal dispatch — the live home of `target_peer != local_peer_id`

> **§1.4, Internal dispatch (handler sub-requests).** *"A local handler executing a sub-request **MAY
> target a remote peer's namespace** (e.g., `/{remote_peer_id}/local/files/readme.md`). The peer runtime
> recognizes that the canonicalized path targets a different peer and routes the request outbound to
> that peer's connection infrastructure. This is a locally-originated outbound request, not forwarding
> of an inbound request."*

**This is the dimension's purpose.** `peers` scopes *which peers a grant may be used against* on a
locally-originated outbound sub-dispatch — not which peers may call in.

---

## 2. Ruling Q1 — reachability

> **RULED.** A core peer **MUST NOT** resolve a handler for an inbound wire EXECUTE naming a foreign
> namespace. The refusal is at canonicalization, **before** handler resolution and before
> `check_permission`, per §1.4 and §6.5. **The minority reading is wrong**: a peer that resolves its own
> handler for `/{other_peer}/…` is processing a request not targeting itself, which §1.4 forbids in
> terms, and is the larger attack surface F51 itself names.
>
> **The status is `400 invalid_request`**, per §1.4's own MUST — **not** `404 handler_not_found` and
> **not** `403 capability_denied`.

Derived from §1.4 and §6.5, the sections that own the surface. **Not** from the cohort count — §6.

### 2.1 So both sides of the cohort are non-conformant, in different ways

| Group | Behaviour | Status | Verdict |
|---|---|---|---|
| **40 generated peers** | refuse at routing — **correct** | `404 handler_not_found` | **wrong code** |
| **6 generated peers** | resolve + let §5.2 decide — **wrong** | `403 capability_denied` | wrong behaviour *and* code |

The majority got the hard half right and the easy half wrong. F51 framed this as *"whichever way it
resolves, one side of the cohort is non-conformant"* — in fact **both sides are**, and the correction
for the 40 is one status constant, not the ~40-peer behavioural sweep F51 budgeted for.

---

## 3. The root cause of Q1 — L17, and it is why nobody could have got this right

**`invalid_request` occurs exactly ONCE in the entire core protocol specification: in §1.4's MUST
itself.**

Measured across `entity-core-protocol/specs/*.md` — one occurrence, in `ENTITY-CORE-PROTOCOL.md`, the
sentence quoted in §1.1. It is **not** in §3.3's `EXECUTE_RESPONSE` status vocabulary, **not** in
§5.2a's `verify_request` DENY-surface table (sixteen rows, described as *"the load-bearing extension of
the §5.2 mapping"*), **not** in §9.1's MUST-implement list, and **no conformance check reads it.** By
contrast `handler_not_found` is defined in **§6.2** — *"no handler is registered at the dispatch path.
The peer has no notion of the operation at all"* — a definition a foreign-namespace path satisfies on
its face, since no handler is registered there locally.

**So the cohort did not diverge from a clear rule. The rule had nowhere for the agreement to live.**
An implementer reading §1.4 meets a code used nowhere else in the document; an implementer reading §6.2
meets a code with a definition that fits. Forty of them picked the one the spec explains. That is
**L17** — *a normative MUST that names a value does not land without a declared site a peer can carry
and a conformance check* — the same disease as the resolver-TTL ceiling and the pin-delta capability,
one document over.

**What this rules out.** §6.7's RT-8 masking **MAY** (*"a peer MAY additionally return 404
`handler_not_found` rather than 403 `capability_denied` for an authorization-denied dispatch to a path
the caller is not authorized to know exists"*) does **not** license the 404 here: it is scoped to an
**authorization-denied** dispatch, and this input never reaches authorization. Stated explicitly so it
is not later read as cover.

---

## 4. keystone's central premise is refuted — and the refutation is L8

F51's strongest argument, offered as *"the strongest argument we have that the minority of 6 is
right"*:

> *"§3.6's default only does work if `target_peer` can differ from `local_peer_id` at the point the
> check runs… so the entire `peers` dimension is a no-op. Constructing a default whose only purpose is
> to deny a case that can never arrive is not a thing a spec does on purpose."*

**The premise is false, and it is false because the measurement was taken on one of three dispatch
classes.** `target_peer` differs from `local_peer_id` on §1.4's **internal dispatch** path — specified,
`MAY`-permitted in terms, and unreachable by an inbound probe by construction. The default is not dead
weight: it is what stops a grant carrying no `peers` scope from authorizing an outbound sub-dispatch at
a peer it was never scoped to.

This is **L8**: a probe result — real, correctly measured — read as a conclusion about the dimension.
F51 is careful and explicit about what it is *not* claiming; this is the one inference it did make, and
it is the load-bearing one.

### 4.1 The corpus already said so, in a document neither seat opened

`APP-CONVENTION-SHARE` §1.1 (arch) — titled ***"`peers` is not the audience (normative, and the
most-repeated error in this area)"*** — reproduces §5.2's pseudocode verbatim and states the property
outright:

> *"`peers` is the **network dimension** — which peer the grant may be used *against*…"*
>
> *"Locally, root, grantee and sole in-chain granter collapse onto one identity, so a share tested
> against one's own peer passes with `peers` populated **any** way. **It springs apart only at the
> cross-peer seam.**"*

It ships a designed vector for exactly this — **SHARE-3**: *"a record whose grant omits `peers`,
presented cross-peer → 200."*

**That is F51's finding, written down in arch's own corpus before F51 was filed** — with the correct
explanation attached rather than the "dead weight" one. It was not found because a core §5.2 question
does not look like an application-convention question. **L16**, verbatim: *tier membership predicts
neither who owns a question nor who has answered it.* Arch's first pass missed it too, and found it
only by running the ratified L23 sweep by subject.

---

## 5. Q2 — and the question is bigger than the dimension go asked about

go asked: on the default per-handler self-grant, is `peers` **absent** or **`["*"]`**? Answering it
required opening the normative home, and the home says something neither reading expects.

### 5.1 The citation does not resolve, and that is the finding

go's filing states *"§6.9 describes it as 'all resources'."* **The phrase "all resources" does not occur
anywhere in `ENTITY-CORE-PROTOCOL`**, and §6.9 is *Bootstrap* — the three handlers that must exist at
initialization. This is not a nit against go; it is the tell that **the shape of this grant has no
normative home**, so every reader reconstructs it from somewhere different.

### 5.2 The actual normative home says the default is EMPTY

**§6.2 *(System Handlers)*, Grant issuance contract (normative)** — the grant at
`system/capability/grants/{pattern}`, which is the exact path all three impls write:

```
grant_scope = manifest.data.requested_scope or manifest.data.internal_scope or []
```

> *"The `grants` array is built from `requested_scope` (or `internal_scope` when absent) and **MAY be
> empty — a valid scoping indicating the handler has no impure authority.** A handler with an empty
> grant is a pure-functional handler — it runs, but any impure operation … fails its per-op capability
> check because nothing in the grant covers the target."*

**For a handler declaring neither scope, §6.2's normative default is `[]`.** The three impls ship
`["*", "/*/*"]` (py), `["/*/*"]` (rust) and `["/*/*"]` (go) — a broad `resources` grant where the spec
says empty. The only other mention of these grants is **§6.9a.4, which is explicitly *informative***
and describes them as *"per-handler scope for peer-internal dispatch"* without specifying a shape.

### 5.3 So Q2 is one dimension of a two-dimension gap

go framed the divergence as `peers`-only because `resources` had just been converged three ways on a
separate defect. But `resources` converged on `["/*/*"]`, and **§6.2 says `[]`**. The divergence is:

| | `resources` | `peers` | vs §6.2 |
|---|---|---|---|
| **§6.2 (normative)** | `[]` | n/a — no entries | — |
| py | `["*", "/*/*"]` | `["*"]` | broader on both |
| rust | `["/*/*"]` | `IdScope::all()` | broader on both |
| go | `["/*/*"]` | *absent* | broader on `resources` |

**All three are broader than the normative default on `resources`, and two of three on `peers`.**

### 5.4 Ruling Q2

> **RULED, on the `peers` dimension as asked: `peers` is ABSENT** — `entity-core-go`'s reading. Absent
> defaults to `{include: [local_peer_id]}` per §3.6 and is still checked.
>
> **RULED, on the larger gap: the default per-handler self-grant needs a normative shape**, and §6.2's
> bare `[]` is not it — three implementations independently concluded a peer's own handlers must be able
> to reach the peer's own namespace, which `[]` forbids. The shape is edit **E**.

**Derivation for the `peers` half, from the text — not the count:**

1. **`resources` and `peers` are orthogonal, and the spec says so.** §6.3: *"`peers` … specifies network
   scope… Peer IDs that appear as prefixes in `resources` paths are a different concern… These are
   orthogonal."* Whatever `resources` needs to be, it licenses nothing about the network dimension.
2. **The grant's purpose bounds it.** This is a bootstrap self-grant, so a handler that declared no
   scope can dispatch at **its own peer's** handlers. `{include: [local_peer_id]}` is exactly that.
3. **`["*"]` escalates the dimension that was just tightened.** It would let any handler dispatch at
   *foreign peers'* handlers under a grant nobody minted for that purpose — and Dimension 4's
   default-and-check behaviour was landed as a privilege-escalation fix. Widening the default undoes
   that fix one grant over.
4. **Invisible today, load-bearing tomorrow is the case for ruling rather than guessing** — go's own
   framing: *"a spelling that is harmless as documentation is wrong as an enforcement input."*

**Cohort corroboration, cited last and labelled (L18).** The count runs **2–1 against** this ruling.
That is the point of deriving first: on the count, this ruling inverts, and §6.2, §6.3's orthogonality
statement and the escalation argument would all have to be explained away. `GUIDE-CONFORMANCE` §4's
*one-differs → spec arbitrates, do not vote* governs, and go invoked it correctly.

---

## 6. Why the 40–6 count is not the argument, and expires anyway

F51's table is **46 generated peers** from `entity-core-keystone/protocol-generator/` — `ada`, `apl`,
`asm-arm64`, … `zig`. **No ground-up tree is in that set.** The rows labelled `go`, `rust` and `python`
are the *generated* Go, Rust and Python peers, **not** `entity-core-go`, `entity-core-rust` or
`entity-core-py`.

F51's summary — *"the reference implementation is in the majority"* — is therefore about a generated
peer. **L8's thirteenth form** (a language name read as a seat) and **L10** (a routed finding's framing
inherits none of the finding's verification). The measurement is sound; the inference is not.

It also reproduces the pattern keystone taught arch twenty-four hours earlier on FM-1: a cohort majority
can be an artifact of which answer is **cheaper to reach**. A generated peer that refuses foreign
namespaces does so because it has one routing line; it did not weigh §1.4 against §6.2. **38
fall-throughs and 6 decisions** was their own correction on the last question and it applies here
unchanged.

---

## 7. Normative edits

| # | § | Edit | Required? |
|---|---|---|---|
| **A** | §3.3 | Add `invalid_request` to the `EXECUTE_RESPONSE` status vocabulary at `400` — **the declared site the MUST has never had** | **Required** (L17) |
| **B** | §5.2a | Add a DENY-surface row: *Pre-dispatch (§1.4) · inbound EXECUTE targets a non-local namespace · **400** · `invalid_request` · pre-authz* | **Required** (L17) |
| **C** | §6.2 | Scope the `handler_not_found` definition so it cannot absorb this input: *"…on a path that targets the local peer — a path targeting a foreign namespace is refused earlier, at §1.4, with 400 `invalid_request`"* | **Required** — this is the sentence the 40 peers read |
| **D** | §1.4 | One cross-reference: the `peers` dimension (§3.6, §5.2) is evaluated against the target peer of an **internal** sub-dispatch, the only class where it can differ from the local peer | **Required** — kills the "dead weight" reading at source |
| **E** | §6.2 | Give the default per-handler self-grant a normative shape: `resources` sufficient for own-namespace dispatch, `peers` **omitted**. Replaces the bare `[]` that all three impls already contradict | **Required** (Q2, §5.4) |
| **F** | §9.1 | Add the §1.4 refusal to the conformance MUST list | **Required** (L23 — every MUST list is a home) |
| **G** | §3.6 | Annotate the `peers` default with its reachability class, so the next reader does not re-derive "dead weight" | Recommended |

**No wire-core renumbering. No new opcode. No new field.** A–G are status-vocabulary and prose.

---

## 8. Homes enumerated by SUBJECT (L23, the ratified form)

Swept every `specs/` file in **both** repos plus every conformance/MUST list, by the rule's subject
rather than its tokens — *"which sections state an obligation about an inbound EXECUTE naming a
non-local namespace, or about the `peers` dimension, in any vocabulary."*

| # | Home | States | In §7? |
|---|---|---|---|
| 1 | §1.4 *Inbound dispatch* | the MUST, with the status | D |
| 2 | §1.4 *Internal dispatch* | the MAY that makes the dimension live | D |
| 3 | §1.4 *"handlers are peer-local"* | the behavioural rule, **no status, no code** | D |
| 4 | §1.4 (path-model paragraph) | *"All handlers are peer-local; there is no mechanism to install a handler in another peer's namespace"* — **no status, no code** | — (consistent) |
| 5 | §6.5 dispatch chain | the ordering, cites §1.4, **no status** | C |
| 6 | §6.2 `handler_not_found` | the competing definition — **the one implementers used** | C |
| 7 | §6.2 grant issuance contract | **the default grant's normative shape — says `[]`** | E |
| 8 | §6.9a.4 | per-handler self-grants, **informative**, no shape | E |
| 9 | §3.6 | the `peers` field + its default | G |
| 10 | §5.4 | restates the `peers` field + default in the pattern-matching table | G |
| 11 | §5.2 `check_permission` | the check itself | — |
| 12 | §5.2 `check_grant_covers` | **a second call site with the same peers check**, for extension pre-flight | — (must stay symmetric) |
| 13 | §6.3 *Peers vs resources* | the orthogonality statement — load-bearing for Q2 | — |
| 14 | §5.2a | the DENY-surface table, **missing the row** | B |
| 15 | §9.1 | conformance MUST list, **missing the row** | F |
| 16 | **`APP-CONVENTION-SHARE` §1.1** (arch) | **normative**, reproduces the pseudocode, states the cross-peer-seam property, ships vector SHARE-3 | — (already correct; §4.1) |
| 17 | `ENTITY-SYSTEM-REFERENCE` §§297/387/558 (arch) | restates the dimension + chain-subset rule | — (consistent) |

**Two corrections to this table, found by executing it (2026-08-31).** Both are L23's third shape —
*a document entered into the enumeration at section granularity silently exempts the rest of itself* —
and both were caught only by opening the file to make the edit:

- **Home 15 (§9.1) is wrong: the row was already there.** §9.1 has carried
  *"Dispatch routing (§1.4) — reject EXECUTE targeting non-self peer_id with status 400"* all along.
  It names the **status** and not the **code**, which is the actual gap, so edit F is a *refinement*
  of an existing row rather than the addition this table claimed. **A MUST list that already states
  the rule is the easiest home to mis-read as missing**, because the sweep was looking for the code
  and the row does not contain it.
- **An 18th home the sweep missed entirely: §8.3, a SECOND status-code table in this same document.**
  §3.3 is authoritative and §8.3 restates it; the sweep enumerated §3.3 and never asked whether the
  document tabulates status codes twice. Both now name `invalid_request`. This is the *same-document*
  miss that L23's second shape was ratified on, repeated in the proposal that cites L23 — and the
  §6.5 dispatch-chain sentence (home 5) needed the code too, which the table had marked "C" for a
  §6.2 edit rather than as a site of its own.

**Home 3 is L23's second shape exactly** — a statement of the rule carrying **no status and no code**,
in the same document, sharing none of the disputed vocabulary. It is where the obligation was created;
§6.2's table is where it was tabulated. **Home 7 is the one that changes Q2**, and it was reachable only
by opening the section rather than trusting the citation. **Home 16 is L16's half** — a normative home
in the *other repo*, at the *application* tier, on a *core* question.

---

## 9. Conformance (L19 class + satisfaction mode)

Per `GUIDE-CONFORMANCE` §7.0, opened at the **owning section**, not the index:

| Check | Class | Owner split | Reaches |
|---|---|---|---|
| `dispatch_inbound_foreign_namespace_refused` | **`validate-peer` behavioural** (over the wire) | arch pins `(400, invalid_request)`; `entity-core-go` authors the probe; keystone re-measures | §1.4 inbound MUST |
| `authz_peers_dimension_subdispatch` | **`validate-peer` behavioural**, two-peer | same split | §5.2 Dimension 4 on the **internal-dispatch** path — the one no peer currently gates |
| `handler_default_grant_shape` | **`validate-peer` behavioural** | same split | §6.2 edit E |

**Satisfaction mode (§5.2b.1).** The first is constructible today by any conformance client: send an
EXECUTE naming `/{other_peer}/system/tree`, read the status. **The second is the one to watch** — it
needs a handler performing a cross-peer sub-dispatch, which is why the dimension is ungated everywhere.
If it proves unconstructible, **that is the finding**, and per L19 the next question is whether a
surface is missing, not whether to write an exclusion.

**keystone's `authz_peers_target_from_uri` should be retired or re-pointed**, not repaired: it probes
the inbound path for a dimension that lives on the sub-dispatch path, which is why it has scored WARN on
every peer since 2026-08-16. Their standing ask — *"when the vector lands, DELETE our probe; we do not
want a second source of truth"* — applies.

---

## 10. Impact on implementations

### 10.1 Measured

- **46 generated peers** (keystone, at `core_executed_check_set_digest 95edd774…`): 40 refuse / 6 route.
  Under this ruling **40 need a status change** (`404` → `400`) and **6 need the routing gate added**.
  F51 budgeted *"roughly the CAP propagation's shape"* for the 40; a status constant is materially less.
- **`entity-core-go`**, per its own filing: the handler-grant ceiling runs only on the local branch of
  `makeLocalExecute`; a cross-peer URI returns at `RemoteExecute(...)` before `CheckPermission`. **go does
  not gate Dimension 4 on the outbound path** — go's words, not arch's inference.
- **Default self-grant shape**, from the defining symbols go read at named commits: py
  `create_full_access_grant` `["*", "/*/*"]` / `["*"]`; rust `default_handler_self_grant` `["/*/*"]` /
  `IdScope::all()`; go `defaultHandlerSelfGrant` `["/*/*"]` / absent. **All three exceed §6.2's `[]` on
  `resources`; two of three on `peers`.**

### 10.2a MEASURED (2026-08-31) — the gate is discharged, and the answer inverts §10.1

**All three ground-up trees were measured on the wire**, by arch, using the probe that already existed
in `entity-core-go`'s own harness — `authz_peers_target_from_uri`, `cmd/internal/validate/authz.go`,
the same check keystone runs across its 46. Live peers started via `cmd/peer-manager`, category `authz`,
12/12 PASS on each. **This is a measurement, not a source read** — the source trace is in §10.2b and it
agrees, but the numbers below came off the wire.

| Tree | Commit | P1 `peers={R}`, uri `/R/…` | P2 `peers={L}`, uri `/R/…` | P3 `peers` absent, uri `/R/…` |
|---|---|---|---|---|
| `entity-core-go` | `89488f5` | **200** | 403 `capability_denied` | 403 `capability_denied` |
| `entity-core-rust` | `2fe5b51` | **200** | 403 `capability_denied` | 403 `capability_denied` |
| `entity-core-py` | `ebe7a92` | **200** | 403 `capability_denied` | 403 `capability_denied` |

**All three are in the minority-of-6 group.** They do not refuse a foreign-namespace URI; they strip
the foreign peer ID, resolve the **local** handler at the remaining path, and let §5.2 decide. P2 and
P3 deny only because Dimension 4 denies — which all three implement correctly. **P1 returns 200: the
local handler executes**, under a URI naming a peer that is not this one, because the presented grant
happened to carry a matching `peers` scope. That is the escalation §1.4's MUST exists to prevent, and
it is live in all three reference implementations.

**This inverts §10.1's cost estimate, which is the finding.** §10.1 read the split as *"40 need a
status constant (cheap), 6 need the routing gate (expensive)"* and concluded the correction was
materially cheaper than F51 budgeted. For the trees that actually ship, it is the **expensive** side:
all three need the gate **added**, not a constant changed.

**And the two `go`s are in opposite groups** — measured, not inferred. keystone's generated Go peer
carries the gate at `protocol-generator/go/src/peer/peer.go:389`
(`return errOutcome(404, "handler_not_found", "not local peer")`) and is in the 40.
`entity-core-go` has no such gate anywhere on its inbound path and is in the 6. So F51's
*"the reference implementation is in the majority"* is not merely **about the wrong seat** (§6) — it
is **backwards about the real one**. That sharpens PD-1b point 3 from *"you named the wrong peer"* to
*"the peer you meant is on the other side."*

### 10.2b Source trace, for the guards ruled out (L8's twelfth form)

The measurement says *what* happens; this says *why*, and it is what establishes the absence is
structural rather than a probe artifact. Each path was walked end to end, not grepped:

- **go `89488f5`** — `DispatchEnvelope` → `handleExecute` (`core/protocol/execute.go`):
  `entity.ExtractHandlerPath(execData.URI)` strips `/{peer_id}/` **unconditionally** (`core/entity/uri.go`,
  no comparison against `d.LocalPeerID`), then `resolveHandler` re-qualifies with
  `store.QualifyPath(string(d.LocalPeerID), handlerPath)` = `"/" + ns + "/" + path`. The wire layer
  (`core/peer/connection.go`) contains **zero** occurrences of `LocalPeerID`, `ExtractHandlerPath`,
  `SplitNamespace` or `invalid_request` — there is no upstream gate.
- **rust `2fe5b51`** — `core/peer/src/connection.rs:1286`: `extract_handler_path` → `validate_path_input`
  (rejects `./`, `../`, empty segments only) → `qualify_path(bare_path, local_pid)`. `is_remote_uri`
  exists but its only non-test caller is subscription **delivery** (`lib.rs:631`) — outbound, not an
  inbound gate.
- **py `ebe7a92`** — `peer.py:3565+`: `canonicalize(normalize_uri(uri), self.peer_id)` →
  `validate_absolute_path` (400 `invalid_path`, malformed only) → `extract_peer` → `extract_handler_path`.
  `invalid_request` does not occur in `src/` at all.

All three then reach §5.2 with `target_peer = extract_peer(uri)` correctly derived — rust's
`connection.rs:1470` comment documents precisely why it must read `verified.uri` and not the qualified
handler path. **Dimension 4 is implemented correctly in all three. The defect is entirely upstream of
it**, and that is why the dimension looked dead from keystone's side: it is doing real work on P2/P3,
just not the work that stops P1.

### 10.2 UNMEASURED — the gate on folding *(superseded by §10.2a — retained as written)*

**The inbound foreign-namespace behaviour of `entity-core-go`, `entity-core-rust` and `entity-core-py`
has not been measured**, by keystone or by arch. keystone's cohort contains no ground-up tree (§6).
Arch searched `entity-core-go` for the gate and did not find it — **and that is not a finding**: an
absence from a grep is not an absence from the code path, and publishing it as one is L8's twelfth form,
a claim about a *path* resting on the presence of a *line*.

**Required before fold:** the three ground-up trees measured on the wire for
`EXECUTE /{other_peer}/system/tree`, at named commits, `(status, code)` recorded. That is
`entity-core-go`'s probe per §9, the same shape as the FM-1 probe they landed at `89488f5`.

### 10.3 App tier, searched (L16)

`entity-browser-rust` and `entity-workbench-go` searched for the local-target gate and for `peers`-scope
construction; neither carries one, neither mints a default handler self-grant. Not implicated.

---

## 11. Corrections owed to the filing seats (L15 — these go back to them first)

**To `entity-core-keystone`:**
1. The premise *"the dimension is a no-op"* is refuted by §1.4's internal-dispatch class (§4).
2. *"The spec answers this nowhere we can find"* — §1.4 answers it twice, once as a MUST (§1).
3. *"The reference implementation is in the majority"* — that row is the **generated** Go peer; no
   ground-up tree is in the 46 (§6).
4. **Not a criticism, and worth saying plainly:** the measurement is right, the disposition split
   (`404` routing verdict vs `403` authz verdict) is a real and useful observation, and the process note
   about the two-week self-exculpation in `CONFORMANCE-MATRIX.md` §3 is the most valuable paragraph in
   the filing. The finding earned its ruling; the framing needed correcting, which is the normal shape.

**To `entity-core-go`:**
1. Q2 **ruled your way on `peers`**, derived from §6.2 + §6.3's orthogonality rather than the count —
   which ran 2–1 against you. `handler_grant_ceiling_test.go` stands.
2. **Your §6.9 / "all resources" citation does not resolve** (§5.1) — and chasing it found the bigger
   defect: §6.2's normative default is `[]`, which all three impls exceed on `resources`. The half you
   had already closed as *"aligned three ways, not the open question"* is **still open against the
   spec**, in the same direction for all three.
3. Your *"inert now, load-bearing the moment any impl runs the ceiling on a cross-peer sub-dispatch"* is
   the correct statement of the reachability question, filed **seven days before** keystone reached the
   same surface from the other side.
4. Owed: the §9 probes, and the §10.2 measurement of all three ground-up trees.

---

## 11a. Edit E — the shape decision, and the operator's correction to how it was framed

**Ruled: own-namespace.** `resources: ["/{local_peer_id}/*"]`, `peers` omitted (→ `{include:
[local_peer_id]}`, still checked). Both dimensions then say *this grant lets a handler act at its own
peer*, which is what a bootstrap self-grant is for.

**The operator corrected the framing, and the correction is the durable part.** This was put to them as
a choice where the narrow option *"is a real tightening rather than ratifying drift."* That is wrong,
and they said so: ***"it doesn't tighten anything because we don't force anyone to implement the
default."*** A default governs **only the silent case** — a handler that wants broader authority
declares `internal_scope` or `requested_scope`, and the grant is built from the declaration. So this
edit does not constrain what any handler may do, does not make the three trees non-conformant in what
they *permit*, and is not a cohort-forcing change. It settles what gets issued **when nothing was
asked for**, which is the only case `or []` was ever about.

**Why that matters beyond this edit:** the options were scored on a security axis (*narrow = safer*)
that the mechanism does not support, and the ceiling that actually binds is the handler's declared
scope, not the default. **Presenting a default as though it were a ceiling overstates the stakes of the
choice and invites a decision on the wrong grounds** — which is what happened here, and it was caught
by the operator rather than by the proposal. The normative text now says *"this is a default, not a
ceiling"* in terms, so the next reader does not have to re-derive it.

## 11b. Edit E's `resources` half is WITHDRAWN — refuted by `entity-core-go` at `7a4d0c9`, by building it

**RULED, and it reverses §11a's `resources` clause.** The default per-handler self-grant's `resources`
is **`["/*/*"]`** — the whole local store. The **`peers`-omitted half stands unchanged**, and it is the
half that carries the security property. Landed as `0.8.2.3`.

**The refutation is measured, not argued.** `entity-core-go` mutated `defaultHandlerSelfGrant` to Edit
E's shape and ran the ceiling teeth
(`core/peer/handler_grant_ceiling_test.go`, spec-issue `2026-08-31-a`):

```
TestDefaultHandlerGrantCeilingReachesForeignNamespace — FAIL
  default-scope handler sub-dispatching system/tree:put at a FOREIGN-namespace path
  returned 403, want 200.   target = "/{remote}/app/test/ceiling-mirror/doc"
```

Their control proves the store *holds* that namespace — the identical binding through the bootstrap
location index succeeds — so the `403` is the **authorization encoding**, not a store refusal. Arch
re-ran the test in their tree: it passes at `/*/*`. They also record that rust hit this regression and
fixed it to `/*/*`, go hit it and fixed it the same way, and py never had it. **Edit E re-introduced a
regression two of three seats had already paid for.**

### The derivation arch had and did not use — and it is the section arch derived Q2 from

**§6.3, *Peers vs resources***: *"Peer IDs that appear as prefixes in `resources` paths … identify
**local tree namespace** (e.g., cached data stored under a remote peer's ID prefix). These are
orthogonal. **A grant with `peers` absent (defaulting to local peer only) authorizes operations on the
local peer, but may include resource paths like `/{remote_peer_id}/data/*` for cached copies.**"*

That sentence blesses **exactly** the shape Edit E forbade. And §5's Q2 derivation leads with §6.3's
orthogonality — so **arch used §6.3 to rule the `peers` half and contradicted the same section's own
worked example one edit later, in the same fold.** Reading a section for the clause you need and not
for the example it ships is the failure, and §1.4's *"the cached namespace for a remote peer is
structurally identical to that peer's own authoritative namespace"* says it a second time.

### Why the narrowing bought nothing, which is the part worth keeping

`resources` and `peers` bound different things. The **network** reach is bounded entirely by `peers`,
omitted here → `{include: [local_peer_id]}`, **still checked** (§5.2 Dimension 4) — verified on the
wire this session in all three trees. So a default-scope handler already **cannot** dispatch at a
foreign peer. Narrowing `resources` closed **no hole `peers` did not already close** and removed a
legitimate local capability. **A tightening that removes a capability without closing a hole is not a
conservative choice; it is a wrong one that looks careful.**

### And §11a's "silent case only" framing was wrong on its own terms

§11a argued the edit *"constrains no handler"* because a handler wanting more declares it. **The
handler grant is the §5.2 Dimension 3 ceiling on the in-process sub-dispatch path**, so for a handler
that declares **nothing** the default *is* its ceiling — narrowing it changes what that handler can
reach. go states it exactly: *"Edit E's 'no handler is constrained' holds only if such a handler is now
**required** to declare a broad `internal_scope`… That is a real behavioural change."*

**So the operator's correction was right and arch under-applied it.** They said a default *"doesn't
tighten anything because we don't force anyone to implement the default"* — true for handlers that
declare a scope, and arch generalized it to all handlers. **The silent case is not the harmless case
when the silent value is a ceiling.** §6.2 now says so, so the next reader does not re-derive it.

### One note on the filing, because it is the second instance and the pattern is useful

go cites *"§1.4 Category A"* for the universal-address-space property. **`Category A` does not occur in
`ENTITY-CORE-PROTOCOL`** — the only match in the corpus is an `EXTENSION-ATTESTATION` reference to a
validation matrix. This is the same shape as their *"§6.9 … all resources"* citation in `2026-08-23-a`
(§5.1): **the substance is real and the label does not resolve.** And for the second time, chasing the
unresolvable citation led to the *stronger* home — §6.3's worked example and §1.4's partial-projection
paragraph, both of which support their finding better than the label they hung on it. **Their reasoning
is not weakened by it; arch's habit of trusting a cited section number without opening it is what L8's
fifteenth form is about, and it now has a corroborating instance in the other direction.**

## 12. Open questions for the operator

1. **Fold now on the generated-cohort evidence, or hold for §10.2's ground-up measurement?**
   Recommendation: **hold.** A/B/C/F are safe in isolation — they add a declared site for a code the spec
   already MUSTs — but D/E change what three trees must do, and the last cross-impl ruling folded on an
   unmeasured cohort had its census overturned in a day.
2. **Split the fold?** A/B/C/F is pure L17 repair and could land immediately, unblocking keystone's
   status correction while the behavioural half is measured. D/E wait on §10.2.
3. **Edit E needs a shape decision.** §6.2's `[]` is contradicted by all three impls in the same
   direction, which is usually evidence the spec is wrong rather than the cohort. Options: own-namespace
   (`/{local_peer_id}/*`), the converged `["/*/*"]`, or keep `[]` and require handlers to declare
   `internal_scope`. **This is a design call, not a reconciliation** — flagged rather than ruled.
4. **Does `invalid_request` want a general home?** It is used freely in extension specs
   (`EXTENSION-ROLE`, `EXTENSION-RELAY`) as the generic 400 code and is declared in none of them either.
   A core-level declaration would serve the whole corpus.
