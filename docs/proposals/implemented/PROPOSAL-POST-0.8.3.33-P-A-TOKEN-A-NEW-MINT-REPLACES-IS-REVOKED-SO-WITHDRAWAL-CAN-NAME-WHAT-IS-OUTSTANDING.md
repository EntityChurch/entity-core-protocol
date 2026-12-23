# PROPOSAL — post-0.8.3.33 -P: a token a new mint replaces is revoked, so withdrawal can name what is outstanding

**Status:** **Superseded in part, 2026-12-08:** §4's rule (a token a fresh mint replaces is revoked) is withdrawn by `PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY`, folded at `ENTITY-CORE-PROTOCOL` 0.8.4.10. IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.38 (2026-11-25; §7), as DRAFT 2. Was: DRAFT 2 —
2026-11-24, for build; it folded when two implementations had built it and a check drove the rows in §5 at them.
**Draft 2:** §5's refusal code is core's code for a revoked capability, `capability_revoked`, not
`capability_denied` (DRAFT 1's error); and §4's rule is stated for both ends of a handshake, since the dialing end
delivers a token too.
**Tier:** core.
**Proposes:** one sentence in §4.2 (*the authenticate exchange delivers*) and one in §6.2 CAP-4, so that a granter
holds **at most one** live handshake token per remote identity, and CAP-4's *"name the capability delivered to a given
remote identity"* names every token outstanding.
**Requirement:** a peer operator who follows CAP-4's withdrawal (the policy write plus `revoke` of outstanding tokens)
ends every handshake token the remote holds.
**Rests on:** §4.2 (the reuse conditions) · §4.4 (a handshake token carries the policy entry's `ttl_ms`, and none
without it) · §5.1 (markers are the only revocation authority; a renewal never implies revocation) · §6.2 CAP-4.
**State:** no new type, field, status code or wire shape. One MUST added; CAP-4's naming obligation made reachable.
**Term:** none new.

---

## §1 The defect

§4.2 lets a granter return a previously minted token only if it is unexpired, unrevoked, grants the same scope and
was minted under the session's active format. When any condition fails, the granter mints a fresh token. **Nothing
says what becomes of the one it replaces**, and §5.1 says a renewal never implies revocation, so it stays live. A
handshake token has no `expires_at` unless the policy entry sets `ttl_ms` (§4.4), so the replaced token is live
**indefinitely**.

CAP-4 rests withdrawal on naming: *"an implementation MUST be able to name the capability delivered to a given remote
identity"*, and *"a complete withdrawal is the policy write plus `revoke` of outstanding tokens"*. The first sentence
names one capability; the second revokes several. **The mint rules produce several and the naming rule names one.**
An implementation that records the delivered token in one slot per remote, overwritten on each fresh mint, satisfies
the first sentence literally and loses the replaced token.

**The failure, under the landed text:**

1. Remote R authenticates and receives T1 under a wide policy entry with no `ttl_ms`.
2. The peer operator narrows R's entry. R reconnects; *same scope* fails, so the granter mints T2, narrow, and records it.
3. The peer operator withdraws R as CAP-4 says: names the token delivered to R (T2), revokes it, empties the entry.
4. R presents T1 on a new session. It is unexpired, unrevoked and signed by the granter, and it is admitted with the
   wide scope.

The same replacement happens when a token passes half its lifetime, and, under §4.5a item 5, on a reconnect at another
active format. Only the policy-change case carries wider authority than the token that replaced it, but every case
leaves a token that the withdrawal procedure cannot find without scanning every issuance record.

## §2 From first principles

A handshake token is the instance of one policy entry for one remote (CAP-4: *"policy is the authority and a token is
its instance"*). When the granter mints a new instance, the old one carries either the same authority (nothing is lost
by ending it) or authority the policy no longer grants (it must end). **In neither case does the granter have a reason
to keep it live**, and keeping it live is what makes the naming obligation unsatisfiable. Revoking it at the moment of
replacement is the one point where the granter knows both hashes without a search.

## §3 The alternatives

| alternative | cost | verdict |
|---|---|---|
| **CAP-4 names every token delivered to the remote**, and the implementation keeps a list | an index by grantee over issuance records; the peer operator still revokes each, and a token outstanding for no reason stays outstanding | refused as the rule; it is the consequence of §4 for free |
| **Require `ttl_ms` on every entry** | removes non-expiring tokens; leaves a window of `ttl_ms` in which the withdrawn remote is admitted | refused: it bounds the failure, does not remove it. CAP-4's *SHOULD set `ttl_ms`* stands |
| **Revoke the replaced token at replacement** (§4) | one marker per replacement | **adopted** |

## §4 Proposed text

**§4.2, after *"A granter MAY return a previously minted token only if …"*.** Add:

> **A token a fresh mint replaces is revoked `[MUST]`.** When the authenticate exchange or `connect:renew` delivers a
> freshly minted token to a remote identity to which this granter previously delivered one that is unexpired and
> unrevoked, the granter revokes the previous token (§5.1) when it records the new one. So a granter holds at most one
> live handshake token per remote identity. This holds at both ends of a handshake: a token the dialing peer delivers to the peer it
> dials is a handshake token that peer holds.

**§6.2 CAP-4, after *"an implementation MUST be able to name the capability delivered to a given remote identity"*.**
Add: *"By §4.2 there is at most one live; an implementation that delivered others revokes them as it replaces them."*

**Interaction with -O.** Under the landed §4.5a item 5 a reconnect at another active format re-mints, and with this
rule revokes the token another live session to the same remote may be using; that session's next request is refused
and it re-authenticates. It fails closed. `PROPOSAL-POST-0.8.3.33-O-…` withdraws the format re-mint, after which only a
scope change or a half-life renewal replaces a token.

## §5 Conformance — requirements a check set must meet

- **A replaced token is refused.** Authenticate as R and keep T1; change R's policy entry; reconnect and receive T2;
  present T1 on a fresh session. It is refused `403 capability_revoked` (§5.1, and §5.2's order: the revocation
  step). Control: T2 is accepted.
- **The dialing end too.** Where the dialing peer delivers a token of its own to the peer it dials, the same row run
  in that direction: dial twice under a changed policy, present the first token, `403 capability_revoked`.
- **A half-life renewal revokes what it replaces**, where the implementation renews before expiry.

## §6 Review — the seven questions

1. **Rules added and removed.** One MUST added (§4.2). CAP-4 gains one sentence, informative in force: it states what
   §4.2 now guarantees.
2. **Remove-one.** Without the §4.2 MUST, CAP-4's withdrawal misses every replaced token (§1).
3. **Derivation.** No new mechanism: §5.1's markers, at the point §4.2 already chooses to mint.
4. **Defect first.** §1's sequence, under the landed text, at every implementation that records one token per remote.
5. **The ledger.** MUSTs +1. Nothing removed.
6. **Reduction verdict.** Searched §4.2, §4.4, §5.1, §6.2 CAP-3 and CAP-4, and §4.5a item 5 for every statement of
   what happens to a delivered token; none says what becomes of a replaced one.
7. **Band and regime.** Band A, authority invariants: what a withdrawal ends.

## §7 Folded — 2026-11-25

**Validated.** All three reference implementations revoke the replaced token on every path that mints a handshake
token, read in source on 2026-11-25: go `484f1619` (`RevokeReplacedHandshakeToken`, `core/protocol/connect.go`, called
at the authenticate and renew mint and from `handshakeGrantFor`, `core/peer/reciprocal_grant.go`, the dialing end);
rust `ef620b9a` (`mint_or_reuse_handshake_token`, `core/peer/src/connection.rs`, which the dialer's reciprocal mint also
goes through, with a unit test of the dialing end in `core/peer/src/lib.rs`); py `5c1f580`
(`_revoke_replaced_handshake_token`, `entity_core/peer/peer.py`, at the accepting mint, the dialer's reciprocal mint
and `connect:renew`).

| §5 row | driven how | where |
|---|---|---|
| a replaced token is refused (`handshake_token_replaced_by_scope_change_is_revoked`) | one cross-implementation row, control the replacing token | **green at all three** |
| a half-life renewal revokes what it replaces (`handshake_token_replaced_at_half_life_is_revoked`), by `renew` and by a fresh `authenticate` | the same instrument | **green at all three** |
| the dialing end (`handshake_token_the_dialer_replaced_is_revoked`) | the same instrument, the target dialing a harness peer twice with the entry narrowed between | **green at one; inconclusive at two** |

The run: one gate in one implementation's tree, both formats, `check_set_digest`
`sha256:5f8abbbd4a821badce3ea81038ab54696aa54ffe6b953dd9db1d234ed35b3528` over 1875 checks, 0 F at all six columns.
With the revocation disabled at the seat that built the rows, all three rows fail; restored, they pass.

**What is and is not driven across implementations.** The dialing-end row is driven at one implementation only. It
reads the token a serving dialer delivers in `authenticate` (§4.4, *Both ends grant by one rule*), and the other two
deliver none there. They deliver the dialer's grant after the handshake, as `EXTENSION-SIGNALING` §6.5 (b) still says,
so the row has nothing to present and reports inconclusive, never pass. Both revoke on replacement at that mint, read
in source, and one has a unit test of it. **So the dialing end is built at three and driven at one.** It is one rule,
stated for both ends, at one mint site per implementation; the fold is taken on that, and the record says so. Sending
`grant` at `authenticate` is 0.8.3.26's obligation, not this proposal's, and is owed by the two seats separately. When
they send it, the row drives them with no change.

**Homes the draft did not list, found folding (searched by subject: *revok*, *renewal*, *replac*, *previously minted*,
*minted_capability*, across this corpus's `specs/` and `entity-system-architecture`'s `specs/` and `guides/`):**

| home | what the text now says | why |
|---|---|---|
| §5.1 *Revocation model*, the list of operations that revoke | a handshake mint that replaces a token is in it | the list enumerates every operation that writes a marker |
| §5.1, *"A renewal never implies revocation"* | kept, with the replaced token's marker named as §4.2's | read alone, the sentence says a replaced token stays live |
| §9.1 *Revocation at every link* | restates both | the row restated the sentence |
| `EXTENSION-NETWORK` §6.6 `minted_capability` (1.21) | the field names every live handshake token, because the replaced one is revoked | it restates §4.2's reuse rule, and is the one-slot record §1 describes |

**Read, and unchanged.** §4.5a item 5's re-mint at another format now revokes too. That fails closed, as §4 says, and
`PROPOSAL-POST-0.8.3.33-O-…` withdraws that re-mint. §5.1's issuance records: a revoked handshake token's record may be
dropped as before. `EXTENSION-SIGNALING` §6.5 (b): its reciprocal grant is the same assembled grant, minted by the same
rule, and is covered by §4's *both ends*; its delivery after the handshake is the open item above, and the extension
proposal that moves it onto `authenticate` is not this one.

## Cell disclosure

**Read from:** `entity-core-keystone` `95a7f7da` `2026-11-23` — `tools/scope-cell-table.py`.

**No cell:** the table's functions are `check_permission`, `check_path_permission` and `scope_subset`, the scope
relations. This fold changes what a mint revokes, which no scope relation reads; a revoked token is refused at §5.2's
revocation step, before any of them.
