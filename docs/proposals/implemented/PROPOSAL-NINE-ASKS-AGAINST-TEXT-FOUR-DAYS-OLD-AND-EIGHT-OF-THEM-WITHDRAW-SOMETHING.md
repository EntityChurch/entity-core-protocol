# Nine asks against text four days old, and eight of them withdraw something

**Status:** **FOLDED 2026-09-16 as `ENTITY-CORE-PROTOCOL` `0.8.2.26`** (`232a9ed`).
**Author:** architecture team
**Answers:** `DR-2`…`DR-10` of the `0.8.2.25` round — `entity-core-rust` Asks 1–4, `entity-core-py` `SA-PY-62`/`63`/`64`, `entity-core-formalization`'s `1.8` matrix, `entity-system-conformance` `CQ-45`/`F77`, `entity-core-go`'s three-way drive
**Supersedes nothing.** Every delta narrows, partitions or demotes an obligation `0.8.2.23`–`0.8.2.25` landed.

---

## 0. What this revision is, and what it is not

`0.8.2.25` landed on 2026-09-15. **Four seats drove it and came back inside 24 hours with eleven asks.
Five are against text landed in the preceding 72 hours.**

That is not a defect rate. It is what a tier looks like with three ground-up implementations and 46
generated peers building against it simultaneously, and it is the loop working: `0.8.2.25` stated an
invariant once and generally where four sections had patched instances, and the seats that implemented
it immediately found where the general statement was **wider than the invariant it generalizes.**

**This revision is a clarity revision, not a behaviour revision.** Every delta below either withdraws a
prohibition, partitions two rules that overlap, demotes a mechanism to an example, or states a property
the text already relies on. ⇒ **`entity-core-keystone` does not re-sweep 46 peers for it**, and no peer
edit follows from any delta here.

⚠ **That claim is about each row's MINIMAL fix and not about every disposition available.** `DR-3` and
`DR-6` each have an adverse reading with real cost; both are taken at the minimal form and §3 and §6
say why, explicitly, rather than by silence.

`DR-1` was ruled and folded separately as `EXTENSION-TREE` **4.12** — extension tier, no core text.
`DR-11` is **held**; §11 states its dependency.

---

## 1. `DR-2` — §4.11 arm (a) bundles two frames with opposite dispositions

**Filed by** `entity-core-py` (`SA-PY-62`) **and** `entity-core-rust`, independently; `entity-core-go`
concurs and already carries the split in code.

`CORE-PREADMISSION-REFUSAL-1` arm **(a)** is *"a truncated / un-parseable CBOR frame"*. Those are two
frames:

| | stream state after refusal | is the close a choice? |
|---|---|---|
| **whole but undecodable** — the frame's length prefix completed; the bytes inside are not valid or not canonical CBOR | **synchronized.** The next frame boundary is known | **yes** — §4.11's *"its own choice"* holds |
| **truncated** — the length prefix never completes, or the declared length exceeds what arrived | **desynchronized.** There is no next boundary to resume at | **no.** The close is **forced** |

And §9's arm **(f)** requires that arm (a), run on a multiplexed connection, not cost an admitted
in-flight request its response. **On the truncated half that is unsatisfiable at any conformant peer** —
the peer cannot find the next boundary, so it cannot continue serving the multiplex, so the admitted
request dies with the connection. Arm (f) as written obliges the impossible, and a seat that reads it
literally fails a requirement by being correct.

### Delta D1 — split arm (a); scope arm (f) to the members it can bind

`CORE-PREADMISSION-REFUSAL-1`:

> **(a1)** a **whole but undecodable** frame — length prefix complete, contents un-parseable or
> non-canonical CBOR → **`400 invalid_request`** coded frame; the stream remains synchronized and
> **whether the peer closes afterwards is its own choice**.
> **(a2)** a **truncated** frame — the length prefix never completes, or the declared length exceeds the
> bytes that arrived → **`400 invalid_request`** best-effort coded frame, **and the close is FORCED, not
> chosen**: there is no next frame boundary, so continuing to serve the connection is not available.
> A peer that closes after (a2) is conformant; a peer that closes after (a1) is **also** conformant.

> ⭐ **(f)** is the arm nothing else implies, and it binds **only the members whose frame was consumed
> whole** — **(a1)**, **(b)**, **(c)**, **(d)**, **(e)**. Run one of those on a **multiplexed**
> connection carrying an admitted in-flight request → that request still receives its response
> (§4.9(c)). **(a2) is exempt and the exemption is structural**, not a concession: a desynchronized
> stream has no next boundary, so the admitted request's response has no frame to travel in. A check
> set MUST NOT assert (f) over (a2).

### Delta D2 — qualify §4.11's choice sentence

§4.11's blockquote, appended:

> **The close is a CHOICE where the frame was consumed whole, and is FORCED where it was not `[MUST]`
> (0.8.2.26).** A refusal that leaves the byte stream desynchronized — a truncated frame, a length
> prefix that never completes — admits no continuation, and the peer's obligation is discharged by the
> best-effort coded frame alone. *(0.8.2.26 — the unqualified form read as permission in both cases and
> as an obligation-to-be-able-to-continue in §9's multiplexed arm, which no peer can meet on a
> desynchronized stream. All three ground-up implementations already distinguish the two; the text did
> not.)*

**Cohort cost: zero.** go, rust and py each carry the distinction in code already.

---

## 2. `DR-3` — `non_canonical_ecf` is stated twice, incompatibly, for the same bytes at the same boundary

**Filed by** `entity-core-rust`, Ask 3.

| | says | for |
|---|---|---|
| §4.11 cause table, framing row | **`400 invalid_request`** | *"un-parseable, truncated or **non-canonical** CBOR that never becomes an Envelope"* |
| §4.11, the paragraph below it | **`400 non_canonical_ecf` is NOT conformant on the framing arm `[MUST]`** | — |
| `ENTITY-CBOR-ENCODING` §5.4 | **MUSTs `400 non_canonical_ecf`** | *"any CBOR major-type-6 item in a data-field position"*, **detected at decode time** |

**A CBOR tag on a data field satisfies both verbatim.** It is non-canonical CBOR, detected at decode
time, before the frame becomes an Envelope — so §4.11 MUSTs `invalid_request` and forbids
`non_canonical_ecf`, while §5.4 MUSTs `non_canonical_ecf`. Two MUSTs, one input, opposite codes.

### 2a. §4.11's own stated ground reaches only half of what its row claims

The exclusion's argument is: *"`your bytes are truncated` is not `re-encode without the tag`"* — **the
code selects the caller's remedy.** That is exactly right for un-parseable and truncated bytes, where
no tag is involved and *re-encode without the tag* is unactionable advice. **It does not reach the
tag-policy case at all**, where *re-encode without the tag* is precisely the remedy, and §5.4 is the
section that says so. **The row's third word — `non-canonical` — is doing work its own justification
does not support.**

### Delta D3 — partition the input instead of overlapping it

§4.11 cause table, framing row:

| **Framing — CBOR that never becomes an Envelope: un-parseable bytes, a truncated frame, or a length prefix that never completes** | **400** `invalid_request` | §4.7, this section |

And the paragraph below it, narrowed:

> **`400 non_canonical_ecf` is NOT conformant on the framing arm `[MUST]`**, and **the framing arm is
> bytes that do not decode `[MUST]` (0.8.2.26)**. `ENTITY-CBOR-ENCODING.md` §5.4 defines
> `non_canonical_ecf` for CBOR **tag-policy** violations — any major-type-6 item in a data-field
> position — and *"your bytes are truncated"* is not *"re-encode without the tag."* **The two rules
> partition the input and do not overlap: bytes that do not decode into CBOR at all are this section's,
> `400 invalid_request`; bytes that decode and carry a forbidden tag are §5.4's, `400
> non_canonical_ecf`, and that refusal is a pre-admission refusal governed by this section's frame
> obligation like any other.** *(0.8.2.26 — this row read "un-parseable, truncated or **non-canonical**
> CBOR", and a tagged data field satisfies that row and §5.4's MUST simultaneously and incompatibly.
> The row's justification — the code selects the remedy — was correct for the truncated sub-case and
> was never true of the tag-policy one; the word "non-canonical" reached a rule the argument below it
> did not.)*

### 2b. Why the minimal fix, and what the adverse reading would have cost

The adverse disposition — keep §4.11's row and **retire** §5.4's `non_canonical_ecf` for the decode
boundary — would move every peer that currently emits it. ⛔ **That cost is UNKNOWN, and this proposal
declines to state a number for it, because the number this round first reached for was wrong.**

The tracker's first cut of `DR-3` priced it at *"36+ peer edits"* on `ECP-R7` (4 of 4) and `F79` (32 of
45). **Both measurements are about a different row of §4.11's table** — resolution integrity, a
mis-keyed `included` entry, which was already ruled the other way at `0.8.2.24` and which peers answer
`400 hash_mismatch`. The two arms share a code name and nothing else. **Nobody has driven the tag-policy
arm; the adverse cost has never been measured.**

⇒ **The minimal fix is taken because it withdraws a prohibition**, which cannot cost a conformant peer
anything, and because the adverse one would impose an unmeasured cost to fix a contradiction that a
one-word deletion already fixes. **Cohort cost: zero.**

---

## 3. `DR-4` and `DR-5` — §1.8's unreferenced-entry behaviour is mechanism-determined

**Filed by** `entity-core-formalization`, dissolving a question `entity-core-go` had asked as
*boundary vs resolve-time*, with ProVerif and Tamarin on both mechanisms across a 641-run matrix.

§1.8 item 1 blesses two mechanisms and requires at least one: **(a) bind the key** — reject any
`included` entry whose key is not `content_hash({type, data})` of the entity under it; **(b) discard the
key** — drop wire-supplied keys at the decode boundary and address entities exclusively by a validated
`content_hash`.

go and rust are **(a)**. **py is (b)** — its `included` is a **list**, not a map, so there is no wire key
to be mis-keyed. **The probe's input does not exist in py's decoded representation.**

⛔ **So the question as asked has no conformant answer.** *"Answer **boundary** and mechanism (b)
becomes unimplementable; answer **resolve-time** and go's and rust's whole-map check becomes over-strict
rather than the fail-closed posture both chose."*

### Delta D4 — state the non-requirement, modelled on §5.2a's existing form

§1.8 item 1, appended:

> **A uniform verdict on an unreferenced `included` entry is mechanism-shaped and MUST NOT be required
> `[MUST]` (0.8.2.26).** Mechanism (a) inspects every entry as the map is accepted, so an unreferenced
> mis-keyed entry is refused; mechanism (b) has no wire key to inspect and no entry to reach, so the
> same input is simply not represented. **Both are conformant and the observable difference is a
> property of the mechanism, not of the peer's correctness.** A conformance check MUST NOT assert a
> refusal here — asserting one votes mechanism (a) and makes (b), which this item blesses,
> unimplementable. *(0.8.2.26 — modelled on §5.2a's landed "a uniform verdict is mechanism-shaped and
> MUST NOT be required." `entity-core-formalization` proved both mechanisms sound on a 641-run matrix;
> the question that reached us assumed a single right answer and had none.)*

### Delta D5 — state the asymmetry the mechanisms have and the text does not

Same item, appended to the ⚠ note already scoping mechanism (b):

> **The two mechanisms are not equally robust to partial adoption, and choosing (b) is a choice to take
> that on.** **(a) is one check at one site and cannot be partially adopted** — a reviewer can point at
> the function, and a peer either calls it on the accept path or does not. **(b) is a check at N
> ingresses, and N−1 of N is wire-indistinguishable from N of N**: every probe an instrument can send
> arrives through *some* ingress, and the one that was missed is reachable only by a caller who happens
> to use it. `entity-core-formalization` measured this — `ResolutionDiscardBug` falsifies
> `no_unissued_leaf` with **four of five** ingresses still validating. **No wire probe can decide it**,
> which is why it is stated here rather than left to conformance. An implementation adopting (b) SHOULD
> enumerate its ingresses and assert the validation pass at each.

**Cohort cost: zero** for both — D4 removes an obligation nobody could state, D5 states a property.

⚠ **D4 has a consumer obligation: any check set currently asserting a refusal on an unreferenced
mis-keyed entry is voting mechanism (a) and MUST be re-scoped.** Named in §12 as an open item, not
assumed discharged.

---

## 4. `DR-7` — §4.11 mandates an emission per refused frame and bounds nothing

**Filed by** `entity-core-rust`, Ask 4.

Arm (f) makes `continue` effectively mandatory on the whole-frame members, so a peer holding an
established connection can stream 5-byte garbage indefinitely, and the conformant response to **each
one** is to build, hash, ECF-encode and write a coded EXECUTE_RESPONSE.

**This is not a reflection attack** — the attacker owns the connection and is paying for their own
traffic. It is a CPU and allocation asymmetry **on the exact surface §4.10 exists to keep from being a
self-DoS**, which is what makes it worth a sentence.

§4.11 already permits the remedy — *"whether the peer closes afterwards is its own choice"* — **and that
is the problem: left unstated, three seats will pick 1, 100 and never.** `entity-core-rust` has shipped
**no** bound, deliberately, pending this ruling.

### Delta D6 — permit the bound explicitly and put it beside §4.10's other two

§4.11, after the choice sentence:

> **A peer MAY bound the number of consecutive pre-admission refusals it answers on one connection
> before closing, as local policy `[MAY]` (0.8.2.26).** The obligation above is *answer the frame*, not
> *answer without limit*; a peer that has answered a run of refused frames and then closes has
> discharged it for each. **The bound is local policy and is NOT a conformance surface** — a check set
> MUST NOT assert a particular limit, and MUST NOT assert its absence. A peer that sets one SHOULD make
> it configurable and SHOULD NOT set it below **8**, so that ordinary client error — a caller with a
> framing bug retrying — is answered rather than disconnected. *(0.8.2.26 — the emission obligation is
> per-frame and unbounded, so a conformant peer answers an indefinite stream of garbage on a connection
> the sender owns. The remedy was already permitted and unstated, which is the condition under which
> three implementations pick three different numbers and one picks none.)*

**Cohort cost: zero — permissive either way.** rust's zero-bound stays conformant; a seat that adds one
becomes conformant rather than ceasing to be.

---

## 5. `DR-8` — §3.3's non-lossy rule states a MECHANISM where its own next sentence states the INVARIANT

**Filed by** `entity-core-py`, `SA-PY-63`.

§3.3, verbatim:

> that projection MUST NOT be lossy about its own emptiness: narrow when narrowing leaves something, and
> **retain the raw pair when narrowing would empty it**. The effective set is identical either way …
> **what survives is the discriminator.**

The `[MUST]` names a mechanism; **the very next sentence names the property the mechanism exists to
preserve.** Read literally, the MUST instructs a seat to carry `targets` **and** `exclude` past the
authorizer — **handing every downstream consumer a second derivation of the effective set, which is the
shape `F68` was landed to close.**

py preserves the discriminator in the **shape of the narrowed value**: `None` for absent, `[]` for
present-and-emptied. Effective set identical; no consumer holds a second derivation; the
absent/present-but-empty distinction survives intact. **py satisfies the invariant and violates the
mechanism**, which is the tell that the wrong one is normative.

### Delta D7 — state the invariant; demote the mechanism to one sufficient implementation

> **The distinction is only decidable if the narrowing preserves it `[MUST]` (0.8.2.25; restated as the
> invariant 0.8.2.26).** Where an implementation projects `resource.targets` onto the effective set
> ahead of the handler (§5.4, §6.5), **that projection MUST preserve the discriminator between a
> genuinely ABSENT `resource` and a `resource` that was PRESENT and narrowed to empty.** The effective
> set is identical either way — `effective_targets` is idempotent and every consumer computes it — so
> no subject changes; what must survive is which of the two empties this is.
>
> **Two sufficient implementations, and an implementation MUST adopt one or another that preserves the
> same distinction:** ① **retain the raw pair** when narrowing would empty it, and let the handler
> re-derive; ② **encode the distinction in the shape of the narrowed value** — a null/absent projection
> for the absent case and an empty-list projection for the present-and-emptied case. ⚠ **② is preferred
> where the representation allows it**: ① hands every downstream consumer a second derivation of the
> effective set, which is the shape `F68` closed. **Every seam that narrows is bound alike**,
> inbound-wire and in-process sub-dispatch, or one request receives two different answers according to
> which door it arrived through. *(0.8.2.26 — the `[MUST]` stated mechanism ① while the sentence after
> it stated the invariant. An implementation preserving the distinction by shape satisfied the property
> and failed the letter, and the letter reintroduced the second-derivation defect.)*

**Cohort cost: zero.** ① stays conformant; ② becomes conformant.

---

## 6. `DR-6` — the BROAD/FILTER declaration has one adopter and twenty-five without

**Filed by** `entity-core-rust`, Ask 2. **This is the row with real cost, and it is taken in two parts.**

§3.3 (`0.8.2.25`) obliges an operation's own specification to declare which of **BROAD-RESULT** or
**OPTIONAL-FILTER** it is, and says outright that the property *"is not inferable from a handler's
source"*. The `0.8.2.17` note in the same row already withdrew the dispatch-level reading, because
`system/handler/operation-spec` declares only `input_type` and `output_type` — **so there is no wire
field, and the declaration site is the extension specification's prose.**

### 6a. ⛔ The filing's denominator does not survive re-measurement, and correcting it shrinks the worklist by two thirds

The ask states *"`grep -l 'BROAD' specs/extensions/*.md` → **1 file of 26**, while **26 files under
`extensions/` read a resource target**."* **The first half is exactly right. The second is not, and this
proposal carried it one draft before re-measuring.**

**Measured 2026-09-16 across `specs/extensions/` — 26 files, and the surface is published beside every
count because a count inherits the shape of the search that produced it:**

| measurement | files | which |
|---|---|---|
| extension specs **in the directory** | 26 | — |
| specs containing the word *resource* **anywhere** | **23** | — three do not contain it at all |
| specs naming **`resource.targets` or `effective_targets`** | **5** | `TREE` `COMPUTE` `CONTINUATION` `ROLE` `SUBSCRIPTION` |
| specs naming **`path_required`** | **9** | the five above, plus `CONTENT` `HISTORY` `ATTESTATION` `QUORUM` |
| **union — the candidate set that could owe a declaration** | **9** | the nine above |
| specs **declaring** `BROAD-RESULT` or `OPTIONAL-FILTER` | **1** | `TREE` (seven operations, three-valued since v4.12) |
| specs declaring **`OPTIONAL-FILTER`** for any operation | **0** | — |

⇒ **The worklist is 8 extension specifications, not 25.** *"26 files read a resource target"* is not
reproducible by any grep that returns 26 — the word itself appears in only 23 — and it reads as *every
extension owes this*, which would have priced an 8-document sweep as a corpus-wide one.

⚠ **The candidate set is a set of DOCUMENTS to open, not a set of obligations.** A spec naming
`path_required` may name it for an operation that *requires* a resource, which owes no
BROAD/OPTIONAL-FILTER declaration at all — `EXTENSION-TREE` §2.2a's third value, *no path subject*, is
the `4.12` ruling that the classification is three-valued. **The 8 is an upper bound on the work and a
lower bound on nothing**, and each document is opened before anything is said about its operations.

⛔ **And the sharp half: `CORE-RESOURCE-TWO-EMPTIES-1` arm (c) — OPTIONAL-FILTER — has no subject
anywhere in the corpus. It is UNDRIVABLE, not merely unbuilt.** `0.8.2.25` shipped a conformance arm
that no check can drive, because nothing in any tier declares itself a member of the class the arm
scores.

### 6a. The interim question is the one that blocks, and it is the one the ruling exists to answer

*What does a seat do with a resource-optional operation whose specification does not declare?* **Today
the answer is "infer", and removing inference is the entire point of the `0.8.2.25` rule** — three
implementations censused that sentence and bound it to 2, 5 and 13 operations. Leaving the undeclared
case unstated leaves the defect in place under a rule that forbids it.

**Neither default widens.** Treat an OPTIONAL-FILTER operation as BROAD-RESULT and it refuses where it
should answer empty; treat a BROAD-RESULT operation as OPTIONAL-FILTER and it answers empty where it
should refuse. **Nothing leaks either way** — so safety does not pick, and something else must.

⇒ **Observability picks, and it picks decisively.** `400 path_required` is a refusal: it surfaces, the
caller learns the request was not served, and it **cannot be mistaken for a correct answer**. An empty
result is **indistinguishable from a correct, complete answer to a query that legitimately matched
nothing** — the caller has no signal at all. **A wrong refusal is recoverable; a wrong empty is
silent**, and this corpus has ruled on that asymmetry twice already in the same section family:
§4.11's *"the fail-closed-and-silent direction … is the weaker of the two precisely because nothing
surfaces it."*

### Delta D8 — the undeclared default, fail-visible

§3.3, after the BROAD-RESULT / OPTIONAL-FILTER bullets:

> **An operation whose specification declares neither is treated as BROAD-RESULT `[MUST]` (0.8.2.26).**
> The present-but-effectively-empty case is refused **`400 path_required`**. **This is a fail-VISIBLE
> default, not a fail-safe one** — neither arm widens the answer, so neither is unsafe; what separates
> them is that a wrong refusal reaches the caller and a wrong empty result is indistinguishable from a
> correct one. ⚠ **The default is a floor while the corpus is declared, and MUST NOT be read as a
> declaration.** An operation relying on it is undeclared, not BROAD-RESULT, and the obligation on its
> specification to say which it is stands undischarged. *(0.8.2.26 — `0.8.2.25` obliged every
> resource-optional operation's specification to declare and one of twenty-six extension specifications
> did, leaving every seat to infer the property the rule exists to stop them inferring.)*

### Delta D9 — say where the declaration goes, so the sweep is a grep

Same row, appended:

> **The declaration is made in the operation's own specification section, in its own words, using the
> token `BROAD-RESULT` or `OPTIONAL-FILTER` `[MUST]` (0.8.2.26)** — so that the corpus's compliance with
> this rule is a grep and not a re-derivation. There is no wire field and no manifest field: the
> `0.8.2.17` note above withdrew the dispatch-level reading because `system/handler/operation-spec`
> carries no such field, and that withdrawal stands. **A manifest field remains a coherent design and a
> separate, wire-visible proposal.**

### 6b. Arm (c) stays undrivable, and that is stated rather than papered over

Under D8, an undeclared operation is BROAD-RESULT, and **zero** operations declare OPTIONAL-FILTER — so
`CORE-RESOURCE-TWO-EMPTIES-1` arm (c) still has no subject. **This proposal does not manufacture one.**

⛔ **The arm is DECLARED-NOT-YET-DRIVABLE, with a named condition**: it becomes drivable when the first
operation declares `OPTIONAL-FILTER`. A check set MUST report arm (c) as **not-applicable with the
condition named**, and MUST NOT report it as passing, and MUST NOT silently omit it.

`system/query:find` is the obvious first candidate — a resource that narrows a result set rather than
naming a subject is exactly the class — but **`EXTENSION-QUERY` declares nothing today and arch does not
rule an extension's operation semantics inside a core revision.** The extension-tier sweep is §12's
`R-1` and it is arch's own work, not the cohort's.

**Cohort cost: extension-tier authoring debt, owned by arch.** For a peer: zero — D8 names the
behaviour every undeclared operation must already have picked, and picks the one that surfaces.

---

## 7. `DR-9` — arm (a)'s CONTAINS assertion is inexpressible at `snapshot`

**Filed by** `entity-core-py`, `SA-PY-64`, measured.

`CORE-RESOURCE-TWO-EMPTIES-1` arm **(a)** requires the absent-case assertion be *"that the result
CONTAINS a seeded binding."* Correct at `get` (a listing) and at `extract` (an envelope of entities).
**`snapshot`'s result is one content hash** — py measured `200 {root: 0x44e0ee…}` — so **no seeded path
appears in its payload at any conformance level**, and the assertion cannot be written.

### Delta D10 — state the assertion per result type

`CORE-RESOURCE-TWO-EMPTIES-1` arm (a):

> **(a)** The absent-`resource` case is answered with the operation's own wider behaviour. **The
> assertion is stated per RESULT TYPE, because the property is one and its expression is not
> (0.8.2.26):**
> — **listing or envelope result** (`get`, `extract`): the result **CONTAINS** a seeded binding.
> — **digest result** (`snapshot`): the absent-case root of a **seeded** prefix **DIFFERS** from the
> root of an **empty** one.
> Both drive the same property — *the absent case ranged over content the narrowed case would not have
> reached* — and both exclude the same failure. **A check set MUST assert the form its result type
> admits and MUST NOT require the CONTAINS form of an operation that returns a digest.** *(0.8.2.26 —
> arm (a) was written at the width of `get` and `extract`; `snapshot` returns one content hash, so the
> arm was unsatisfiable by a conformant peer.)*

**Cohort cost: zero.** py already drives the digest form.

---

## 8. `DR-10` — does §4.11's frame obligation reach a cause its table does not list?

**Filed by** `entity-system-conformance`, `CQ-45` / `F77`.

A corrupted-root-entity-hash `hello` is refused **before the frame becomes an admitted request** —
§4.11's own definition of the class, met verbatim. But §4.11's cause table enumerates **no root-hash
row**, and `CQ-37` ruled that the *code* does not follow from the table. ⇒ *"an omission is
indistinguishable from a deliberate scope limit."*

**§4.11 already answers this in terms and nobody could tell:** *"The frame obligation belongs to the
class; the CODE belongs to the cause."* **The class is defined by the boundary. The table maps causes to
codes. A cause absent from the table is a cause with no code assigned here — not a frame with no
obligation.** The section says both halves and never says that the table is not a membership list.

### Delta D11 — say that the table is not a membership list

§4.11, after the cause table:

> **The table assigns CODES; it does not define the CLASS `[MUST]` (0.8.2.26).** Membership is decided by
> the boundary in this section's first sentence — *a refusal of an inbound frame before it becomes an
> admitted request* — and **every member carries the frame obligation whether or not its cause has a row
> here.** A cause absent from the table is a cause whose code is assigned by its own section, not a
> refusal exempt from answering. **Adding a row is how a code is pinned; it is not how a member is
> admitted.** *(0.8.2.26 — a root-entity-hash refusal met the class definition verbatim while appearing
> in no row, and four peers were measured bare-closing and silently dropping it while scoring PASS,
> because the omission read as a scope limit.)*

⚠ **This delta rules the FRAME half only.** The `(status, code)` for a corrupted root-entity hash is
`CQ-37`'s and is untouched here; **`entity-system-conformance` was right to refuse to re-score `ECP-R3`
to make their own two files agree ahead of the ruling that governs it**, and this delta does not
retroactively decide what they declined to decide.

**Cohort cost: zero** — it removes an ambiguity that four peers resolved by doing nothing.

---

## 9. `DR-11` — held, with its dependency named

`entity-core-go`'s merge-ingest §1.8 code slot: a merge `source_envelope` rides inside `params.data`, so
its nested `included` map bypasses `Envelope.ValidateAll` while the merge binds paths to the hashes it
carries. go hardened it and answered `400 invalid_params`; the receive-boundary convention for a
`ValidateAll` failure is `400 hash_mismatch` (`N4`/`F79`).

**`DR-4` reframes half of it**: *is it a cohort MUST* is mechanism-determined and D4 answers it. **The
code slot is a separate question and it is NOT ruled here**, because it turns on **which received
entities §1.8's validate-on-receipt binds** — which is `CQ-16`, open, and ruling the slot first would
decide `CQ-16` by implication in a revision that does not mention it.

⇒ **Held deliberately.** Not forgotten, not deferred for capacity: it has a named predecessor.

---

## 10. What every delta has in common

| # | ask | shape of the fix |
|---|---|---|
| D1/D2 | `DR-2` | **partitions** one arm into two with different dispositions |
| D3 | `DR-3` | **withdraws** a word, partitioning two overlapping MUSTs |
| D4 | `DR-4` | **withdraws** a requirement that had no conformant answer |
| D5 | `DR-5` | **states** a property of a choice the text already offers |
| D6 | `DR-7` | **permits** explicitly what was permitted implicitly |
| D7 | `DR-8` | **demotes** a mechanism to one of two sufficient implementations |
| D8/D9 | `DR-6` | **names** a default and a declaration site, removing an inference |
| D10 | `DR-9` | **restates** one assertion per result type |
| D11 | `DR-10` | **states** that an enumeration is not a membership list |

**Not one delta adds an obligation to a conformant peer.** Eight of nine withdraw, demote, permit or
partition; D8 names a default for a case that had none and is a floor rather than a rule about
behaviour.

⇒ **This is a clarity revision. `entity-core-keystone` does not re-sweep 46 peers for it.**

---

## 11. The pattern worth carrying out of this round

**Five of these nine are against text landed in the preceding 72 hours, and every one of them is the
same shape: a rule stated once and generally turned out to be WIDER than the invariant it generalizes.**

`0.8.2.25` was right to state the pre-admission invariant once instead of patching four instances — the
patching is what produced the divergence. But *stating it once* meant stating it at the width of the
sentence, and four of its five members are narrower than the sentence in some dimension: the close is a
choice for some and forced for others (`DR-2`); the framing arm overlaps a tag-policy MUST (`DR-3`); the
emission is per-frame and unbounded (`DR-7`); the cause table reads as a membership list (`DR-10`).

⇒ ⭐ **A generalization needs its own edges measured, and the seats that implement it are what measures
them.** This is `L26` from the other side: the cohort discovers by building, and arch's failure mode is
not folding what they built. Four seats built against `0.8.2.25` inside a day and returned nine edges.
**That is the loop working at its designed speed, and the revision number is what it costs.**

---

## 12. Open items

| # | item | owner |
|---|---|---|
| **R-1** | ⛔ **The extension-tier sweep — 8 documents, named in §6a**: `COMPUTE` `CONTINUATION` `ROLE` `SUBSCRIPTION` `CONTENT` `HISTORY` `ATTESTATION` `QUORUM`. Each is opened, its operations classified three-valued per `EXTENSION-TREE` §2.2a's model, and declared. D8's default is a floor, not a discharge | **arch**, and it is arch's own authoring debt |
| **R-2** | ⛔ **Arm (c) — OPTIONAL-FILTER — has no subject.** Drivable when the first operation declares it; `system/query:find` is the candidate and `EXTENSION-QUERY` is where that ruling would live | arch, after `R-1` |
| **R-3** | ⚠ **Any check set asserting a refusal on an unreferenced mis-keyed `included` entry is voting mechanism (a)** and MUST be re-scoped under D4 | `entity-system-conformance`, `entity-core-keystone` |
| **R-4** | **`DR-11`** — the code slot for a nested included-map key-binding failure. Held on `CQ-16` | arch, blocked |
| **R-5** | **An enforcement point for D9's declaration token.** A grep over `specs/extensions/` for the two tokens against the operations that read a resource target; today the count is 1 of 26 and nothing measures it | arch — a `spec` analyzer, `entity-system-arch-tools` |

**`R-5` is the ratchet.** D9 makes the corpus's compliance greppable on purpose; a rule with no
enforcement point is theater, and this one arrives with the grep already specified.
