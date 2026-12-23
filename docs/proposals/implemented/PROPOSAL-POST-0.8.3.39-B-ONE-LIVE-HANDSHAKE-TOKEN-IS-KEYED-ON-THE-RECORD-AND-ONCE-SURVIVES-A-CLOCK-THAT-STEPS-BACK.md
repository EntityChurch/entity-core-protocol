# PROPOSAL — post-0.8.3.39 -B: one live handshake token is keyed on the record, and `once` survives a clock that steps back

**Status:** **Superseded in part, 2026-12-08:** B1 and B4 are withdrawn by `PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY`, folded at `ENTITY-CORE-PROTOCOL` 0.8.4.10; B3 stands. **IMPLEMENTED — B1, B3 and B4 folded at `ENTITY-CORE-PROTOCOL` 0.8.3.41 (2026-11-29; §8), as DRAFT 4. B2 was withdrawn and is not folded.** Was: DRAFT 4 — 2026-11-28. For build. *DRAFT 4: **B2 is WITHDRAWN, not folded**, the §5.5 sentence it
added included: `once` leaves the core (`PROPOSAL-ONCE-LEAVES-THE-CORE-AND-AT-MOST-ONCE-IS-AN-EXTENSION-IF-A-USE-IS-NAMED`,
taken up 2026-11-28), so item 5 has no home to fix. §2 and B2's rows in §5–§7 stay as the record of
what was found, for an `EXTENSION-ONCE` if one is ever written. B1, B3 and B4 are unchanged.* *DRAFT 3: B2's two open questions are settled by the model. `L` is the
largest `once_max_ms` the peer has **ever** declared, held across restarts; the period is lengthened by the rate at which
its clock can gain, `(1 + ρ)(L + 3S)`; and `S` is defined in §5.5 against one reference time, so B2 coins no term.
DRAFT 2: B2's constant settled at `3S`; B1's cost stated in full. B1, B3 and B4's proposed text is unchanged.* **Aimed at the November release if it validates in time; B1 and B2 are
security fixes, and each is judged on its own.** It folds, item by item, when the conditions in §6 are met.
**Note — 2026-12-07:** B1, and the sentence B4 added to `ENTITY-CHANNEL-PLAIN` §5, are proposed for withdrawal with the rule B1 re-keyed, by `PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY` (DRAFT 1). B3 stands. The landed text governs until that folds.
**Tier:** core.
**Requirement:** two security properties the core already claims are true of its own text: *"a granter holds at most
one live handshake token per remote identity"* (§4.2), and P-12, *losing state never widens what a peer honors*, against
A6 (§0's table, with §4.2b item 5 as the mechanism).
**Proposes:** one changed sentence in §4.2 (B1); a changed quiet period in §4.2b item 5 and a scope note in P-12's row
(B2), with one sentence added to §5.5 *Validity* saying what `S` bounds; one deleted sentence in §5.7 (B3); one row of
`ENTITY-CHANNEL-PLAIN` §5 (B4).
**Origin:** a formal model of each property at `0.8.3.39`. Each was found **violated** by a model checker with a holding
configuration and a negative control beside it. Both fixes were then re-run against DRAFT 1's text on two engines
(TLC, Apalache): B1 holds and is proved inductive; B2 as DRAFT 1 worded it fails at a second restart, and DRAFT 2's
constant is proved for any number of restarts. B3 and B4 were found reading the same text.
**Model:** `entity-core-formalization`. B1: `TokenReplace` — violated at `0.8.3.39`, holding and inductive under
§1's text (TLC, Apalache). B2: `Once`, `OnceApalache`, `OnceCeilingApalache` — `L + 3S` inductive for any number of
restarts; the ceiling ever declared holds and the last run's is violated; `(1 + ρ)` inductive and a fixed allowance
violated. B3, B4: none — text that already governs.
**Layer:** §4.2 *the authenticate exchange delivers …* · §4.2b item 5 · §1.12 P-12 · §5.5 *Validity* · §5.7 ·
`ENTITY-CHANNEL-PLAIN` §5.
**State:** B1 and B2 narrow what a peer honors and change no wire form. B3 deletes a sentence the section's own `[MUST]`
already overrides. B4 corrects a threat-table row.
**Rests on:** §4.2 (0.8.3.26, 0.8.3.34, 0.8.3.38) · §4.2b items 3–5 (0.8.3.27, 0.8.3.34) · §5.1 (issuance records and
markers) · §5.5 *Validity* (the one predicate, and `S`) · §0's adversaries (A2, A6) and P-11, P-12.

---

## §0 The verdict

| id | change | home | severity |
|---|---|---|---|
| **B1** | Recording a freshly minted handshake token revokes every unexpired, unrevoked handshake token **recorded** for that remote identity, not only one **previously delivered** | §4.2 | security: a withdrawal can miss a live token |
| **B2** | §4.2b item 5's second branch lasts `(1 + ρ)(L + 3S)`, with `L` the largest `once_max_ms` ever declared and `ρ` the most the measuring clock can gain, so that a wall clock within `S` of the reference time on both sides of every restart cannot re-admit a lost record; P-12's row states that bound, §5.5 says what `S` bounds, and a peer whose clock can be off further takes the first branch | §4.2b item 5 · P-12 · §5.5 | security: a `once` request can run twice |
| **B3** | Delete §5.7's *"Unknown fields in the `delegation_caveats` block follow standard open type rules …"* | §5.7 | text: contradicts the section's `[MUST]` |
| **B4** | PLAIN §5: an injected `connect` operation is no longer *harmless*. An injected `renew` makes a granter that mints fresh revoke the victim's live token | `ENTITY-CHANNEL-PLAIN` §5 | text: availability, understated |

## §1 B1 — the revoke is keyed on delivery, and the record comes first

§4.2 (0.8.3.38): *"When the authenticate exchange or `renew` delivers a freshly minted token to a remote identity to
which this granter previously delivered one that is unexpired and unrevoked, the granter revokes the previous token
(§5.1) when it records the new one. So a granter holds at most one live handshake token per remote identity."*

Three landed facts make the second sentence false:

1. The token *"is recorded before the response is sent"* (§4.2, 0.8.3.34).
2. *"Two peers MAY hold more than one session"* (§4.2).
3. The revoke names a token *previously delivered*.

**The trace:** session s2 mints and records T1, revoking the delivered T0. Before T1's response is sent, session s1
mints and records T2. T1 has not been delivered, so it is not revoked. Both responses are then delivered, and two live
handshake tokens exist for one remote identity. **Serializing the mints does not prevent it**, because the revoke is
keyed on delivery and delivery comes after the record.

**Why it is a security defect:** the remote identity controls when it opens sessions, so it can race two
`authenticate`s on purpose. A withdrawal that revokes the token the granter can name (§6.2 CAP-4, the session record's
`minted_capability`) then leaves the other one live until it expires. That is `-P`'s own failure, reopened.

**From first principles:** the invariant is stated about *live tokens*, and the granter can know only what it has
recorded. Keying the revoke on the record is the only reading under which the invariant follows from the rule.

### Proposed text (B1)

**§4.2, replace the sentence beginning *"When the authenticate exchange or `renew` delivers"* with:**

> When the granter records a freshly minted handshake token for a remote identity (at `authenticate` or `renew`), it
> revokes (§5.1), in the same step, every handshake token it has recorded for that identity that is unexpired and
> unrevoked. Whether an earlier token's response was delivered does not matter.

The sentence *"So a granter holds at most one live handshake token per remote identity"* stays, and is now true.

**What it costs:** under fresh minting, two concurrent sessions for one pair **can never both hold a live token at
once**. Each record revokes the other's token, so a session whose token was revoked renews, and that renew revokes the
other session's token in turn. This follows from the invariant. A granter that takes §4.2's reuse MAY (an unexpired, unrevoked token for the
same scope) avoids the churn. Concurrent sessions to one pair are already in that position for any delivered token
today.

## §2 B2 — item 5's quiet period is a duration, and expiry is judged on the wall clock

§4.2b item 5: the peer that lost its records *"refuses every `once` request `503 once_record_full` until the longest
lifetime it accepted before the restart, plus `S`, has passed since it started."* That is a **duration**: *"it needs no
persistence, only a clock"* rules out comparing against a wall time it did not keep. Expiry, by contrast, is judged on
the **wall clock** (§5.5's one predicate: expired at or past `expires_at + S`).

**The trace (L = longest lifetime, here 2; S = 1):** a request is admitted at wall 1 with `expires_at` 3, so its record
would stand until 4. The peer crashes and its wall clock comes back one tick low. The quiet period, L + S = 3 of
duration, ends at a wall reading of 3, while the lost record's `expires_at + S` is 4. The request is admitted again.

**What this contradicts:** P-12, whose row names *"the peer's own loss of state, and A6"* and cites §4.2b item 5 as the
mechanism. A6 is *"clocks that are skewed, stepped, or reset"*. The mechanism has zero margin against any backward
step.

**What a quiet period can and cannot do.** With no persistence, a quiet period covers only a **bounded** movement of
the wall clock across the restart. An unbounded reset cannot be covered without keeping something durable, which the
second branch exists to avoid. So the fix sizes the period for a stated bound and says so in P-12, and a peer whose
clock may move further takes the first branch (keep the records). This matches what §0 already disclaims: *Not
provided* includes correct lifetimes under a wrong clock.

### Proposed text (B2)

**§4.2b item 5, replace the second branch with:**

> … or the peer refuses every `once` request **`503 once_record_full`** for a quiet period after it starts. The
> period is the **largest `once_max_ms` it has ever declared, plus `3S`**, measured on a clock that does not step. That
> value is configuration the peer keeps across restarts, not a record. A clock that can run fast of the reference time
> (§5.5) by a fraction `ρ` ends that period early by `ρ(L + 3S)`, so a peer whose measuring clock can gain waits
> `(1 + ρ)(L + 3S)` on it; a clock that runs slow needs nothing, since it only lengthens the period. A record it could
> have lost has then expired at its wall clock, provided that clock is within `S` of the reference time on both sides
> of the restart. **A peer whose wall clock can be off by more than `S` across a restart MUST take the first branch.**

**P-12's row, the column of what it holds against:** *the peer's own loss of state, and A6 within `S` of the reference
time (§4.2b item 5)*.

**§5.5 *Validity*, after the sentence that defines `S`, add:**

> `S` bounds how far the verifier's clock may be from a single reference time, the same for every reading the bound
> applies to, including readings on either side of a restart. Two clocks that each meet it are within `2S` of each
> other.

**Why `3S`, and why each word (DRAFT 2).** The model gives a closed form: a lost record is never re-admitted exactly
when the quiet period is at least `L + S + d`, where `d` is how far the wall clock can be behind the reading at which
the record was admitted.

1. **`S` is one clock's error against the reference time**, the reading §5.5 already gives it (*"`now` the verifier's clock and
   `S` its skew"*). Up to `S` fast at admission and `S` slow after a restart is `d ≤ 2S`, however many restarts, so
   the period is `L + 3S`. `L + 2S` fails at a single restart under this reading.
2. **DRAFT 1's relative reading cannot be bounded.** *"Up to `S` lower than it went down"* is per restart. A crash
   inside the quiet period starts the period over, the steps add, and after `k` restarts the period needed is
   `L + (k+1)S`. No constant works. The model's trace needs exactly two restarts.
3. **`L` is the declared ceiling, never what was accepted.** The run that ended in a crash during the quiet period
   accepted nothing, so *"the longest lifetime it accepted before the restart"*, read literally, is `0`, and the same
   stacking returns through that term. A peer may change `once_max_ms` across a restart, so the term is the largest
   value it has declared, which is configuration it holds, not a record.
3a. **"Ever", not "before the restart" (DRAFT 3).** *"Declared before the restart"* read as *"in the run that ended"*
   fails with no clock error at all: a run admits under a ceiling of 2, restarts and declares 0, restarts again at
   once, and the period computed from 0 is 0, so the record is admitted twice (model `ConstInitLastRun`, length 4,
   `S = 0`). The largest value over every earlier run holds for any sequence of declarations and any number of
   restarts (`ConstInitSlow`, inductive). Strictly, only declarations whose records could still be live matter;
   *ever* covers them and is the simpler rule to keep.
4. **The clock that measures the period (DRAFT 3).** *"Does not step"* removes jumps but not rate. The period is a
   count on that clock. A clock that runs slow takes longer in reference time to reach it, so it is safe by any amount
   (`ConstInitSlow`). A clock up to a fraction `ρ` fast reaches it early by `ρ(L + 3S)`, and the proof needs
   `(1 + c) ≥ (1 + ρ)` for the allowance `c` the peer takes (`ConstInitFast` violated, `ConstInitOK` inductive). The
   shortfall grows with `L`, so no fixed allowance works (`ConstInitFixed` violated). **`ρ` is the peer's own bound
   and gets no wire form:** the period is internal to the peer, and what another peer observes is only a longer run
   of `503 once_record_full`.
5. **The reference time (DRAFT 3).** The proof uses `S` in two places: at admission the wall reading is at most `S`
   ahead of the reference, and after every restart at least `S` behind it. **The two bounds must be against the same
   reference.** It need not be UTC or anything a peer observes, but it must not change across the peer's restarts: a
   peer that re-anchors its clock to a different source after a crash meets the bound only if both sources are within
   `S` of a common reference. That is §5.5's added sentence, which is why B2 needs no term of its own.

## §3 B3 — §5.7 contradicts itself

§5.7, 0.8.3.26, `[MUST]`: *"an unknown key in it denies the link, **403 `capability_denied`**; a verifier cannot tell
whether an unknown key narrows"*, and the pseudocode agrees (*"unknown caveat denies (§2.10)"*). The section's last
paragraph still reads: *"Unknown fields in the `delegation_caveats` block follow standard open type rules (§2.10):
preserved on forwarding, not enforced by peers that do not understand them."*

**Delete that sentence.** The `[MUST]` and the pseudocode govern, so no reading changes. Restriction-bearing blocks
are the exception to open typing that §2.10 itself allows.

## §4 B4 — PLAIN's threat table understates an injected `renew`

`ENTITY-CHANNEL-PLAIN` §5: *"injected `connect` operations | harmless | unauthored and carrying no authority: an
injected `renew` delivers a grant naming its grantee, usable only with that grantee's key"*. Since 0.8.3.38 (B1's
paragraph), a granter that mints fresh at `renew` revokes the token it replaces. A party on the path of a `plain`
session can inject `renew` and revoke the victim's live token.

**Replace the row with:**

> | injected `connect` operations | **availability only** | they carry no authority, and an injected `renew`'s grant
> names its grantee and is usable only with that grantee's key. **At a granter that mints fresh, an injected `renew`
> revokes the victim's current token** (`ENTITY-CORE-PROTOCOL.md` §4.2), and the victim renews; a granter that reuses
> an unexpired token is not affected |

## §5 The checks this moves

| row | setup | asserts | mode |
|---|---|---|---|
| **B1-a** | one identity opens two sessions and runs `authenticate` on both concurrently, at a granter that mints fresh | after both responses, at most one of the two delivered tokens is honored; the other is `403 capability_revoked` | one peer, two sessions |
| **B1-b** (control) | the same, sequential | the earlier token is `403 capability_revoked` (as `-P` today) | one peer |
| **B2-a** | not drivable over the wire: needs the peer's clock and a crash | model rows: `L + 3S` holding for every `L`, `S`, `expires_at` and number of restarts; one tick short violated; `L + 2S` violated (one restart, absolute reading; two restarts, relative); today's `L + S` violated (the negative control) | formal model, then a restart probe where one exists |
| **B2-b** | the same, with `once_max_ms` lowered across a restart, and a measuring clock that runs fast | model rows: the ceiling taken as the largest ever declared holds (`ConstInitSlow`); the last run's ceiling violated (`ConstInitLastRun`); a fast clock with no rate term violated (`ConstInitFast`), with `(1 + ρ)` inductive (`ConstInitOK`); a fixed allowance violated (`ConstInitFixed`) | formal model |
| **B3**, **B4** | text | — | — |

## §6 Fold conditions, per item

- **B1:** the model's holding configuration re-run against §1's text; B1-a and B1-b driven at two implementations.
  Kernels that already key the revoke on the record pass with no change, and saying which do is the first ask.
- **B2:** the model re-run against §2's text, holding at the stated bound and violated past it. **Met for DRAFT 2's
  `3S` on two engines; DRAFT 1's `2S` failed.** DRAFT 3's ceiling (*ever*) and rate (`1 + ρ`) are the model's own
  answers (`OnceCeilingApalache`), and the words are re-checked by the model's authors before the fold, since the words
  are ours and the constants are theirs. The kernel that offers `once` builds both terms.
- **B3, B4:** none beyond review. Each is wording against text that already governs.

## §7 Open, for the build

1. ~~**B2's constant**~~ — settled at `3S` (§2). ~~**The drift of the clock that measures the period**~~ — settled
   in DRAFT 3 as a rate, `(1 + ρ)` (§2 item 4).
1a. ~~**A new term in B2's text: *true time***~~ — settled in DRAFT 3: §5.5 says what `S` bounds, and B2 cites it
   (§2 item 5).
2. **Does B1 reach the record index?** EXTENSION-NETWORK §6.6's `minted_capability` names one token. Under B1 it names
   the only live one, which is what that section already says. Confirm no implementation keeps a second index that
   disagrees.
3. **Is any kernel reachable today?** Whether each keys its revoke on the record or on the delivery is unread. The
   known unserialized mint at one kernel is a different shape (two mints racing the same prior) and is not settled by
   this item alone.

## §8 Folded — 2026-11-29

**B1, B3 and B4 fold at `ENTITY-CORE-PROTOCOL` 0.8.3.41**, with `ENTITY-NATIVE-TYPE-SYSTEM` 4.13 and
`ENTITY-CHANNEL-PLAIN` 1.3. B2 stays withdrawn (DRAFT 4).

**B1's conditions (§6), as met:**

- **The model:** `TokenReplace` holds under §1's text and is inductive on a second engine (`TokenReplaceRecorded`,
  `TokenReplaceB1Three`; Apalache `ConstInitOK`), with the pre-B1 configuration violated beside it. The folded
  sentence is §1's proposed text word for word, so nothing the model read has moved.
- **Two implementations:** B1-a, four rounds of six concurrent `authenticate`s at a granter that mints fresh, passed
  at two reference implementations, with B1-b beside it. At one of them it failed with the change removed, which is
  the negative control. It failed at the third, which then built the change. §7 item 2 is answered: no implementation keeps a second
  index of what was minted for a remote.
- **What decided it in source:** every implementation already read the record. What failed was an unserialized span
  from reading the record to writing the new one. "In the same step" is that span, so the folded text names the
  property the build needed.

**Homes the table did not list, found folding** (searched by subject: *previously delivered*, *live handshake token*,
`delegation_caveats` with *open type*, *preserved*, *injected `renew`*):

| home | what it says now |
|---|---|
| `ENTITY-NATIVE-TYPE-SYSTEM` §9.10, after the `delegation_caveats` field table | it said unknown fields are *"preserved, not rejected"*, which is B3's contradiction in a second document. It now says the block is restriction-bearing and an unknown field denies the link (B3, by subject) |
| `EXTENSION-NETWORK` §6.6 `minted_capability` (`entity-system-architecture`) | unchanged. It says a fresh mint revokes the token it replaces, so the field names every live handshake token. That is true under B1 and is now a consequence of the rule, not only of the delivered case |


## Cell disclosure

**Read from:** `entity-core-keystone` `74528a9f` `2026-11-29` — `tools/scope-cell-table.py` (unchanged since `8260b88f`).

**No cell:** the table's functions are `check_permission` / `check_grant_covers`, `check_path_permission` and
`scope_subset` (chain attenuation, §6.2 mint). B1 changes which recorded tokens a mint revokes. That is an input to
root trust (§5.1, §5.5), not to any scope relation, and no scope function reads a revocation marker. B3 deletes a
sentence the `[MUST]` already overrode, so no function's answer moves. B4 changes a threat-table row.
