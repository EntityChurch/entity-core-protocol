# PROPOSAL — post-0.8.4 -I: a dispatch that may not dial passes the mark to every sub-dispatch, and never to the wire

**Status:** ⛔ **REMOVED at `ENTITY-CORE-PROTOCOL` 0.8.4.15 (2026-12-09) by `PROPOSAL-POST-0.8.4-O-WHEN-A-HOST-DIALS-IS-THE-HOST-S-AND-OPEN-CONNECTION-ONLY-LEAVES-THE-CORE`: when a host dials is the host's, not the protocol's.** Was: IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.12 (2026-12-08; §10), with Amendment 1. Was: DRAFT 1 — 2026-12-08. **Amendment 1 — 2026-12-08 (§9): the `deliver_to` delivery carries the mark; a failed send answers the transport's code, never `no_open_connection`; *open* is the session, not its record.** **For build.** Behaviour. It folds when two implementations have built it and the
rows of §6 are driven at them, together with `entity-system-architecture`'s
`PROPOSAL-EXTENSION-NETWORK-A-DISPATCH-MARKED-OPEN-CONNECTION-ONLY-TAKES-RUNG-ONE-AND-NEVER-DIALS`, which applies it to
`EXTENSION-NETWORK` §10's ladder.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** a paragraph in `ENTITY-CORE-PROTOCOL` §6.8 *Context propagation*, a row in §6.12's table, and the code's
name in §3.3's 503 row.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.9`.
**Requirement:** a dispatch started under `open_connection_only` begins no session to reach its target, and neither
does any sub-dispatch it causes on this peer; a remote peer serving it is not bound by it.
**Rests on:** §6.8 *Context propagation* (what a sub-request's context inherits) · §4 (a session and its establishment)
· §3.13 (a session record lives exactly as long as its session; `active`, `draining`) · §6.11 (outbound dispatch on a
pooled or per-dispatch connection) · §6.12 (per-request transport codes, the caller-side family) · §6.13(b) (the
handler-reachable outbound dispatch hook) · §3.3 (the 503 row admits a spec code set's codes).
**Model:** none — no row's mechanism changes: §3.3's 503 row gains a code the caller constructs, which never crosses the wire, so P-8's response acceptance is untouched; §6.8 gains a context field that only narrows what a dispatch may do, and P-13's rule on a named hash is untouched.
**State:** no new type, wire field, status or operation. One context field, local to a peer. One code. One `[MUST]`.
**Term:** `open_connection_only` (a context field); `no_open_connection` (a code).

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **I1** | **The execution context may carry `open_connection_only`.** Under it an outbound dispatch begins no session; every sub-request inherits it; it is never on the wire | §6.8 *Context propagation* | the context carries one field; every outbound path reads it before beginning a session | **behaviour** |
| **I2** | **`no_open_connection`, 503**, caller-side: no session was open and none was begun | §6.12 table; §3.3 503 row | one code | behaviour |

---

## §1 The defect

**A requirement above the core cannot be met at any peer.** Keeping a copy current runs background passes, and a
pass that a timer starts must not be able to establish a connection: one that redials every source it reads each time
it wakes turns an idle application into a connection storm, and re-opens links nobody asked for. A host cannot meet
this by checking *is a session open?* before it dispatches, for two reasons, both in this document's text:

1. **The check races the drop.** §6.11 permits a dispatcher that dials on a miss (*Dial-per-dispatch*, or a pool that
   dials when empty). A session that closes between the check and the send is a dial.
2. **A pass is many dispatches, and most of them are sub-requests a handler makes** (§6.13(b)), beyond any check the
   host makes before its own dispatch. An extension that pulls missing objects from a remote does so from inside its
   handler.

The restriction therefore has to travel in the context every sub-request inherits. §6.8 lists what a child context
inherits, and the list is a **SHOULD** with nothing in it that restricts what a dispatch may do. A restriction one child
could lose restricts none of them, so this one is a **MUST**.

---

## §2 From first principles

1. **The act being forbidden is beginning a session**, and sessions are this document's (§4). An outbound dispatch
   carried over a session already established begins nothing. Which path a dispatcher takes to reach a peer when it
   *may* dial — profiles, traversal, store-and-forward — is an extension's ladder, and it narrows under this rule; it
   does not define it.
2. **The restriction is this peer's, about this peer's sessions.** A remote peer that serves a request from a marked
   dispatch opens its own sessions under its own policy. Carrying the mark on the wire would let any caller
   forbid a peer it reaches from dialing, which is control over another peer's behaviour that no capability grants, and
   the receiver could not verify it. So it is a context field, like the handler grant (§6.8), and not a `bounds` field
   like `chain_id` (§5.9), which travels.
3. **It only narrows.** Like authority (§6.8 *Authority only narrows*), a sub-request may add the mark and may not
   remove it.
4. **Its reach is the sub-request relation, nothing wider.** A dispatch that is not a sub-request of the marked one —
   a standing continuation firing later, a subscription delivering on a write the pass made, a reconnect a kept link
   runs — is started by its own mechanism under its own context. Each of those is a declaration someone made, with its
   own withdrawal, and is not the pass dialing.
5. **The refusal needs its own code.** No frame was sent and no attempt to reach the target was made, so neither
   `connection_broken` (the transport closed under a request) nor any code meaning *unreachable* is true. A caller that
   retries on `connection_broken`, or reconnects on *unreachable*, would dial. 503 is the status: the condition is
   temporary, and it ends at the next session.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| **a** | a named context field, its meaning stated at the session level here | **adopted** — the smallest sound change: one field, one code, and both are about things this document owns (sessions, the context, outbound dispatch) |
| **b** | a general rule: *a context field an installed extension declares is inherited by every sub-request and never placed on the wire* | **rejected for now.** It needs a declaration site (where an extension declares a context field, and a check that it did), which is new surface, and one instance exists. It is the right shape if a second restriction of this kind appears; this field would then be its first member |
| **c** | list the field in §6.8 and leave its meaning to `EXTENSION-NETWORK` | **rejected.** A core field whose meaning only an extension states cannot be checked at a core-only peer, and §6.11's dispatcher, which dials, is core's |
| **d** | a `bounds` or EXECUTE field | **rejected.** On the wire (§2 item 2) |

---

## §4 Proposed text

**I1 — §6.8, *Context propagation*.** After the bullet list and before *"For autonomous operations…"*, add:

> **`open_connection_only` — a dispatch that may not begin a session `[MUST]`.** The execution context MAY carry
> `open_connection_only`, set by whoever starts a dispatch on this peer, or added by a handler to a sub-request it
> dispatches. While it is set, an outbound dispatch made under the context MUST NOT begin a session (§4), or dial a
> transport, to reach its target: it is carried by a session already established with the target, in either direction,
> whose record is `active` (§3.13), or it fails `503 no_open_connection` (§6.12). **Every internal sub-request a handler
> dispatches under the context inherits the field, and no handler removes it**, because a pass is many dispatches and a
> restriction one child could drop restricts none of them. **It is never placed on the wire**: an inbound EXECUTE starts
> a context without it, so the sessions a remote peer opens to serve the request are its own. A dispatch that is not a
> sub-request of the marked one — a continuation or a subscription firing later — starts its own context.

**I2 — §6.12, the table.** Add the row:

> | `no_open_connection` | 503 | An outbound EXECUTE made under `open_connection_only` (§6.8) found no session established with its target. No frame was sent and no session was begun. Distinct from `connection_broken`, where the transport closed under a request, and from any code meaning the target could not be reached, since no attempt to reach it was made. |

**I2 — §3.3, the 503 row.** *"the caller-side `recv_timeout` and `connection_broken` (§6.12)"* becomes *"the
caller-side `recv_timeout`, `connection_broken` and `no_open_connection` (§6.12)"*.

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §6.8 the inherited list (author, caller capability, handler grant, `chain_id`) | a SHOULD | unchanged; I1 is a separate `[MUST]` paragraph, not a fifth SHOULD bullet |
| §5.9 `chain_id` | inherited in `bounds`, on the wire | unchanged; the field is not a bound (§2 item 2) |
| §6.11 | pooled, per-dispatch and hybrid connection factorings are all conformant | unchanged; a per-dispatch factoring refuses every marked remote dispatch that no accepted session carries |
| §6.12 *Path-safety* | every code in the table is path-safe | still true |

**Regions searched** for an existing per-dispatch restriction on beginning a session: this document's §4, §5.9, §6.8,
§6.11, §6.12, §6.13; `entity-system-architecture`'s `specs/` and `guides/`. None carries one. The pre-split archive and
the paper corpus were not searched.

---

## §6 Conformance — requirements a check set must meet

**Satisfaction mode.** The field is local, so a conformance client cannot set it on a request it sends. Each row is
driven **at the marking peer A by a local entry point the harness controls**, and observed **at the target B over the
wire**. *Zero dials* is evidence only where B would have accepted and counted a dial from A; each row's control shows
B's counter recording one. A dial is a `system/protocol/connect` handshake begun at B by A.

| row | input | expected | control |
|---|---|---|---|
| **I-1** a sub-request inherits the mark | at A, a marked dispatch to a local handler whose operation dispatches an EXECUTE to B; no session A–B | the sub-request fails `503 no_open_connection`; **zero** handshakes from A at B | the root unmarked: B records a handshake from A |
| **I-2** an established session carries it | a session A–B established by either end; the same marked dispatch | answered by B; no new handshake at B | — |
| **I-3** the mark is not on the wire | A's marked dispatch reaches B; B's operation dispatches to C, no session B–C | C records a handshake from B | — (a B that refuses has received the mark) |

At a peer that installs `EXTENSION-NETWORK`, its rows `NET-OPEN-ONLY-3`, `-4` and `-5` are these rows through §10's
ladder, and drive them.

---

## §7 What moves, per peer

| | I1 | I2 |
|---|---|---|
| the execution context | carries the field; a sub-request inherits it; nothing clears it | — |
| every outbound dispatch path (§6.11, §6.13(b)) | reads it before beginning a session; refuses rather than dials | emits `no_open_connection` |
| a check set | I-1 to I-3 | — |

---

## §8 Review — the seven questions

1. **Rules added and removed.** One added (I1). None removed.
2. **Remove-one.** Without I1's inheritance a child sub-request dials (§1 item 2); without *never on the wire* a caller
   can stop a remote peer dialing; without I2 the refusal shares a code a caller retries or reconnects on.
3. **Derivation.** Nothing new beyond the field: §4's session, §6.8's inheritance, §6.12's caller-side code family.
4. **Defect first.** §1: a requirement no peer can meet under the landed text.
5. **The ledger.** `[MUST]`s: +1.
6. **Reduction verdict.** §5 names the regions searched.
7. **Band and regime.** Band A: what a dispatch context carries and what crosses the wire.

---

## §9 Amendment 1 — 2026-12-08: what building it at three kernels settled

Built at three kernels before this amendment (rust `6122c006`, py `72fe0ca`, go `2c3fc472`); each kernel's build
report, 2026-12-08, named what the draft left open. Three sentences move in I1. No row's input moves.

### §9.1 The delivery of a marked dispatch's own result carries the mark (rust `A-I-3`)

A dispatch made with `deliver_to` has its result delivered by a dispatch of the peer's own. §2 item 4 placed outside the
mark only what *"is started by its own mechanism under its own context"*, each *"a declaration someone made, with its own
withdrawal"*. This delivery is neither: the marked dispatch alone causes it, nothing declared it, and nothing withdraws
it. Were it unmarked, a timer's pass would dial through the one dispatch it causes that is not a sub-request, which is
the hole §1 item 2 exists to close. **Built so at three kernels:** rust's D1 delivery takes the context's mark
(`make_execute_fn_marked`, `core/peer/src/connection.rs`); py passes the field on `deliver_async`
(`entity_core/peer/peer.py`); go hands the marked context to `deliverToInbox` (`core/protocol/local.go`, go `04b454a9`,
read, not driven by a row).

**I1 gains:** *"The delivery of the marked dispatch's own result to its `deliver_to` carries the mark too: that dispatch
alone causes it, and it has no declaration of its own to withdraw."*

### §9.2 A send that fails answers the transport's code (go `-08-c` §6 item 3, rust `A-I-2`, py `-08-b` §3)

`entity-system-architecture`'s NETWORK companion said, at DRAFT 1, that a transport error on a marked send is demoted
and *"the seam's redispatch … reaches step 1a and fails `no_open_connection`"*. **No such redispatch is in the landed
text**: `EXTENSION-NETWORK` §10 step 1 is a bare `send`, and the redispatch lives only in an implemented liveness
proposal's pseudocode that never folded. **It is declined, not owed**, because it is a resend this document forbids:
*"After `connection_broken` the outcome is unknown … a caller … resends only as a new request"* (§6.11(c)). The
companion's Amendment 2 strikes it.

**The code follows from I2's own row.** `no_open_connection` says *"No frame was sent"*. After a send that failed, a
frame may have reached the target and been admitted, so answering `no_open_connection` turns an unknown outcome into a
claimed non-delivery, and a caller that trusts the claim may act twice. The send answers what any send answers:
`connection_broken`, or `recv_timeout`. The mark changes nothing about a send already made, and a caller's resend made
under the mark is a new dispatch that reaches I1 again, so it still dials nothing.

**This moves code at three kernels.** Each answers `503 no_open_connection` after a failed marked send today: go through
its marked-only redispatch, py by *"step 1a once more"*, rust directly after the demotion. Each now answers the
transport's code. One case differs visibly, as rust noted: a dead session this peer dialed beside a live one the target
opened. The failed send answers `connection_broken`; the caller's next marked dispatch is carried by the live session.

**I1 gains:** *"A send over such a session that fails answers as any send does (§6.12: `connection_broken` or
`recv_timeout`, its outcome unknown), and the mark adds no resend (§6.11(c))."*

### §9.3 *Open* is the session, not its record

I1 at DRAFT 1 read *"whose record is `active` (§3.13)"*. A responder cannot write a conformant §3.13 record (backlog
`B-472`; `EXTENSION-NETWORK` §6.7.1 forbids persisting the only address it has), and the record is populated at
SHOULD, so the clause would leave a peer that does not write records with no open sessions. The companion's Amendment
1 ruled the same for §10.4. **I1 drops the clause:** a session already established with the target, in either
direction, is what carries the dispatch. All three kernels test their own session state (rust `RemoteState::open_session`,
py `RemoteConnectionPool.open_connection` then the accepted session, go `Connect`'s floor).

### §9.4 4(b), withdrawn

Go's report that 4(b) is refused on authority was measured on a pre-session path no go peer runs; on the session path
the dialer's §4.4 `authenticate.grant` is held and B answers 200, as at rust and py (go `-08-f` §1). Nothing to rule.

---

## §10 Folded — 2026-12-08

**I1, I2 and Amendment 1 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.12**, with `entity-system-architecture`'s
`PROPOSAL-EXTENSION-NETWORK-A-DISPATCH-MARKED-OPEN-CONNECTION-ONLY-TAKES-RUNG-ONE-AND-NEVER-DIALS` (Amendments 1 and 2),
which folds at `EXTENSION-NETWORK` 1.25.

| item | site |
|---|---|
| I1 | §6.8, the paragraph after *Context propagation*'s list, with §9.1–§9.3's sentences |
| I2 | §6.12's table, the `no_open_connection` row; §3.3's 503 row names it |

**The fold condition, as met: built at three kernels**, each an ancestor of its `dev`: rust `6122c006`, py `72fe0ca`,
go `2c3fc472`. Go's gate at oracle `35ce80ff` ran exit 0 at SHA-256 and SHA-384 with `-require-open-connection-only`
for go (pass 1: 1974 · 1965 P · 9 W · 0 F · 0 S); rust's run at oracle `1d267a27` and py's at SHA-256 exit 0 with the
flag, and both `-I` rows pass at each (rust and py `-08-b`). I-1 to I-3 are driven at the three kernels in process
(`open_connection_only_no_session_dials_nothing` and `open_connection_only_open_session_carries` on the wire).

**What the fold carries that no kernel has built:** §9.2's code. Each kernel answers `no_open_connection` after a
failed marked send and moves to the transport's code. Authored; not yet exercised. No row of §6 drives it; the
companion's `NET-OPEN-ONLY-2` does.

**Generated implementations:** none has built `-I`. Their peers dial on every miss as before, and the oracle's two
rows stay opt-in at the gate until they build it.

## Cell disclosure

**Read from:** `entity-core-keystone` `f3d3e2e1` `2026-12-08` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's 138 cells are relations of `check_permission` (42), `check_path_permission` (32) and
`scope_subset` (64). `-I` decides whether an outbound dispatch may begin a session and what a refusal or a failed send
answers. It calls none of the three and moves no code a cell names.
