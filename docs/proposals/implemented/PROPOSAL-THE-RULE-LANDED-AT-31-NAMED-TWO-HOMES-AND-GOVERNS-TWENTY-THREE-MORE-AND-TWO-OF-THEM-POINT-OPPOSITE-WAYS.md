# PROPOSAL — the rule landed at `0.8.2.31` named two homes and governs twenty-three more, and two of them point opposite ways

**Proposes:** the sweep `0.8.2.31` did not run on its own new rule — every `ENTITY-CORE-PROTOCOL`
conformance-floor row that restates a rule housed elsewhere names that section as its authority.
23 rows edited, 1 ruled **not owed**, and one row pair corrected where the two directions were
genuinely opposite and neither was stated.

**Status:** **FOLDED 2026-09-17 as `ENTITY-CORE-PROTOCOL` `0.8.2.32`** (`70634c6`) · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.4, §1.8, §1.11, §3.3, §4.5, §4.6, §4.7, §4.8, §4.9, §4.10,
§4.11, §5.2, §5.4, §6.2, §6.3, §6.8, §6.9a, §6.13, §8.3, §9.1
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that builds a peer from §9.1, and every seat that scores one against it.

**Answers:** `F87` (`entity-core-keystone`,
`ROUTING-2026-09-16-h-entity-system-architecture-the-guide-moved-seventeen-times-with-no-packet-and-31s-own-must-holds-on-8-of-22-rows`).
**Supersedes nothing.**
`PROPOSAL-THE-FLOOR-DID-NOT-FOLLOW-AND-ONE-ROW-STILL-PUBLISHES-THE-RULE-0-8-2-22-CORRECTED` is
correct and folded; this proposal runs the sweep that one's rule created and did not perform.

---

## §0 Summary

| | |
|---|---|
| **Reported** | *"`0.8.2.31` adds to §9.1 'a row here that restates a rule stated elsewhere NAMES that section as its normative home `[MUST]`' … and then applied it to the two rows it was investigating. 8 of 22 rows satisfy it."* |
| ✅ **CONFIRMED, and re-derived rather than taken on their word** | §9.1 at `8958aab` carries **70 rows**; 69 cite a section; an authority phrase appears on **9** by a wider discriminator than theirs. Their `8 of 22` and this run's larger population differ only in what counts as *a row that asserts a rule* — **neither number is the deliverable and the surface below is** |
| ⛔⭐⭐⭐ **This is `.31`'s own defect class, one revision later, in the section that founded it** | `.31`'s text: *"the fold that closed it enumerated its homes as §6.3's three sites and §6.8's table … there were four, and the fourth is this list."* **A sweep corrects the instances it was looking at.** The rule was landed and applied to its two investigation subjects; the other 23 rows it governs were not visited |
| ⛔⭐⭐ **The sharpest instance: two rows whose authorities point in OPPOSITE directions, and §9.1 cites both sections on both rows** | **501** — §6.2 says *"§3.3's 501 row is the authority and this is its restatement at the site that motivated it."* **404** — §3.3 says *"§6.2 is the defining home for this code and this row is its restatement."* Both §9.1 rows read `(§3.3 … row, §6.2)`. **A reader of the floor cannot tell which way either points**, and the two are not the same way |
| ⚠ **One candidate is ruled NOT OWED, and it is the reason a gate was not built for this** | The `system/*` registration-reservation withdrawal (`0.8.2.13`) restates nothing: **the floor is the only place that withdrawal is recorded.** A row citing a section is not thereby a restatement, and deciding which it is required opening the section |
| ⚠ **One near-miss, recorded because it nearly landed** | §6.3's listing-filter **pseudocode block is marked `Informative`**, and reading that comment alone gives *"§9.1 cites an informative passage as the only reference for a MUST."* **False** — the `**Listing filter.**` paragraph above it is normative (*"each entry MUST be individually checked"*) and is the home. **An artifact is not a conclusion about the thing; open the section** |
| ✅ **Enforcement point, and it is the one `.31` predicted** | `.31` wrote: *"`spec pointers` is exactly that gate … **once the row names its authority**."* This fold is what makes those 23 rows pinnable. `spec pointers --floor` (arch-tools `bf127ee`) produces the worklist; `--update` pins the spans after this lands |

---

## §1 What was measured

`spec pointers --floor`, over `entity-core-protocol` at `8958aab`:

```
103 floor row(s) across 7 document(s) — 31 assert a rule and cite a section,
24 of those name no authority.
```

**Both denominators are printed because a candidate count means nothing without them.** `103` is
every row in every conformance-floor section in the corpus; `31` is those that state a rule rather
than name a feature (`- Wire framing (§1.6)` asserts nothing and cannot drift); `24` is the
worklist.

**The discriminator is a rule's TELL, not the word `MUST`** — the floor's own heading is
*MUST Implement*, and several rows use the word inside a feature description.

⚠ **The 24 includes one row outside §9.1**, and finding it is an argument for keying the scan on the
heading rather than on a filename: **§1.11 Boundary Conformance** is a second normative floor nobody
had named, and its row restates the `400 non_canonical_ecf` refusal.

---

## §2 The proposal — the authority of every restating row, verified by opening it

**Every home below was confirmed by reading the cited section, not by trusting the citation.** Where
a row already cited the right section, the change is the clause that says so; the rule's content is
untouched in every case.

| § | row | authority, verified |
|---|---|---|
| **1.11** | *Accept any byte sequence at the boundary that is not canonical ECF* | **§4.7** defines `non_canonical_ecf`; **§4.11 arm (5a)** is its pre-admission arm |
| **9.1** | the subject a handler acts on is drawn from `effective_targets` | **§5.2** owns the derivation; **§3.3's 400 row** owns the cardinality selection |
| **9.1** | `canonicalize` is total; every `NEVER_MATCH` consumer is ruled | **§5.4** |
| **9.1** | path validation is a property of the BOUNDARY | **§5.4**'s `[MUST]` subsection of that name (`0.8.2.21`) |
| **9.1** | tree listing entry filtering | **§6.3**'s `**Listing filter.**` paragraph — normative; §6.8 owns the discriminator it was widened to match (`0.8.2.22`) |
| **9.1** | `system/tree:put` admission | **§6.3**'s `**put admission — structure, then hash**` block (`0.8.2.11`) |
| **9.1** | dispatch routing, non-self `peer_id` | **§1.4**'s `**Inbound dispatch (wire listener)**` |
| **9.1** | unimplemented operation → `501` | ⛔ **§3.3's 501 row** — §6.2 declares itself the restatement |
| **9.1** | no handler at the dispatch path → `404` | ⛔ **§6.2** — §3.3's own 404 row declares itself the restatement |
| **9.1** | connection handler ordering | **§4.6 step 1** (the rule) and **§4.7 row 6** (the code); §4.7 names all three sites itself |
| **9.1** | protocol negotiation | **§4.5**; the codes are **§4.7**'s |
| **9.1** | connect operation validity | **§4.7** |
| **9.1** | proof-of-possession step order | **§4.6** |
| **9.1** | connect-time proof-of-possession | **§4.6** |
| **9.1** | auth boundary status | **§8.3**'s *"the connection handshake is the authentication boundary"* |
| **9.1** | connection error-code contract | **§4.7** |
| **9.1** | pre-admission refusal emission | **§4.11** |
| **9.1** | behavioral presence of `register`/`unregister` | **§6.13(a)**; the five writes are **§6.2**'s |
| **9.1** | handler-reachable outbound dispatch closure | **§6.13(b)** |
| **9.1** | emit pathway / event shape | **§6.10** (shape), **§6.13(c)** (presence) |
| **9.1** | peer-owner capability at L0 | **§6.9a** |
| **9.1** | policy-derived authenticate grant | **§6.9a.2** |
| **9.1** | store-safety under concurrent dispatch | **§4.8** |
| **9.1** | resilience floor under sustained load | **§4.9** |
| **9.1** | resource-bounds enforcement | **§4.10** |

**Ruled NOT OWED:** the `0.8.2.13` note that *"System path reservation … is WITHDRAWN"*. It cites
§6.2 and §6.13 for where install authorization now lives, but **the withdrawal itself is recorded
nowhere else** — the floor is its home. Adding an authority clause would point a reader at a section
that does not contain the statement.

---

## §3 Why this is a correction and not an addition

**No rule changes.** Every edit adds the clause `§N is the normative home and this row is a
restatement` (or the two-section form where the rule and its code live apart). The rows keep saying
what they said.

Per `SPECIFICATION-FORMAT` §9.1/§9.2 a **correction bumps**, so this lands as **`0.8.2.32`**.

⚠ **The 501/404 pair is the one place a reader's understanding changes**, and it changes toward what
both authorities already say about themselves. Nothing an implementation does should move; if one
does, it was building on a coin flip.

---

## §4 What this does NOT close

- **It does not make §9.1 addressable.** A row's unit is still a section-plus-prose, and
  *"is this MUST on the floor"* still has no addressable subject — `.31` ruled that and it stands.
  This fold makes the **restatement** class watchable, which is the half that has actually bitten.
- **It does not verify that any row is CORRECT.** A pin proves an authority span is byte-identical
  to when someone last read it against the row. It never proves the row was right then.
- **It does not cover undeclared restatements outside a conformance floor.** That residue is stated
  in `pointers`' own docstring and is not closed here.
- **`spec pointers --floor` is a reader and does not gate**, deliberately: this proposal's own §2
  contains one candidate that is not a finding and one that inverted on reading the section. A gate
  would have filed both.
