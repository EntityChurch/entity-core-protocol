# PROPOSAL — the frame is a constant, and we recompute it on every evaluation

**Status:** **BANKED 2026-10-22** (moved from `deferred/`, whose meaning became *not adopted*). ⏸ **HELD 2026-09-12 — the design question is RULED, the change is DEFERRED.** Target:
`specs/ENTITY-CORE-PROTOCOL.md` §5.5a (the whole section), §5.5 (multi-granter frame), §5.6
(`scope_subset`), §6.2 (`request` / `delegate` admission). **Wire-affecting: capability entity bytes
and content hashes change. No behaviour changes.**

> **This is not "we could not decide." The direction is settled and recorded so it is not
> re-derived, and so it is not re-litigated from the withdrawal it supersedes.** What is deferred is
> only *when* — it lands in the core-protocol reduction pass, after the cohort converges on the
> current arc, rather than interrupting it.
>
> **Pick-up trigger, stated as a condition rather than a date** (a deferral is a build-state claim and
> expires like one): **when tranches A, B and D are driven green and the cohort has converged on
> `0.8.2.22`** — i.e. when the next fold would otherwise open the reduction pass. Nothing in the
> coverage programme waits on this (§4).
>
> **The argument in one sentence, which is the operator's and is the sharpest form of it:** *the
> peer-relative pattern is an **authoring affordance** that was mistaken for a semantic feature.* A
> grant is minted once; at that moment its namespace is locked — to a specific peer, or to an
> explicit wildcard. **There is no third state.** So the late binding §5.5a specifies has nothing
> left to bind, and all of it is apparatus around a decision that was already made.

> **This question was floated by the conformance anchor, withdrawn by them one day later, and is
> reopened here on the operator's direction that the decision be made on design merit rather than
> migration cost.** Their withdrawal analysis is the best artifact anyone has produced on it and
> most of this proposal is built on it. **Their extensional-equivalence table is correct and is the
> right kind of argument. The conclusion does not follow from it** — equivalence does not settle a
> design question, it *reduces* it to simplicity, and the simplicity argument was then answered with
> a cost argument. One row of that table is also wrong, and it is the row the withdrawal rests on.

---

## 1. What the question is

A capability's `resources` patterns may be written peer-relative (`data/*`, bare `*`). §5.5a says
such a pattern canonicalizes **against the granter's `peer_id`** — so `*` means `/{granter}/*`, not
a universal wildcard.

- **Today (match-time framing):** the relative form is stored as written, signed as written, and
  qualified against the granter at **every evaluation** — at dispatch, at each link of a chain walk,
  and at a handler's internal re-check.
- **Proposed (mint-time framing):** the pattern is canonicalized **once, at mint/delegate admission**,
  and the capability stores and signs the absolute form. Match-time canonicalization of grant
  patterns disappears. `§5.5a` disappears with it.

## 2. The two are extensionally equivalent, and the reason is one sentence

**The frame is a pure function of `(pattern, granter)`, and both are frozen when the capability is
signed.** `granter` is a `system/hash` of the granter's peer entity — content-addressed, therefore
immutable, therefore yielding one `peer_id` forever.

> **So match-time canonicalization recomputes, on every evaluation, a value that has been constant
> since the moment the capability was signed — and every defect §5.5a exists to prevent is a defect
> in recomputing that constant with the wrong input.**

That is the whole argument. Everything below is evidence for it.

### 2.1 The case table, re-derived rather than inherited

| case | match-time frame | mint-time frame | differ? |
|---|---|---|---|
| self-issued cap, local granter | local | local | no |
| handler grant | local — §6.8's dispatch-time validation **MUST-rejects** a grant whose `granter` is not the local peer | local | no |
| cap minted by A, evaluated anywhere | A (§5.5a, per-link granter) | A | no |
| delegation: B delegates its `/{A}/*` onward as `*` | `/{B}/*`, refused by subset | `/{B}/*`, refused | no |
| already-absolute, `/*/interior`, `/*/*` | pass through unchanged | pass through unchanged | no |
| `peers`, `operations` (id-scope) | never canonicalized at all | never canonicalized at all | no |
| **K-of-N multi-granter root** | see §2.2 | see §2.2 | **no** — and the divergence claimed here does not exist |

**Seven of seven identical.** The first six are as the anchor derived them and are confirmed against
§5.5a, §5.5 and §6.8.

### 2.2 The K-of-N row is wrong, and it fails toward the current design

The withdrawal scored this row *"YES, and mint-time is strictly worse"* — no single granter exists,
so an assembler would have to pick one of the N. **§5.5's root-trust paragraph forecloses it:**

> *"The K-of-N group jointly authorizes the cap at issuance; **subsequent use is locally rooted** …
> So joint-account/escrow consumers each hold their **own** multi-sig cap rooted at their own runtime
> peer, referencing the same logical joint authority; **cross-peer use of another participant's cap
> is not a model this primitive supports.**"*

A K-of-N-rooted capability is **non-portable by construction**. The peer that assembles it is a
signer (M6), holds its own copy, and is the only peer that will ever evaluate it. So the frame at
mint is the assembler's own `peer_id`, which is identically the local peer at every future
evaluation. **The assembler never picks one of the N as a frame — it uses itself, which is exactly
what match-time does.** No divergence.

**And the inspection turns up the opposite finding.** §5.5a says patterns canonicalize *"against the
granter's `peer_id`"*. A multi-granter is `{signers, threshold}` and **has no `peer_id` field**. So
**§5.5a is undefined for a multi-granter root today** — the anchor's *"local"* value is an inference
from §5.5's root-trust language, not a reading of §5.5a. The case offered as the reason to keep
match-time framing is an **open gap in match-time framing**, and mint-time forces it to be answered
explicitly at the one moment a party is present to answer it.

## 3. Why mint-time is the better design — five arguments, none of them about cost

**(a) It deletes a section, not a line.** §5.5a is ~two pages of normative text specifying one thing:
which peer id to qualify against, at match time. It carries **three surfaces**, **six named
conformance vectors**, **two separately-named defective implementation architectures**
(*canon-against-wrong-frame*, *no-canon-before-wildcard-shortcircuit*), an operator-facing list of
helper classes that MUST use explicit form, and a self-described *"documented consequence, not a new
rule"* disclaimer. Under mint-time framing **there is no frame at match time**, so there is nothing
to conflate, nothing to short-circuit before, and no helper class to constrain.

**(b) The defect it guards against is latent by the spec's own admission.** §5.5a:

> *"The subtlety is that canonicalizing cap resources against the verifier's `local_peer_id` rather
> than the granter's `peer_id` leaves the bug **latent** — the two are byte-identical for same-peer
> capabilities, so **only the foreign-granter case exposes it**."*

A defect that is invisible in the common configuration and appears only in one is the exact shape
this project has ratified against repeatedly. Mint-time framing does not *gate* that defect; it makes
it **unrepresentable**, because the function that could take the wrong frame no longer takes a frame.

**(c) One surface is ungated and the spec says so.** §5.5a surface 3 (handler-internal re-check)
concedes that for grant-indexed re-check architectures *"conformance gating for such architectures is
out of scope here (no current implementation exhibits this shape)."* That is a known hole held open
by *"nobody builds it that way yet."* It closes by construction.

**(d) A signed authorization should mean what it says.** Today a granter signs `*` and what it
authorizes depends on the verifier correctly implementing §5.5a. The signature covers the *relative*
form; the *meaning* is computed afterwards by someone else. Under mint-time framing the granter signs
the absolute patterns — **the signed bytes are self-interpreting**, and the question *"what did this
party actually authorize"* is answered by reading the entity rather than by re-running an algorithm.

**(e) This project already ruled the governing principle, one revision ago.** `0.8.2.21` ruling (a),
on capability validity:

> *"The diagnostic belongs where there is a caller to answer. A grant is authored once and evaluated
> thousands of times; the authoring step is the one with a human and an error channel, and it is the
> only place the granter — **the party harmed by the widening** — is still present."*

**Mint-time framing is that argument applied to canonicalization instead of to validity.** The two
rules are the same rule about the same array of the same entity, and we adopted one and not the
other four days apart.

## 4. Measured: the hazard spans 22 cells — and it removes a hazard, not the cells

> ⚠ **A first cut of this section claimed the change deletes 22 of the 109 uncovered cells. That was
> wrong and is corrected here.** `frame` is a **derived attribute** of `(layer, dimension)` in the
> census, not a free axis in the `640 → 146` product — no cell id carries a frame token, and each
> `(layer, dimension, polarity, operand)` has exactly one frame value. **Reading a report column as
> an axis without checking whether it multiplies the count is the same defect as reading a branch's
> decisive-looking line as the branch** (`J1`). The corrected claim is weaker and is still
> sufficient.

The anchor's census maps `frame` onto the uncovered cells exactly along the layer boundary:

| frame | uncovered cells | layer |
|---|---:|---|
| `local` | 28 | L1 `check_permission` |
| `local` | 28 | L2 `check_path_permission` |
| **`per-link granter`** | **22** | **L3 chain-walk attenuation** |
| `local (both sides)` | 31 | L4 `scope_subset` at mint |

**So the per-link-granter frame is not scattered — it is precisely, and only, L3.** What mint-time
framing removes is not those 22 cells but **the hazard class that makes L3 structurally different
from L4**: under absolute stored patterns, the chain walk's subset check becomes the same frame-free
pattern arithmetic `scope_subset` already performs at mint. **L3 stops being its own shape and
collapses onto L4's.**

Concretely, what goes away is §5.5a in its entirety — three surfaces, six named vectors, two
separately-named defective architectures, the helper-conformance list, and the one architecture class
it admits is ungated — **not the obligation to test attenuation, which is needed under either
reading.**

**Consequence for sequencing, and it cuts against this proposal's urgency:** the L3 vectors are owed
either way. Holding the frame decision does **not** waste them. What a deferral holds is the
*frame-specific* arms — and those already exist (`authz_attenuation_foreign_granter_{1,deep,wildcard_leaf}`).
**So this change can be taken whenever it is convenient, and there is no coverage work that must wait
on it.**

## 5. Why the migration is the safest kind, and the oracle already exists

**Because the two readings are extensionally equivalent, this is a representation change with no
behavioural delta — so it is verifiable by differential equivalence rather than by re-deriving
correctness.** Run both matchers over every cell in the census and assert identical ALLOW/DENY
verdicts.

**The anchor built that oracle in the same packet in which it withdrew the question.** The 146-cell
table is precisely the instrument that makes this migration checkable, and the `frame` column is
already the axis under test.

## 6. What this proposal does NOT claim

- **It does not change any authorization outcome.** If a differential run finds a cell where the two
  readings disagree, either this analysis is wrong or that cell is a defect under the current rule —
  and **that finding is worth more than the migration**. Run it before folding.
- **It does not change `/*/interior` or `/*/*`.** Those name a peer position explicitly and pass
  through both readings unchanged.
- **It does not cost the authoring ergonomics.** A granter still writes `data/*`; `request` /
  `delegate` normalize at admission and store the absolute form. This is the same
  canonicalize-at-the-boundary shape §6.5 already uses for request paths.
- **One thing to confirm rather than assert:** whether any identity-rotation or multi-device path
  expects a capability's namespace to re-bind after issuance. The reading here is that it cannot —
  `granter` is a content hash, so the frame is immutable under both readings — but that is the
  identity extension's territory and the formal-methods track should confirm it mechanically rather
  than have it inherited from this paragraph.

## 7. Deltas

1. **§6.2 `request` / `delegate`** — resource patterns are canonicalized at admission and the
   capability records the absolute form. A pattern that cannot be canonicalized is refused at
   authoring (this composes with `0.8.2.21`'s unmatchable-pattern rule, which already refuses there).
2. **§5.5a** — deleted. Its normative content becomes one sentence at §6.2: *a capability's resource
   patterns are absolute; a peer-relative pattern is qualified against the granter at admission and
   never afterwards.* The cross-peer-form rule becomes a statement about what a granter sees rather
   than a trap: a granter who writes a relative pattern and means cross-peer sees `/{self}/…` in the
   stored entity.
3. **§5.5 multi-granter** — state the frame explicitly: a multi-granter-rooted capability is
   qualified against the **assembling peer**, which §5.5 already requires to be a signer and already
   requires to be the peer that uses it.
4. **§5.6 `scope_subset`** — the per-link frame parameter is removed; subset becomes pattern
   arithmetic over absolute forms on both sides.
5. **§5.2 `matches_scope` / `check_resource_scope`, §6.3 `check_path_permission`** — the granter-frame
   parameter is removed. **The request path still canonicalizes against the local peer**; that is
   unchanged and is a different operand.

## 8. Sequencing — held for the reduction pass

`0.8.2.22`'s four deltas are corrections to live contradictions and land on their own. This is a
larger, wire-affecting change, and §4's correction removes the one reason it might have had to go
first: **no coverage work waits on it.**

**Order when it is picked up:** differential run over the cell table → formal equivalence model →
ratify → fold → cohort. **If the differential run disagrees with §2, this proposal is withdrawn and
the disagreement is the finding** — a cell where the two readings differ is a defect under the
*current* rule and is worth more than the migration.

**What is owed NOW, while it is held**, because both are cheap and both are about the current text
rather than the change:

1. **§5.5a's multi-granter gap is a defect today** (§2.2): it says patterns canonicalize *"against
   the granter's `peer_id`"* and a `multi-granter` has no `peer_id`. **That wants a sentence in
   `0.8.2.22` regardless of this proposal's fate** — the frame for a multi-granter root is the
   assembling peer, which §5.5 already requires to be a signer and the sole user.
2. **The formal track should model the frame equivalence anyway.** It is the cheapest way to find out
   whether §2 is wrong, it is independent of when the change lands, and a negative result is a live
   defect report about the shipped rule.

**What must NOT happen while this is held:** the withdrawal it supersedes must not be read as
standing. The anchor recorded *"withdrawn, do not spend a revision on it"* with a case table whose
K-of-N row is wrong; **a reader finding that record and not this one concludes the question is
closed the other way.** Both documents now point at each other.
