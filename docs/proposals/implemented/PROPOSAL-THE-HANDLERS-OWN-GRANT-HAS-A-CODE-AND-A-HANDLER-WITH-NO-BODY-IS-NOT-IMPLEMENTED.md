# PROPOSAL — the handler's own grant has a code, and a handler with no body is not implemented

**Proposes:** (1) `permission_denied` is defined in §3.3's 403 row as the code for one failure — **the
executing handler's own grant is missing or fails §6.8 validation** — and is not a spelling of the
caller-side `capability_denied`. (2) A handler that resolves but has **no runnable body** answers
**`501 unsupported_operation`**.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.6`** · revision 1. **Revision 4 FOLDED 2026-10-01 as `0.8.3.19`** — §9; it corrects §8.3. **Revision 3 FOLDED 2026-10-01 as `0.8.3.17`** — §8; read it first. **Revision 2 FOLDED 2026-10-01 as `0.8.3.13`** —
§7 corrects the census, the rationale and the §3.3 row, and pins the order revision 1 drew but did not state.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §3.3, §6.1, §6.8, §9.1; extension half in
`entity-system-architecture` (`EXTENSION-COMPUTE` §3.3, `EXTENSION-CONTINUATION` §3, `GUIDE-CAPABILITIES`,
`GUIDE-COMPUTE-PROGRAMMING`).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that dispatches to a handler, or implements compute install.

**Answers:** `entity-core-keystone` `KS-60` ask 1
(`HANDOFF-TO-ARCH-2026-09-09-h1-measured-and-the-unspecified-code-vocabulary`); arch board `N-4`. KS-60's
asks 2 and 3 were already answered by §3.3's undefined-spelling rule (`0.8.2.9`) and are not reopened.
**Found alongside:** §6.1 and §6.8 mandate `permission_denied`, which §3.3 never defined — the core
specification violating its own undefined-spelling rule at a wire-visible site.

---

## §1 First principles

**A code exists to select a remedy** (§4.7's premise, and §3.3's *default-code force* paragraph).

- **The caller's capability does not cover the request → `capability_denied`.** The remedy is the
  caller's: obtain a wider capability.
- **The handler's own grant is missing or invalid → a different failure with a different owner.** No
  capability the caller obtains fixes it; the operator who installed the handler does. Folding it into
  `capability_denied` tells the caller to fix something it cannot. So it takes its own code, and the code
  every seat already emits for it is `permission_denied`.
- **Both are `403`**: each is an authorization DENY at request time (§5.2a), and neither is an
  authentication failure.

**A handler that resolves but has no runnable body** — no bound native body, an `expression_path` that
does not resolve, an expression the peer cannot evaluate — is the 501 row's own definition: *a handler
IS registered at the path and does not implement the named operation*, here. `404 handler_not_found`
would assert that no handler exists, which is false, and a client that branches on it looks elsewhere
for a handler that is present. The remedy 501 selects — *this peer will not run that operation here* —
is the true one.

## §2 Census

Read from source, not driven: `entity-core-go` `6da96a7`, `entity-core-rust` `69a15f7`, `entity-core-py`
`7da380f`, `entity-system-architecture` `cba370f`.

| use | where | meaning | under this proposal |
|---|---|---|---|
| dispatch, handler grant missing/invalid | core §6.1 step 1, §6.8; go `core/protocol/execute.go` (`403`); py `capability/grant_signing.py`, `peer/peer.py` | the handler's own grant | **unchanged — now defined** |
| compute install, caller capability does not cover an impure op | `EXTENSION-COMPUTE` §3.3 (five `403`s); rust `extensions/compute/src/lib.rs`; go `ext/compute/errors.go`; py `entity_handlers/compute.py` | the **caller's** capability | **→ `403 capability_denied`** |
| guide error tables | `GUIDE-CAPABILITIES`; `GUIDE-COMPUTE-PROGRAMMING` | the caller's capability | **→ `capability_denied`** |
| `compute/error{code: permission_denied}` inside a `200` | `EXTENSION-COMPUTE` §4, §6; both compute guides; all three compute engines | compute's error-**value** vocabulary, not a wire code | **unchanged** — a different registry |
| continuation leg with a revoked `dispatch_capability` | `EXTENSION-CONTINUATION` §3 comment | refused by `verify_request` | **→ "refused under §5.2a"** — the comment named a code core never emits there |

The cohort's no-body spellings (`no_handler_body`, `handler_not_found`, `unsupported_operation`,
`not_implemented`) and the adjacent `expression_not_found` / `unsupported_expression` are measured in the
filing document; all but `unsupported_operation` are already non-conformant under `0.8.2.9`, and this
proposal names which row they fall back to.

## §3 The deltas

| # | site | change |
|---|---|---|
| **D1** | §3.3 403 row | adds `permission_denied` — *the executing handler's own grant is missing or fails §6.8 validation*; not a synonym of `capability_denied`, which is the caller's |
| **D2** | §3.3 501 row | a handler that resolves with no runnable body is this row |
| **D3** | §6.1 entity-native step 1 | `→ 403 permission_denied (§3.3)` |
| **D4** | §6.1, new paragraph after the native/entity-native split | *No runnable body `[MUST]`* — the three cases, `501 unsupported_operation` |
| **D5** | §6.8 handler-grant validation, both sentences | `403 permission_denied (§3.3)` |
| **D6** | §9.1 unimplemented-operation row | includes the no-body case |

**Extension half (`entity-system-architecture`):** `EXTENSION-COMPUTE` §3.3 install refusals and the CP1
comment → `capability_denied` (version bump); `EXTENSION-CONTINUATION` §3 step-5 comment; the
`GUIDE-CAPABILITIES` and `GUIDE-COMPUTE-PROGRAMMING` tables.

## §4 What this does NOT do

- **It does not touch `compute/error` value codes.** `permission_denied` inside a `compute/error` is
  compute's own vocabulary for an in-evaluation denial at `200`; it is not a wire `code`.
- **It does not pin a default code for `503`.** §3.3's 503 row has none, so an undefined 503 spelling
  has no default to fall back to. Recorded as a finding; no seat has asked, and the one undefined 503
  code in the filing measurement belongs to a generated peer's outbound path.

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells).

**No cell:** the fold names codes for refusals the cell table already models as DENY. The table records
the verdict, not the `code` it is spelled with, and the no-body disposition is not a scope cell.

## §5 Conformance — what a check must discriminate

1. **Handler grant absent** — a registered handler with no grant at `system/capability/grants/{pattern}`,
   caller fully authorized: **`403 permission_denied`**.
2. **Caller not covered** — the same handler with a valid grant, a caller whose capability does not
   cover the operation: **`403 capability_denied`**. Cases 1 and 2 together are the discriminating pair;
   either alone passes a peer that emits one code for both.
3. **No body** — a handler entity whose `expression_path` names an absent entity, caller authorized:
   **`501 unsupported_operation`**, never `404`.
4. **Compute install** — a caller whose capability does not cover an impure read the expression makes:
   **`403 capability_denied`**.

## §6 Impact

- **Wire:** the compute install refusal changes code (`permission_denied` → `capability_denied`) in all
  three seats. Core dispatch is unchanged: the handler-grant code is what go and py already emit.
- **Generated peers:** the no-body spellings move to `501 unsupported_operation`.
- **Breaking:** compute install's refusal code; and any peer answering `404` for a resolved handler with
  no body.

---

## §7 Revision 2 — the census was false, and three things the text left loose

Reviewed adversarially before routing, against the three ground-up trees at the same commits §2 cites.

### §7.1 The census — no seat emits the defined code today

Revision 1 said *"Core dispatch is unchanged: the handler-grant code is what go and py already emit."*
**That was asserted, not read.** In source:

| seat | handler grant missing or invalid | resolved handler with no runnable body |
|---|---|---|
| go | `permission_denied` only when the grant is present and **invalid**; a **missing** grant on an entity-native handler goes on the wire as the undefined code `missing`; a missing grant on a language-native handler is passed over and dispatch proceeds; a bound pattern with no grant entity is `500 missing_entity` | `404 not_found`, at resolution, **before** `check_permission` |
| rust | `403 capability_denied` (entity-native); `None` passed through to language-native handlers, which dispatch | `404 handler_not_found` |
| py | `403 capability_denied` (`_authorize_handler_grant` → `ExecuteResponse.forbidden`) | falls through to registry lookup; not driven |

So **the defined code changes behaviour in all three**, and two seats dispatch language-native handlers
with no grant — against §6.8's *"Before invoking a handler, the dispatcher MUST verify the handler's grant
entity"*, which has no native-handler exception. Revision 1's routed consequence (compute install only) was
a fraction of the work. **All of it is owed to the cohort, not only compute install.**

### §7.2 §1's premise — `permission_denied` is not a §5.2 DENY

§1 said both codes are *"an authorization DENY at request time (§5.2a)."* `0.8.3.7` then said the
opposite — that `permission_denied` is **not** on the §5.2 path — and the §3.3 403 row was left listing it
among *"more-specific authorization codes"* under the heading *"request-time authorization DENY (§5.2)."*
`0.8.3.7` is right: §6.8's validation is not an evaluation of the caller. **The row now carries the §5.2
DENY codes, and then `permission_denied` as a separate 403 outside that set.**

### §7.3 The remedy rationale was overbroad — the line is "did a coverage check run"

Revision 1 split the codes by **whose remedy** — the caller's for `capability_denied`, the operator's for
`permission_denied`. That is false at two sites already in the corpus: `check_caller_path` (§6.3) denies
when the **serve bound** fails, which is the operator's remedy and is correctly `capability_denied`; and
`EXTENSION-HISTORY` Appendix A's refusal when the history handler's own (valid) grant does not cover an
access is `capability_denied`. **The real line is whether a coverage check was evaluated.**
`capability_denied`: a check ran and denied. `permission_denied`: the handler holds no valid credential,
so no check can run on its authority. Under that line every existing site is already right — including
compute install's caller-side failure, which `arch` corrected to `capability_denied`.

### §7.4 The order is pinned `[MUST]`

§6.5's chain draws *check permission → resolve handler grant → handler processes operation* and nothing
said the first edge is normative. A peer that validates the grant first answers a caller with **no**
authorization `permission_denied` for a handler whose grant is broken and `capability_denied` for one whose
grant is fine — an oracle over the operator's configuration, the same shape `0.8.2.30` closed for `501`.
**The grant is validated after `check_permission` and before the handler step**, which also settles the
case revision 1 left open: a handler with neither a valid grant nor a runnable body is
`403 permission_denied`, not `501`.

### §7.5 What the filing asked, re-read

The tracker carried *"asks 2+3 answered at 0.8.2.9."* Ask (c) — may a seat mint a code — is answered by
0.8.2.9's fallback rule. **Ask (b) — does the retired-spelling list reach the no-body case — was not
decidable until revision 1 placed no-body in the 501 row.** It is answered by revision 1, not by 0.8.2.9.

### §7.6 Conformance — added to §5

- **Order:** a caller with no covering capability, at a handler whose grant is missing: **`403
  capability_denied`**, never `permission_denied`.
- **Both missing:** a covered caller, at a handler with no grant and no runnable body: **`403
  permission_denied`**.
- **Native handlers too:** a covered caller at a language-native handler whose grant is absent:
  **`403 permission_denied`** — not a dispatch.

### §7.7 Impact of revision 2

- **go:** a missing grant answers `403 permission_denied` (not `missing`, not `500 missing_entity`, and
  not a pass-through for language-native handlers); no-body answers `501` after `check_permission`, not
  `404` at resolution.
- **rust:** handler-grant refusal `capability_denied` → `permission_denied`; language-native handlers
  are refused, not dispatched, without a grant; no-body `404` → `501`.
- **py:** handler-grant refusal `capability_denied` → `permission_denied`; no-body to be driven and
  answered `501`.
- **All three compute engines:** install's caller-side failure → `capability_denied` (unchanged from
  revision 1's routing).

---

## §8 Revision 3 — the homes `0.8.3.13` left stale, the Level-2 property, and a null authority

`entity-core-keystone` reviewed revision 2 against `0.8.3.13`
(`ROUTING-2026-10-01-a-entity-system-architecture-the-review-you-asked-for-two-rulings-pushed-back-the-connect-order-is-not-total-yet-and-gos-worklist-is-half-done`
§2.4 and §3 item 4). Folded as `0.8.3.17`. `0.8.3.14` already carried the §9.1 connect exception.

### §8.1 Stale homes

- **§6.6 item 2** read *"a handler whose grant chain does not cover the request returns `403
  capability_denied`"*. Read alone, it gives a missing **handler** grant the caller's code, which
  contradicts §6.8. It now names both failures and both codes, in §6.5's order.
- **§6.5's `0.8.3.13` paragraph** said the `501` oracle is *"below"*. It is above.

### §8.2 Level 2 — keystone's case is real, but it is not the `0.8.2.30` shape

Keystone's input: a caller holding `{handler: local/files, op: get}` with no resource coverage for `get
local/files/secret`. It sees `permission_denied` if the handler's grant is missing, `501` if there is no
body, and `403 capability_denied` (Level 2) if both are present. They call this *"the `0.8.2.30` oracle
shape, for path authority."*

**Reasoned from the ground up, it is not.** `0.8.2.30` and `0.8.3.13` closed an oracle over the handler's
state, held by a caller with **no** authority over that handler. Here the caller is **admitted** to the
handler and operation by `check_permission`. The handler state it learns:

- is **path-independent**, the same answer on every path;
- is therefore observable to that caller on any request it is entitled to make.

What the caller is not entitled to is facts about `local/files/secret`, and none of the three answers
depends on that path. **So the order is kept, and the property is stated:** for a path the caller has no
authority over, the response is a function of the caller's capability and the handler's state alone. The
`MUST` that makes it a property rather than an accident is that **no answer may depend on the path's
existence or content before its Level-2 check passes**. For example, a handler that looks the path up
before checking it, and answers `404` for a missing one, breaks it.

**For `entity-core-formalization`:** this is the property to model.
`ROUTING-2026-10-01-c-entity-core-formalization-your-five-core-findings-are-folded-p10-is-now-qualified-and-three-new-orderings-want-a-model`
§3.3 offered the Level-1 property. This statement supersedes that offer.

### §8.3 A null or undecodable authority denies

`check_path_permission` iterated `authority.data.grants` and did not say what a null authority is.
`entity-core-go`'s compute install was read wrapping the whole caller check in *"if the caller cap is
non-zero"*, so an absent or undecodable capability skipped it. No wire path to that state was found, but
the shape is fail-open. **First principles:** an absent authority grants nothing, and the loop already
returns `DENY` over no grants. The text now says so explicitly, so every row-1 site, including
`EXTENSION-COMPUTE`'s install refusals, fails closed on it with no edit of its own.

| # | site | change |
|---|---|---|
| **D5** | §6.6 item 2 | names `permission_denied` (handler grant) and `capability_denied` (caller), in §6.5's order |
| **D6** | §6.5, `0.8.3.13` paragraph | *"below"* → *"above"* |
| **D7** | §6.5, new paragraph | Level-1/Level-2 observation property `[MUST]` |
| **D8** | §6.3 `check_path_permission` | a null or undecodable authority → `DENY` |

### §8.4 Conformance — added to §5

- **Level 2:** a caller admitted for the handler and operation, with no resource coverage for path `p`,
  gets the same answer whether `p` exists or not, in each of the three handler states.
- **Null authority:** a row-1 check reached with an absent caller capability (an in-process sub-dispatch
  harness) → `DENY` (`403 capability_denied` at the surface).

**Impact:** go's compute install drops the non-zero guard. A seat that looks a path up before its Level-2
check and answers `404` changes. **Census not taken** for the latter. **Cell disclosure:** the Level-2
property crosses the L2 cells already disclosed by `0.8.3.1`, all `no vector`. No new cell.

---

## §9 Revision 4 — the sibling primitive `0.8.3.17` did not reach

Folded as `0.8.3.19`. Raised by all three reference implementations at once: each moved every
`EXTENSION-COMPUTE` install refusal, the absent-caller-capability arms included, to `capability_denied`,
and asked for a ruling on those arms because 3.34's pseudocode names only an **uncovered** caller.

### §9.1 §8.3's claim was half true

§8.3 said a null authority now fails closed at *"every row-1 site, including `EXTENSION-COMPUTE`'s
install refusals, … with no edit of its own."* That is true of every install arm that calls
`check_caller_path`, which reaches `check_path_permission` and its D8 guard. **It is not true of the
handler-target arm**, which pre-flights a dispatch with core's `check_grant_covers` (§5.2). That
function iterated `capability.data.grants` with no statement of what an absent capability is: the
same fail-open shape D8 closed, in the primitive next to it.

### §9.2 Why only this one

The core pseudocode has four loops over a capability's grants:

| primitive | its capability comes from | null reachable? |
|---|---|---|
| `check_permission` (§5.2) | the request, after `verify_request` | no — verified upstream |
| `is_attenuated` (§5.6) | two decoded links of a chain being walked | no — decoded by the walk |
| `check_path_permission` (§6.3) | the caller of the check | yes — guarded at D8 (`0.8.3.17`) |
| **`check_grant_covers` (§5.2)** | **the calling extension, typically `ctx.caller_capability`** | **yes — unguarded until now** |

### §9.3 The edit, and what it settles

| # | site | change |
|---|---|---|
| **D9** | §5.2 `check_grant_covers` | a null or undecodable capability → `DENY`, with a comment saying why this primitive needs the guard and `check_permission` does not |

**So the cohort's reading is the specified one.** With D8 and D9 both in place, every refusal in
`EXTENSION-COMPUTE` 3.34's install pseudocode returns `403 capability_denied` on an absent, undecodable
or uncovered caller capability, from landed text alone. `EXTENSION-COMPUTE` needs no edit.

**Conformance — added to §5:** an in-process compute install whose expression applies a handler target,
reached with no caller capability → `403 capability_denied`. **Impact:** none on the three reference
implementations, which already answer this. A seat that guards `check_grant_covers`' caller with
*"if the capability is present"* changes. **Cell disclosure:** crosses the compute-install cell that
`0.8.3.17`'s null-authority row already crosses. No new cell.
