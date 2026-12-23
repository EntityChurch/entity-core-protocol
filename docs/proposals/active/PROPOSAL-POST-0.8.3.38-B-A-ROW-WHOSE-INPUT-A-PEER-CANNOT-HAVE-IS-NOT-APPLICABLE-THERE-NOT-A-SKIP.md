# PROPOSAL — post-0.8.3.38 -B: a row whose input a peer cannot have is not-applicable there, not a skip

**Status:** DRAFT 1 — 2026-11-26. For build. **Amendment 1 — 2026-12-08** (§5): B2, the same rule for a `keep` row at a
peer that hosts no signature handler. **Amendment 1 (B2) folded at `ENTITY-CORE-CONFORMANCE-SUITE` 1.4 — 2026-12-09** (§6); B1 stays a draft. It folds when one check set records the row this way at a peer that
registers a catch-all, with the executed control below, and a second seat reads the record the same way.
**Tier:** core.
**Model:** none — it changes how a check set records a row; no mechanism of P-8 moves, and no answer a peer emits.
**Requirement:** at a peer where §3.3's 404 row has no input, the row is reported as not-applicable with its
condition named and verified. It is not reported as a skip, a pass, or a failure.
**Proposes:** an edit to `ENTITY-CORE-PROTOCOL` §3.3, *Satisfaction mode*, the 404 row.
**Origin:** a review of the core round's published figures, which recorded one total-handler peer's 404 row as a skip.
Read against §3.3 as landed at 0.8.3.38.
**Layer:** §3.3, *Satisfaction mode*, the 404 row's *total handler* exception.
**State:** changes how a check set records one row. Changes nothing a peer emits.
**Rests on:** §3.3's 404 row and its total-handler exception (0.8.2.8) · the not-applicable outcome §9's
`CORE-RESOURCE-TWO-EMPTIES-1` already uses for an arm with no subject (0.8.2.26).
**Term:** none new. *not-applicable* is already in §9.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **B1** | At a peer that registers a catch-all pattern, the 404 row is **not-applicable, with the catch-all named** `[MUST]`, and the check MUST establish that the probe reached that catch-all. It is not a SKIP, and it is not counted in the figure | §3.3 |

## §1 The question

§3.3 says a total-handler peer is conformant and that the check *"MUST record a **declared SKIP** naming the
catch-all"*. The ecosystem reads a skip as a failure. So the text says, in one sentence, that this peer is
conformant and that its figure carries a failure. §9 already reports a row with no possible input as
*not-applicable, with that condition named* (`CORE-RESOURCE-TWO-EMPTIES-1` arm (c)). The 404 exception is the same
case and uses the other word.

**The case is a permitted state, measured.** A catch-all leaves no unregistered path, so the 404 rule binds nothing at
that peer. A skip is *we could not run this*. Here the check ran far enough to establish that the input cannot
exist, and that is a measurement.

**What keeps it from being an escape hatch.** A peer must not be able to answer *not-applicable* by claiming a
catch-all it does not have. So the check verifies that the probe's answer came from the named catch-all. If it did
not, the row is a FAIL. An unverified *not-applicable* is the skip it replaces.

## §2 Proposed text

**§3.3, *Satisfaction mode*, the 404 row, replace** *"the check MUST record a **declared SKIP naming the
catch-all**, and MUST NOT report the fallback's answer as a failure of this row."* **with:**

> the check MUST record the row as **not-applicable, naming the catch-all**, and MUST establish that the probe's
> answer came from that catch-all. A row recorded this way is not a skip and is not counted in the figure. If the
> answer did not come from the named catch-all, the row is a failure.

## §3 The checks this moves

| row | setup | today | after |
|---|---|---|---|
| **B-a** | a peer that registers a catch-all; probe an otherwise-unregistered path | `SKIP`, declared | **not-applicable**, catch-all named, its answer attributed to it |
| **B-b** (control) | the same peer; the probe's answer does not come from the named catch-all | (not driven) | **FAIL** |
| **B-c** (control) | a peer with no catch-all | `404 handler_not_found` asserted | **unchanged** |

## §4 Not in this proposal

How a figure treats a check **outside the profile it claims** is reporting, and it is `GUIDE-CONFORMANCE`'s:
the check is not in that measurement. The landed core text does not touch it, so it needs no core change.

## §5 Amendment 1 — 2026-12-08: a `keep` row at a peer that hosts no signature handler

**The same case, a second time.** A peer that registers no handler at `system/signature` is conformant (§9.0's core
profile lists four handlers; `PROPOSAL-POST-0.8.4-C-WHERE-A-COPY-DISAGREES-WITH-ITS-HOME-THE-HOME-GOVERNS-AND-FOUR-PLACES-NEEDED-A-RULING`
row 55). Every row that drives `keep` has no input there. The rule that introduced the conditional handler scored
those rows as passing *"as not declared"*; a measured reference check set reports them `PASS`. A pass claims the
behaviour was measured, and it was not. A survey of seven generated implementations found two that host no signature
handler and pass all eighteen such rows.

| id | change | home |
|---|---|---|
| **B2** | At a peer that registers no handler at `system/signature`, every row that drives `keep` (§6.2), including a chain row whose setup keeps a link's signature at the responder, is **not-applicable, with that condition named** `[MUST]`. The check MUST establish the condition: `system/signature:keep` at that peer answers `404 handler_not_found`. It is not a pass, not a skip, and not counted in the figure. If the probe is answered by a handler, the row is run | `ENTITY-CORE-CONFORMANCE-SUITE` §2, *Oracle scoring*, beside the conditional class |

**Proposed text — `ENTITY-CORE-CONFORMANCE-SUITE` §2, *Oracle scoring***, after the sentence on §9.5's conditional
class, add:

> **A row that drives a conditional handler's operation, at a peer that does not register that handler, is
> not-applicable, with the handler named `[MUST]`.** The check establishes it by the probe's answer,
> `404 handler_not_found`; such a row is not a pass and is not counted in the figure. A probe a handler answers runs
> the row.

| row | setup | today | after |
|---|---|---|---|
| **B-d** | a peer with no handler at `system/signature`; any `signature_keep_*` row | `PASS` | **not-applicable**, `system/signature` named, the 404 observed |
| **B-e** (control) | a peer that registers the handler | the row runs | **unchanged** |

**Folds with B1**, under B1's criterion: one check set records the rows this way, and a second seat reads the record the
same way.

---

## §6 Amendment 1 folded — 2026-12-09

**B2 folds at `ENTITY-CORE-CONFORMANCE-SUITE` 1.4**, §2 *Oracle scoring*, as §5 proposes, with `ENTITY-CORE-PROTOCOL`
0.8.4.13 (`PROPOSAL-POST-0.8.4-C-WHERE-A-COPY-DISAGREES-WITH-ITS-HOME-THE-HOME-GOVERNS-AND-FOUR-PLACES-NEEDED-A-RULING`
row 55).

**Against §5's criterion.** One check set records the rows this way: the reference oracle at go `8ab9b8f2` probes
`system/signature:keep`. Only `404 handler_not_found` makes the eighteen rows not-applicable; the summary names them
on a line of their own and the failure gate does not count them, and any other answer runs the rows
(`keep_not_applicable_test.go`). **A second seat reading the record the same way is owed**: the anchor reads it at the
re-pin that takes this suite, against its two generated implementations that host no signature handler. Folded ahead of
that read: B2 changes no answer a peer emits, and the record it replaces was a `PASS` for
behaviour nobody measured.

**B1 does not fold.** The reference oracle still records §3.3's 404 row at a total-handler peer as a declared skip
(`totalHandlerSkipMarker`), not as not-applicable. B1 waits on that.

## Cell disclosure

**Read from:** `entity-core-keystone` `a4bae8cd` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** B2 changes how a check set records a row. It moves no code and calls none of `check_permission`,
`check_path_permission` and `scope_subset`.

