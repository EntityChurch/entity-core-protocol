# PROPOSAL — post-0.8.3.37 -A: at the sender, a chain check that reads the clock is the target's

**Status:** IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.39 (2026-11-27; §6), as DRAFT 1 with Amendment 1.
Was: DRAFT 1 with Amendment 1 — 2026-11-26, for build; it folded when the four §4 rows passed over the wire at two
seats, each driven with the seat under test as the sender.
**Tier:** core.
**Proposes:** edits to `ENTITY-CORE-PROTOCOL` §1.4 and §5.7.
**Requirement:** on an outbound sub-dispatch, a sender verifying a credential the target minted keeps every chain check
whose answer is fixed by the credential's bytes, and leaves to the target every check whose answer depends on a clock.
**Origin:** `PROPOSAL-POST-0.8.3.33-I-THE-SENDER-CHECKS-THAT-THE-TARGET-MINTED-A-PRESENTED-CREDENTIAL-AND-THE-TARGET-DECIDES-WHAT-IT-COVERS`
§7 (2026-11-19, from review finding F283), moved out of it at its fold (its §8). Corrected here (§2).
**Layer:** §1.4 (*The presented credential MUST be verified*), §5.7 (*A delegate cannot choose its own lifetime*).
**State:** removes refusals at the sender. Adds none anywhere.
**Rests on:** §1.4 as landed at 0.8.3.37 (the sender MUST NOT refuse a target-minted credential on its dimensions,
expiry or revocation) · §5.5 chain verification and §5.10 Layer 1's evaluation timestamp `t` · §5.6
`is_attenuated` · §5.7 `check_delegation_caveats`.
**Term:** none new.

> **Amendment 1 (2026-11-26), read before building the rows.** The rule (§0, §3) is unchanged. This amendment answers
> §5 item 1, names the carrier two of §4's rows need, and restates the fold condition.
>
> 1. **A-b and A-d are driven with a chain of two links, over the wire `[for the fold]`.** Each is a rule about a
>    *delegated* link: §5.7's clamp and `max_delegation_ttl` read nothing on a root. A root cannot drive them, and the
>    validity predicate (§5.5) already drives a forward-dated root under A-a. **The carrier is `reentry_ancestors`**
>    (`GUIDE-CONFORMANCE` §7a.1, the `dispatch-outbound` test handler's params): the leaf's parent links, in-band,
>    with one granter and one signature per link. A seat's test handler accepts it as part of building this proposal.
> 2. **§5 item 1 is answered: no row needs the two clocks driven apart.** The row has to tell a sender that reads its
>    clock from one that does not; which half of §5.7 it reads does not matter. Date A-b's link `created_at = C`,
>    later than `now + S`, and set its `expires_at = E` so that `E - C` fits under the parent's `max_delegation_ttl`
>    and `E - (now + S)` does not. A sender that kept the `created_at` bound refuses it. A sender that kept only the
>    clamp measures `E - min(C, now + S) = E - (now + S)`, which exceeds the cap, and refuses it too. A sender built to
>    A2 measures `E - C` and sends. The target refuses `403 capability_not_yet_valid` in every case, so the row asserts
>    *where* the refusal came from, as §4 says. A-d, the control, has `E - C` over the cap, and every reading refuses
>    it at the sender.
> 3. **§5 item 2 stands as written.** An extension that decides not to present a credential is choosing, not refusing
>    (§1.4), and this proposal does not reach it.
> 4. **Fold condition, restated:** A-a, A-b, A-c and A-d pass over the wire at two seats, each the sender. In-process
>    rows at a seat are evidence that the seat built it, and they are not the fold's evidence.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **A1** | **At the sender, the chain checks that compare the credential's signed values with each other are kept `[MUST]`:** signatures, linkage, attenuation, depth, a child's `expires_at` against its parent's, and `max_delegation_ttl` measured from the child's own `created_at` | §1.4 |
| **A2** | **At the sender, no chain check that reads the sender's clock refuses `[MUST NOT]`:** `expires_at` or `not_before` against now, a `created_at` later than `now + S`, and the `now + S` bound in `child_ttl`. They are the target's, on arrival | §1.4, and a pointer in §5.7 |

## §1 The question

0.8.3.37's §1.4 says the chain verifies (§5.5) and that the sender MUST NOT refuse on the credential's expiry or
revocation. §5.5's chain verification includes more checks that read a clock than expiry, and the text does not say
which of them the sender keeps. Five generated peers read it four ways (F283). The three reference implementations
agree on `not_before` and expiry, which they drop. One of them refuses a link whose `created_at` is later than `now + S`
at the sender. All three keep `max_delegation_ttl`, measured as §5.7 measures it, from `min(created_at, now + S)`.

The target refuses on arrival in every reading, so no wire outcome differs today **except where the two clocks differ.**
That is the case -I was written for: a sender whose own reading of an input only the target can judge refuses a request
the target would accept.

## §2 The line, and the correction to -I §7

-I §7 drew the line: **a check the sender keeps compares signed values with each other; a check it drops reads the
sender's clock.** The first has one answer everywhere, because it reads only the bytes. The second has the target's
answer at the target, against the clock that counts.

**-I §7's table put `max_delegation_ttl` on the wrong side of its own line.** §5.7 computes
`child_ttl = child.expires_at - min(child.created_at, now + S)`. For a link dated no later than `now + S` that is
`expires_at - created_at`, the bytes. For a link dated later, it is `expires_at - (now + S)`, which reads the clock.
The clamp has a purpose: without it, a delegate could date `created_at` forward and fit a long remaining life under a
short cap (§5.7, *a delegate cannot choose its own lifetime*). **At the target that purpose holds, and the target applies
it.** At the sender it adds a second clock, and a sender whose clock runs behind the target's refuses a link the target
accepts.

So the sender measures `max_delegation_ttl` from the link's own `created_at`, unclamped. A forward-dated link passes the
sender's check and is refused at the target: by `capability_not_yet_valid` when it is dated past the target's `now + S`,
and by the clamped `child_ttl` otherwise. Nothing the target accepts was refused, and nothing it refuses is accepted.

| check (§5.5–§5.7) | reads | at the sender |
|---|---|---|
| signatures, linkage, the grantee resolves, depth (§4.10 (b)) | the bytes | **kept** |
| attenuation, `grant_subset` (§5.6) | the bytes | **kept** |
| a child's `expires_at` no later than its parent's | the bytes | **kept** |
| `max_delegation_ttl`: `expires_at - created_at` of the link | the bytes | **kept** |
| `max_delegation_ttl`: the `now + S` bound on `created_at` | the sender's clock | **dropped: the target's** |
| `expires_at` against now, `not_before` against now, a `created_at` later than now plus `S` | the sender's clock | **dropped: the target's** |

**Security.** Dropping a check at the sender widens what leaves the sender, never what any peer accepts. The cost is -I
§4's, already ruled: a request the target will refuse now reaches a peer that minted this peer a credential, bounded by
the handler's grant on Dimensions 1–3.

## §3 Proposed text

**§1.4, *The presented credential MUST be verified*, after *"…its expiry, or its revocation"*,** add:

> Of the chain's checks (§5.5–§5.7), the sender keeps those whose answer the credential's bytes fix: signatures,
> linkage, attenuation, depth, a link's `expires_at` against its parent's, and `max_delegation_ttl` measured as the
> link's `expires_at` less its own `created_at`. **It MUST NOT refuse on a check that reads its own clock** `[MUST]`:
> `expires_at` or `not_before` against now, a `created_at` later than `now + S`, or the `now + S` bound on `child_ttl`.
> Those are the target's, on arrival, against the clock that counts.

**§5.7, *A delegate cannot choose its own lifetime*,** append:

> At a sender presenting a credential the target minted (§1.4), the halves of this rule that read the clock are the
> target's.

## §4 The checks this moves

Each row drives a credential the target minted for the sender, with the seat under test as the sender, and asserts
where the refusal came from.

| row | setup | today | after |
|---|---|---|---|
| **A-a** | the leaf's `not_before` is in the future | refused at the sender at a seat that reads `not_before` there; sent elsewhere | **sent; refused at the target**, `403 capability_not_yet_valid` |
| **A-b** | a delegated link's `created_at` is later than `now + S` | refused at the sender at one reference seat | **sent; refused at the target**, `403 capability_not_yet_valid` |
| **A-c** (control) | a link whose `expires_at` is later than its parent's | refused at the sender | **unchanged** |
| **A-d** (control) | a link whose `expires_at - created_at` exceeds the parent's `max_delegation_ttl` | refused at the sender | **unchanged** |

A-a and A-b each need their control beside them, a credential differing only in the field under test that the target
accepts. Without it, a target that refuses everything makes a sender that refused look like one that sent.

## §5 Open, for the attack

1. **A-b and the `now + S` bound cannot be told apart at the wire** when both clocks agree. Is a row driving two clocks
   apart needed, or does A-b, with the reasoning in §2, suffice?
2. Does any extension's own sender-side check read a presented credential's clock (as `EXTENSION-SUBSCRIPTION` §4.7
   does, for a deliver token it decides not to use)? An extension deciding not to present is *choosing*, not refusing
   (§1.4), and is not reached by this proposal.

## §6 Folded — 2026-11-27

**Validated.** A-a, A-b, A-c and A-d pass over the wire at all three reference implementations, each the sender, on
one gate run, pass 1 `check_set_digest`
`sha256:956b57177bbcf21fd3eac31d1bdf2f486693160b063d2225dea41ba52e4adbb7` over 1886 checks, 0 F in every column.
A-b and A-d are driven with a two-link chain in `reentry_ancestors`, as Amendment 1 says, each beside a control that
differs only in the delegated link's dates. **One instrument measured all three**, so the three results agree under one reading,
not independently. A second reading of A-b's dating against Amendment 1, by the conformance anchor, is asked separately
and is not the fold's condition.

**Homes, searched by subject** (*sender*, *presented credential*, *refuse*, *`max_delegation_ttl`*, *`now + S`*, *0.8.3.37*)
across this corpus's `specs/` and `entity-system-architecture`'s `specs/` and `guides/`:

| home | what the text now says |
|---|---|
| §1.4 *The presented credential MUST be verified* | §3's sentence: the sender keeps the checks the bytes fix and MUST NOT refuse on one that reads its clock |
| §5.7 `check_delegation_caveats` (pseudocode) | a comment: at such a sender `child_ttl` is `expires_at - created_at` |
| §5.7 *A delegate cannot choose its own lifetime* | §3's appended sentence |
| §6 *Capability validity* | the sender's exception names the clock-reading chain checks too |
| §9.1 *Outbound sub-dispatch authorization* | restates §1.4 in the same commit, as the row itself requires, with §4's rows |

**Read, and unchanged:** `GUIDE-CONFORMANCE` §7a.1 (`reentry_ancestors`) already carries Amendment 1's carrier.
`EXTENSION-SUBSCRIPTION` §4.7's sender-side reading of a deliver token is a choice not to present, which §1.4 leaves
alone (§5 item 2).

## Cell disclosure

**Read from:** `entity-core-keystone` `f0d9f969` `2026-11-27` — `tools/scope-cell-table.py` (last changed `22ada834`).

**No cell:** the table's layers are `check_permission`, `check_path_permission` and `scope_subset` at chain
attenuation and at a mint. This fold moves the validity predicate's clock reads and `check_delegation_caveats`'s
`now + S` bound off the sender; neither is a scope relation, and attenuation (L3) is kept at the sender unchanged.
