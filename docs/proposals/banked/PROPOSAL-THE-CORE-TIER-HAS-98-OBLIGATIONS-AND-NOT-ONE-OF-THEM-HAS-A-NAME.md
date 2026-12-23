# PROPOSAL — the core tier has 98 obligations and not one of them has a name

**Status:** **BANKED 2026-10-22.** Not needed for stability. ⚠ Before it is taken up, pin the allocation to the `0.8.2.21` row order: ids `ECP-R3`, `R7`, `R11` are already cited downstream, and §9.1 has since grown from 66 rows to 87.  DRAFT (2026-09-11)
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §9 — a declared requirement-id prefix and the
`SPECIFICATION-FORMAT` §8.5a inventory shape. Consequentially `specs/ENTITY-CBOR-ENCODING.md` and
`specs/ENTITY-NATIVE-TYPE-SYSTEM.md`.
**Provenance:** filed by `entity-system-conformance` as `CQ-1`, in their first working session,
before authoring a single requirement — because `requirement_id` is the join key of their entire
design and every requirement authored before the id space exists is one to re-key.
**Scope:** **addressability only.** Not one obligation is added, removed, weakened or strengthened.
It changes what a requirement can be *cited as*, never what it *says*.

---

## 0. The measurement

`ENTITY-CORE-PROTOCOL.md` at `0.8.2.21` declares no requirement-id prefix and carries no `-R<n>`
row. Its conformance section holds:

| Section | Rows | Level |
|---|---:|---|
| §9.1 MUST Implement | **66** | MUST |
| §9.2 SHOULD Implement | **9** | SHOULD |
| §9.3 MAY Implement | **10** | MAY |
| §9.4 Implementation-Defined | **13** | IMPL-DEFINED |
| | **98** | |

**98 obligations addressable only by their English.** Meanwhile §9.5a's ten `CORE-TREE-*` vectors
*do* have stable ids — which is the finding in miniature: **the tier has names for the items and no
names for the requirements those items drive.**

**Why this is not cosmetic, in one sentence:** a check citing `§9.1` has not said which of 66
obligations it drives, and an obligation no check drives cannot be distinguished from one that six
drive. `SPECIFICATION-FORMAT` §8.5a made both mechanical at the extension tier a month ago. The core
tier was never in scope.

### 0.1 And the instrument could not see it

`spec inventory`'s scan root was `SCAN = ("specs/extensions",)`. The ratchet could be driven to
**26 of 26**, clean gate and rising floor, **with the mandatory convergence layer at zero and
outside the denominator.**

**The exclusion was deliberate and reasoned, and that is the interesting part.** The comment read:
*"Extensions only for now, on purpose: the application and SDK tiers have conformance surfaces too,
and widening the scope before the extension tier has run with the scheme would report a backlog
nobody agreed to."* **That is sound about the tiers it names.** It names the application tier and
the SDK tier. It does not name the core — not deferred, not judged, *absent from the list of things
to judge.*

> **A scope that enumerates its exclusions is auditable. One that omits a member without naming it
> reports a clean number over a hole.** This is the membership-omission failure this ecosystem has
> measured before — a sentence naming four of five backends, the fifth inferred into the wrong half
> — occurring inside the instrument built to make requirement coverage countable.

**Fixed** in `entity-system-arch-tools` the day it was reported: scope widened to
`("specs/extensions", "specs")`, class-filtered to `canonical-spec` so a rulebook is never accused
of missing a conformance section, de-duplicated, with four assertions in both directions. Pointed at
this corpus it now reports **3 specs, 0 conformant** — and surfaces a third item nobody had filed
(§4).

---

## 1. The prefix: **`ECP`**

> **`**Requirement id prefix:** `ECP``** — declared on its own line above the §9.1 table, per
> §8.5a.

**Why not `CORE`, which is the obvious choice.** §8.5a says the prefix is *declared, not inferred*,
and that where a specification already uses a prefix for its conformance items, that is the prefix.
This document's item ids are `SUBJECT-CONDITION-N` families — `CORE-TREE-PUT-1`,
`CORE-RESOURCE-EFFECTIVE-1`, `AGILITY-ENTITY-1`, `PEER-CANON-1` — so there is **no single existing
prefix to inherit.** The choice is open, and `CORE` is the wrong exercise of it:
**`CORE-R1` is a prefix of nothing, but `CORE-R` is a prefix of `CORE-RESOURCE-EFFECTIVE-1`**, which
already exists in §9.5a.

*That is not a hypothetical.* This toolkit has shipped **four** analyzers whose first measurement was
wrong because a matcher was calibrated on the spelling its author expected: a citation matcher
requiring a filename prefix, `\bTYPE\b` matching inside `TYPE-SYSTEM`, an open uppercase qualifier
eating `TODO`/`HTTP`/`PUT`, and a marker list built from the rule-writer's vocabulary rather than the
corpus's. **A correct regex is not the standard — the standard is an id that a naive matcher cannot
get wrong.** `ECP` follows the established mnemonic pattern (`EXTENSION-HISTORY` → `HIST`;
Entity Core Protocol → `ECP`) and collides with nothing in the corpus.

**Sibling prefixes, proposed with it** so the core tier is allocated once rather than three times:
`ENTITY-CBOR-ENCODING` → **`ECF`** · `ENTITY-NATIVE-TYPE-SYSTEM` → **`ENTS`**.

---

## 2. Allocation — deterministic, and it unblocks the consumer today

**This is the operative clause of the proposal.** The conversion is real work (§3) and will take
more than one session. The consumer cannot wait for it, and does not have to.

> **Ids are allocated in §9 document order, one per existing row, before any split:**
>
> | Section | Ids |
> |---|---|
> | §9.1's 66 rows | **`ECP-R1` … `ECP-R66`** |
> | §9.2's 9 rows | **`ECP-R67` … `ECP-R75`** |
> | §9.3's 10 rows | **`ECP-R76` … `ECP-R85`** |
> | §9.4's 13 rows | **`ECP-R86` … `ECP-R98`** |
>
> **A row that turns out to bundle *k* independently failable obligations keeps its id for the
> first, and the remaining *k-1* are APPENDED from `ECP-R99` upward — never inserted.**

§8.5a permits exactly this: *"n is allocated sequentially, never reused, and never renumbered. Rows
may be added, reordered or retired freely; the number does not move."* **Appending rather than
inserting is what makes the first 98 ids predictable before the conversion is done**, so a
requirement authored today against §9.1's 42nd row can bind `ECP-R42` and be correct afterwards.

*The cost is a table that does not read in numeric order once splits land. That is the right trade:
the alternative is either blocking every downstream author until the last row is adjudicated, or
renumbering — and renumbering is the one thing §8.5a forbids outright, because every citation in
every other repo breaks silently.*

---

## 3. The split rule, and why the conversion is judgement rather than formatting

`entity-system-conformance` filed this separately as `CQ-2` and they are right. §8.5a: *"a row
needing the word 'and' between two independently failable obligations is two rows."* §9.1's rows
were written as prose summaries, not as an inventory, so several bundle.

**The worked case is §9.1's last row, and it is also the first requirement the consumer is
authoring:**

> *"**Resource-bounds enforcement** (§4.10) — the peer MUST enforce a finite maximum inbound
> envelope/payload size (reject over-limit with `413 payload_too_large`) and a finite maximum
> capability-chain depth (reject with `400 chain_depth_exceeded` — non-authz status), rejecting
> over-limit input cleanly while continuing to serve."*

**That is at least three independently failable obligations** — the payload bound, the chain-depth
bound, and keeps-serving — and a peer can fail any one while passing the others. Today all three
share one name, which §8.5a calls *"the same defect as no name at all, wearing an id."*

**The rule for the conversion `[MUST]`:**

- **Splitting is the default where a row bundles.** `ECP-R66` keeps the payload bound; the chain
  bound and keeps-serving append.
- **A split is a finding, not a silent edit.** Where converting surfaces that the specification said
  one thing and meant two, that is recorded — it is information about the specification, and burying
  it inside a formatting pass is how it gets lost.
- **No obligation changes meaning.** If a conversion tempts you to sharpen the text, that is a
  separate proposal.

---

## 4. `ENTITY-NATIVE-TYPE-SYSTEM` has no conformance section at all

Surfaced by the widened gate, not by anyone's reading. It is **authoring work, not formatting** —
someone has to decide which of its rules *bind* — and it is the same shape as `EXTENSION-ROLE`'s
open item at the extension tier. **Filed here so it is not discovered a third time; deliberately not
solved here**, because it is a different job from allocating ids.

`ENTITY-CBOR-ENCODING` has a conformance section in the legacy shape and converts like §9.

---

## 5. What this does not do

- **Changes no obligation.** Not one MUST is added, removed, or reworded. A peer conformant before
  is conformant after.
- **Does not touch the locked wire core** ([ADR-0002]). Nothing is renumbered on the wire; §9's
  *prose rows* gain ids, which is a different axis entirely.
- **Does not require any implementation to do anything.** The ids are for citing requirements, and
  no peer cites them.
- **Does not convert the extension tier.** That is `GI-11`'s sweep, separately tracked at 1 of 26.

---

## 6. Conformance-corpus demonstration

The lifecycle here requires demonstration against the corpus rather than argument alone. **For an
addressability change the demonstration is mechanical and already runs:**

```bash
cd entity-core-protocol
python3 <arch-tools>/spec-tool/cli.py inventory --root .    # 3 specs, 0 conformant  (today)
```

**The gate is the demonstration**: `inventory` exits `1` on a defect inside an adopted inventory — a
duplicate id, a level outside §8.5a's closed six — and holds the backlog on a ratchet that only ever
rises. **Conversion is complete when this reports `3 of 3` and the floor is raised to match.**

**Second demonstration, and it is the one that matters to the filing seat:** once §9 carries ids, a
conformance check can name the obligation it drives, and *"which of §9.1's 66 does no check drive?"*
becomes a query rather than a reading exercise.

---

## 7. Sequencing

| Phase | What | Blocked on |
|---|---|---|
| **now** | The prefix is `ECP`; §2's allocation is fixed. **Downstream authors may bind `ECP-R1`…`ECP-R98` immediately** | nothing |
| **next** | §9.4 (13 rows, IMPL-DEFINED maps 1:1) and §9.3 (10 rows) convert — the cheap half, and it proves the shape | this proposal |
| **next** | §9.2 (9) and §9.1 (66) convert, splits appended, each split recorded as a finding | the above |
| **then** | §9.5a's `CORE-TREE-*` items gain `Drives:` annotations (§8.5a `SHOULD`) | the above |
| **then** | `ENTITY-CBOR-ENCODING` converts; `ENTITY-NATIVE-TYPE-SYSTEM`'s conformance section is authored (§4) | separate judgement |
| **then** | Raise the `inventory` floor and run it in `--gate` mode against this corpus | all of it |

**Version:** the fourth component moves on the fold, as arch-managed core-text changes do. The
operator's first three are untouched.
