# PROPOSAL — §6.8 row 1 is a conjunction over two authorities, and the algorithm that carries it takes one

**Proposes:** give §6.8 row 1 — *the caller's verified capability **and** the executing handler's own
grant as a ceiling, both MUST pass* — a named algorithm, `check_caller_path`, and repoint every home
that states row 1 in the singular. Adds the consequence sentence row 1's impact never stated: the
ceiling is what makes a discriminator error fail **closed**. Closes the residual of the
*acted-on set vs evaluated set* class for pattern expansion.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.1`** · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §5.2, §5.4, §6.3, §6.7, §6.8, §9.1
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements a handler-level path check, and every extension author whose
handler reads or writes the tree on a caller's behalf.

**Answers:**

- `FM-P9`, `FM-P10` — `entity-core-formalization`,
  `ROUTING-2026-09-16-f-entity-core-protocol-n5-is-checkable-now-and-the-ceiling-is-what-makes-a-discriminator-error-fail-closed`
  (tracker rows `P-9`, `P-10`).
- `RS-4`…`RS-7` — `entity-core-rust`,
  `ROUTING-2026-09-10-i-to-arch-the-effective-set-ruling-is-right-and-narrower-than-the-hole` §2–§5.

**Supersedes nothing.** Extends
`PROPOSAL-THE-REFUSAL-IS-WHAT-PUTS-THE-MECHANISM-BACK-AND-THE-CEILING-WE-NAMED-IS-NOT-THE-ONE-THAT-BINDS`
(`N5`, folded `0.8.2.24`), whose §11 recorded row 1's ceiling as *"landed, binding, implemented
nowhere, and observable by nothing."*

---

## §0 Summary

| | |
|---|---|
| **The defect** | §6.8 row 1 is a two-authority `[MUST]`. §6.3's `check_path_permission` takes **one** `authority` and returns ALLOW on the first matching grant. No sentence says to call it twice, and both of §6.3's own worked call sites — `filter_listing`, and the quoted `EXTENSION-SUBSCRIPTION` §2.3 line — pass one. |
| **Why it is a residue, not a slip** | At `v0.8.2` the listing filter read *"checked against **the request's capability**"* — singular, and the signature matched. The rule gained a conjunct at `0.8.2.22`; the arity did not move. |
| **Machine-checked** | `AuthoritySelectRow1Signature` (the single call, run) violates `Row1CeilingHolds` at depth 1. Filing seat's models: `tla/AuthoritySelect.tla` (TLC) and `tla/AuthoritySelectApalache.tla` (Apalache). |
| **Why it matters beyond hygiene (`FM-P10`)** | With the ceiling, a misfiled row-2 access can only be **refused** (proved inductive). Without it, the *"who initiated the chain"* misreading — a documented, shipped misreading — becomes a confused-deputy **escalation** (`AuthoritySelectDeputy`, VIOLATED; one hop). Neither defect alone escalates; the composition does. |
| **Cohort, as reported by the filing seat (not re-measured here)** | One of three ground-up seats calls the check twice; two call it once. That is the arity the pseudocode teaches. |
| **Homes enumerated by subject** | The filing seat named two (§6.3's `filter_listing`, the §6.3 quote of `EXTENSION-SUBSCRIPTION` §2.3). **Eight in this document**, table in §2. The extension corpus's call sites are swept separately in `entity-system-architecture`. |

---

## §1 The rulings

### D1 — row 1 gets one algorithm (`FM-P9`)

The filing seat offered three shapes: (a) a second parameter on `check_path_permission`, (b) a
sentence requiring two calls, (c) a named wrapper. **(c), defined as (b).**

```
check_caller_path(operation, path, caller_capability, handler_grant, handler_pattern, local_peer_id):
  if check_path_permission(operation, path, caller_capability, handler_pattern, local_peer_id) != ALLOW:
    return DENY
  return check_path_permission(operation, path, handler_grant, handler_pattern, local_peer_id)
```

- **Why not (a).** `check_path_permission` is also row 2's check — one authority, the handler's own
  grant. A required second parameter makes row 2 pass the same grant twice or invent a null, and a
  nullable ceiling is exactly the permissive default §6.3's frame rule forbids for `handler_pattern`.
  The primitive stays single-authority and says so.
- **Why not (b) alone.** A sentence obliging two calls at every site is an obligation discharged
  independently N times with no single definition — `RS-4`'s objection to co-derivation, which
  `0.8.2.20` answered for the effective set by naming a function. Same answer here.
- **The frame is the same on both calls.** `handler_pattern` names the handler that owns the
  operation (§6.3 frame rule); it answers *whose authority is being spent*, and that does not change
  with which authority is being consulted. The handler's own tree access is itself an EXECUTE to the
  owning handler (§6.8), so its grant is checked in that frame.
- **The ceiling is never absent.** §6.8's dispatch-time grant validation already guarantees a valid
  handler grant at every dispatch (`0.8.2.24`). `check_caller_path` therefore has no *ceiling absent*
  branch, and none is added.
- **Mechanism stays open.** A peer MAY discharge row 1 structurally (a view tree scoped to the
  intersection, `EXTENSION-TREE` §8) provided its verdict equals `check_caller_path`'s on every
  input. What is fixed is the verdict, not the call graph.

### D2 — the consequence sentence (`FM-P10`)

Adopted as drafted by the filing seat, trimmed to the document's register, after row 1's ceiling
clause in §6.8. A statement of consequence, **not a new obligation**.

### D3 — the acted-on set: `RS-4`…`RS-7`

Re-read against the text at `0.8.3`, not the text the packet answered (`0.8.2.19`):

| ask | state at `0.8.3` | disposition |
|---|---|---|
| **`RS-4`** — *"derive the same set"* has no enforcement point; make the authorizer narrow the value | `effective_targets` is **one named function** (`0.8.2.20`), and the projection-ahead-of-the-handler form is bound by an invariant (`0.8.2.25`/`.26`, §3.3) with the shape-encoding mechanism preferred | **Answered by landed text.** No edit |
| **`RS-5`** — the reduction is pattern-aware and canonicalizing, not set subtraction | `effective_targets` decides the skip with `is_covered_by` on canonical forms (`0.8.2.21`) | **Answered.** No edit |
| **`RS-6`** — the reduction is a property of the request and runs where no capability check runs | `effective_targets` takes only `ctx.resource` and `local_peer_id` — callable with no grant in hand — and *"every seam that narrows is bound alike, inbound-wire and in-process"* (§3.3) | **Answered.** No edit |
| **`RS-7`** — the set the handler **acts on** vs the set the authorizer **evaluated**; prefix listings; the §5.2 pattern arm's promise has no consumer | Row 1 was widened at `0.8.2.22` to paths **derived** within the caller's request — a listing entry, an extract/snapshot binding, a merge expansion, a subscription payload — and `0.8.2.24` made the ceiling independent of view trees, which dissolves §5.4 of the packet (*a conditional MUST whose condition nobody meets*). **So the class is ruled: every derived path is individually checked. What was missing is an algorithm that checks it correctly — which is D1.** | **Ruled as a class by `0.8.2.22`/`.24`; completed by D1. One residual, D4** |

### D4 — the residual: a caller exclude binds the expansion of a set-valued subject

`RS-7`'s probe **C′**: grant `include:[app/*] exclude:[app/secret]`, request `targets:[app/*]
exclude:[app/secret]`. §5.2's pattern arm admits it **because** the caller's exclude covers the grant
exclude — the pseudocode comment says *"Otherwise the effective target includes paths the grant
forbids."* `effective_targets` returns the pattern itself (a pattern target is not skipped by an
exclude narrower than it), so nothing in the subject rule carries the caller's exclude into the
expansion.

Under D1 the grant-exclude half is closed: an expanded `app/secret` is a derived path, row 1 applies,
and the caller capability's own exclude denies it. **The caller-exclude half is not** — a caller
exclude that is *not* also a grant exclude (`exclude:[app/draft]` against a grant that permits it)
names a path the caller asked not to be touched, and nothing says the expansion honours it.

**Ruling:** where a handler **expands** a subject into paths — a pattern target, a prefix — every path
the expansion yields is a derived path under row 1 (checked with `check_caller_path`), **and a path the
request's own `resource.exclude` covers (`is_covered_by`, §5.2) MUST NOT be acted on `[MUST]`.** This is
the subject rule (*MUST NOT act on a target the caller excluded*) stated at the granularity the
expansion creates, so no new code and no new refusal: an excluded expansion member is omitted, as a
listing filter omits.

---

## §2 Homes — enumerated by the rule's subject, not its tokens

Searched: `ENTITY-CORE-PROTOCOL.md` for `check_path_permission` (14 occurrences), *request's
capability* / *request capability* / *the same capability*, and every §9.1 row naming §6.3 or §6.8.

| # | site | before | after |
|---|---|---|---|
| 1 | §6.3 `check_path_permission` comment block | row 1 described as *"ctx.caller_capability, AND ctx.handler_grant as a ceiling"* inside a function that takes one | says one call is one authority and points at `check_caller_path` |
| 2 | §6.3 — new | — | `check_caller_path` defined, with the `[MUST]` that row 1 is its verdict |
| 3 | §6.3 frame-rule paragraph quoting `EXTENSION-SUBSCRIPTION` §2.3 | quoted as the rule *"stated in the imperative"* | quoted for its **frame**; its authority is row 1 and its check `check_caller_path` |
| 4 | §6.3 `Listing filter` paragraph + `filter_listing` | two-authority prose, one-authority body | body calls `check_caller_path` with both authorities |
| 5 | §6.3 pagination sentence | *"filter entries against the request capability"* | *"filter entries per the listing filter above"* |
| 6 | §5.4 two-level model, item 2 | *"path-level checks against **the same capability**"* | the authority §6.8 selects |
| 7 | §6.7 structural-enforcement note | view tree *"matching the request's capability grants"* | the intersection with the handler's own grant |
| 8 | §6.8 write-authorization bullet | *"the listing filter already checks every returned entry … against the request's capability"*; *"selected per §6.8 — by who named the path"* (the pre-`0.8.2.22` discriminator) | both corrected; the check named is `check_caller_path` |
| 9 | §9.1 listing-filter row | *"filtering against request capability"* | row 1's two authorities |
| 10 | §9.1 authority-selection row | restates the conjunction | names `check_caller_path` |

Row 8's second half is a **stale discriminator** in the section that owns it: `0.8.2.22` corrected
*who named the path* to *whether the access serves a live caller's request*, and this bullet — one
screen above the table that says so — kept the old test.

**Out of this document, same subject:** `EXTENSION-SUBSCRIPTION` §2.3 and every extension call site of
`check_path_permission` that serves a caller (`entity-system-architecture` `specs/extensions/`, ten
documents). Swept there, as its own change.

---

## §3 Conformance

- **Cells crossed:** the §6.8 authority-selection cell and the §6.3 listing-filter cell. **Drive
  state is disclosed from the anchor's table at the fold, not asserted here** (`GUIDE-CONFORMANCE`
  §5.3a).
- **What a check must discriminate** (the check itself is the implementations' and the conformance
  seats' to build):
  1. **Ceiling binds** — a caller whose capability covers path *P* and a handler whose own grant does
     not cover *P*; a row-1 access to *P* is refused. A single-authority implementation allows it.
  2. **Listing omits the ceiling-excluded entry** — same setup through a listing: the entry is
     omitted and `count` reflects the omission.
  3. **Caller exclude binds the expansion (D4)** — a pattern target with a caller exclude the grant
     does not carry; the excluded member is not acted on.
- ⚠ **Construction note for (1)–(2):** the fixture needs a handler whose own grant is *narrower* than
  the caller's capability on some path. The filing seat reports one ground-up seat already ships such
  a handler (`system/validate/dispatch-outbound`, per `GUIDE-CONFORMANCE` §7a.1). Not verified here.
- **The defect is wire-invisible in the both-ALLOW case** (§6.8's own sentence; the filing seat's
  `AuthoritySelectSilentWitness`). Check (1) is constructed so the two readings **disagree**, which is
  the only way a response-keyed check can see it.

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells). The table's vector column is a source read of check names, not an execution; no cell below is recorded as `driven` on that basis.

⚠ **The fold's primary change is on an axis the table does not enumerate — WHICH AUTHORITY feeds `check_path_permission`.** The table's L2 layer models one call over one grant. Row 1 now runs L2 under two authorities, so every L2 cell is crossed; none of them can see the conjunction, because no cell varies the authority. That absence is recorded as a requirement on the scope table, not on the check set.

| cell | state | note |
|---|---|---|
| `L2-HAN-IN-concrete` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-IN-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-IN-Sinterior` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-IN-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-IN-NEVER_MATCH` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-GX-concrete` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-GX-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-GX-Sinterior` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-GX-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-HAN-GX-NEVER_MATCH` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-IN-literal` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-IN-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-IN-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-IN-path-formstring` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-GX-literal` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-GX-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-GX-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-OPE-GX-path-formstring` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-IN-concrete` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-IN-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-IN-Sinterior` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-IN-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-IN-NEVER_MATCH` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-GX-concrete` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-GX-trailingS` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-GX-Sinterior` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-GX-bareS` | `no vector` | D1 — evaluated under both authorities |
| `L2-RES-GX-NEVER_MATCH` | `no vector` | D1 — evaluated under both authorities |
| `L1-RES-CX-concrete` | `no vector` | D4 — the caller exclude now binds the expansion |
| `L1-RES-CX-trailingS` | `no vector` | D4 — the caller exclude now binds the expansion |
| `L1-RES-CX-Sinterior` | `no vector` | D4 — the caller exclude now binds the expansion |
| `L1-RES-CX-bareS` | `no vector` | D4 — the caller exclude now binds the expansion |
| `L1-RES-CX-NEVER_MATCH` | `no vector` | D4 — the caller exclude now binds the expansion |

Every `no vector` row above is a requirement on the check set created by this fold (§5.3a.2), and §3's three discriminating cases are what those checks must drive.

## §4 Impact

- **Implementations:** a seat whose row-1 sites make one call with the caller capability adds the
  ceiling call. A seat that already calls twice, or enforces the intersection structurally, changes
  nothing. D4 adds the caller-exclude test to any expansion.
- **Wire:** none. No code, no field, no status.
- **Breaking:** yes, for a peer that omits the ceiling — it now refuses what it allowed. That was
  already non-conformant under `0.8.2.24`; this revision gives the obligation an algorithm.

---

## §5 Found at the extension sweep, after the fold — row 1's ceiling and the narrow handler grants cannot both hold `[2026-09-30 — RESOLVED by design analysis, `0.8.3.2`]`

> ✅ **RESOLVED — `PROPOSAL-THE-CEILING-IS-THE-HANDLERS-DECLARED-REACH-AND-ITS-OWN-GRANT-IS-THE-DEFAULT`, folded as `0.8.3.2`.** None of the three options below, as written: the analysis found the manifest already carries both objects (`internal_scope` → the own grant; `max_scope` → the serve bound), built against opposite threats. The ceiling is the serve bound, defaulting to the own grant. Option 3's split was right; its *mandatory for every handler* was not needed. The options are kept as the record of what was weighed.

**The extension half was classified before it was edited, and the classification stopped it.** Every
caller-serving call site in `entity-system-architecture` `specs/extensions/` passes the caller
capability alone — half of row 1, as expected. But three extensions **state a narrow handler grant**
and route caller-serving access through the caller capability alone, by design; a fourth leaves its grant for caller-serving reads unspecified:

| document | its handler-grant clause |
|---|---|
| `EXTENSION-COMPUTE` §6.2 | *"MUST cover only"* `system/compute/*` ops and `system/compute/processes/*` writes; *"MUST NOT hold a wildcard resource grant"*; caller-specified writes are *"authorized by the installation grant or caller capability … NOT by the handler's own grant"* |
| `EXTENSION-TRANSACTION` §4.3 | covers `system/transaction/*` |
| `EXTENSION-REVISION` §10 | *"scope covering `system/revision/*`"* |
| `EXTENSION-SUBSCRIPTION` §10 | states only that its **writes** go to `system/subscription/*` under its own grant; what the grant covers for caller-serving payload reads is unspecified |

*(Checked and **not** in conflict: `EXTENSION-QUERY`'s internal scope is `resources:["*"]`, `get` — broad, so a ceiling on its reads passes. It lacks a `handlers` dimension, which is a separate wording gap.)*

Row 1's ceiling, in the `system/tree` frame, requires the handler's own grant to cover the **user
path** the caller named. Under these clauses it never does — **so row 1, applied as `0.8.2.24` states
it, is deny-all for every caller-serving access in the first three.**

**This fold did not create the conflict; `0.8.2.24` did, and nothing could see it.** At least one
ground-up seat gives every handler a default self-grant of `handlers:["*"] operations:["*"]
resources:["/*/*"]`, so the ceiling is satisfied vacuously everywhere — which is also why its own
source comment calls the rule *"observable by nothing."* The ceiling and the least-privilege grant
have never both been in force on one handler.

**It is a design fork with a security cost on each side, so it is not ruled here** (`L0`: *when it is
not clear, bring it back*):

1. **Keep the ceiling as the handler's own grant; widen the narrow grants.** The fail-closed property
   (`FM-P10`) holds. **But row 2 uses the same grant alone**, so every autonomous write — compute's
   reactive path, a continuation's onward leg — gains the widened authority. Least privilege is
   traded for misclassification safety.
2. **The ceiling is a declared serve-bound (`max_scope`), not the own-behalf grant** — the `0.8.2.22`
   derivation, before `0.8.2.24` generalized it. Grants stay narrow; but where no bound is declared
   there is no ceiling, and `FM-P10`'s escalation is back.
3. **Split them and make the bound mandatory.** A handler's **own-behalf grant** (row 2) stays narrow; a
   **serve-bound** it MUST declare (row 1's ceiling) is separate. Both properties hold: the ceiling is
   never absent, and autonomous authority is not widened by it. Cost: a manifest field becomes
   required for every handler — a normative change with its own proposal. ⭐ **Recommended.**

**Until it is decided:** `check_caller_path` stands as `0.8.2.24`'s rule made executable; the
extension call sites are **not** swept; and the two adjacent questions the classification found are
recorded, not ruled — `EXTENSION-COMPUTE`'s reactive path authorizes on an **installation grant**,
which is neither row 1 nor row 2, and `EXTENSION-CONTINUATION` §3.6b calls the onward leg's credential
the Level-2 *"caller capability of the chain"* where §6.8's table puts *"a continuation's onward leg"*
in row 2.
