# PROPOSAL — post-0.8.4 -O: when a host dials is the host's, and `open_connection_only` leaves the core

**Status:** FOLDED at `ENTITY-CORE-PROTOCOL` 0.8.4.15 — 2026-12-09 (§5). DRAFT 1 — 2026-12-09. Folded on landing: it removes a rule and asks no peer to build anything.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** the removal of `-I`'s paragraph from `ENTITY-CORE-PROTOCOL` §6.8, its row from §6.12's table, and the
code's name from §3.3's 503 row.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.14`.
**Requirement:** none. The core states nothing about which local dispatches may begin a session.
**Rests on:** §4 (a session and its establishment) · §6.8 *Context propagation* · §6.11 (outbound dispatch) · §6.12.
**Model:** none — `-I` changed no row's mechanism, so removing it changes none.
**State:** one context field and one code removed. No wire change: neither was ever on the wire.
**Counterparty:** n/a — removes a rule no counterparty could observe; no peer is asked to build anything.
**Contract:** restores DC-10 and DC-13, which `-I` broke; every other principle holds.
**Term:** none added. `open_connection_only` and `no_open_connection` leave the core's vocabulary.
**Supersedes:** `PROPOSAL-POST-0.8.4-I-A-DISPATCH-THAT-MAY-NOT-DIAL-PASSES-THE-MARK-TO-EVERY-SUB-DISPATCH-AND-NEVER-TO-THE-WIRE`,
and `PROPOSAL-POST-0.8.4-D-THE-CORE-SUITE-HAS-ITS-OWN-DOCUMENT-AND-THE-CORE-KEEPS-WHAT-A-PEER-MUST-DO` Amendment 4,
which existed only to make `-I` measurable at a core-only peer.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **O1** | **`open_connection_only` is removed.** The core says nothing about which of a peer's own dispatches may begin a session | §6.8 | a peer that built the field may keep or drop it; nothing observes it | behaviour removed |
| **O2** | **`no_open_connection` is removed** | §6.12 table; §3.3 503 row | the code is no longer the core's | code removed |

---

## §1 Why

**A protocol states what two peers must agree on.** `-I` stated neither. The field was never on the wire, its whole
effect was on the sessions one peer chooses to begin for its own dispatches, and no peer could observe whether another
honoured it. Its only consumer was a policy above the core: that a background pass a timer starts should not open
connections. That policy is a choice about how a host schedules its own work. A host that does not want a timer to
open a connection does not run one that does. Nothing about it is shared between peers, so nothing about it is the
core's.

The cost showed what kind of rule it was. To measure it at a core-only peer, the suite's test handler had to grow a dial
address, a third-peer target and an extension operation (`-D` Amendment 4): new surface in the core, carried so the
core could test a rule that matters only to one host's scheduler.

`-I` §1 argued that a host cannot meet the policy by checking for an open session before it dispatches, because the
session can close between the check and the send. That is a reason a host might want such a mode in its own dispatcher.
It is not a reason for every peer to implement one.

---

## §2 Proposed text

**O1 — §6.8, *Context propagation*.** Delete the paragraph that begins *"**`open_connection_only` — a dispatch that
may not begin a session `[MUST]`.**"*, entire.

**O2 — §6.12.** Delete the `no_open_connection` row.

**O2 — §3.3, the 503 row.** *"the caller-side `recv_timeout`, `connection_broken` and `no_open_connection` (§6.12)"*
→ *"the caller-side `recv_timeout` and `connection_broken` (§6.12)"*.

---

## §3 What a peer does

Nothing is required. A peer that built `-I` may keep the mode as a local feature of its own dispatcher, under any name;
the core no longer defines it, and the suite has no row that drives it. The code `no_open_connection` is no longer
reserved: a local mode that refuses answers with whatever its own caller expects.

## §4 Conformance cells

None in the suite. `-I` added no row to `ENTITY-CORE-CONFORMANCE-SUITE`. The rows `-D` Amendment 4 authored
(`DO-MARK-1`, `DO-THIRD-1`…`3`) are withdrawn with it; an oracle that has built them retires them, and the
`dispatch-outbound` test-handler contract returns to its form before Amendment 4.

---

## §5 Folded — 2026-12-09

**O1 and O2 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.15**, as §2 proposes.

| item | site |
|---|---|
| O1 | §6.8 *Context propagation*: the `open_connection_only` paragraph deleted |
| O2 | §6.12: the `no_open_connection` row deleted; §3.3's 503 row |

**The fold condition:** none to meet. A removal asks no peer to build anything, and no row of the suite moves.

## Cell disclosure

**Read from:** `entity-core-keystone` `eae7d680` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the scope cells are relations of `check_permission` / `check_grant_covers`, `check_path_permission` and
`scope_subset`. `-O` removes a local dispatch mode and a caller-side code; neither calls the three, and no code a cell
names moves.
