# PROPOSAL — the connect surface: four §4.7 rows the wire cannot gate, and whether §4.6's numbering is an order

**Status:** **FOLDED 2026-09-02** as **`0.8.2.4`**. Edits A–F landed, plus two §4.5 edits absorbed at
the fold (**§9**, `entity-core-py` SA-PY-31 / SA-PY-32). The §7 fold gate is discharged — and it was
discharged in a way the proposal did not ask for; see §9.3.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` (§4.5, §4.6, §4.7, §9.1).
**Would land as:** `0.8.2.3 → 0.8.2.4` (the arch-managed fourth component).
**Finding ID:** **FM-2**. Successor to `PROPOSAL-CONNECT-ERROR-CODE-RECONCILIATION` (FM-1, folded
`0.8.2.1`), which reconciled one row of §4.7 and left the table's other contradictions unexamined.
**Absorbs:** `entity-core-go` spec-issues **`2026-09-01-b`** (four rows) and **`2026-09-01-c`** (step
ordering), the latter concurred by `entity-core-rust`
(`authenticate_signing_key_mismatch_is_step_2`) and `entity-core-py`.

---

## 0. Why this exists — FM-1 fixed the row that was contradictory and not the table that was unread

§4.7 declares itself *"a **normative MUST-emit contract**"* of ten rows. FM-1 reconciled row 10's
example against §4.6 step 1. Building the probe family for the rest (`entity-core-go`, G-28) drove
rows 7/8/9 green and found that **four of the remaining rows cannot be shipped as wire checks at
all** — not for want of a test, but because the table and the rest of the specification disagree, or
the row has no constructible input.

**That is the `spec census` `unobserved-must` row, arrived at from the other direction.** A ten-row
MUST-emit contract of which one row was driven is not a contract; it is an enumeration nobody has
tried to satisfy. Trying to satisfy it is what produced this.

---

## 1. Row 3 — `incompatible_key_type` describes a failure the negotiation model no longer has

**§4.7 row 3:** *"No common key types"* → `incompatible_key_type` / 400.
**§4.5:** a hello whose `key_types` accept-set excludes the responder's own key_type → **`400
unsupported_key_type`**, *"per §4.7"* — citing the table it contradicts.

**The ruling: retire row 3. `unsupported_key_type` (row 4) is the code, and §4.5 is already right.**

**Derivation, and the parallel with row 2 is the trap.** Rows 2 and 3 look symmetric — *"no common
hash formats"* / *"no common key types"* — so the tempting fix is to make §4.5 emit
`incompatible_key_type` and keep the pair consistent. **§4.5 abolished that symmetry deliberately and
says so at length:**

> *"`hash_formats` … **Single active value** … The intersection is taken in the initiator's
> preference order."* → empty intersection → `incompatible_hash_format`.
> *"`key_types` … A `key_type` **is** identity-bound … `key_types` therefore advertises the set of
> `key_type`s a peer can **verify**, not a value to be collapsed to one. The negotiation requirement
> is **mutual verifiability**."* → own key_type absent from the other's set → `unsupported_key_type`.

Under the accept-set model **there is no "common key type" to fail to find.** The failure is *"you
cannot verify the algorithm my identity is bound to"* — which is `unsupported_key_type`, exactly what
row 4 names and what §4.5 mandates. **Row 3's own description encodes the intersection model §4.5
replaced**, which dates it: it is pre-v7.69 residue that the negotiation rewrite did not sweep (L23).

Row 2 is **unaffected** and stays: `hash_formats` really is an intersection, and §4.5 pins
`incompatible_hash_format` for it in terms.

**Corroboration, cited last (L18):** all three ground-up trees emit `unsupported_key_type` and gate it
three-way (`negotiation.keytype_disjoint_reject`); `incompatible_key_type` appears in no tree and, in
the corpus, in **exactly one place — the row being retired.**

## 2. Row 1 — `incompatible_protocol` has a defined trigger; three peers do not implement it

**§4.7 row 1:** *"Incompatible protocol versions"* → `incompatible_protocol` / 400.
**`entity-core-go`'s ask:** is this aspirational, given `entity-core/1.0` is the only version?

**The ruling: it is not aspirational. The trigger is already normative, and this is a conformance gap
in three trees.** §4.5's negotiation table states it outright:

| Field | Required | Default | Negotiation |
|---|---|---|---|
| `protocols` | Yes | — | **Intersection, must be non-empty** |

*"Must be non-empty"* is the trigger, and it is **constructible today with one version in
existence**: a hello offering only `entity-core/99.0` has an empty intersection with a responder
supporting only `entity-core/1.0`. The responder MUST reject `400 incompatible_protocol`.

**Measured (arch, 2026-09-01, source read):** the string `incompatible_protocol` occurs in **no
ground-up tree**, and the Go responder reads `hello.protocols`, echoes it back, and validates nothing.
A peer therefore completes a handshake with a counterparty that speaks no protocol version it
supports, deferring the failure to the first EXECUTE — where it surfaces as something else.

**This row needs no spec change.** It needs the check §4.5 already requires, and it is gatable.

## 3. Row 5 — the row's own parenthetical names a surface that is not the handshake

**§4.7 row 5:** *"Unsupported `content_hash_format` (v7.66 §1.2 dispatch)"* →
`unsupported_content_hash_format` / 400.

**The ruling: the pair stands; the row is scoped.** §4.7's own precedence note says the table is
authoritative *"for connection-handshake failures"* — and this row's parenthetical names **§1.2
dispatch**, which is an ingest surface reached on any frame, not a handshake step. `entity-core-go`
established that no connect ingest path dispatches on `content_hash_format`, and that the entity
builders refuse to author an entity under an unallocated format at all, so a probe cannot construct
the input the ordinary way.

**A row in a handshake table that no handshake can reach reads as a handshake obligation no
conformant peer can be driven to exhibit.** Edit C states its surface.

## 4. Row 10 — the row names two different failures and gives them one code and one status

**§4.7 row 10:** *"Out-of-order operation — e.g. a second `hello` after `hello_done`, **or an unknown
connect operation**"* → `connection_sequence_error` / 400.
**`entity-core-go` emits 409** for the out-of-order path and asks which is authoritative.

**The ruling: split the row. It is not a one-value question, and answering it as one is what makes
either answer wrong.**

| Input | Nature | Code | Status |
|---|---|---|---|
| A second `hello` after `hello_done` — an operation valid in itself, arriving in a state that forbids it | **state conflict** | `connection_sequence_error` | **409** |
| An **unknown** connect operation — a name the responder does not implement, in any state | **invalid request** | *the generic 400 code (§6)* | **400** |

**Derivation.**
1. **The sequence half is 409 by the table's own precedent.** Row 9, `connection_already_established`,
   is already **409** for the same class — a well-formed operation refused because of connection
   state. Two adjacent state rows at two different statuses is the inconsistency, and §4.6's Hardening
   block shows the spec already reasons in exactly this vocabulary when it rules that a **409
   state-conflict status *under-signals* a replay** and is non-conformant there. **That sentence
   distinguishes state conflicts from authentication failures; it does not argue against 409 for a
   genuine state conflict — it presumes 409 is what a state conflict gets.**
2. **The unknown-operation half is not a sequence error at all.** Nothing is out of order: the
   operation does not exist in any state. Emitting `connection_sequence_error` tells a client its
   *ordering* was wrong when its *operation name* was wrong — and §4.7's stated purpose is that
   *"clients key error handling off `result.data.code`."* A code that misdirects the client's remedy
   fails the contract the table exists to provide.

**Corroboration, cited last (L18):** all three trees emit 409 for the out-of-order path. That is not
the argument, and if all three had emitted 400 the derivation would be unchanged.

**This closes PD-1g.** The unknown-operation half needs the generic 400 code that
`EXTENSION-ROLE` and `EXTENSION-RELAY` already use and **no document declares** — filed as PD-1g and
deferred as hygiene. It is not hygiene: it is now the code a core MUST-emit row depends on. Edit D
declares `invalid_request` at core level, which is where PD-1 already put its only other use.

## 5. §4.6 — the numbering is a normative order

**The question (`2026-09-01-c`):** §4.6 states one ordering constraint outright (*"the step-0
key-type gate is ordered **before** the step-3 identity binding"*). Is the numbering itself an order —
specifically, must step 2 (signature) run before step 3 (identity binding)?

**The ruling: yes. The emitted code for an input failing more than one step is the code of the
lowest-numbered failing step.**

**Derivation, and it is in the section's own repair history.** Step 0's parenthetical records why it
exists:

> *"(Hoisted from the Hardening block below, where the MUST sat un-ordered; **a peer running the
> numbered steps in order** returned `401 identity_mismatch` for an unknown key_type.)"*

**The defect was diagnosed as an ordering defect and repaired by assigning a number.** If numbering
carried no order, renumbering would have fixed nothing — the repair only works because the numbers
are the order. The explicit *"step-0 before step-3"* sentence is emphasis on the hazard being closed,
not the section's sole ordering constraint; reading it as exhaustive makes the hoist it annotates
inexplicable.

**Second, independent hook.** FM-1 landed §4.7's precedence note: *"§4.6's per-step text is
authoritative for **which** failure a given input is."* For an input failing steps 2 and 3 that
sentence resolves nothing **unless the steps are ordered** — so the precedence rule FM-1 shipped is
incomplete without this ruling, and was written assuming it.

**Third, this surface must be pinned rather than left implementation-defined.** The two readings
diverge **across a peer boundary** — the same input yields `401 authentication_failed` from one
conformant peer and `401 identity_mismatch` from another — which is the standing rule's definition of
a latent interop bug: *a `MAY`/`SHOULD` whose two conformant readings diverge across a peer boundary
is pinned MUST.*

**Cost:** `entity-core-go` moves its identity-binding check below the signature verify
(`handleAuthenticate`); `entity-core-rust` and `entity-core-py` already conform. **`entity-core-go`
has already rebuilt the row-8 probe on a step-3-isolating input** — sign with `other`, present
`other`'s `public_key`, claim `kp`'s `peer_id` — which yields `identity_mismatch` under **either**
ordering, so the oracle is order-neutral and no check has to change with this ruling. That was the
correct move and it is why this is a ruling rather than an emergency.

---

## 6. Edits

| # | § | Delta |
|---|---|---|
| **A** | §4.7 | **Retire row 3.** Delete the `incompatible_key_type` row; note that the disjoint-accept-set failure is row 4 `unsupported_key_type` per §4.5's mutual-verifiability rule |
| **B** | §4.7 | **Row 1 unchanged; add a pointer** to §4.5's *"intersection, must be non-empty"* so the trigger is findable from the row |
| **C** | §4.7 | **Scope row 5:** its surface is the §1.2 format dispatch on ingest, not the connect handshake; it is not a handshake obligation |
| **D** | §4.7 | **Split row 10** per §4's table: sequence → `connection_sequence_error` **409**; unknown connect operation → `invalid_request` **400**. Declare `invalid_request` at core level (closes **PD-1g**) |
| **E** | §4.6 | State that the numbered steps are a normative order, and that the emitted code for an input failing several is the **lowest-numbered** failing step |
| **F** | §9.1 | Conformance rows for row 1 (protocols intersection), row 10's two halves, and the §4.6 ordering |

**Homes swept by subject (L23):** `incompatible_key_type` — one home, the row being retired.
`connection_sequence_error` — the row, plus §9.1's ordering bullet, which states *which code* and is
unaffected by the status split. `ENTITY-CORE-MACHINE-SPEC` is **retired** and is no longer a home.

---

## 7. Fold gate

1. **`entity-core-rust` and `entity-core-py` confirm the row-1 gap** — that neither validates the
   `protocols` intersection either. Arch measured go by source read and both siblings by absence of
   the code string; that is weaker evidence than a seat's own read, and row 1 is the one edit that
   adds work to all three.
2. **`entity-core-go` confirms the §4.6 reorder is as cheap as it looks** — one check moved below
   another in `handleAuthenticate`, with no other caller depending on the current order.

Neither is a build. Both are a paragraph. **No seat implements ahead of the fold**, and nothing here
is on a release path.

## 8. What this does not rule

Row 1's ruling makes a **behavioural** obligation newly gatable; it does not say what a *second*
protocol version would mean, and deliberately does not define version-compatibility beyond
§4.5's non-empty intersection. When a second version exists, that is its own proposal.

---

## 9. The fold (2026-09-02) — two §4.5 edits absorbed, one against the filing seats' recommendation

### 9.1 SA-PY-32 — `protocols` negotiates a vocabulary §4.5 never named. **Adopted.**

§4.5's row was the only normative statement about the field and never named the value being
intersected; the literal `entity-core/1.0` lives in §8.4, while the document is titled `…-V7` and
cited as `v7.66`/`v7.69` throughout. **`hash_formats` and `key_types` both name their vocabulary at
the negotiation site; `protocols` was the one that did not, and it is the one a seat got wrong** —
`entity-core-py` advertised `entity-core/7.0` from Genesis, invisible for the life of the project
**because the field was read by nothing.** §4.5 now names §8.4's identifiers inline, with the general
statement of why: *a field that is read by nothing cannot reveal a wrong value.*

### 9.2 SA-PY-31 — the absent/empty arm. **Ruled reading 2, against both seats' recommendation.**

`entity-core-go` recommended reading 1 (absent → unconstrained) and `entity-core-py` matched it.
**Ruled: absent or empty → `400 invalid_request`; non-empty disjoint → `400 incompatible_protocol`.**

**Derivation.** *(i)* §4.5 marks `protocols` **Required with no default** — unlike `hash_formats` and
`key_types`, which declare floors to fall back to. A required field that is absent is a malformed
request. *(ii)* `incompatible_protocol` asserts *"we compared and share nothing"*, and a caller that
named no version cannot be told the comparison failed — which is this proposal's own §4 argument for
splitting row 10, applied one row up. Both filing seats reached that half independently and it is
adopted verbatim. *(iii)* Accepting a handshake that cannot work and deferring the failure to the
first EXECUTE is precisely what §2 ruled against for row 1; reading 1 reintroduces it for the empty
case.

**Why go's stated rationale does not carry.** It rests on *"a legacy peer that never advertised the
field."* **There is no installed base** — the corpus's standing authoring rule is that every change is
written as the only design, with no legacy paths or migration windows. A backward-compatibility
argument has no standing here, and it was the only argument offered for reading 1.

**The measurement that decides it, and neither filing had it.** Both seats reasoned over the three
ground-up trees and concluded reading 1 was the cohort position. **The generated tier already
implements reading 2**: `entity-core-keystone`'s `csharp` and `typescript` connect handlers both
`require` the field before intersecting it, and they pass conformance today. So reading 1 was never
the cohort default — **ruling it would have made passing peers non-conformant**, and the split it
would have entrenched already existed, unmeasured, one tier away. **L16**: tier membership predicts
neither who owns a question nor who has answered it.

**`entity-core-py`'s framing is the honest one and is adopted into the record:** two seats declining to
widen an unruled divergence is **not** convergence, and recording it as agreement would be the
cohort-consistency overclaim. **Cost:** three ground-up seats add a two-line guard. The arm is dormant
in normal operation — all three emit a non-empty list by default — so this is not a flag day.

### 9.3 §7's *"no seat implements ahead of the fold"* is WITHDRAWN — it was wrong

*(Corrected 2026-09-02, operator ruling, the same day it was folded.)*

§7 asked rust and py to confirm the row-1 gap and added the sentence *"no seat implements ahead of the
fold."* **That sentence should never have been written.** This corpus's lifecycle is **proposal →
build → feedback → fold**: discovery through implementation is the method, not a deviation from it.
The seats built, and building is what produced SA-PY-31, SA-PY-32, the PD-2 constructibility answer,
and the row-8 probe rebuild — none of which a confirmation paragraph would have surfaced.

**What is true is narrower and is arch's to carry.** Enforcing `protocols` made a previously-inert
field load-bearing, so when `entity-core-go` landed row 1 its responder began refusing
`entity-core-py`'s Genesis-era `entity-core/7.0`, and **the cohort was partitioned until py's
same-day fix.** That cost is real. **The remedy is information, not a restriction:** a ruling that
makes an unread field load-bearing must state its **divergence unit** — what refuses what, between
the first seat landing it and the last — so the seats can decide whether to land together. Arch is the
only party positioned to see it coming; the sequencing decision belongs to the seats, who know what is
deployed against what.

**The mirror-image failure is the one this corpus actually has**, and it is arch's: a ruling the
cohort has implemented and confirmed, left sitting in DRAFT, makes the spec a trailing indicator of
its own cohort. That is why this proposal folded the day the seats reported rather than waiting for a
tidier gate.
