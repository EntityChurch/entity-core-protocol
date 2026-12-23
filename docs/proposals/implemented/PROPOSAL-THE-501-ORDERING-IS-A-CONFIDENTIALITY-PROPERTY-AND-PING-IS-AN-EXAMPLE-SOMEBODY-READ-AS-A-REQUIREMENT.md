# PROPOSAL — the 501 ordering is a confidentiality property stated in a parenthesis, and `ping` is an example somebody read as a requirement

**Status:** **FOLDED 2026-09-16 as `0.8.2.30`** (`ENTITY-CORE-PROTOCOL` `0.8.2.29 → 0.8.2.30`).
Reference proposal, written with the fold.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §3.3's 501 row, §4.2, §4.7's half-open row, §5.2a's
authority list, §6.2, §6.5.
**Filed here per operator ruling, 2026-09-09:** core-protocol changes are tracked in this repo,
whoever guides them.

**Provenance.**

| item | ask | filed by | packet (full stem) |
|---|---|---|---|
| `CQ-30` (`F19` → `F44`) | is `501` reached before or after `check_permission` | `entity-system-conformance` | `ROUTING-2026-09-13-a-entity-system-architecture-suite-1-runs-f19-now-decides-a-verdict-and-a-format-cell-is-empty` |
| `CQ-17` (`F10`) | `ping` reading A or B; the connect exemption's state scope | `entity-system-conformance` | `ROUTING-2026-09-12-b-entity-system-architecture-connectivity-and-encoding-authored-the-format-moved-and-two-corrections-we-owe` |

---

## 1. `CQ-30` — the ordering is load-bearing for a security property and was stated in a parenthesis

### The contradiction as filed

| home | what it says |
|---|---|
| §6.2's 501 bullet | *"The caller's authority is irrelevant; the operation does not exist on this handler"* |
| §6.5's dispatch chain | draws *Check permission* **above** *Handler processes operation* |
| §6.7's RT-8 masking note | *"`501` is emitted post `check_permission`, so it leaks nothing"* |
| §3.3's 501 row | a **code** row — says nothing about order |

**Three of the four agree and the fourth is a code pin.** §6.2's sentence was generalized at
`0.8.2.6` to stop two implementations emitting `400 unknown_operation` from non-capability handlers
— **a CODE defect** — and the generalization was then available to read as an ordering claim.
*"The caller's authority is irrelevant"* means **do not report this failure as `403`**. It does not
mean *test operation-existence before authority*.

⇒ **RULED: `501` is reachable only after `check_permission` passes.** A request that is both
unauthorized and unimplemented answers **`403`**.

### Why this one is not a coin-flip, and the spec already contained the argument

Testing operation-existence first turns the response into a **two-valued oracle over the handler's
manifest** for a caller holding *any* grant on that path: probe an operation, read `501` against
`403`, repeat. The handler's whole operation set is enumerable by a caller authorized for none of it.

**§6.7 names this exact expansion and dismisses it** — *"the tempting operation-existence-via-`501`
expansion is refuted: `501` is emitted post `check_permission`, so it leaks nothing."* ⛔ **The leak
is closed by this ordering and by nothing else.** A peer that reverses the two re-opens it while
every other rule in the document still reads as satisfied, which is why no gate catches it.

**So the filing seat's framing was right and understated.** They asked which of two readings governs,
noting that *"a requirement written to §6.5/§6.7 fails core-go; one written to §6.2 fails any
permission-first peer."* True — and the tie is not broken by counting homes. It is broken by one
home's rule depending on the other's order.

### What it costs, stated before anyone runs it

**A peer that answers `501` where the caller's grant does not cover the probed operation is
non-conformant and must change.** This was measured on a reference peer whose bootstrap grant covers
`system/tree` × `get` only: an undefined `system/tree` operation answered `501`, where the ruling
requires `403`. The seven generated peers in that run were probed under grants that cover the probe,
so they never exercised the order and their results say nothing either way.

⚠ **And it changes what a check set must do**: a requirement driving the 501 row **MUST use a grant
that covers the probed operation**, or it measures the ordering instead of the row. Folded into
§5.2a's 501 entry as an obligation on check sets, because the alternative is a requirement that
scores a conformant peer against a rule it does not name.

### The transferable half

**`N4` pinned a code and a disposition was inferred from its neighbourhood** — that was
`0.8.2.29`'s item B, one revision ago. **This is the same shape**: `0.8.2.6` pinned a code and an
*ordering* was inferred from its neighbourhood. ⇒ **A fold that pins one property does not license
inferring a second one from the sentence that pins it.** Both instances were found by an
implementation behaving reasonably on the inferred reading, not by review.

---

## 2. `CQ-17` — `ping` is an example, and the seat's odd peer is the conformant one

### (a) Reading A. Core does not require `ping`.

**Searched by subject rather than by the token**: this document defines **no** `ping` operation — no
params type, no result type, no manifest entry, no §9 floor row, no §4.7 code row. It names `ping`
in exactly two places, both illustrative: §4.2's keepalive sentence and §4.7's half-open row.
**`EXTENSION-NETWORK` is its owner and its only definition.**

⇒ §4.2's *"a post-establishment `ping` … MUST be served"* is **conditional on implementing it**. A
core-profile peer that does not implement `ping` is conformant.

⭐ **This inverts the run's apparent outlier.** Seven peers answered a post-establishment
unauthenticated `ping` with `400 invalid_request`; one answered `400 invalid_params` because it
implements the operation from `EXTENSION-NETWORK` and validated the params. **The one that looked
odd is the conformant one** — it served the call without `author` or `capability`, which is what
§4.2 obliges. The seven refuse correctly and **name the refusal wrongly**: a well-formed call to an
unimplemented operation is not a malformed request.

⇒ **The conformant code is `501 unsupported_operation`** (§6.2): the connect handler IS registered
at this path and the named operation is not implemented — that row exactly. `400 invalid_request` is
non-conformant here, the same synonym class as `unknown_operation`.

⚠ **Note the interaction with §1, and it is why these two rode together.** The connect path is
**pre-authorized**, so `check_permission` is not the gate for it and the §1 ordering rule does not
push this to `403`. `501` is correct precisely because there is no authorization step to fail first.
Ruling `CQ-30` without `CQ-17` in hand would have made this case ambiguous.

### (b) The state scope — the outcome was right and its premise was not

§4.7's half-open row justified its `409` by saying *"the pre-authorized-connect exception … is
scoped to an **established** connection, which a half-open one is not."* **§4.2 says the opposite,
at the same level**: the connect path is pre-authorized *"in any connection state — before and after
establishment"*, a qualifier `0.8.2.6` added deliberately.

**The `409` is right; the reason given for it is not.** The correct reasoning is that the two rules
decide different questions:

- **pre-authorization** decides whether the request must carry `author` and `capability` — no, in
  any state;
- **ordering** decides whether the operation is legal in the current state — `ping` on a half-open
  connection is not.

**Being pre-authorized is not being in-order.** The `ping` is admitted without credentials and then
refused as out-of-order.

⚠ **Why a wrong premise under a right outcome is worth a revision:** the premise is the half a
reader carries to the next case. Read literally it re-introduces exactly the state qualifier
`0.8.2.6` removed, and it would make a post-establishment unauthenticated `ping` the only exempt
input — which is the reading `0.8.2.6` exists to refute. The filing seat found this by reading all
three passages for their *scopes* rather than their conclusions.

---

## 3. The gate caught this fold breaking this corpus's own rule

The first draft of §4.2's note carried the measurement verbatim — *"seven peers answer `400
invalid_request` … and one answers `400 invalid_params`"* — inside normative text. **`spec check`
failed with `impl-team-ref`.**

That is *spec text is not our log*, in a revision about two reading errors, and it is the **second
consecutive fold in which this gate caught this seat**. The measurement is a dated cohort
observation: correct today, stale the moment any of those peers ships the fix this very proposal
asks for, and cited as authority long after. **It belongs here, where it is dated and cannot go
stale inside a normative sentence.** The spec now states the divergence without counting peers.

## 4. `CQ-48` is discharged by this commit rather than argued

The `0.8.2.29` commit added its proposal file and named no `PROPOSAL-` stem in the message, so
`spec provenance` returned two warnings true of the message and false of the tree — the filing
seat's `CQ-48`, reproduced by the seat reading it, and unfixable afterwards because amending a
pushed commit means a force-push. **This commit names its stem.** That is the discharge, demonstrated.

## 5. What was NOT ruled

| item | why |
|---|---|
| **`CQ-18`** — floor rows for four connectivity surfaces | Rides **`CQ-36`**'s read-whole pass with `CQ-28`, same reason: the diff selects where to start reading, never where to stop |
| **`CQ-19`, `CQ-31`, `CQ-33`** — the format cluster | `GUIDE-CONFORMANCE`'s surface, not this document's. Ruled separately; `CQ-31`'s worked case depends on `CQ-30` above and is now answerable |
| **`CQ-20`, `CQ-21`** — `dispatch-outbound` deadline and fan-out | `GUIDE-CONFORMANCE` §7a.1, and `CQ-21` is conditional on a reading of §6.11(a) that is still open |
| **A sweep for other order-inferred-from-a-code-pin sites** | Not run, not claimed. Two instances are now on the record one revision apart, which is a candidate pattern and not yet a swept one |

## 6. Who this reaches

**Every peer that dispatches** — the 501 ordering is behaviour, not wording, and at least one
reference implementation changes. **Every check set** — the 501 row's driving grant, and any
requirement scoring `ping` against a core-profile peer. **`EXTENSION-NETWORK`** is confirmed as
`ping`'s sole owner and needs no edit; this fold removes the reading under which core competed with
it.
