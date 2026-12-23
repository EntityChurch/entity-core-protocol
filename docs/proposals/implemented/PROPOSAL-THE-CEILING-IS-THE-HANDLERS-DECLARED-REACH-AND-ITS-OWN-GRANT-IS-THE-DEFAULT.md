# PROPOSAL — row 1's ceiling is the handler's declared reach, and its own grant is the default

**Proposes:** §6.8 row 1's ceiling is the handler's **serve bound** — its manifest `max_scope` when
declared, and its own grant when not. A handler whose caller-serving reach exceeds its own grant MUST
declare it. The row-1 discriminator is stated as *whose authority the access exercises*, so a
standing capability a principal armed is row 1's caller half. Resolves the conflict recorded in
`PROPOSAL-ROW-ONE-IS-TWO-AUTHORITIES-AND-THE-ALGORITHM-TAKES-ONE` §5.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.2`**, with D2a as `0.8.3.3` · revision 2.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §3.7, §6.1, §6.3, §6.7, §6.8, §9.1; `ENTITY-NATIVE-TYPE-SYSTEM.md`
(the `system/handler` field table); extension half in `entity-system-architecture` (`EXTENSION-TREE` §8,
and the handlers whose reach exceeds their own grant).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that registers handlers or implements a handler-level path check.

**Answers:** `A-26` (arch board) — found classifying the extension half of `0.8.3.1`.
**Supersedes:** `0.8.2.24`'s *"Row 1's ceiling is the executing handler's OWN GRANT … It is not
`max_scope`"* (`PROPOSAL-THE-REFUSAL-IS-WHAT-PUTS-THE-MECHANISM-BACK-AND-THE-CEILING-WE-NAMED-IS-NOT-THE-ONE-THAT-BINDS`
`N5`). Its conclusion that the ceiling is **never absent** is kept; its identification of the ceiling
with the own-behalf grant is withdrawn.

---

## §0 Summary

| | |
|---|---|
| **The conflict** | Row 1 = caller capability ∩ the handler's own grant (`0.8.2.24`). `EXTENSION-COMPUTE` §6.2, `-TRANSACTION` §4.3 and `-REVISION` §10 give their handler a **narrow** own grant by design and serve callers anywhere the caller's capability reaches. Together: caller-serving access in those handlers is deny-all. |
| **Why nobody saw it** | Census (§3): no built-in handler in any ground-up seat declares `max_scope`, and compute, continuation and revision run on the wildcard default self-grant in all three. The ceiling has been vacuous everywhere it runs. |
| **Root cause** | The manifest carries **two** scopes built against two opposite threats (§1). `0.8.2.22` generalized one (`max_scope`) into the other (the own grant) without saying why; `0.8.2.24` ruled on that sentence's text. |
| **Ruling** | Row 2 = the own grant, alone. Row 1 = the principal's capability ∩ the **serve bound** = `max_scope` if declared, else the own grant. **Never absent.** A handler whose reach exceeds its own grant MUST declare `max_scope`. |
| **What it costs** | Nothing on the wire. Handlers that serve beyond their own grant add one manifest declaration. `FM-P10`'s fail-closed property holds everywhere the bound is the default, and is given up — explicitly — only on the paths a declared reach adds. |

---

## §1 First principles — two threats, two scopes

A handler touching a path can be doing one of two things, and each has its own failure:

| | the handler acts … | the failure | guarded by |
|---|---|---|---|
| **T1** confused deputy | **for a principal** (a caller) | the handler spends **its own** authority where the principal had none | row 1's **caller half**: the principal's capability MUST cover the path |
| **T1′** reverse deputy | **for itself** | the handler spends **the principal's** authority on its own business | row 2: its own grant, alone |
| **T2** over-reach | **for a principal** | a partially-trusted or buggy handler, directed by a broad caller, reaches far outside its purpose — *"limited only by what the requester happened to be authorized for"* | a **bound on the handler's reach for callers** — row 1's ceiling |

T1 and T1′ are about **whose authority is spent**. T2 is about **how far the handler may go when
spending someone else's**. They need different objects:

- The **own grant** (`internal_scope` → `system/capability/grants/{pattern}`) is the authority the
  handler **spends for itself**. Least privilege says it is as small as the handler's own work.
- The **serve bound** (`max_scope`) is how far a caller **may direct** the handler. It authorizes
  nothing; it only narrows.

**These are the same object only when a handler's own work and its reach for callers coincide.** For a
single-purpose handler they do — which is why an entity-native handler, whose `internal_scope` is both,
already enforces its own grant as the ceiling on a caller's capability (the `compute/apply` dual check).
**For a general-purpose service they do not:** compute evaluates a caller's expression and stores
wherever the caller directs, while its own work is `system/compute/processes/*`. Forcing one object to
be both leaves exactly two choices, and both are wrong:

- **Own grant wide enough to serve** — then row 2 spends that width **with no caller in the loop**.
  For compute that is every reactive re-evaluation and every installed expression running with
  wildcard authority: the capability-bypass vector `EXTENSION-COMPUTE` §6.2 forbids by name.
- **Own grant narrow** — then row 1 is deny-all.

**So the two scopes are not redundant; they are the answer.** Compare the options on the axis that
matters: widening the grant exposes *every autonomous access, always*; declaring a reach exposes *only
a misfiled own-behalf access, only when a caller whose capability covers the path is present, and only
on the paths the declaration adds*. The first is strictly worse.

### Why the ceiling must still never be absent

`0.8.2.24`'s argument is right and is kept: an optional ceiling is a ceiling most handlers do not have,
and `FM-P10` shows the ceiling is what turns a discriminator error into a refusal instead of an
escalation. **An absent `max_scope` therefore defaults to the own grant** — fail-closed. A handler that
forgets to declare a wider reach is **refused** (visible, an availability failure), never silently
widened. The default is also exactly the entity-native behaviour the corpus already specifies.

## §2 Design history, read before ruling inside it

Searched: the pre-split archive (`v6.0`/`v7.0` core revisions; `v0.01`–`v5.0` and `deprec/` carry
neither field), this corpus and the architecture corpus (specs, guides, proposals, research, the design
register), and the paper corpus's notes.

- **`max_scope`** was introduced (v6.0 core revision, *handler max scope*) against **T2**: *"When
  installing a domain handler, the peer operator may not fully trust the handler code … A malicious or
  buggy handler could access paths far outside its intended domain, limited only by what the requester
  happened to be authorized for."* Mechanism: the view-tree intersection. *"Absent = unscoped."*
- **`internal_scope`** was introduced a revision later against the **opposite** failure — the pure
  intersection starved a handler's own work (*"the caller shouldn't need … `system/types/*` just to
  call `validate` … the setuid pattern"*). The review that introduced it built the grant as
  **`internal_scope ∪ max_scope`** and stated *"the handler grant is ALWAYS the ceiling."*
- **The union never reached the spec** — the grant is built from `requested_scope` or `internal_scope`
  (§6.2). And the compute arc later found the union's consequence, in the other direction: an expression
  *"should have exactly the caller's authority, not the compute handler's broader system-level grant,"*
  which is why `EXTENSION-COMPUTE` §6.2 forbids a wildcard own grant.
- **`0.8.2.22`** derived row 1 from the view-tree intersection (request ∩ `max_scope`) and
  *"generalized `max_scope` to the executing handler's own grant"*, with no argument for the
  generalization. **`0.8.2.24`** was asked to confirm or reject the view-tree reduction and answered
  from the generalized sentence — correctly on its own terms, never on the design.

**No document in any searched region proposes defaulting an absent `max_scope` to the own grant.** The
nearest are the unwritten union (the reverse direction) and folding `max_scope` into the grant at
install.

## §3 Census — what the ground-up seats actually do

Read from source at `entity-core-go` `6da96a7`, `entity-core-rust` `69a15f7`, `entity-core-py`
`7da380f`. Their measurements, not re-run here beyond reading.

| | go | rust | py |
|---|---|---|---|
| `max_scope` read at runtime | only as the **served scope advertised to a counterpart** (a second meaning) | never | **as the grant itself** (`grants = max_scope or default`) |
| caller-serving path checks | one authority | one authority, and only for wire requests | **two** (caller, then own grant) — except compute |
| compute / continuation / revision own grant | default wildcard | default wildcard | default wildcard |

**Consequences for this ruling:** every seat's observable behaviour is unchanged by it today, because no
built-in declares `max_scope` and the own grants in question are wildcards. The seat that treats
`max_scope` as the grant must separate the two; the seat that gives it a counterpart-advertisement
meaning must not let that meaning become a ceiling by accident. **Three implementation findings from the
same read are recorded for routing (§6), not ruled here.**

## §4 The deltas

| # | site | change |
|---|---|---|
| **D1** | §3.7 `system/handler.max_scope` comment | *Absent = unscoped; system handlers SHOULD NOT set it* → the serve bound; absent = the own grant; a handler whose caller-serving reach exceeds its own grant MUST declare it; a bound, never an authority |
| **D2** | §6.3 — new `serve_bound` | returns `max_scope` as a grant set when declared, else the handler grant |
| **D2a** | §6.3 `serve_bound` comment — **`0.8.3.3`**, found reviewing the extension half | the context name `ctx.serve_bound`, which the extension pseudocode uses and nothing defined |
| **D3** | §6.3 `check_caller_path`, `filter_listing`, the row-1 `[MUST]` paragraph, the parameter comment block | the second authority is `serve_bound(…)`, not `handler_grant` |
| **D4** | §6.8 table row 1 | ceiling = the serve bound; the caller half is **the capability of the principal the access serves** — a live caller's verified capability, or a standing capability a principal armed for the handler to exercise (an installation grant, a continuation's `dispatch_capability`), never a propagated one |
| **D5** | §6.8 table row 2 | *"a continuation's onward leg"* is reworded: the continuation handler's own dispatch gate is its grant; the **paths** the onward leg touches exercise `dispatch_capability` and are row 1 |
| **D6** | §6.8 `0.8.2.24` ceiling paragraph | rewritten: the ceiling is never absent **because it defaults to the own grant**; the own grant is not the ceiling where a reach is declared |
| **D7** | §6.8 misclassification paragraph (`FM-P10`) | *strictly more than row 2* holds where the bound is the default; a declared reach gives it up on the paths it adds, which is why it is a declaration |
| **D8** | §6.8 *Authority only narrows* | the chain for a caller-serving access is principal → (∩ serve bound) → effective, not handler grant → effective |
| **D9** | §6.7 structural-enforcement + handler-level scoping notes | view tree scoped to caller ∩ serve bound |
| **D10** | §6.1 entity-native paragraph | *"regardless of the caller's capability … voluntary restriction"* is the pre-`0.8.2.21` model; an access the expression makes in service of the caller is row 1, whose ceiling here is the default (the handler grant) |
| **D11** | §9.1 authority-selection row and listing row | restated |
| **D12** | `ENTITY-NATIVE-TYPE-SYSTEM` `system/handler` field table, `max_scope` row | same as D1 |

**Extension half (`entity-system-architecture`):** `EXTENSION-TREE` §8.1/§8.5 (effective grants =
caller ∩ serve bound; the `0.8.2.24` note replaced); `EXTENSION-COMPUTE`, `-TRANSACTION`,
`-REVISION`, `-SUBSCRIPTION` declare their reach; the call-site sweep `0.8.3.1` held.

## §5 What this does NOT do

- **It does not touch the Level-1 dispatch gate** (§1.4 PD-2, §6.8 *Propagated caller capability is not
  a dispatch gate*). Which grant authorizes a sub-dispatch leaving a handler is unchanged.
- **It does not sign or store the serve bound as a capability.** A bound narrows a capability that is
  itself verified; it confers nothing, so it needs no signature. It lives in the handler entity with the
  rest of the handler's private configuration. An operator MAY narrow it at registration, as for the grant.
- **It does not close the entity-native caller half.** D10 states the rule; the compute evaluator runs
  an entity-native expression under the handler grant and offers the caller capability for the
  expression to apply, so **the caller half there has no enforcing operation**. Recorded as a finding on
  the compute surface, which is parked; not ruled here.

## §6 Findings from the census, for routing — not rulings

1. **`entity-core-rust` — a continuation advance's local path checks appear not to use
   `dispatch_capability`** (`EXTENSION-CONTINUATION` §3.6b): the local onward dispatch runs under the
   continuation handler's grant with the parent's caller capability. Inferred from reading, not driven.
2. **`entity-core-rust` — internal sub-dispatches skip the tree handler's Level-2 check** (it runs only
   for wire requests), so a compute `store` reaching the tree by sub-dispatch may be authorized by
   compute's own grant alone — T1. Inferred, not driven.
3. **`entity-core-go` — `max_scope` carries a second meaning** (the scope advertised to a counterpart).
   Under this ruling it is a ceiling; the two must be separated before any go handler declares it.

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells).

**No cell:** the fold changes **which grant set** is passed as row 1's second authority, and which
capability is row 1's first. Neither is an axis of the table — L2 models one call over one grant, and
the set's identity is not a cell. The L2 cells this crosses are the 28 already disclosed by
`0.8.3.1`, all `no vector`, and their state is unchanged. The requirement the fold adds to the check
set is §7's case 1.

## §7 Conformance — what a check must discriminate

1. **Declared reach serves** — a handler whose own grant covers only its namespace and whose
   `max_scope` covers `P`: a caller whose capability covers `P` is **allowed**. Under `0.8.2.24` it was
   refused.
2. **Default bound binds** — the same handler **without** `max_scope`: the same access is **refused**.
3. **Reach never authorizes** — a caller whose capability does **not** cover `P`, handler `max_scope`
   covering `P`: **refused**.
4. **Standing authority** — a continuation advance touching `P`: allowed iff `dispatch_capability` and
   the target handler's serve bound both cover `P`, whatever the triggering delivery's capability.

## §8 Impact

- **Wire:** none. **Codes:** none.
- **Implementations:** unchanged behaviour today in all three ground-up seats (§3). A seat that treats
  `max_scope` as the grant separates the two. Handlers that serve beyond their own grant declare
  `max_scope` in their manifests.
- **Breaking:** relative to `0.8.2.24`, **strictly more permissive** — a declared reach can allow what
  the own-grant ceiling refused; the default is identical to `0.8.2.24`.
