# PROPOSAL — post-0.8.3.39 -A: the floor is an inventory, every row has an id, and a check set names the row it drives

**Status:** DRAFT 1 — 2026-11-27, **Amendment 2 — 2026-12-08 (§10): the id is carried at the requirement's home; §9.1 lists nothing, as `-D` Amendment 2 folded it.** **Amendment 1 — 2026-11-27 (§9): §9.0's contract is stated by row, not by category**. Folds when the converted table exists, one check-set definition names its items'
rows by id against it, and a second implementation resolves the same ids independently (the oracle's citation register is the
obvious second). **Not in the next release cut.**
**Tier:** core, with one line in `SPECIFICATION-FORMAT` (arch).
**Requirement:** every requirement in §9.1–§9.4 is one row with a stable `CORE-R<n>` id, a Level from the closed
six-value vocabulary, and the section that is its normative home.
**Proposes:** §9.1–§9.4 adopt `SPECIFICATION-FORMAT` §8.5a's inventory shape, prefix `CORE`. §9.0, §9.5 and §9.5a keep
their content; the item ids already in §9 keep theirs and gain a **Drives:** annotation. `SPECIFICATION-FORMAT` §8
widens §8.5a's scope from extension specs to the core.
**Origin:** an independent conformance project built a positional index over §9 at `0.8.2.21` (98 ids, `R1`–`R98`)
because the section gave it nothing stable to key to. By `0.8.3.33` §9.1 had grown from 66 rows to 93 and §9.3 had
lost one, so the positional ids no longer named what they named. The index was the right instrument with no stable
input to rest on. Read against §9 as landed at `0.8.3.39`.
**Layer:** §9.1–§9.4 (shape) · §9 item ids (annotation) · `SPECIFICATION-FORMAT` §8 (scope).
**State:** changes how the floor is addressed. **Changes nothing a peer emits, and no obligation.**
**Rests on:** `SPECIFICATION-FORMAT` §8.5a (one row, one requirement, one stable id; the closed Level vocabulary; a
conversion is a shape change and nothing else) · §9.1's restatement rule (0.8.2.31: a row restating a rule names its
home) · the `CORE-*` item ids §9 already carries (`CORE-TREE-PUT-1`, `CORE-RESOURCE-TWO-EMPTIES-1`, …).
**Term:** none new.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **A1** | §9.1–§9.4 become one table: `id \| Requirement \| Level \| §`. **Prefix `CORE`**: §8.5a gives a specification one prefix for requirements and items alike, and `CORE-` is the prefix §9's items already use | §9.1–§9.4 |
| **A2** | Ids are allocated **once, at the fold, in document order**, and are never renumbered or reused. A retired row keeps its id and its text, marked retired | §9 |
| **A3** | Every existing §9 item (`CORE-TREE-*`, `CORE-RESOURCE-*`, `CORE-PARAMS-*`, …) gains **Drives:** naming the `CORE-R<n>` rows it exercises | §9, §9.5a |
| **A4** | `SPECIFICATION-FORMAT` §8: §8.5a binds the core as well as extension specs | arch `SPECIFICATION-FORMAT` §8 |

## §1 The question

A check set reports a verdict per requirement. Today the only address a core requirement has is a section number and
a position in a list, and both move. A citation such as `ENTITY-CORE-PROTOCOL §9.1` names a list of about ninety
independently failable obligations. So two questions have no mechanical answer:

- **Which floor rows does no check drive?** These are rules the ecosystem believes it enforces and does not.
- **Which checks drive no floor row?** These are checks asserting something the floor does not say. They pass as green
  as a check asserting the right thing.

A reference oracle's generated citation register resolves each check to a *section*,
because a section is the finest address there is. It reports 212 checks with no normative home, and cannot report the
first question at all. An independent check set has to invent ids, and the one that did so has seen them expire.

## §2 The design

**The shape is §8.5a's, unchanged.** Nothing here is new to the corpus: every extension specification is bound by the
rule, and five already carry a declared prefix. The core is the one specification a check set is built from first, and
the rule does not reach it.

```
## 9. Conformance

**Requirement id prefix:** `CORE`

### 9.1 Requirements

| id | Requirement | Level | § |
|---|---|---|---|
| `CORE-R1` | Wire framing | MUST | §1.6 |
| `CORE-R2` | ECF encoding for content hashing | MUST | §1.2, §1.3 |
| `CORE-R3` | Content hash validation on receipt | MUST | §1.8, §7.2 |
| … | | | |
```

- **The Level column replaces the four headings.** §9.2 *SHOULD*, §9.3 *MAY* and §9.4 *Implementation-Defined* become
  Level values. §8.5a explains why: a prohibition filed under a heading that means *unconstrained* reads two ways.
- **A row's prose stays in the row.** Many §9.1 rows carry *"A check set drives X → Y"* sentences (since `0.8.3.27`).
  DRAFT 1 keeps them where they are. Whether they become separate items is Q1.
- **§9.0, §9.5 and §9.5a are unchanged** except for A3's annotations. §9.5's type manifest is one requirement
  (*publish the floor*) parameterised over its table, not 54 rows.

## §3 What the conversion will find, and what it does with it

§8.5a's last rule binds the fold: **converting an inventory is a shape change and nothing else.** Some current rows
bundle two independently failable obligations, and some name nothing a check can reach. The conversion will find
them.

- **A row that is really two stays one row at the fold, and is filed.** Splitting it is a later revision under its own
  proposal, which allocates the second id.
- **A row no check can reach is filed with that finding.** It is not dropped.
- **The fold commit carries the list of both kinds**, so the first revision after it has a worklist rather than a
  rediscovery.

## §4 Consumers

| consumer | what changes for it |
|---|---|
| a check-set definition | each item names `CORE-R<n>` in **Drives:**; *rows no item drives* becomes a count |
| a reference oracle's citation register | can resolve a check to a row, not a section, and report undriven rows |
| the conformance anchor's scope table (`GUIDE-CONFORMANCE` §5.3a) | a disclosed cell names a row id |
| peers | nothing |
| the formal models | a model's claimed coverage can name rows |

**The positional index that motivated this is not adopted.** Its ids were positional, expired, and used another
prefix. Its rows are an input to the conversion, and the project that built it is credited in `Origin`.

## §5 Alternatives

- **Leave §9 as a list and let each check set number it.** That is the status quo. It produced one index that expired
  in five revisions, and every further check set would produce its own.
- **Ids on the normative homes, not on §9.** A requirement's authority is its home section, so the id could live there.
  But §9 is the one place every requirement is listed. An id scattered across §§1–8 gives a check set no inventory to
  count against, and the restatement rule already makes §9 the index.
- **Prefix `ECP`, after the positional index.** §8.5a gives one prefix per specification and says that where a
  specification already has an item prefix, that is the prefix. `CORE-` is already in use.

## §6 Open questions

| # | question | DRAFT 1 lean |
|---|---|---|
| **Q1** | Do the *"a check set drives"* sentences inside §9.1 rows move out into items with their own ids? | not at the fold; shape only. A follow-up, once a check set has shown which ones it needs addressed separately |
| **Q2** | Are §9.0's profile rules (*runs the core-profile category set*) requirements, given that they bind an oracle rather than a peer? | no: §9.0 binds the instrument and stays prose. A row binds a peer |
| **Q3** | Does a Level column reach `[MUST · reach]` (0.8.3.31's three kinds)? | yes, as a second column `Kind` (correctness / security / reach), since §8.5a lets a tier be a column |

## §7 Requirements a check set must satisfy

- Each item it reports **names the `CORE-R<n>` rows it drives**. An item that drives none is reported as such, and is a
  finding against either the item or §9.
- It publishes **the rows no item drives**, as a list rather than only a count.

## §8 Fold mechanics

One commit in this repository converts §9 and bumps the fourth version component. One commit in arch edits
`SPECIFICATION-FORMAT` §8 (A4), naming this proposal. `spec pointers --floor` runs on both corpora after the fold: every
citation of *"§9.1"* that meant a particular row is now able to name it, and the gate lists them as candidates.

## §9 Amendment 1 (2026-11-27): §9.0's contract is stated by row, not by category

§6 Q2 keeps §9.0 as prose because it binds the instrument. That stands. What changes is **what the prose
enumerates.** §9.0's *Oracle-side contract* lists the core-profile category set by the oracle's category names. A core
rule whose checks were filed under a category the list does not name is then ungated under the core profile. Measured:
author forgery (§1.8, §5.2a), CORE-EXCLUDE-UNMATCHABLE-1 (§5.4), §4.11's pre-admission arms, §1.5's peer-id form,
§3.6/§6.2's configure classification, CORE-RESOURCE-EFFECTIVE-1, and P-6, non-canonical ECF at a write and
CORE-PARAMS-PATH-TOTAL-1 (§1.4). The last three have **no** in-profile check, although the `security`/`authz` bullet's
*"the equivalent core-handler-routed check is run instead"* reads as if every carve-out had one. It is the same
enumeration failure the carve-out side already had, where an example list of extension handlers stood for "anything
outside the core set".

**At the fold, §9.0's contract reads:**

> Under `--profile core` an oracle runs every check that drives a `CORE-R` row and needs nothing outside the core
> handler set, the core operations on each, and the core configuration. A check whose fixture or route needs a
> handler, operation or configuration outside that set is out of profile, decided by the peer's **claimed** profile
> and never inferred from a `404`. **Every `CORE-R` row is driven by at least one in-profile check**, and a row that
> none drives is published as such (§7).

The category names leave the spec, and so does the "equivalent check" sentence. The bullets that score `type_system`
against §9.5, `tree_operations` against §9.5a and §1.4, and `handlers` against the core handler set stay, re-anchored
to rows.

## §10 Amendment 2 (2026-12-08): the id lives where the requirement is stated

**What moved under this draft.** `PROPOSAL-POST-0.8.4-D-THE-CORE-SUITE-HAS-ITS-OWN-DOCUMENT-AND-THE-CORE-KEEPS-WHAT-A-PEER-MUST-DO`
Amendment 2 folded at `0.8.4.9`. §9.1 is now one paragraph: *"The floor is every requirement this document states at
MUST or MUST NOT … Each is stated once, in its own section, which marks its kind (§9); they are not listed again
here."* Its reason is the one this draft must answer: **an index of the requirements is a copy of the text, and a copy
has to be kept in step.** DRAFT 1's table is that index. Folding it now would restore the list `-D` removed.

**Both goals hold at once if the id is part of the mark, not part of a list.** This draft's goal is that a requirement
is addressable. `-D`'s goal is that it is stated once. A requirement is already marked where it is stated, with its
kind. The id joins that mark:

> **A restriction is fail-closed `[MUST · CORE-R<n>]`.** A field inside a restriction-bearing container … (§2.10)

- **The id is minted at the mark, sequentially, never reused, never renumbered** (`SPECIFICATION-FORMAT` §8.5a,
  unchanged). A requirement retired from the text keeps its id in the provenance record, marked retired.
- **The inventory is generated, never written.** A tool reads every mark and emits `(id, level, kind, section)`. That
  is §8.5a's table, made by the text rather than beside it, so it cannot drift.
- **§9.1 stays the paragraph `-D` folded.** It gains one sentence: *"Each requirement's mark carries its id,
  `CORE-R<n>`, and a check set names the ids it drives (`SPECIFICATION-FORMAT` §8.5a)."*
- **§9.2–§9.4's rows that are the only statement of their SHOULD, MAY or implementation-defined item** (`-D` Am. 2)
  are marked in place, like any other requirement.
- **Q3 is answered by the mark:** the kind is already in it (`[MUST · reach]`), so it needs no second column.

**Until it folds, what a check-set item cites.** The requirement's home section, and the sentence that states it,
quoted. Quoting is what `-D` Amendment 1 already asked for when §9.1's rows became pointers. The suite's §7 vector ids
(`CORE-TREE-PUT-1`, …) are item ids, not requirement ids. They stay where they are, and an item that implements one
takes its id.

**The conversion is still the fold's work** (§3, §8): marking every requirement surfaces the ones that are really two,
and each is filed rather than split in a formatting edit (`SPECIFICATION-FORMAT` §8.5a). **Fold condition, unchanged in
substance:** the marks exist, the generated inventory is published with them, one check-set definition names its
items' ids, and a second implementation resolves the same ids independently.

