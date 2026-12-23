# PROPOSAL — the floor did not follow, and one row still publishes the rule `0.8.2.22` corrected

**Proposes:** two corrections and four additions to `ENTITY-CORE-PROTOCOL` §9.1, plus a standing rule
that a floor row restating another section **names that section as its authority** — which makes the
whole class machine-watchable by an instrument that shipped this morning.

**Status:** **FOLDED 2026-09-16 as `ENTITY-CORE-PROTOCOL` `0.8.2.31`** (`8958aab`) · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.8, §3.1, §5.2, §5.2a, §5.4, §6.3, §6.8, §9.0, §9.1
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that builds a peer from §9.1, and every seat that scores one against it.

**Answers:** `CQ-36` (`F63`, `entity-system-conformance`, round 6).
**Supersedes nothing.** `PROPOSAL-THE-ARM-WE-SCORED-CLEAN-IS-THE-ONE-WITH-THE-HOLE-AND-THE-AUTHORITY-TABLE-FLATTENED-AN-INTERSECTION`
is correct and folded; this proposal lands the home it did not enumerate.

---

## §0 Summary

| | |
|---|---|
| **Reported** | *"`0.8.2.23` closed a capability forgery with at least six new cross-peer-observable `[MUST]`s and §9 gained no row for any of them — are they floor, or declared non-floor? If the mechanism that is supposed to keep §9 current did not fire on a capability forgery, what does it fire on?"* |
| ⚠ **The reported form is FALSE as stated, and measuring it is what found the real defect** | At **section** granularity §9 already cites every section that gained a stamped `[MUST]` — **21 revisions measured, and `0.8.2.23`'s four sections are all cited.** §9.1 cites §1.8, §3.1, §5.2, §5.2a, §5.4, §6.3 and §6.8 from older rows. **A gate on that signal would have reported clean on the founding incident** |
| ⛔⭐⭐⭐ **The true finding is worse: a floor row does not merely lag — one CONTRADICTS the fix** | §9.1's authority-selection row reads *"selected by **WHO NAMED THE PATH** (§6.8 — 0.8.2.21) — … handler-derived → the executing handler's own grant … the propagated `caller_capability` … is **never** the authority for a derived path."* **§6.8 corrected that discriminator at `0.8.2.22`** — *"never by who derived the path"*, *"**Derivation is not the discriminator**"* — and requires the caller's capability **and** the handler grant to **both pass** for a path derived within the caller's request |
| ⛔ **What building to the stale row produces** | Exactly the hole `0.8.2.22` closed, in `0.8.2.22`'s own words: *"Flattening the intersection made a handler grant — broad by construction — the authority for listing entries and merge expansions, which makes the **listing filter vacuous** and lets a narrow caller **merge anywhere the tree handler can reach**."* **§9.1 is the row an implementer builds from.** It has stood for eight revisions |
| ⭐⭐ **And the cause is on the record, in the fixing proposal's own second line** | It enumerated its homes — *"§6.3 (`check_path_permission`'s authority comment, the listing filter, the pattern subject), §6.8 (the authority-selection table)"* — and §2.1 is titled **"Three homes, one document, two answers."** **There were four.** The fourth is the conformance floor |
| ⚠ **A second row is stale in the milder polarity** | The unmatchable-`exclude` row is stamped `0.8.2.21` and carries the rule without `0.8.2.22`'s **bound** — *the exclude arm MUST be evaluated **before** the arm's own overlap test.* **The ordering is the half that was unreachable**, so the row states the rule the peer already had and omits the one it did not |
| ✅ **Of the six reported, two are already floor** | §5.2a corollary 1 landed in the §4.11 pre-admission row at `0.8.2.25`/`.28`; the unmatchable-exclude row exists and needs its bound. **The floor DID follow `.25` and `.28`** — the filing seat noticed that itself — **it did not follow `.22`–`.24`** |
| ✅ **Four new rows** | §1.8 resolution integrity (mechanism-neutral) · §3.1's **sender-side** keying · §5.2a's three dispositions · the §6.3/§6.8 handler frame |
| ⭐⭐ **The mechanism question, answered** | **There was none, and at §9.1's current granularity there cannot be one** — a row's unit is a section-plus-prose, not an obligation, so *"is this MUST on the floor"* has no addressable subject. **But the class that actually bit us is different and IS mechanizable today:** a row that restates another section, where the section moved. **`spec pointers` (2026-09-16) is exactly that gate**, and the row above is exactly what it fires on — *once the row names its authority* |

---

## §1 What was measured, before anything was ruled

**The ask's own framing was tested first, because a worklist built outward from a revision diff is the
failure the filing seat named in the same packet.** Every `[MUST]` in `ENTITY-CORE-PROTOCOL` carrying a
`0.8.2.N` stamp, grouped by the section that owns it, joined against the sections §9 cites:

| revision | sections that gained a stamped `[MUST]` | of those, not cited anywhere in §9 |
|---|---|---|
| `.19`–`.22` | 9 | — |
| **`.23`** | **4** | **— all cited** |
| `.24`–`.26` | 14 | — |
| `.27` | 4 | §1.11 |
| `.28` | 2 | §3.4 |
| `.29` | 8 | §4.5a |
| `.30` | 4 | — |

⇒ **At section granularity the floor looks current, and it looked current on the exact revision the ask
is about.** §9.1's older rows already cite §1.8, §3.1, §5.2, §5.2a, §5.4, §6.3 and §6.8.

**That is not a refutation of the ask. It is the diagnosis.** *A section citation is not an obligation.*
A floor row can cite §6.8 for obligation **A** while obligation **B** in the same section is ungated —
and the citation makes both look covered **to every instrument and to every reader**. This is
`SPECIFICATION-FORMAT` §8.5a's requirement-versus-item distinction arriving in §9.1: a row's unit is a
section plus prose, so *"is this MUST on the floor?"* is not merely unanswered, it has no addressable
subject.

⛔ **The direct consequence, and it is why no gate is proposed for this signal: a section-granularity
floor gate would score `0.8.2.23` CLEAN.** A site scored compliant leaves the worklist, and mis-scoring
is worse than not looking.

---

## §2 ⛔ The row that contradicts the fix

### 2.1 The two texts, side by side

**§9.1, today:**

> **The handler-level check's authority is selected by WHO NAMED THE PATH (§6.8 — 0.8.2.21)** —
> caller-named → the caller's verified capability; **handler-derived → the executing handler's own
> grant**; peer-root → no check. **The propagated `caller_capability` is attribution and is never the
> authority for a derived path**

**§6.8, since `0.8.2.22`:**

> **WHICH authority the handler-level check runs against is selected by WHETHER THE ACCESS SERVES A
> LIVE CALLER'S REQUEST, never by who initiated the chain and never by who derived the path `[MUST]`
> (0.8.2.21; the discriminator corrected 0.8.2.22).**
>
> **Derivation is not the discriminator.** A path the handler derived is still the caller's access when
> its existence, its content, or its effect reaches the caller.

and §6.8's row 1 places *"a listing entry, an extract or snapshot binding, a merge expansion, a
subscription payload"* under **the caller's verified capability AND the executing handler's own grant —
both MUST pass.**

⇒ **The floor row's second clause is the superseded rule, stated positively**, and its third clause —
*"never the authority for a derived path"* — is the sentence §6.8 now contradicts in those words.

### 2.2 What it costs, in the fixing revision's own words

> *"Flattening the intersection made a handler grant — broad by construction — the authority for
> listing entries and merge expansions, which makes the listing filter vacuous and lets a narrow caller
> merge anywhere the tree handler can reach."*

**§9.1 is the MUST-implement list.** A peer built to it, or a check set scored against it, reproduces
precisely that. **Eight revisions, `.22` through `.30`.**

### 2.3 ⭐⭐ Why nobody caught it, and the answer is in the fixing proposal's own second line

`PROPOSAL-THE-ARM-WE-SCORED-CLEAN-IS-THE-ONE-WITH-THE-HOLE-AND-THE-AUTHORITY-TABLE-FLATTENED-AN-INTERSECTION`
opens by naming where the rule lives:

> *"§6.3 (`check_path_permission`'s authority comment, the listing filter, the pattern subject),
> §6.8 (the authority-selection table)."*

and its §2.1 is titled **"Three homes, one document, two answers."**

**There were four homes.** The enumeration was careful, correct about all three it named, and did not
include the conformance floor — **the one home an implementer builds from and a scorer scores against.**
That is the enumerate-by-subject discipline failing on the home that shares the least vocabulary with the
rule: §9.1's row is a **bullet in a MUST-implement list**, not a paragraph arguing about authority
selection.

⚠ **Recorded against ourselves rather than against the proposal's author.** The enumeration was the
right practice; the gap is that **nothing checked it**, which is what §4 is about.

---

## §3 The rulings — floor or declared non-floor, one by one

| # | obligation | ruling | why |
|---|---|---|---|
| **1** | **§1.8 item 1 — resolution integrity `[MUST]`** | **FLOOR** — new row, **mechanism-neutral** | Cross-peer observable through §5.2a's dispositions. ⚠ The row MUST NOT vote a mechanism: §1.8 blesses **(a) bind the key** and **(b) discard the key**, and its `0.8.2.26` clause forbids asserting a verdict on an **unreferenced** mis-keyed entry either way. **§9.1's existing *"Content hash validation on receipt"* row is item 1's self-consistency half only — which §1.8 says in its own words is *"only half of the obligation"*.** Same polarity as §2's stale rows: the member is carried, the bound is dropped |
| **2** | **§3.1 — `included` keying normative in BOTH directions `[MUST]`** | **FLOOR** — new row, **sender side only** | §9.1's *"Envelope structure with per-entity hash validation (§3.1)"* is the **receiver** obligation. The sender obligation — *a sender MUST key each entry by the content hash of the entity it holds* — is separately drivable (a peer that mis-keys an envelope it emits) and is on no row |
| **3** | **§5.2a — three resolution-integrity dispositions (401 / 403 / 403)** | **FLOOR** — new row, **as an assignment, not a detection point** | §9.1's *"Auth boundary status"* row carries the general mapping and not these three. ⚠ §5.2a's own `[MUST]` is that **a uniform verdict is mechanism-shaped and MUST NOT be required** — a key-discarding peer never detects the corruption, its lookup simply misses, and the miss inherits the row of the step that missed. **The row states which class each surface takes; it does not require a peer to detect it at any particular point** |
| **4** | **§5.2a corollary 1 — decode-boundary `400 hash_mismatch`; `non_canonical_ecf` non-conformant** | ✅ **ALREADY FLOOR — closed since the ask** | Landed inside the §4.11 pre-admission row at `0.8.2.25`, split into separately drivable arms **(4a) resolution integrity** and **(4b) root self-consistency** at `0.8.2.28`. **No change** |
| **5** | **§6.3 / §6.8 — the handler frame `[MUST]`** | **FLOOR** — new row | `handler_pattern` is **the handler that OWNS the operation, never the one performing the check**, and it is **REQUIRED and fail-closed**: an absent, null or empty value MUST NOT mean *match all handlers*. Observable as an over-permit — a caller holding `system/tree: get` reaching a surface the frame should have denied. On no row |
| **6** | **§5.2 / §5.4 — an unmatchable grant `exclude` MUST deny** | ⚠ **ALREADY FLOOR, and STALE** — row correction | The row is stamped `0.8.2.21` and states the deny. `0.8.2.22` added the **bound**: the exclude arm MUST be evaluated **before** the arm's own overlap or match test — *"the pattern arm's coverage test is correct in isolation and was unreachable: `patterns_overlap` `continue`s on a sentinel, skipping it."* **The ordering is the half a peer did not already have** |
| **7** | **§6.8 — which authority the handler-level check runs against** | ⛔ **ALREADY FLOOR, and CONTRADICTS §6.8** — row correction, §2 | — |

**And the `.25` cohort, checked rather than assumed:** `0.8.2.25`'s stamped `[MUST]`s land in §3.3, §4.10
and §5.2a, and **every one is already on the floor** through the §4.11 pre-admission row and the
resource-bounds row that revision added. ⇒ **the floor followed `.25` and `.28`. It did not follow
`.22`–`.24`.** The filing seat observed the first half itself and credited it; this proposal is the
second half.

---

## §4 ⭐⭐ The mechanism — none existed, and the one that fits shipped this morning

**The ask's sharpest sentence deserves a direct answer:** *"If the mechanism that is supposed to keep §9
current did not fire on a capability forgery, we would like to know what it does fire on."*

**Nothing. §9.1 is maintained by hand, and no gate in this ecosystem reads it.** §1 shows why the
obvious gate cannot be built: at section granularity the signal is already clean, so the gate would
report **PASS** on the founding incident.

⭐ **But the defect that actually bit is not *"a MUST gained no row"* — it is *"a row restates a section,
and the section moved."*** That is a different question with a different unit, and it is **exactly**
what `spec pointers` was built for on 2026-09-16, for `CQ-47`, against a one-sentence restatement in
`ENTITY-NATIVE-TYPE-SYSTEM` §10.2. **A §9.1 floor row is the same artifact at a different scale.**

The gate pins a declared pointer to a **digest of the authority's span** and fires when that span moves.
**§6.8's span changed at `0.8.2.22`. The row would have fired that day** — with the finding worded
*"the pinned authority span changed; this pointer is unreviewed"*, which is precisely the state it was
in.

**It only works if the row says what it is a restatement of**, and **§9.1 already has the pattern, in
two rows, written after the same class bit twice:**

> *"⚠ **This row RESTATES §1.4's PD-2 block, which is the authority; on any disagreement §1.4 wins and
> this row is the defect.** (Stated because it drifted twice in two revisions …)"*

⇒ **The standing rule this proposal lands: a §9.1 row that restates a rule stated elsewhere names that
section as its normative home, in the idiom the gate reads.** The PD-2 row invented the practice on
evidence; **this makes it the rule and makes it checkable**, which is the difference between the
habit that has now failed three times and an enforcement point.

⚠ **Honest limit, stated rather than discovered:** the gate watches rows that **declare** themselves.
A row that restates without saying so stays invisible — which is why the rule is *land the declaration*,
not *trust the practice*. And a pin proves the authority is byte-identical to the last review; **it
never proves the row was right then.** The four rows in §3 were read against their authorities by hand
before any of them was pinned.

---

## §5 The edits

| # | change |
|---|---|
| **E1** | §9.1 authority-selection row **rewritten to §6.8's corrected discriminator**, declaring §6.8 its normative home |
| **E2** | §9.1 unmatchable-`exclude` row gains `0.8.2.22`'s ordering bound, declaring §5.4 its normative home |
| **E3** | new row — §1.8 item 1 resolution integrity, mechanism-neutral |
| **E4** | new row — §3.1 sender-side `included` keying |
| **E5** | new row — §5.2a's three dispositions, as an assignment |
| **E6** | new row — the §6.3/§6.8 handler frame, REQUIRED and fail-closed |
| **E7** | the standing rule of §4, stated once at the head of §9.1 |

**Version: `0.8.2.30 → 0.8.2.31`.** A **Correction** under `SPECIFICATION-FORMAT` §9.1 — a conformant
implementation of the previous §9.1 text **is** non-conformant under §6.8, which is the test that arm
states.

---

## §6 What this does NOT do

1. ⛔ **No change to any rule outside §9.** §6.8, §5.4, §1.8, §3.1 and §5.2a are untouched; every edit
   brings the floor to what those sections already say. **No peer that is conformant with §6.8 today
   becomes non-conformant.**
2. ⛔ **`CQ-18` and `CQ-28` are NOT answered here and still ride.** `CQ-18`'s four surfaces (`ECP-R6`'s
   party+keyword, the error-response code, §4.1 leg-3, §6.11(a)–(c) + §4.8) and `CQ-28`'s nine
   identity-surface obligations need §4.1, `ECP-R6` and the identity surface read whole, which is the
   next tranche and is **named, not implied.** ⭐ **One of `CQ-18`'s is already partly answered and the
   answer is worth having early: §9.0's prose declares §4.8 and §6.11(a)–(c) floor under both profiles
   — so they are *declared* floor with no §9.1 row**, which is a different state from *unruled* and is
   the one to record.
3. ⛔ **No floor gate is proposed**, and §1 is the measurement that says why not.
4. ⛔ **No renumbering.** §9.1 is a list; rows are added at its end and two are edited in place.
