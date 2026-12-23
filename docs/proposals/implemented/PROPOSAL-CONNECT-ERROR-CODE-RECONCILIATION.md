# PROPOSAL — connect error-code reconciliation: §4.7 answers one input twice

**Status:** **FOLDED 2026-08-31** as amendment **0.8.2.1** — `ENTITY-CORE-PROTOCOL` 0.8.2 → **0.8.2.1**
(the arch-managed fourth component), `ENTITY-CORE-MACHINE-SPEC` **held at 0.8.0, partially
synchronized** (see §8.3). Items **A, B, C, D, E all landed**, plus two sites found during the fold
(§8.2). The operator sets the release number at the cut; 0.8.2 is already vendored downstream as
"published 0.8.2", so this could not ride it — re-cutting it would put two byte-sets behind one
label, the defect `entity-core-keystone` had just repaired in its own `spec-data/`.
**Post-fold corrections are in §8.** The census in §5 was superseded by wire measurement between
drafting and folding; §5 is left as written and corrected in §8.1 rather than edited in place, so
the record shows what was believed at ruling time.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` · `specs/ENTITY-CORE-MACHINE-SPEC.md`.
**Scope:** **editorial-normative reconciliation.** One parenthetical narrowed, one MUST given a
code, one enumeration completed, one precedence sentence added, one stale published table
rebuilt. **No wire renumber, no new opcode, no new status code, no new reason code** — the
locked wire core is untouched ([ADR-0002]). Every code and status named below already exists in
§4.7. What changes is *which row one input falls in*.
**Finding ID:** `FM-1` (ruled — see §6 Q3).
**Provenance:** surfaced by `entity-core-formalization` while modeling §4.7 for the first time;
machine-exhibited independently by TLC, Apalache and Spin; corroborated there by a source-read
census of the 46-peer keystone cohort plus `entity-core-{go,rust,py}`. Drafted for arch review as
`entity-core-formalization` `b99bb64`
(`docs/status/PROPOSAL-DRAFT-2026-08-30-CONNECT-ERROR-CODE-RECONCILIATION.md`), with the
supporting census in `docs/status/ROUTING-2026-08-30-PREHELLO-AUTHENTICATE.md`. **This is the
first defect that repo has found in the spec text rather than in its own models.**
**Arch review adds** three normative sites the source draft did not carry (§4.2, §9.1,
`ENTITY-CORE-MACHINE-SPEC` §6.4), two new required items (D, E), one corrected census row
(`entity-core-py`), and the rulings in §6.

**Verification.** Every claim below was re-derived in this review against the live trees, not
carried from the source draft. Spec claims read against `specs/ENTITY-CORE-PROTOCOL.md` at
`entity-core-protocol` `b2e919a`. Implementation claims are pinned `(repo, symbol, commit)` per
`AGENTS-STANDARD` — line numbers are given only as a reading aid and are not the citation.

| Tree | Commit | Worktree |
|---|---|---|
| `entity-core-protocol` | `b2e919a` | clean |
| `entity-core-go` | `ace673a` | **dirty (4 files, none on this path)** |
| `entity-core-rust` | `8ae9f61` | clean |
| `entity-core-py` | `263cb37` | clean |
| `entity-core-keystone` | `7005a95` | clean |
| `entity-browser-rust` | `9d0d433` | clean |
| `entity-workbench-go` | `5e65bce` | clean |

---

## 0. Motivation

**An `authenticate` frame arriving on a connection where no `hello` nonce has been issued is
named by eight normative sites across two published documents, which give two different answers
— and two of those sites are four rows apart in the same table.**

This is the exact defect class §4.7 exists to prevent, on the exact field §4.7 tells clients to
key off. §4.7's preamble:

> This table is a **normative MUST-emit contract**: clients key error handling off
> `result.data.code`, so the code and status for each failure are fixed across implementations
> (an impl that collapses several of these to one code, **or returns a different status**, is
> non-conformant).

Because §4.7 answers the input twice, *"follow §4.7"* is not a well-defined position — and
whichever row an implementation follows, the other row makes it non-conformant by the preamble's
own terms.

**This is F32's shape, one release later, at the connect boundary instead of the request
boundary.** F32 (0.8.1) reconciled §4.2/§4.4's blanket `403` against §5.2a's auth/authz
discriminator; the spec still carries the annotation *"(0.8.1, F32 — this rule previously said a
blanket 403, contradicting §4.4/§5.2a)"* — in §4.2, four bullets above the ordering MUST this
proposal now has to fix. Same failure mode: a status class asserted in two places, drifting
apart.

**It has already diverged in the field.** §5 has the census: **five** distinct wire behaviours
for one frame, **three** of them outside the spec's answer set entirely, and **nothing caught
it** — `validate-peer` has no probe that sends `authenticate` before `hello`, and no
`connectivity*.go` file cites §4.7 at all. §4.7 declares ten MUST-emit rows and roughly one is
gated.

---

## 1. The defect, precisely

### 1.1 The eight sites

Sites 1–5 are as the source draft found them. Sites 6–8 were added in arch review and change the
remedy: site 7 is the one that makes item D required rather than optional, and site 8 is on the
**published** surface.

| # | Site | Doc | What it says about a pre-hello `authenticate` |
|---|---|---|---|
| 1 | §4.6 step 1 (Nonce-echo, normative) | PROTOCOL | "A mismatch — **or an `authenticate` received before any hello nonce was issued** — MUST be rejected with status **401 `invalid_nonce`**." |
| 2 | §4.7 table, **row 6** | PROTOCOL | `Nonce mismatch / absent / `**`pre-hello`**` (§4.6 step 1)` → `invalid_nonce` → **401** |
| 3 | §4.7 table, **row 10** | PROTOCOL | `Out-of-order operation (`**`e.g., authenticate before hello`**`)` → `connection_sequence_error` → **400** |
| 4 | §5.2a verdict-to-status enumeration | PROTOCOL | `Connect-time (§4.6) \| Nonce mismatch \| 401 \| invalid_nonce \| auth` — lists the **mismatch** case only; "absent / pre-hello" is **dropped**, not answered |
| 5 | §6.12 "Code scoping cross-reference" | PROTOCOL | Names §4.7 as the code-namespace **home** for connection errors — i.e. it delegates to the site that answers twice |
| 6 | §9.1 MUST Implement | PROTOCOL | Lists *"Connection handler ordering enforcement (§4.2) — hello before authenticate"* **and** *"Connection error-code contract (§4.7)"* as separate conformance MUSTs, without reconciling them |
| 7 | **§4.2 Pre-Authorization Rules** | PROTOCOL | *"The connection handler MUST enforce ordering: `hello` before `authenticate`."* — **a normative MUST naming this exact input, with no status and no code** |
| 8 | **§6.4 Connection Error Codes** | **MACHINE-SPEC** | A second, **stale** copy of the §4.7 table: carries `connection_sequence_error`/400, has **no `invalid_nonce` row at all**, no `authentication_failed`, and still carries `invalid_signature` — the spelling §4.7 declares superseded |

Sites 1, 2, 4, 5 are mutually consistent and point at **401 `invalid_nonce`**, with 4 incomplete.
**Site 3 is the sole direct outlier**, and it is an *example* in a parenthetical, not the row's
substance. **Sites 6 and 7 are silent on status** — which is the problem. **Site 8 contradicts
site 2 by omission** and is published.

### 1.2 Why §4.2 changes the remedy

The source draft localized the defect to row 10's parenthetical and concluded the fix was "four
words." That is right about row 10 and incomplete about the spec.

**§4.2 is the most likely origin of the 400 reading, and it is not a misreading.** An implementer
reads §4.2 — *"MUST enforce ordering: `hello` before `authenticate`"* — which is a normative
ordering obligation with no code attached. They go to §4.7 for the code and find row 10,
*"Out-of-order operation"*, a near-verbatim lexical match for the words §4.2 just used. That is a
clean derivation chain from two normative sentences, and it lands on 400. The six keystone peers
in the 400 column did not skip row 6; they followed §4.2 into row 10.

**So narrowing row 10 alone breaks the chain without repairing it.** If row 10's example becomes
"a second `hello` after `hello_done`", then §4.2's ordering MUST points at no row in §4.7 at all
— row 10 was the only row whose text matched "ordering". §4.2 becomes a MUST with no wire
consequence a peer can emit.

**That is L17's shape**, which this ecosystem ratified on 2026-08-20: *a normative MUST that
names a value or a capability does not land without a declared site a peer can carry and a
conformance check.* §4.2's ordering MUST has neither, today, and this proposal must not leave it
that way. Hence item **D**, which is required, not recommended.

### 1.3 Why the disagreement is load-bearing, not cosmetic

The two answers land on opposite sides of a boundary §4.6 spends a paragraph establishing:

> **Connection-auth is the authentication boundary (status).** All proof-of-possession failures
> above ... are **authentication** failures and MUST be reported with status **401** ... After
> the connection is established, verification of authenticated EXECUTEs ... is
> **authorization**: a `DENY` is reported with **403**.

- **401** puts the frame on the authentication boundary. The client's correct response is to
  re-authenticate — re-run the handshake, present fresh proof.
- **400** (§3.3: "Bad request") says the frame was structurally wrong. The correct client
  response is to fix the sequence and retry, credentials untouched.

A client library switching on `status` — the normal shape — takes a **different branch against
two conformant peers for the same mistake.** A client switching on `result.data.code` fares no
better: `invalid_nonce` and `connection_sequence_error` are different strings with different
remediations.

---

## 2. Design — the normative edits

Five edits. **A and D are required and must land together** (A without D orphans §4.2's MUST).
**E is required because it is on the published surface.** B and C are reconciliation.

### A. Narrow §4.7 row 10's parenthetical — required

| | |
|---|---|
| **Now** | `Out-of-order operation (e.g., authenticate before hello)` → `connection_sequence_error` → 400 |
| **Proposed** | `Out-of-order operation — e.g. a second `hello` after `hello_done`, or an unknown connect operation. A pre-hello `authenticate` is **not** this row: see §4.2 / §4.6 step 1 / row 6, which pin it to 401 `invalid_nonce` (0.8.3, FM-1 — this row's example previously named the pre-hello `authenticate`, contradicting §4.6 step 1 and row 6 of this table)` → `connection_sequence_error` → 400 |

Row 10 **keeps its code, its status, its meaning, and its position.** Only the illustrative
example changes, plus a pointer and an amendment annotation in the house style established by
F32/F48/RT-6.

**Row 10 retains real referents, so this does not empty the row:**

- A second `hello` after `hello_done` but before `established` — genuinely out-of-order, claimed
  by no other row (row 9 `connection_already_established`/409 covers the *established* case).
- An **unknown connect operation** — several cohort peers already emit row 10 for exactly this
  and nothing else (`csharp` `ConnectHandler.Dispatch`, `forth` `handlers.fs` connect fallthrough,
  `smalltalk` `EcPeerHandlers>>#handleConnect:`, all at keystone `7005a95`).

### D. Give §4.2's ordering MUST a code — required, new in arch review

| | |
|---|---|
| **Now** | `- The connection handler MUST enforce ordering: `hello` before `authenticate`.` |
| **Proposed** | `- The connection handler MUST enforce ordering: `hello` before `authenticate`. An `authenticate` received before a `hello` nonce has been issued MUST be rejected with **401 `invalid_nonce`** (§4.6 step 1, §4.7 row 6) — it is an authentication failure, not a malformed request, because a captured `authenticate` replayed onto a fresh connection is exactly this input. (0.8.3, FM-1 — this bullet previously stated the ordering obligation with no status or code, and §4.7's "out-of-order operation" row was the only lexical match.)` |

This is the edit that actually closes the divergence. A implements the decision in the table; D
implements it at the site implementers derive from.

### B. Complete §5.2a's connect-time rows — recommended, refined in arch review

The source draft proposed completing the row. Arch review found a second defect in the same
block: **§5.2a's preamble contradicts its own table.** It reads *"The table below enumerates the
**request-time** surfaces a `verify_request` evaluation can DENY on"* — and then the table's
first three rows are `Connect-time (§4.6)`. So the block simultaneously claims to be request-time
only and carries connect-time rows.

Two edits, not one:

| | |
|---|---|
| **Row, now** | `Connect-time (§4.6) \| Nonce mismatch \| 401 \| invalid_nonce \| auth` |
| **Row, proposed** | `Connect-time (§4.6) \| Nonce mismatch, nonce absent, or `authenticate` before `hello` \| 401 \| invalid_nonce \| auth` |
| **Preamble, now** | "enumerates the request-time surfaces a `verify_request` evaluation can DENY on" |
| **Preamble, proposed** | "enumerates the surfaces a `verify_request` evaluation can DENY on, plus the connect-time §4.6 failures, so the auth/authz discriminator is stated once for both boundaries. **§4.7 remains authoritative for the connect-time `(status, code)` pair; the connect-time rows here are a cross-reference.**" |

*Rationale:* §5.2a is a third copy of a contract §4.7 already states, and it has already drifted —
differently from row 10, and silently. Scoping it out entirely was considered and rejected:
deleting the connect-time rows would delete F32's auth/authz class labelling for the connect
boundary, which is the one thing §5.2a adds that §4.7 does not.

### C. State the precedence order once — recommended

The connect `(status, code)` tuple is stated or partially restated in **five** places within
PROTOCOL alone, and a sixth in MACHINE-SPEC. §3.3 claims `status` as "the single source of truth"
and delegates `code` outward to §4.7. §4.7 claims the whole tuple. §5.2a re-derives part of it.
§6.12 points back at §4.7. §9.1 lists two of them as separate MUSTs. Nothing states which wins
when they disagree — which is the mechanism by which this defect became writable, and stayed
unread through two releases.

Addition to §4.7's preamble, after the existing MUST-emit sentence:

> **Precedence (0.8.3, FM-1).** For connection-handshake failures this table is authoritative for
> the `(status, code)` pair. §4.6's per-step text is authoritative for *which* failure a given
> input is; §4.2, §5.2a, §6.12 and `ENTITY-CORE-MACHINE-SPEC` §6.4 are cross-references and MUST
> NOT be read as independent registries. Where an input is named by more than one row of this
> table, the row citing the §4.6 step is controlling.

### E. Rebuild `ENTITY-CORE-MACHINE-SPEC` §6.4 — required, new in arch review

`ENTITY-CORE-MACHINE-SPEC.md` is **declared canonical** (`CANONICAL-DOCS.toml`) and describes
itself as *"Complete machine-readable specification for generating a conforming peer. No
rationale. No history."* Its §6.4 connection error table is at **v0.8.0** and is wrong in four
ways against §4.7 at 0.8.2:

| Defect | Detail |
|---|---|
| Missing row | No `invalid_nonce` row **at all** — the row this whole proposal turns on |
| Missing row | No `authentication_failed` |
| Missing row | No `unsupported_content_hash_format` |
| Superseded spelling | Carries `invalid_signature`/401 "Bad nonce signature", which §4.7 explicitly declares *"superseded by `authentication_failed`; impls emitting `invalid_signature` for a connect-auth signature failure should migrate"* |

It does carry `connection_sequence_error`/400 "Out-of-order operation". So a reader who takes this
document at its word — *the* document for generating a conforming peer — finds the 400 row, finds
no 401 alternative, and cannot reach row 6 because row 6 is not in it.

**Correcting the record on how this interacts with the cohort.** It is tempting to conclude this
is what generated the 46 peers. It is not: keystone vendors `ENTITY-CORE-PROTOCOL.md`,
`ENTITY-CBOR-ENCODING.md` and `ENTITY-NATIVE-TYPE-SYSTEM.md` into
`protocol-generator/shared/spec-data/v0.8.{0,2}/`, and **does not vendor MACHINE-SPEC at all**
(verified at keystone `7005a95`). So MACHINE-SPEC is not the cause of the census split. It is a
published document that contradicts the published normative spec and advertises a role it does
not currently serve — an independent defect sitting directly on this one, which would re-seed the
divergence for any *external* implementer who took it at its word.

§6.4 is replaced with §4.7's ten rows verbatim, and the document's `**Version**` is moved to
0.8.3 with the rest.

---

## 3. Alternatives considered

**A′ — resolve toward 400 `connection_sequence_error`.** The honest case: the frame is
*sequentially* wrong, and §4.2 states the obligation as an ordering rule, so 400 follows a real
derivation (§1.2). **Rejected on the derivation in §6 Q1** — the input is the replay attack §4.6
step 1 exists to stop, and RT-6 already pins the adjacent replay case to 401 while explicitly
refusing a state-conflict status for it. Secondarily: the edit is larger and lands on the text
most recently hardened. **If arch prefers 400, the proposal inverts cleanly** — §2A becomes a
deletion from §4.6 step 1 and row 6, D pins 400 instead, and §5's migration count flips from
6 peers to 29.

**B′ — allow either, note the ambiguity.** **Rejected.** §4.7's preamble already forbids exactly
this (*"an impl that ... returns a different status, is non-conformant"*). Ratifying a
"conformant-either-way" cell on the field clients key error handling off would make the table's
central claim false and leave client authors with no rule at all.

**C′ — do nothing; the case is rare.** **Rejected on evidence.** The input is trivially reachable
by any client with a sequencing bug and by any unauthenticated party that can open a connection,
and the divergence is *already shipped* across five behaviours (§5). Three of those five are
outside the spec's answer set entirely, which no reading of the current text sanctions.

**D′ — delete row 10.** **Rejected.** It has genuine referents (§2A) and several peers already
implement it for exactly those. Deleting it would move a real failure into no row at all.

**E′ — fix §4.7 only, leave §4.2 alone.** **Rejected — this is the source draft's scope.** §1.2:
it leaves a normative MUST with no emittable consequence and removes the only row its wording
matched, which is how the 400 reading was reachable in the first place.

---

## 4. Conformance-corpus demonstration

Per `docs/proposals/README.md`, ratification is demonstrated against the corpus, not on argument.
**This proposal is not demonstrable against the existing corpus, and that absence is itself the
demonstration.**

### 4.1 The gap

`entity-core-go/cmd/internal/validate/` has a thorough probe for the **replay** case — a second
`authenticate` on an established connection (RT-6, `connectivity_f12.go`), which distinguishes
PASS / wrong-status / rejection-unproven / replay-accepted and pins 401 `invalid_nonce`. It has
**no probe that sends `authenticate` as the first frame** (exhaustive search of that directory at
`ace673a` returns nothing), and **no `connectivity*.go` file cites §4.7** — the only files citing
it are `authz.go`, `compute.go` and `format_agility.go`. The only §4.7 row the oracle enforces is
`unsupported_key_type`, and it enforces that from `format_agility.go` as a key-type-registry check
rather than as a §4.7 row.

That is the complete explanation for how 46 peers hold four opinions, three ground-up impls hold
three more, and all of them read 0-FAIL.

### 4.2 The check this proposal adds

One `connectivity` check, proposed name `connect_prehello_authenticate`:

1. Open a transport connection to the target peer.
2. Send a well-formed `authenticate` EXECUTE on `system/protocol/connect` as the **first** frame
   — no `hello`.
3. Require an EXECUTE_RESPONSE before close (§4.6's status boundary already makes a bare close
   non-conformant).
4. **PASS** on `status == 401 && code == "invalid_nonce"`.
5. **FAIL:wrong-status** on any other `(status, code)` pair, reported distinctly from
   **FAIL:no-response** (bare close), following `connectivity_f12.go`'s existing outcome taxonomy
   so a diagnosable failure is not conflated with an undiagnosable one.
6. **Run on both transports** where the peer offers both — see §5.2, where `entity-core-rust`
   reaches this failure by two independent paths.

Per `GUIDE-CONFORMANCE` §7.0 this is a **`validate-peer` behavioral check** — over the wire,
oracle-authored — not a fixture-corpus vector and not an impl-internal test. Ownership split:
**`entity-core-go` authors and hosts it** (it owns the oracle), arch pins the expected
`(status, code)` in the amendment, keystone re-measures the cohort against it.

Run against the cohort today it returns five different verdicts. Run after this amendment lands
and the peers follow, it returns one. That is the demonstration.

### 4.3 Honest cost — this one *does* move the pin

Unlike F32/F48 — which the CHANGELOG records as *"no oracle change, no core-gate fingerprint
move, no peer regen"* because the peers were already correct — **this proposal changes what the
oracle asserts, and the peers are not already correct.** Precisely:

- **`core_gate_fingerprint` does not move.** It tracks the normalized category set plus the type
  floor — *which* categories run. This adds a check inside the existing `connectivity` category.
- **`check_set_digest` and `core_executed_check_set_digest` both move.** They track what those
  categories assert.
- **Therefore the cohort's 46×0-FAIL verdict does not carry forward and must be re-measured.**

This is exactly the `af8a582` precedent keystone already records: *"four hard-FAIL vectors landed
inside existing core categories under a byte-identical fingerprint"* — which is why keystone's
`check-set-gate.py` requires **both** anchors to match before a verdict carries. Stated up front
so the re-measure is planned rather than discovered.

### 4.4 What the formal models contribute, and what they do not

`entity-core-formalization` machine-exhibits the contradiction on three independent engines. The
contested row assignment is a model constant (`PreHelloAuthRow ∈ {"r6_nonce", "r10_seq"}`) and
§4.6 step 1 is transcribed as an invariant (`PreHelloAuthIsInvalidNonce`); selecting row 10's
reading violates it, on TLC (`ConnCodesSeqReadingBug.cfg`), Apalache (`ConstInitSeqReading`,
`EXITCODE: ERROR (12)`) and Spin (`pan:1: assertion violated`).

**What that does not establish**, in that repo's own words and endorsed here: a model checks a
model. The engines establish that the two readings are genuinely incompatible and each
individually consistent — **they cannot pick one, and the formalization repo does not get to.**
The result is relative to the spec↔model fidelity wall. **The census in §5, the derivation in §6
Q1, and the probe in §4.2 are what carry ratification** — not the models.

That self-limitation is why this proposal is trustworthy, and it should be preserved when the
finding is cited downstream. It is also **L18** applied correctly by the filing seat before arch
had to: *a cohort implementation is not evidence that a cohort ruling is right.*

---

## 5. Impact on implementations

Source read of the pre-hello `authenticate` branch. **Source, not wire** — there is no probe to
measure it with, which is §4.2. Every claim re-derived in arch review at the commits in the
header; each path is traced through its guards rather than read off an assignment site.

### 5.1 Keystone cohort (46 peers, all generated against v0.8.0) — census upheld

| Behaviour | Reading | n |
|---|---|---|
| **401 `invalid_nonce`** | §4.6 / row 6 — **conformant under this proposal** | 29 |
| **400 `connection_sequence_error`** | row 10 — **must change** | 6 (`csharp` `nim` `sql` `swift` `turbowarp` `typescript`) |
| **Not resolvable from source** | — | 11 |

Spot-checked in arch review at keystone `7005a95`: `csharp` (`ConnectHandler.cs` — an explicit
`Status.BadRequest, "connection_sequence_error", "authenticate before hello"`, confirming the
400 column), plus both peers the source draft flagged as nearly-miscounted. **The `forth` and
`smalltalk` nuance is real and correctly handled**: both emit `400 connection_sequence_error` for
an *unknown connect operation* and `401 invalid_nonce` for a pre-hello `authenticate`
(`forth/src/handlers.fs` `conn-has-nonce` guard; `smalltalk` `EcPeerHandlers` `'no nonce issued'`).
A code-name grep files them in the wrong column. **The census was read, not grepped, and it holds.**

Worth recording: `csharp`, `forth` and `smalltalk` all carry the RT-6 rationale verbatim in
comments — *"a 409 state-conflict under-signals the replay"*. The generated cohort absorbed the
status reasoning on the adjacent case better than the flagship Go implementation did (§5.2).

### 5.2 Ground-up implementations — **all three non-conformant, and a fifth behaviour**

The source draft reported two ground-up defects. Arch review found **three**.

| Repo | Emits | Verdict |
|---|---|---|
| `entity-core-go` @ `ace673a` | **409 `connection_sequence_error`** | **non-conformant under BOTH readings** — 409 is not row 10's status. Fixable today |
| `entity-core-rust` @ `8ae9f61` | **400 `handshake_failed`** | **`handshake_failed` appears zero times in the entire spec corpus** (verified across all six files in `specs/`) — an unregistered code, non-conformant on any reading. Fixable today |
| `entity-core-py` @ `263cb37` | **400 `bad_request`** | **non-conformant under BOTH readings** — `bad_request` is not a §4.7 row. **This corrects the source draft**, which reported py as already conformant. Fixable today |

**go** — path traced: `dispatcher` (`core/protocol/execute.go`) → connect branch → not
`state.Completed`, so the established-connection special case (which correctly returns 401
`invalid_nonce` for a replayed `authenticate`, citing RT-6 in-comment) is skipped →
`ValidateConnectionSequence` (`core/protocol/connect.go`) → `authenticate` with
`Phase != "awaiting_authenticate"` → `ErrConnectionRequired` → **409 `connection_sequence_error`**.
Notable: go's author reasoned explicitly about this exact status question for the *replay* case
one branch above and got it right. This is an unexamined neighbouring path, not a
misunderstanding — which makes it a one-line fix.

**rust** — `dispatch_session_envelope` (`core/peer/src/connection.rs`) matches on `conn.state`,
**not on the frame's operation**. A pre-hello `authenticate` arrives in `AwaitingHello` and is
therefore fed to `build_hello_response_envelope`, fails as a non-hello, and exits via
`handshake_error_envelope(..., "handshake_failed")`. **Arch review adds: this is reached by two
independent paths, not one** — the http-live dispatcher *and* the TCP `accept_connection` path,
which passes the same `"handshake_failed"` default. The underlying issue is dispatch-on-state
rather than dispatch-on-operation; fixing the code string without fixing the routing leaves a
pre-hello `authenticate` still being processed as a `hello`.

**py — corrected.** The source draft reported *"401 `invalid_nonce` by fall-through (no pre-hello
branch)"*. There **is** a pre-hello branch: `handle_connect_authenticate`
(`packages/entity-core/src/entity_core/handlers/connect.py`) opens with
`if state.phase != "awaiting_authenticate": raise ConnectError(...)`, before any nonce comparison.
That raise carries **no** `code`, and `ConnectError.code` documents its own default as
`"bad_request"`; the wire-boundary handler in `peer/peer.py` emits
`ExecuteResponse.bad_request(..., code=getattr(e, "code", "bad_request"))`. So py emits
**400 `bad_request`**, a code in no §4.7 row.

This is the failure mode `AGENTS.md` records as L8's twelfth form — *a claim that an operation is
unbounded, unchecked, or missing a guard MUST cite the guards it ruled out on the path to the
site.* The draft's py row was inferred from the absence of a pre-hello branch near the nonce
comparison; the branch is one call frame up. Recorded rather than quietly amended, because the
correction *strengthens* the proposal: all three ground-up implementations are non-conformant
under both readings, and the divergence is five-way, not four.

### 5.3 App tier — searched, and clean (L16)

`AGENTS.md` L16 (ratified) requires that a cross-impl-observable semantic be searched across
**every** seat in the tier table, not the tier that sounds like it owns the question. Done:

| Seat | Commit | Result |
|---|---|---|
| `entity-browser-rust` | `9d0d433` | **zero** references to `connection_sequence_error`, `invalid_nonce`, or connect-state dispatch |
| `entity-workbench-go` | `5e65bce` | **zero** references |

Both consume an engine (`entity-core-rust` / `entity-core-go` respectively) rather than
implementing the connect table, so they inherit whatever their engine emits and hold no
independent opinion. **No app-tier seat has already answered this question and none diverges** —
the negative is proven rather than assumed, and neither seat needs a packet for the ruling.

The arch extension corpus (`entity-system-architecture` `specs/` + `guides/`) was also swept:
**zero** hits. The blast radius is `entity-core-protocol` only, which is what makes E the last
document in scope.

### 5.4 Migration profile

- **No wire renumber, no new opcode, no new code or status.** Every value involved is already in
  §4.7.
- **Peers changing:** 6 keystone peers (one status/code pair each) + **all three** ground-up
  implementations, plus whatever the 11 unresolved peers turn out to be.
- **Client-visible:** yes, and that is the point. A client can rely on one answer.
- **Cohort re-measurement required** once the probe lands (§4.3).

---

## 6. Rulings on the open questions

The source draft closed with five questions for architecture. All five are ruled here.

### Q1 — 401 or 400? **RULED: 401 `invalid_nonce`.**

**Derivation first, per L18. The census is corroboration and is not the argument.**

1. **The input is the attack §4.6 step 1 was written to stop.** Step 1's own rationale reads
   *"(Without this, an authenticate signature captured on one connection is replayable on
   another.)"* A captured `authenticate` replayed onto a fresh connection **is** an `authenticate`
   before `hello` — that is the wire form of the attack, not an adjacent case. An input whose
   security meaning is *credential replay* is an authentication failure. It is `invalid_nonce`
   precisely: a nonce was required, and the one presented is not one this responder issued.
2. **A′'s central claim is false on the text.** A′ argues 401 over-signals because "no credential
   was evaluated — there is no nonce to mismatch against." A credential *was* presented: a signed
   authenticate entity. The responder evaluated it and found no issued nonce backing it. "Absent"
   is already inside row 6's cell (`Nonce mismatch / absent / pre-hello`), so the spec already
   treats a missing nonce as an `invalid_nonce` condition rather than a structural one.
3. **RT-6 already ruled the adjacent case, and ruled against the sequencing framing.** §4.6's
   Hardening block pins a *replayed/second* `authenticate` to **401 `invalid_nonce`** and states
   outright that *"a `409`/state-conflict status under-signals a replay and is non-conformant
   here."* A pre-hello `authenticate` and a post-consumption `authenticate` are the same attack at
   two different moments in one connection's life. Splitting them across two status classes would
   be incoherent, and would make the responder's answer depend on timing rather than on what was
   presented.
4. **Classification consistency.** §4.6's three step-failures are all 401. Making step 1's first
   sub-case 400 splits one ladder across two status classes for no stated reason.
5. **Corroboration only, and explicitly not the argument:** it matches 29 of 35 readable cohort
   peers, so it minimizes migration. Per L18 the operative test is *if every seat had implemented
   the other reading, would the argument change?* It would not — 1 through 4 stand alone.

### Q2 — Are B and C in scope? **RULED: yes, both, with B refined.**

B is in scope and grows by one edit: §5.2a's preamble contradicts its own table (§2B), which the
source draft did not catch. C is in scope and is **arch-authored** as drafted in §2C, extended to
name §4.2 and MACHINE-SPEC among the cross-references. **And two items are added: D (required —
§1.2) and E (required — published surface).**

### Q3 — Finding ID? **RULED: `FM-1`.**

The spec already carries three prefixes in its amendment annotations — `F32`/`F48` (keystone
conformance findings), `RT-6`, `UN-b`. There is no single-registry convention to preserve, so
folding a formalization-sourced finding into keystone's F-series would misattribute its
provenance to a conformance run that never happened. `FM-` is allocated for
formalization-sourced findings and this is `FM-1`.

### Q4 — Does the probe gate ratification, or follow it? **RULED: it follows, on a pinned event.**

**Ratification is the text fix (A–E). The probe is a required follow-on, not a gate.** Reasoning:
the amendment's *correctness* does not depend on the probe; its *durability* does. Gating the
text on a `entity-core-go` build inverts the sequencing benefit this whole proposal argues for
(§7) — keystone's regeneration would wait on the oracle rather than on the spec.

**This is a deferral, so per L9 it expires on a named event rather than on goodwill:** the probe
lands **before the next `CONFORMANCE-MATRIX.md` publication**, and it is filed as an open item
with that trigger, owned by `entity-core-go`. A conformance number published on this surface
without the probe is the thing L9 exists to prevent, and §7 records the disclosure that covers
the interval.

### Q5 — Should the other nine §4.7 rows be gated? **RULED: out of scope here; filed, with direction.**

§4.7 calls itself a normative MUST-emit contract and is enforced at roughly 1/10. That is an
L17-class gap across the whole table, and this proposal is not the place to size it. Arch's
direction for whoever does: it should be **one probe family driven by the table**, not ten
hand-written checks — the table is already a machine-readable list of `(failure, code, status)`
triples, and a generated check per row is the shape that stops this class recurring. Sizing and
scheduling are `entity-core-go`'s and keystone's call.

---

## 7. Sequencing

`entity-core-keystone` @ `7005a95` has vendored the 0.8.2 snapshot but has **not regenerated any
peer against it** — all 46 remain v0.8.0-generated. The contradiction is present verbatim in
v0.8.0 as well, so this is neither a 0.8.2 regression nor something the pending regeneration
introduces or fixes.

**The coupling is real and one-directional:** if this amendment lands before that regeneration,
the correction rides along and the divergence closes for free. If it lands after, the cohort is
swept twice.

**Close-out is not blocked.** No conformance number moves because of the defect — nothing tests
it — so the 46-of-46 stands as measured. But while the finding is open, the 0-FAIL verdict is
doing rhetorical work on this surface that it did not earn, and that should be disclosed in
`CONFORMANCE-MATRIX.md` in the same form already used for `r3_connection_flood` (WARNs on 44 of
46, never gates, named rather than left to be found). **That disclosure is keystone's to write.**

**The three ground-up fixes do not wait for any of this.** go's 409, rust's `handshake_failed`,
and py's `bad_request` are non-conformant under *both* readings and are routed immediately,
independent of ratification.

---

## 8. Fold record — what changed between ruling and folding

The ruling stood for one day before folding. In that day the finding was measured on the wire and
one implementation shipped against it, so several claims in §5 are superseded. **They are corrected
here and left standing above**, because §5 is the evidence the ruling was made on and rewriting it
in place would hide that the ruling was made without the measurement.

### 8.1 The census is superseded — measured, not read

`entity-core-keystone` built the probe §4.2 said did not exist and measured **45 of 46 peers**
(`protocol-generator/shared/findings/prehello-authenticate-wire-census.md`):

| Answer | §5.1 said (source read) | Measured |
|---|---|---|
| **401 `invalid_nonce`** | 29 | **38** |
| **400 `connection_sequence_error`** | 6 | **6** — `nim` `node-red` `sql` `swift` `turbowarp` `typescript` |
| **401 `authentication_failed`** | not predicted | **1** — `prolog` |
| Unresolved / unmeasured | 11 | **1** — `csharp`, unbuildable offline (`NU1101`), a pre-existing toolchain gap |

**The source census was right everywhere it committed to an answer** — zero disagreements across
all 34 peers it resolved — and all 11 it could not resolve are now resolved. Recording that as
loudly as a correction, per this corpus's own re-verify rule: calibration runs in both directions,
and a check only ever exercised on the miss degrades into "distrust the sender."

**Two corrections to §5.1's membership**, neither of which moves the count: `node-red` is in the 400
column (§5.1 had it unresolved), and `csharp` is **unmeasured**, not confirmed — its 400 placement
rests on the source read alone and is the one row still unverified on the wire.

**The finding a source read could not produce, and it weakens this proposal's own corroboration.**
Keystone asked every peer the same `authenticate` *after* a valid `hello` as a control. Only the 6
answer differently. **The other 39 answer identically either way — they do not model the pre-hello
case at all**; they reach the nonce comparison, find no issued nonce, and emit `invalid_nonce` for
the same reason they would for any wrong nonce. So the 38–6 split is **6 considered decisions and 38
fall-throughs**, not 38 endorsements of row 6.

**§6 Q1 point 5 is therefore overstated and is withdrawn as corroboration.** It read *"it matches 29
of 35 readable cohort peers."* What it should say is: row 6 is the answer a peer reaches by *not*
modelling the case, so cohort weight is close to no evidence about which reading is correct, and the
6 peers that did reason about it chose 400.

**The ruling is unaffected, and this is the whole reason it was derived the way it was.** Q1 points
1–4 are drawn from §4.6 step 1's own rationale, from RT-6's adjacent ruling, and from §4.6's status
ladder — none from the census. L18's operative test (*if every seat had implemented the other
reading, would the argument change?*) was applied at ruling time and the answer is still no.
Further, the 6 did not weigh row 6 against row 10 and choose: per §1.2 they followed **§4.2's bare
ordering MUST** into the only §4.7 row whose wording matched it. **Item D removes that path.** They
are evidence that §4.2 misled, which is the defect, not evidence for 400.

### 8.2 Two normative sites this proposal missed — both in MACHINE-SPEC §6.2

Found while executing item E. §1.1 enumerated **eight** sites; there are **nine**, and the ninth is
four lines above the table item E rebuilds.

**Site 9 — `ENTITY-CORE-MACHINE-SPEC` §6.2:** *"`hello` before `authenticate` (enforced)."* This is
MACHINE-SPEC's copy of §4.2's ordering MUST, carrying **no status and no code** — §4.2's defect
reproduced verbatim in the document that advertises itself as *"complete machine-readable
specification for generating a conforming peer."* Fixing §6.4 alone would have left it, and it is
the site a generator author reads. Corrected in the same fold.

**This is L23's second shape, firing on the proposal that cites L23.** §1.2 correctly reasoned that
a rule has homes beyond the one it was found in, enumerated eight, and **still enumerated by
document rather than by subject** — MACHINE-SPEC was searched for the *error table* and not for the
*ordering rule*. The missed home shares none of the vocabulary of §4.7's rows. Exactly the failure
L23's ratified enforcement point describes, committed by the document invoking it.

**An adjacent, older defect, disclosed rather than folded silently.** `ENTITY-CORE-MACHINE-SPEC`
§6.2 also read *"All other paths without auth → reject 403"* — **the blanket 403 that F32 corrected
in `ENTITY-CORE-PROTOCOL` §4.2 at 0.8.1**, still live in MACHINE-SPEC two releases later. It is not
FM-1's finding and it is outside this proposal's scope as written. It was corrected in this fold
because it is a non-authoritative restatement of already-ratified text — no new normative decision
is being taken, only a cross-reference brought into line with the section that governs it. Flagged
here so the edit is auditable rather than buried in a diff.

### 8.3 MACHINE-SPEC is held at 0.8.0, deliberately

§2E said the document's version *"is moved to 0.8.3 with the rest."* **It is not, and should not
be.** Two sections were synchronized; the other ~40 have not been audited since 0.8.0, and the two
that *were* examined both turned out to be stale — which is evidence of more drift, not less. A
version bump is a completeness marker (**L3**), and putting one on a two-section fix would tell
every downstream reader the document had been re-synchronized when it had not.

Instead the header now states the partial synchronization explicitly and names
`ENTITY-CORE-PROTOCOL` as governing on disagreement. **A full MACHINE-SPEC re-sync audit is owed and
is filed as an open item** — it is a published, declared-canonical document that has been drifting
against the spec it claims to mechanize for two releases, and this fold found a 2-for-2 defect rate
in the only region anyone has looked at.

### 8.4 §2A cites `csharp` wrongly

§2A justified keeping row 10 by naming three peers that *"already emit row 10 for exactly this
[unknown connect operation] **and nothing else**,"* listing `csharp`, `forth` and `smalltalk`.
**`csharp` does not belong in that list.** `ConnectHandler.cs` emits `connection_sequence_error` at
four sites — unknown connect operation, *"expected a hello entity"*, *"expected an authenticate
entity"*, **and *"authenticate before hello"*** — the last being the row-10 reading this proposal
overturns. It is a heavy row-10 user, not a clean unknown-operation-only referent.

`forth` and `smalltalk` are correct as cited and carry the argument alone: both emit 400 for an
unknown connect operation and 401 `invalid_nonce` for a pre-hello `authenticate`. **Row 10 retains
real referents and the item-A rationale stands** — one of three citations was wrong, in a
supporting list, and the claim it supports survives without it.

### 8.5 Implementation state at fold

| Repo | At proposal (§5.2) | At fold |
|---|---|---|
| `entity-core-go` | 409 `connection_sequence_error` | **FIXED** — 401 `invalid_nonce` at `89488f5`, with `connect_fm1_test.go` mutation-verified |
| `entity-core-rust` | 400 `handshake_failed` | **OPEN** — unchanged at `2fe5b51`. Root cause is dispatch-on-state, not the code string; reachable on **both** transports |
| `entity-core-py` | 400 `bad_request` | **OPEN** — unchanged at `ebe7a92`. One kwarg: `code="invalid_nonce"` on the existing pre-hello raise |

### 8.6 Q4's deferral is discharged

Q4 deferred the probe on a named event (*"before the next `CONFORMANCE-MATRIX.md` publication"*),
per L9. **The probe landed before the fold, not merely before the trigger:**
`connectivity.connect_prehello_authenticate` (`entity-core-go` `89488f5`,
`cmd/internal/validate/connectivity_f12.go`) — first-frame `authenticate`, asserts
`(401, invalid_nonce)`, with conformant / wrong-status / no-response scored distinctly per RT-6's
taxonomy, and mutation-verified on live peers in both directions. §4.1's *"no probe exists"* and
§4.3's costing stand as the record of why it was owed; the gap itself is closed.

`check_set_digest` and `core_executed_check_set_digest` move; `core_gate_fingerprint` does not —
as §4.3 predicted. **The cohort's 46×0-FAIL verdict does not carry forward.** Per keystone's ask,
their probe is deleted once the `validate-peer` vector is the single source of truth.

### 8.7 Still open after this fold

1. **`entity-core-rust` and `entity-core-py` fixes** — routed via `entity-core-go`, relay staged at
   `docs/validation/reports/2026-08-31-fm1-prehello-authenticate-go-fix-and-relay.md`.
2. **`csharp` remeasurement** — the one peer whose 400 placement is unverified on the wire.
3. **MACHINE-SPEC full re-sync audit** (§8.3).
4. **Q5 — the other nine §4.7 rows are ungated.** Filed with direction: one table-driven probe
   family, not ten hand-written checks. Sizing is `entity-core-go`'s and keystone's call.
