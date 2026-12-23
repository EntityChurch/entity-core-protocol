# The bare close is mandated in three places and forbidden in two, and the narrowing deletes its own discriminator

**Status:** **FOLDED 2026-09-14 as `ENTITY-CORE-PROTOCOL` `0.8.2.25`** (`1a8e0c1`) + `EXTENSION-TREE` **4.11**.
**Author:** architecture team
**Supersedes nothing.** Narrows `0.8.2.24`'s `N4`; generalizes it; repairs three sites it left contradicting it.

---

## 0. Why this exists

Two questions arrived on the same day from two seats that had not read each other.

`entity-core-go` routed three open questions after driving `0.8.2.24` across the three ground-up
implementations (`ROUTING-2026-09-14-b-consolidated-three-way-0.8.2.24-N4-N6-for-arch-and-cohort`,
spec-issue `2026-09-14-a`, consolidating `entity-core-py`'s `SA-PY-61`). `entity-system-conformance`
routed round 6 (`ROUTING-2026-09-14-a-entity-system-architecture-the-floor-did-not-follow-the-forgery-fix`),
restating `CQ-34` and `CQ-35` — *is a silent drop a refusal* and *does §4.10(a) permit a bare close* —
as **blocking**, measured across 34 peers, and their oldest open asks.

**They are the same question**, and nobody had connected them. This proposal answers it once.

The second half (`P5`/`P6`) answers `entity-core-go`'s other two questions, which are `N6`'s.

---

## PART ONE — the pre-admission refusal

## 1. The measurement

### 1a. Three ground-up implementations, three answers, one input

An inbound frame whose bytes do not decode into an Envelope — truncated payload, un-parseable or
non-canonical CBOR, a length prefix that never completes.

| seat | behaviour | evidence | what the caller sees |
|---|---|---|---|
| `entity-core-go` | **bare close** | `core/peer/connection.go`, `7eb2dc6` — `RecvEnvelope()` decode error; the serve loop's `err != nil` branch handles only `ErrFrameTooLarge` (→413); every other decode failure falls through to a bare `return` | indistinguishable from a network fault (§4.6's own words) |
| `entity-core-rust` | **silent drop** | `core/peer/src/connection.rs:481`, `033a7c7` — `tracing::warn!(…); continue;`. The connection survives; nothing reaches the wire | blocks until its own §6.11(c) deadline |
| `entity-core-py` | **`400 invalid_request`** coded frame | `test_decode_boundary_refusal_n4.py`, `baca7ab` — every row opens a socket and reads the frame | the actual remedy |

⛔ **The consolidating packet's table records `entity-core-rust` as bare-close and concludes
*"go + rust converge."* They do not.** Read at the line, cited above. A silent drop and a bare close
are different behaviours with different caller consequences, and `0.8.2.24`'s own `N4` blockquote names
them **separately** as two distinct non-conformances. `entity-core-rust`'s own routing says *"still drop
un-parseable CBOR silently"*; the same file's comment, forty lines up, calls a silent drop *"fail-closed
and unobservable, which is the weaker of the two"* — about the arm they had just fixed, while this one
still does it.

**Three caller-observable answers to one input is a latent interop bug by the standing test** (a
`MAY`/`SHOULD` whose conformant readings diverge across a peer boundary). Here it is worse than a
divergent `SHOULD`: **there is no clause at all.**

### 1b. And the same seam, measured at 34 peers

`entity-system-conformance` witnessed, on adjacent members of this same class:

- **`F61`/`CQ-34`** — a silent drop, **21 peers**.
- **`F62`/`CQ-35`** — a close with no coded frame, **21 of 34 peers**.

They are holding six measured peer defects unrouted and twelve `multisig` requirements unwritable, and
state that *"the waiting is now the largest single category of work sitting still here."* Two of those
four asks are discharged by this proposal.

---

## 2. The finding: this is ONE invariant, stated in FIVE places at FOUR strengths

A **pre-admission refusal** is the refusal of an inbound frame *before it becomes an admitted request*.
The corpus already has four members of this class. Enumerated by subject, not by token — the sites
share almost no vocabulary, and three of them are not prose:

| # | member | home | strength today |
|---|---|---|---|
| 1 | connect-auth proof-of-possession failure | §4.6, restated §4.7 and §8.3 | **MUST** emit coded `401` before close; *"a bare socket close … is non-conformant"* |
| 2 | resolution-integrity / mis-keyed `included` | §5.2a corollary 1 + blockquote (`0.8.2.24`) | **MUST** emit coded `400 hash_mismatch`; drop **and** bare close both non-conformant |
| 3 | oversize inbound envelope | §4.10(a) | **SHOULD** when the id is available, otherwise **MAY** close after a best-effort coded frame |
| 4 | message that is neither EXECUTE nor EXECUTE_RESPONSE | §3.3, §6.5 pseudocode, §9 | **MUST** close, **with no coded frame at all** |
| 5 | **framing / un-parseable CBOR** | — | **unstated** |

**Three of the five give the identical reason in nearly identical words** — *a bare socket close is
indistinguishable from a network fault*. Nothing cross-references anything. Each was written as a local
patch to a local incident, which is precisely the failure mode the standing meta-rule names: *state the
invariant once, generally, with the local collapse called out; never patch instances.*

### 2a. Four sites currently contradict `0.8.2.24`, and three are not prose

**⛔ §3.3 — a prose MUST mandating the bare close.**

> *"Any message that is neither EXECUTE nor EXECUTE_RESPONSE is invalid; the connection MUST be closed."*

**⛔ §6.5 — the same rule as PSEUDOCODE, in the block an implementer reads to build a serve loop.**

```
  +- Other type?
      → Invalid. Close connection.
```

The same block's first three steps — `Decode CBOR frame → envelope` · `Validate root entity hash` ·
`Validate each included entity hash` — **carry no failure arm at all.** The dispatch chain is where a
serve loop comes from, and it says: decode, then if the type is wrong, close. That is almost certainly
where two of the three behaviours in §1a came from, and no prose rule reaches a reader who is following
the diagram.

**⛔ §9 — the conformance inventory GATES the defect.**

> *"Invalid message handling (§3.3) — close connection on messages that are neither EXECUTE nor
> EXECUTE_RESPONSE"*

A peer that emits a coded frame there is scored against a requirement that asserts it must not.

**⛔ §4.10(a) versus §4.10's own paragraph, four sentences apart.** §4.10(a) permits closing
(`MAY`). §4.10's *"Rejection is clean, not collapse"* says the peer *"**MUST NOT** crash or degrade
service to **in-flight requests**."* On a multiplexed connection those are the same sentence pointing in
opposite directions: the close *is* the degradation of every in-flight request it takes down. The
contradiction is landed, today, inside one section.

**The one site that cites the class and gets the strength wrong is ours, from yesterday.** §5.2a's
blockquote says its emission shape is *"per §4.10(a)'s emission shape for **the same situation**"* —
correctly identifying the two as one class, while §4.10(a) is `MAY` and §5.2a is `MUST`. The
cross-reference records the defect it was written into.

### 2b. Checked and deliberately NOT in scope

Enumerating the members that pass, not only the ones that fail:

- **`EXTENSION-SIGNALING` §9.2** — *"a service **MUST** reject a declared length above 1 MiB by closing
  the connection without a response."* **Not a contradiction and not amended.** The mailbox is a
  separate three-verb transport (4-byte length prefix + CBOR, no entity machinery, explicitly not the
  entity-core wire); its framing bound is its own protocol's floor. Named here so the next sweep does
  not re-derive it.
- **`EXTENSION-NETWORK` §10** `close_connection(peer_id, reason)` — a deliberate shutdown, not a
  refusal. Out of class.

---

## 3. The rule

### `P1` — name the class and state its emission rule ONCE. **New §4.11.**

> **§4.11 Pre-admission refusals `[MUST]`**
>
> A **pre-admission refusal** is the refusal of an inbound frame before it becomes an admitted request.
> It is the complement of §4.9(c)'s deliver-or-signal rule, which is scoped to *"every request the peer
> admits"* and therefore reaches none of these.
>
> **A peer that refuses a frame pre-admission MUST put a coded EXECUTE_RESPONSE on the wire**,
> correlated by `request_id` where the id is available, and otherwise as a **best-effort coded frame**
> carrying no correlation. **Whether the peer closes the connection afterwards is its own choice.**
>
> **Two behaviours are non-conformant, and they are distinct:**
> - **Dropping the frame** with no response and no close — the caller learns nothing until its own
>   §6.11(c) deadline expires, and the peer's refusal is unobservable to every instrument.
> - **Closing with no coded frame** — a bare socket close is indistinguishable from a network fault
>   (§4.6), so the caller cannot tell a defect in its own request from a defect in the path; and on a
>   **multiplexed** connection it additionally destroys unrelated *admitted* requests, which §4.9(c)
>   independently forbids for each of them and §4.10's own *"MUST NOT … degrade service to in-flight
>   requests"* forbids again.
>
> **The frame obligation is the class's; the CODE is the cause's.** The five members and their codes
> are tabulated in §4.11's own table and restated at each member's home.

**Why the frame and the code are separated, and it is this revision's lesson one boundary over.**
`0.8.2.24` wrote the obligation and the code in one sentence — *"MUST emit **the coded response
above**"*, where the response above is `400 hash_mismatch`. Both `entity-core-rust` and
`entity-core-py` independently objected to the same thing: `hash_mismatch` is the wrong instruction for
bytes that were never hashed. **That is the identical code-under-the-wrong-reason defect `0.8.2.24`
corrected when it refused `non_canonical_ecf`** — *"the remedy the code selects sends an honest caller
to the wrong layer"* — arriving one boundary earlier, in the correction itself.

### `P2` — the code table

| pre-admission cause | status · code | home |
|---|---|---|
| connect-auth proof-of-possession failure | `401 authentication_failed` (and §4.7's siblings) | §4.6 — **unchanged** |
| oversize inbound envelope | `413 payload_too_large` | §4.10(a) — **unchanged code**, strength lifted (`P4`) |
| resolution-integrity / mis-keyed `included` entry | `400 hash_mismatch` | §5.2a — **unchanged** |
| **framing: un-parseable, truncated or non-canonical CBOR that never becomes an Envelope** | **`400 invalid_request`** | **new** |
| **root entity is neither EXECUTE nor EXECUTE_RESPONSE** | **`400 invalid_request`** | §3.3 — **new frame obligation** |

`invalid_request` is §3.3's declared default 400 — *"malformed, mis-addressed, or otherwise structurally
invalid"* — and is the answer `entity-core-py` already ships. **`400 non_canonical_ecf` is NOT
conformant on the framing arm either**, for `0.8.2.24`'s reason generalized: `ENTITY-CBOR-ENCODING` §5.4
defines it for CBOR **tag-policy** violations specifically, and *"your bytes are truncated"* is not
*"re-encode without the tag."*

⚠ **`P2` requires widening one sentence that currently excludes its own new member.** §4.7's
`invalid_request` paragraph reads *"**a well-formed frame** whose content the responder cannot act on as
a request."* Un-parseable bytes are not a well-formed frame, so the code's own defining home does not
reach the arm this proposal assigns it to. Amended to name the framing arm explicitly. *(This is why the
home enumeration is done by subject: §4.7's paragraph shares no vocabulary with the framing arm and a
literal grep for it returns nothing.)*

### `P3` — repair the four contradicting sites

- **§3.3** — the MUST-close sentence gains the coded frame: *invalid; the peer MUST answer
  `400 invalid_request` per §4.11 and MAY then close the connection.*
- **§6.5 pseudocode** — `Other type? → Invalid. Close connection.` becomes
  `→ 400 invalid_request (§4.11), then MAY close.`, **and the three unguarded steps at the top of the
  block gain their failure arms**, because a control path with no failure arm is what an implementer
  builds.
- **§9 conformance inventory** — the *"close connection on messages that are neither…"* requirement is
  restated as *coded `400 invalid_request` then optional close*, so the gate stops asserting the defect.
- **§4.10(a)** — see `P4`.

### `P4` — lift §4.10(a)'s `MAY` to the class `MUST`

The oversize arm is the *easiest* member to emit on: the condition is detected at the length prefix,
the connection is intact, and the peer has not spent anything. It has no claim to be the permissive one.
Its `MAY` also already contradicts §4.10's own in-flight-requests MUST (§2a).

**Cost, stated rather than discovered:** `entity-system-conformance`'s `F62` measures **21 of 34 peers**
closing with no coded frame. Those peers move from PASS to FAIL on this text. That is the honest
consequence of ruling `CQ-35` in the only direction the rest of the corpus already points, and it is
recorded here as a falsifiable prediction before the run, not after it.

### `P4a` — what `CQ-34` and `CQ-35` are answered

- **`CQ-34` — is a silent drop a refusal?** **No.** Non-conformant class-wide (§4.11). `0.8.2.24`
  already answered this at the decode-boundary member only; this generalizes it.
- **`CQ-35` — does §4.10(a) permit a bare close?** **It did; it no longer does.** `P4`.

---

## PART TWO — `N6`, the two empties

## 4. `P5` — the narrowing must not be lossy about its own emptiness

### The measurement

`entity-core-rust` landed `N6` at the tree handler, 108 in-tree rows green, three mutations red — then
drove it over a socket and got **`200`**. `0.8.2.20`'s structural fix for the subject rule narrows
`resource.targets` to the effective set **at the dispatch boundary**, so `targets:[qA] exclude:[qA]`
becomes `targets:[]` — *the absent case* — before the handler runs. The refusal arm was **dead code at
the only door that matters**, and the in-tree test could not see it.

`entity-core-go` verified on the wire that it does **not** pre-narrow (`normalizeResourceTargets`
carries `Exclude` to the handler; `EffectiveTargets()` is computed there), so go's guard fires. **Two
seats reach the same correct wire behaviour by opposite architectures**, and one of the two
architectures silently deletes `N6`'s input.

### The rule

> **§3.3, and restated at §6.5's *Admit resource targets* step.** Where an implementation narrows
> `resource.targets` to the effective set ahead of the handler, **that projection MUST NOT be lossy
> about its own emptiness `[MUST]`**: narrow when narrowing leaves something, and **retain the raw
> pair when narrowing would empty it**, so the two-empties distinction remains decidable downstream.
> The effective set is identical either way — `effective_targets` is idempotent and every consumer
> computes it — so no subject changes; only the discriminator survives.
>
> **Every seam that narrows is exempted identically.** An implementation with both an inbound-wire
> narrowing and an in-process sub-dispatch narrowing MUST treat them the same, or one request gets two
> answers depending on which door it arrived through.

**The wording is `entity-core-rust`'s**, adopted rather than paraphrased; their landed fix is
`033a7c7` (`core/peer/src/connection.rs:2164`, `core/peer/src/lib.rs:5201`). The consolidating packet
proposes *"co-locate or correctly order the check"*, which is a weaker statement: ordering is one way to
satisfy a non-lossiness property, and the second seam is invisible from it.

⚠ **`entity-core-go`'s owed-list records this as still owed by `entity-core-rust`.** It is landed.

## 5. `P6` — which operations `N6` binds, and the answer for optional filters

### The measurement

Three seats censused the same normative sentence and got three sizes:

| seat | count | reading |
|---|---|---|
| `entity-core-go` | **2** — `get`, `snapshot` | *"the other ops already collapse to refuse-on-empty"* |
| `entity-core-rust` | **5** — `get`, `snapshot`, `extract`, plus `identity`'s two | by the class in §3.3's sentence |
| `entity-core-py` | **13** — all eight `system/tree`, two inbox, three continuation | by the row's input: *is this resource-optional?* |

**None is wrong and all three are answering a question the spec does not ask.** §3.3 delegates *which*
operations require a resource to each operation's own specification — and for most tree operations, no
specification says.

### The rule — `N6` bites where the absent case is WIDER than the request

> **§3.3.** For an operation that does **not** require a `resource`, the two empties are distinct, and
> which answer the present-but-empty case gets is decided by the operation's **absent-case behaviour**:
>
> - **The absent case is a BROAD result** — the operation's own default ranges over more than the
>   caller named (`system/tree:get` → the root listing; `:snapshot` → the whole tree; `:extract` → an
>   envelope of every bound entity under the prefix). The present-but-effectively-empty case **MUST** be
>   refused **`400 path_required`**. Serving the broad result answers a request for one excluded path
>   with the wider thing — §5.2's subject rule reached through the front door.
> - **The `resource` is an optional result FILTER** with an honest narrow answer (`ext/query`). The
>   empty filter matches nothing, and the operation **MUST** answer the **empty result**, not a refusal.
>   `path_required` means *supply a resource*, and this caller supplied one; and refusing an answer that
>   is **narrower** than the request protects nothing — `N6` exists to stop a request being answered
>   with something wider.
>
> **An operation specification that leaves a `resource` optional MUST state which of the two it is
> `[MUST]`.** That is the field all three censuses were inferring.

**This answers `entity-core-go`'s third question** (`go` returns empty-200 for a present-but-empty
query; `entity-core-py` may refuse `path_required`). **`go` is right and neither seat had the
discriminator.**

### `P6a` — `EXTENSION-TREE` declares its eight

`get` · `snapshot` · `extract` are **broad-result**; `put` requires a resource (unchanged); `diff` ·
`merge` · `create` · `destroy` take their subject from `params` and are declared per the rule.

---

## 6. `F-1` — a live fail-open this proposal's own census found

⛔ **`entity-core-go`'s `handleExtract` is an unguarded third `N6` site and it is the widest of the
three.** Verified at `7eb2dc6`:

- `core/tree/operations.go:415-421` — `prefix = eff[0]` only `if len(eff) > 0`, else falls back to the
  params prefix, which defaults to `""`.
- `validatePrefix("")` returns `true` (same function, same file).
- The package has exactly **two** `N6` guards: `core/tree/handler.go:168` (`get`) and
  `core/tree/operations.go:119` (`snapshot`). `handleExtract` has none.

⇒ `targets:[qA] exclude:[qA]` with no params prefix returns **an envelope of every bound entity under
the root** — the entities themselves, not a listing or a root hash. Mechanically identical to the
`snapshot` gap `entity-core-go` fixed this round, 280 lines down the same file, missed in the same pass.
**Both peer seats had flagged it in the packets being consolidated** — `entity-core-rust` named
`extract` as *"the widest instance"*; `entity-core-py` warned that *"a guard keyed on 'reads the field'
cannot reach a handler that ignores it."* The consolidation claimed exhaustiveness over two operations.

**This is `P6`'s value demonstrated on the seat that drove the round:** with no per-operation
declaration, exhaustiveness is a judgement each seat makes privately, and the seat that made it most
confidently made it wrong.

---

## 7. Conformance — what a check set MUST drive

`P1`–`P4` are drivable over the wire, and **none of the five members has a cross-impl check today**.

| id | input | required |
|---|---|---|
| `PA-1` | truncated / un-parseable CBOR frame | coded `400 invalid_request`; **neither** a bare close **nor** silence |
| `PA-2` | root entity of a third type | coded `400 invalid_request`, close optional |
| `PA-3` | over-`max_payload` envelope | coded `413 payload_too_large` (was `MAY`-closable) |
| `PA-4` | mis-keyed `included` entry | coded `400 hash_mismatch` — already driven |
| `PA-5` | connect-auth signature failure | coded `401` before close — already driven |
| `PA-6` | **`PA-1` on a MULTIPLEXED connection with an admitted request in flight** | the admitted request still receives its response |

**`PA-6` is the one that cannot be inferred from the others** and is the arm §4.9(c) has always covered
without anyone driving it.

**Ownership** follows `GUIDE-EXTENSION-DEVELOPMENT` §7: these are byproducts of implementations running
against each other, not architecture-team-authored inputs. `entity-core-go` builds the first oracle-side
implementation, `entity-system-conformance` inherits and canonicalizes. **Named here because `L17`
requires a declared site, not because arch is authoring the vectors.**

For `N6`: `entity-core-go`'s two `resource_effective` arms are adopted as the cross-impl vector and
`entity-core-rust`'s `two_empties_vector.rs` is a second candidate for the same harness. **A third arm
at `extract` is owed** (`F-1`), and `entity-core-rust`'s two fixture obligations are part of the vector
rather than notes beside it — row 2 MUST assert the listing **contains** something, and every dimension
of the caller's grant except the one under test MUST be widened.

---

## 8. What this proposal deliberately does NOT do

- **It does not rule `CQ-22`** (which message a signature signs) or **`CQ-32`** (whether `[ADR-0002]`'s
  MUST-ignore-unknowns governs §3.3). Both remain `entity-system-conformance`'s blocking asks and both
  are larger than this fold. Stated so their continued silence reads as *not yet worked* rather than
  *answered elsewhere*.
- **It does not author test vectors.** §7 states the requirements a check set must satisfy; the sets are
  an output of cross-impl convergence.
- **It does not re-open `0.8.2.24`'s `N4` code pin.** `400 hash_mismatch` on the resolution-integrity
  arm stands; what changes is that it stops being the *class's* code.
- **It does not touch `EXTENSION-SIGNALING` §9.2** (§2b).
