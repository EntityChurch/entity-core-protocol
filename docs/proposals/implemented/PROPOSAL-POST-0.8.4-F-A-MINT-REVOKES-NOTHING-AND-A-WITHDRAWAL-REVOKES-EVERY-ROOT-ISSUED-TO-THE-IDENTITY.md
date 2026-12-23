# PROPOSAL — post-0.8.4 -F: a mint revokes nothing, and a withdrawal revokes every root issued to the identity

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.10 (2026-12-08; §16), as DRAFT 1 with Amendments 1–6**, with `ENTITY-CHANNEL-PLAIN` 1.7. Was: DRAFT 1 — 2026-12-07. **For build.** Behaviour. It folds when two implementations have built it and the rows
of §6 are driven at them. **Amendment 1 — 2026-12-07 (§10): §6.8 item 5's record re-read is struck (F6), F3 also names
the roots stored authority rests on, and §6 gains F-7 and F-8.** **Amendment 2 — 2026-12-07 (§11): a withdrawal states its scope against
a delegated link, `minted_under` is judged at every link, and F3's naming reads no reader's verdict; F-9, F-10.**
**Amendment 3 — 2026-12-07 (§12): F3's naming reads no clock either, it reads every stored entry carrying
`minted_under` wherever it is stored, a policy entry that does not decode is dead, and a null caller capability at
`revoke` is no authority; F-11, F-12.** **Amendment 4 — 2026-12-07 (§13): a peer does not drop a marker while anything it ends is held, which F10 rests on; F-13.**
**Amendment 5 — 2026-12-07 (§14): F3's naming reads the authority this peer stores and, meeting an entry it cannot judge, names what it can and reports itself incomplete; a policy entry bound and not held is dead; a `ttl_ms` that does not decode is absent; a `register` mints under the authority its access runs under, never a null read as the peer's own; F-14 to F-17.**
**Amendment 6 — 2026-12-08 (§15): a withdrawal is complete after a naming that reports itself complete (F18); the naming reads the authority a reader honors without its root's record; an entity at an authority home that is not a map does not decode; F-13 expects `capability_revoked`; `unregister` revokes nothing; F-14 (c), (d).**
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** edits to `ENTITY-CORE-PROTOCOL` §4.0, §4.2, §5.1, §6.2 *Withdrawal reaches live connections* and §6.8 *Dispatch-time grant validation* item 5 (Amendment 1), §6.2 `register` (Amendment 5), §6.2 `unregister` (Amendment 6), and to `ENTITY-CHANNEL-PLAIN` §5: a mint revokes nothing, and a withdrawal names every root issued to an identity.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.9` (§4.0, §4.2, §5.1, §6.2 *Withdrawal reaches live connections*, §6.8 item 5) ·
`ENTITY-CHANNEL-PLAIN` §5. **With it:** `EXTENSION-NETWORK` §6.6 (`entity-system-architecture`
`PROPOSAL-EXTENSION-NETWORK-MINTED-CAPABILITY-NAMES-THE-LATEST-HANDSHAKE-TOKEN-AND-A-WITHDRAWAL-READS-THE-ISSUANCE-RECORDS`),
which folds with this one.
**Withdraws:** the rule `PROPOSAL-POST-0.8.3.33-P-A-TOKEN-A-NEW-MINT-REPLACES-IS-REVOKED-SO-WITHDRAWAL-CAN-NAME-WHAT-IS-OUTSTANDING`
§4 folded at `0.8.3.38`, as `PROPOSAL-POST-0.8.3.39-B-ONE-LIVE-HANDSHAKE-TOKEN-IS-KEYED-ON-THE-RECORD-AND-ONCE-SURVIVES-A-CLOCK-THAT-STEPS-BACK`
B1 re-keyed it at `0.8.3.41`, and the sentence B4 added to `ENTITY-CHANNEL-PLAIN` §5. **With it,**
`PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND` E1 and its
Amendment 1 are withdrawn (`-E` Amendment 2). Neither was folded.
**Requirement:** a withdrawal ends every token the granter's policy delivered to an identity · **a `connect` operation
has no effect beyond its own session** (§4.0), on every binding, with no channel read and no signature on `renew`.
**Rests on:** §4.0 (the two invariants that keep the channel-read list closed: no core value is a bearer secret; a
`connect` operation has no effect beyond its own session) · §4.4 (the handshake and `request` are two trigger points of
one policy source; a handshake token carries its entry's `ttl_ms`; *Both ends grant by one rule*) · §5.1 (markers are
the only revocation authority; every root is recorded at issuance and names its grantee; a record MAY be dropped; a
revoked link revokes every chain through it) · §6.2 *Evaluation contract for `request`* (a root mint, recorded) ·
§6.2 *Mints at a caller's request* rule 3 (`minted_under`) · §6.2 *Withdrawal reaches live connections* · §4.10(h).
**State:** no new type, field, status code or wire shape. One `[MUST]` removed (§4.2's replace-revoke) with its three
restatements. One `[MUST]` added in its place (a mint revokes nothing and drops no record). CAP-4's naming `[MUST]`
widened from *the* delivered token to every root issued to the identity.
**Model:** `entity-core-formalization`'s `Withdrawal`, through Amendment 4: §8's property holds at two and three roots,
with two mints in flight and on a clock that steps back, given §13's marker rule. Its `TokenReplace` models the property
this withdraws.
**Term:** none new. *Handshake token* stays descriptive: a root the granter mints at `authenticate` or `renew`.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **F1** | **A mint revokes nothing.** §4.2's replace-revoke is struck. A fresh mint leaves every earlier token of the identity live, and drops no record because it minted | §4.2 | a granter stops revoking at `authenticate`, `renew` and the dialer's grant | **behaviour** |
| **F2** | §5.1's list of operations that revoke loses the handshake mint; *"A renewal never implies revocation"* says so without an exception | §5.1 | nothing beyond F1 | correction |
| **F3** | **Withdrawal names every root issued to the identity**, the handshake's, `renew`'s and `request`'s alike, through the issuance records | §6.2 *Withdrawal* | a granter can name every root for an identity, not one slot | **behaviour** |
| **F4** | §4.0's second invariant says what it covers, so it can be checked against the text | §4.0 | nothing | correction |
| **F5** | `plain`'s threat row: an injected `renew` revokes nothing | `ENTITY-CHANNEL-PLAIN` §5 | nothing | correction |

**And, withdrawn with it:** `-E` E1 and Amendment 1. `renew` stays what `0.8.4.9` says: no `author`, no `capability`,
no proof, empty params, served on every binding, and a granter MAY return a token it already delivered (§4.2).

---

## §1 The defect

`0.8.3.38` added to §4.2: *"A token a fresh mint replaces is revoked `[MUST]`. … So a granter holds at most one live
handshake token per remote identity."* It was added so that CAP-4's withdrawal could name everything outstanding. It
does not do that, and what it does instead reaches past its own session.

**It does not make withdrawal one token.** `request` mints a **root** for the remote (`parent: null`, §6.2 *Evaluation
contract*), as many as policy allows, each recorded (§5.1) and independent of the handshake token. CAP-4 already says
*"a complete withdrawal is the policy write plus `revoke` of outstanding tokens"*, and *"a token `request` mints is
recorded … `revoke` ends it."* The rule caps one of two kinds of root a remote holds. A withdrawal still has to find the
other kind, and CAP-4 gives it no way to.

**What it does, under the landed text:**

| # | consequence | by |
|---|---|---|
| C1 | **A `connect` operation reaches every session.** `renew` mints, so it revokes the identity's token wherever that token is in use. §4.0's *"a `connect` operation has no effect beyond its own session"* is false. On a binding without integrity a party on the path can write the `renew`, and §4.0 says a change that breaks the invariant adds a place where the core reads the binding. `0.8.3.38` added none and said nothing | §4.0, §4.2, §4.2a |
| C2 | **Everything built under the old token ends at every re-mint.** A child it delegated ends with it (§5.1: a marker on any link). What the remote `register`ed or `configure`d is recorded as `minted_under` it, and *"revoking the caller's token revokes what it minted"* (§6.2 rule 3). A policy entry whose `minted_under` is revoked *"still matches and grants nothing"*: it suppresses `default`. **So a remote administrator who reconnects turns the entries they configured into withdrawals** | §5.1, §6.2 rule 3, §6.2 `configure` |
| C3 | **A second connection ends the first.** The second `authenticate` revokes the token the first session uses | §4.2, *Two peers MAY hold more than one session* |
| C4 | **Narrowing still needs `revoke`.** A narrowed entry reaches the old wide token only when the remote chooses to reconnect. A remote that stays connected keeps it until its `ttl_ms`, or indefinitely without one | §6.2 *Withdrawal* (*"does not alter a capability already delivered"*) |

**The patches that followed each fix the previous one's side effect.** `0.8.3.41` (`-39-B` B1) re-keyed the revoke on
the record, because two sessions could each leave a live token. B4 recorded C1 in `plain`'s threat table. A refusal of
`renew` on a binding that is not secure was landed and withdrawn, because it made the core read the channel. `-E` E1
then signed `renew` (a session proof, `role: "renew"`, `replaces`, a last-delivered record, `ZERO_HASH`), and its
Amendment 1 added three rulings so that `replaces` stayed decidable. **Every part of E1 exists to contain C1.** C2, C3
and C4 stand under all of them.

## §2 From first principles

- **A root is a root.** The handshake and `request` are two trigger points of one policy source (§4.4, *the
  two-trigger-point story*). Nothing else in the core distinguishes a root by the operation that minted it, and only
  this rule gives one of them a cardinality.
- **Revocation is an act, never a side effect.** Markers are the only revocation authority (§5.1), and a renewal never
  implies revocation (§5.1). The rule was the one place a mint wrote a marker.
- **Policy is the authority; a token is its instance** (§6.2 *Withdrawal*). An earlier instance for the same grantee
  grants what policy granted when it was minted. Whether that authority should end is a decision about the identity, and
  the place that decision is made is the withdrawal or the narrowing, not the next mint. `-P` §2 argued that the granter
  has no reason to keep the old token live. **It has no reason of its own to end it either**, and ending it at the mint
  hands that decision to whoever causes the mint: the remote, or on `plain` anyone on the path.
- **Then the session layer needs nothing.** With no revocation at the mint, a `connect` operation mints only what the
  session's peer obtains by authenticating, bound to that peer's key (§4.0: *no core value is a bearer secret*). A party
  that writes one takes nothing from anyone and gives nobody anything. §4.0's invariant holds by construction, with no
  proof on `renew` and no read of the channel.

## §3 The alternatives

| | change | what remains | verdict |
|---|---|---|---|
| **A** | **Withdraw the rule. Withdrawal names every root issued to the identity (§4)** | an earlier token stays live until its `ttl_ms` or a `revoke`. CAP-4's *SHOULD set `ttl_ms`* bounds it; the withdrawal and the narrowing reach it | **adopted** |
| B | Keep the rule; sign `renew` (`-E` E1 and Amendment 1) | C2, C3, C4; five interlocking rules on `renew` (proof, `replaces`, the last-delivered record, `ZERO_HASH`, always-mint); withdrawal still cannot find `request`'s roots | withdrawn |
| C | Keep the rule; sign `renew` without `replaces` | a captured `renew` replayed on its own session re-triggers C1 on a binding without integrity; C2, C3, C4 | refused |
| D | Keep the rule; refuse `renew` on a binding that is not secure | a fourth channel read in the core; C2, C3, C4 | refused (withdrawn once already) |

**`-P` §3 refused A on two grounds, and `-E` §1 on one.**

1. *"An index by grantee over issuance records"*, each token still revoked one by one (`-P`). Every root is already
   recorded (§5.1) and its token names its grantee, so the records are the index; how an implementation finds them by
   grantee is its own. Each is revoked one by one under the rule too: the rule never covered `request`'s roots.
2. *"A token outstanding for no reason stays outstanding"* (`-P`). This is the real trade, and §4 states it. Under the
   rule the same token stayed outstanding until the remote reconnected, which the remote controls (C4), so a withdrawal
   that follows CAP-4 had to `revoke` it already. **A peer operator who follows the procedure loses nothing.**
3. *"Dropping the one-live-token rule. It is what lets a withdrawal name what it ends"* (`-E` §1 *Rejected*). The
   issuance records let it name what it ends, and they name `request`'s roots too, which the rule never did.

## §4 Proposed text

**F1 — §4.2, the bullet *"The authenticate exchange delivers …"*.** Replace from *"**A token a fresh mint replaces is
revoked `[MUST]`.**"* to the end of the bullet with:

> **A mint revokes nothing `[MUST]`.** A token minted for an identity, at `authenticate` or `renew`, leaves every
> earlier token of that identity as it was: the granter neither revokes one nor drops its record because it minted
> another. This holds at both ends of a handshake (§4.4, *Both ends grant by one rule*). An earlier token ends when it
> expires, when it is revoked (§5.1), or when its record is dropped (§5.1); a withdrawal names every one (§6.2
> *Withdrawal reaches live connections*).

The bullet's first four sentences are unchanged: the current grant, the reuse conditions, *"`connect:renew` (§4.4)
delivers the same on a live session"*, and the record written before the response is sent.

**F2 — §5.1 *Revocation model*.**

- *"Every operation that revokes (`revoke`, a handshake mint that replaces a token (§4.2), `EXTENSION-ROLE`'s unassign,
  `EXTENSION-IDENTITY`'s cascade) writes a marker."* → *"Every operation that revokes (`revoke`, `EXTENSION-ROLE`'s
  unassign, `EXTENSION-IDENTITY`'s cascade) writes a marker."*
- *"A renewal never implies revocation: a token a renewal replaces is revoked by the marker §4.2 obliges the granter to
  write, and by nothing else."* → *"A renewal never implies revocation (§4.2)."*

**F3 — §6.2 *Withdrawal reaches live connections through `revoke`*.** Replace the three sentences from *"Because that
capability is recorded per-peer at mint time"* through *"…`revoke` of outstanding tokens, for immediacy."* (the naming
`[MUST]`, *"By §4.2 there is at most one live"*, and the complete-withdrawal sentence) with:

> Every root this peer issues is recorded when it is minted (§5.1), and its token names its grantee, so **an
> implementation MUST be able to name every unexpired, unrevoked root whose grantee is a given remote identity and whose
> issuance record it holds**, the tokens `authenticate` and `renew` delivered and those `request` minted alike, and
> SHOULD expose them so a peer operator withdrawing or narrowing a peer can `revoke` them. An identity can hold several: a
> mint revokes nothing (§4.2). **A complete withdrawal is the policy write, then `revoke` of every root so named, for
> immediacy.** A `revoke` before the write can be undone by a renewal that mints from the old entry. What was
> delegated from a revoked root, and what was minted under it (*Mints at a caller's request*, rule 3), ends with it
> (§5.1).

The rest of the paragraph is unchanged: *"`revoke` alone withdraws the tokens it names; the next renewal …"*, *"A token
`request` mints is recorded (§5.1) and returned inline. `revoke` ends it, as does dropping its record."*, and *"An entry
that grants above the floor SHOULD set `ttl_ms`."*

**F4 — §4.0, after *"and **a `connect` operation has no effect beyond its own session.**"*** Add:

> No `connect` operation revokes anything (§4.2), and what `authenticate` and `renew` mint is granted to the session's
> peer (§4.4), usable only with that peer's key, and no more than that peer obtains by authenticating. A `connect`
> operation written by a party on the path therefore takes nothing from anyone and gives it nothing.

**F5 — `ENTITY-CHANNEL-PLAIN` §5, the row *injected `connect` operations*.** Its third cell becomes:

> they carry no authority: an injected `renew`'s grant names its grantee and is usable only with that grantee's key, and
> a mint revokes nothing (`ENTITY-CORE-PROTOCOL.md` §4.2). Each costs the granter one mint and one record, which
> `ENTITY-CORE-PROTOCOL.md` §4.10(h) bounds

## §5 Read, and unchanged

Searched by subject (*revok*, *replac*, *renew*, *handshake token*, *one live*, *at most one*, *last delivered*,
*delivered to a given*, *minted_capability*, *re-mint*, *fresh mint*) over this repository's `specs/` (the core, the
suite, `ENTITY-NATIVE-TYPE-SYSTEM`, `ENTITY-CBOR-ENCODING`, `channels/`, `test-vectors/*/README.md`) and
`entity-system-architecture`'s `specs/` and `guides/`. The rule's statements are F1–F3 and F5 here and `EXTENSION-NETWORK`
§6.6 (its own proposal). Everything else found:

| home | what it says | why it stands |
|---|---|---|
| §4.2, *"A granter MAY return a previously minted token only if …"* | reuse | unchanged, at `authenticate` and `renew` alike. Reuse adds no token |
| §3.8, *"connect:renew (§4.4) takes empty params"*; §4.4 *`connect:renew`*; §4.2a | `renew` is the session's own operation | unchanged: `renew` stays unsigned and has no effect beyond its session (F4) |
| §4.4 *A handshake mint's lifetime is its policy entry's* | `ttl_ms` bounds a handshake token | unchanged; it is now what bounds a superseded one that nobody revokes |
| §4.10(h), §4.10 `rate_limited` | `renew` counts against the handshake-rate bound | unchanged; it bounds the records an injected `renew` costs (F5) |
| §5.1 *A peer MAY drop a record … SHOULD drop first those a holder can re-establish … such as a handshake token* | the peer's bound on its records | unchanged. A drop for the peer's own bound is not a drop *because it minted another*, which F1 forbids |
| §5.1 *A stored entry carrying `minted_under` does not read its root's record* | dropping a record ends the root at this peer, not what was minted under it | unchanged, and it decides that question: a drop ends the token; a `revoke` ends both (F3's last sentence) |
| §5.1 *Across a restart, one of two* | a lost record ends its root | unchanged |
| §6.2 *Mints at a caller's request* rule 3, *configure* | `minted_under` | unchanged; C2 no longer fires at a re-mint |
| `EXTENSION-SIGNALING` §6.5 (b) | the reciprocal grant is connection-scoped and dropped on disconnect | unchanged: its end is its establishment's, not a mint's |
| `APP-CONVENTION-SHARE` §3.1 | a removal revokes every root issued to the member, found through the issuance records; *run the policy write first* | already F3's procedure; F3 states it in the core |
| `EXTENSION-ROLE` §6.4.1 | iterate every linkage entity *"if re-derive overlap leaves more than one live cap"* | already the same model |
| `guides/GUIDE-PERSISTENCE.md`, `GUIDE-RESTART-AND-PERSISTENCE.md` | a handshake token is re-minted at the next `authenticate` | unchanged |

**Out of scope, and not caused by the rule or by its withdrawal.** A mint that reads a policy entry before a
withdrawal's write and records its token after the withdrawal has named the identity's roots survives the withdrawal.
The rule did not prevent it (it revoked only *earlier* tokens), and F3 does not. It is tracked separately and does not
ride this proposal.

## §6 Conformance — requirements a check set must meet

Each row is driven on the wire unless it says otherwise, on any binding.

| row | input | expected | replaces |
|---|---|---|---|
| **F-1** a scope change leaves the earlier token live | R authenticates and keeps T1; R's policy entry changes; R reconnects and receives T2 ≠ T1; T1 is presented on a fresh session for an operation it covers | **accepted**. Control: T2 accepted | inverts `handshake_token_replaced_by_scope_change_is_revoked` |
| **F-2** a renewal leaves the earlier token live | R holds T1; R's entry changes, so each mint below is fresh (§4.2's reuse needs the same scope); a `renew` on the same session delivers T2; separately, a fresh `authenticate` delivers T3; T1 presented after each | **accepted** both times. Drives F1's *drops no record*: a dropped record would refuse it | inverts `handshake_token_replaced_at_half_life_is_revoked` |
| **F-3** a `renew` on one session reaches no other | R holds sessions s1 and s2, and T1 is the token in use on s1; R's entry changes; `renew` on s2 delivers a fresh token; a request under T1 on s1 | **accepted**. Run on `plain` as well as a secure binding: it is §4.0's invariant | new (the row a refusal on `plain` once stood in for) |
| **F-4** the dialing end | F-1 with the target dialing a harness peer twice, the entry narrowed between | the first token **accepted**. Drivable where the target sends `grant` at `authenticate` (§4.4); elsewhere inconclusive, never pass | inverts `handshake_token_the_dialer_replaced_is_revoked` |
| **F-5** withdrawal reaches every root | R holds T1 (`authenticate`), T2 (`renew`, fresh: R's entry changed between), T3 (`request`), a child C of T1 delegated to Q, and a handler R `register`ed under T1. As a peer operator, the harness writes R's entry empty, then `revoke`s every root the peer names for R | T1, T2, T3 and C each **`403 capability_revoked`**; a dispatch through R's handler is refused **`403 permission_denied`**; a later `authenticate` by R delivers the floor only | new |
| **F-6** a re-mint ends nothing built under the old token | under T1, R `register`s a handler, and `configure`s a policy entry for a third peer Q; R's entry changes; R `renew`s, and separately reconnects, each minting fresh; then a dispatch through the handler, and Q authenticates | the dispatch is **served**, and Q receives the entry's grants. Control: after `revoke` of T1, the dispatch is refused `403 permission_denied` and Q receives the floor only | new (C2) |

**F-5's naming is a capability, not a wire answer.** The wire drives the outcome. The harness obtains the roots either
from the peer's exposure (the SHOULD) or by listing `system/capability/issued/` with a capability that covers it and
keeping the tokens whose grantee is R. A peer whose records cannot be listed by any capability is driven through its
exposure or reported inconclusive.

**Retired with `-E` E1:** every row `-E` §9 owed for E1 (`renew` signed and accepted; a second presentation refused;
an expired `replaces` accepted; `ZERO_HASH` accepted once, then refused; a proof with another `role`; a proof for
another session's binding). **A `renew` with empty params on an established session is served**, as at `0.8.4.9`.

## §7 What moves, per peer

| | F1 | F3 | `-E` E1 withdrawn |
|---|---|---|---|
| serves `authenticate` / `renew` | stop revoking at the mint, both ends; drop no record because of a mint | — | stop checking a proof on `renew`; drop the last-delivered record E1's step 3 read (a slot kept for reuse, `EXTENSION-NETWORK` §6.6, may stay) |
| sends `renew` | — | — | sends it unsigned with empty params, as at `0.8.4.9` |
| withdrawal | — | name every root for an identity from the issuance records, not a per-identity slot | — |
| publishes types | — | — | `system/protocol/connect/renew` is not a floor type |
| a check set | F-1, F-2, F-4 inverted; F-3, F-6 new | F-5 new | E1's rows retired |

A peer that never built the replace-revoke or E1 adds only F3.

## §8 What it touches elsewhere

- **`entity-core-formalization`'s `TokenReplace`** models *"a granter holds at most one live handshake token per remote
  identity"*, which this withdraws. The property that replaces it: **after the policy write and the `revoke` of every
  root F3 names for an identity, no token of that identity is honored at the granter**, with the exception §5 names
  (a mint whose policy read precedes the write).
- **The suite** carries no row for the rule; the rows of §6 are the check set's.
- **`EXTENSION-NETWORK` §6.6** says `minted_capability` names every live handshake token because a fresh mint revokes
  the one it replaces. Its own proposal corrects it; it folds with this one.
- **`-P` and `-39-B`** move to `superseded/` for the withdrawn rule when this folds. `-39-B` B3 stands; B2 was withdrawn
  before it folded.

## §9 Review — the seven questions

1. **Rules added and removed.** Removed: §4.2's replace-revoke `[MUST]` and its restatements in §5.1 (two) and CAP-4
   (one), and `plain`'s sentence about it. Added: §4.2's *a mint revokes nothing* `[MUST]`, and CAP-4's naming widened.
   F4 adds no rule: it says what the invariant already covers.
2. **Remove-one.** Without F1's `[MUST]`, a granter MAY revoke or drop at the mint, and C1 returns at that granter, on
   `plain` from anyone on the path. Without F3, withdrawal names one token per identity, and `request`'s roots and every
   earlier handshake token are missed.
3. **Derivation.** No new mechanism: the issuance records (§5.1) and `revoke`.
4. **Defect first.** §1's table, each row under the landed text.
5. **The ledger.** `[MUST]`s: −1 (§4.2), +1 (§4.2); CAP-4's `[MUST]` widened. `-E` E1's eight rules never folded.
6. **Reduction verdict.** §5 names the regions searched and what each home says.
7. **Band and regime.** Band A, authority invariants: what a withdrawal ends, and what a `connect` operation can reach.

---

## §10 Amendment 1 — 2026-12-07: the record question has one answer, and a withdrawal reaches what a dropped record leaves

**Found building DRAFT 1.** The landed text answers one question twice, opposite ways: *does a stored entry carrying
`minted_under` end when its root's issuance record is dropped?*

- §5.1: *"A stored entry carrying `minted_under` (§6.2) does not read its root's record."*
- §6.8 *Dispatch-time grant validation* item 5, *Provenance*: what the check re-reads includes *"… every link's validity
  interval (§5.5 *Validity*), and the root's issuance record (§5.5 *Root trust*)."*

Both folded on 2026-12-03: §5.1's sentence with `PROPOSAL-POST-0.8.3.33-K-LOSING-STATE-NEVER-WIDENS-AUTHORITY-A-ROOT-IS-HONORED-ONLY-WHILE-ITS-ISSUER-HOLDS-ITS-RECORD`,
and item 5's list with `PROPOSAL-POST-0.8.3.41-C-A-RESTRICTION-NO-READING-DROPS-AND-THE-SECOND-REVIEWS-ROWS-FOLLOW-THEIR-HOMES`
F9, in the fold after it. Three implementations built three readings: one §5.1's, one item 5's at every site, one each
at a different site. No row could see the split. Under F1 it would have mattered: records now accumulate per fresh
mint, §5.1 asks a peer that bounds its records to drop handshake tokens first, and on item 5's reading that drop ends
every handler and policy entry built under the token. That is §1's C2, caused by the peer's own housekeeping.

DRAFT 1 §5 read §5.1's sentence as deciding the question and did not find item 5. Its search terms (§5) named the
withdrawn rule's subject, not the record's. This amendment searched by the record's subject as well: *record*,
*issued/*, *minted_under*, *re-read*, *Root trust*, *drop*, over the same regions. §10.4 lists what it found.

### §10.1 F6 — §5.1's reading governs, and item 5 says so

**§5.1's reading is right from first principles.** A record exists so that losing state never widens authority (`-K`):
a root whose record is gone is refused when presented, and a peer that may have lost a revocation marker holds no
record and no stored `minted_under` entry either (§5.1 *Across a restart*). Stored entries are covered by that rule
directly, so they gain no safety from re-reading the record. A drop is housekeeping, not revocation (§5.1). **Ending
authority is `revoke`'s act, and a drop that ended what a remote built would be a withdrawal nobody decided.**

**§6.8 *Dispatch-time grant validation* item 5.** Replace *"…every link's revocation (§5.1 `is_revoked`), every link's
validity interval (§5.5 *Validity*), and the root's issuance record (§5.5 *Root trust*)."* with:

> …every link's revocation (§5.1 `is_revoked`), and every link's validity interval (§5.5 *Validity*). The root's
> issuance record is not among them (§5.1).

**§6.2 *Withdrawal reaches live connections*, the sentence *"`revoke` ends it, as does dropping its record."*** Replace
with:

> `revoke` ends it and what was minted under it (*Mints at a caller's request*, rule 3). Dropping its record ends the
> token only (§5.1).

The second edit removes the same collapse in the sentence F3 left standing: *revoke* and *drop* read there as one act.

### §10.2 F3, widened — a withdrawal names the roots stored authority rests on

**The defect F6 exposes.** On §5.1's reading, a handler R `register`ed under T1, and a policy entry R `configure`d under
it, outlive T1's record. F3 names an identity's roots *through the issuance records*. Once T1's record is dropped, F3
cannot name T1, so **a complete withdrawal of R leaves what R built under T1 live**, until T1 expires, and without a
`ttl_ms` indefinitely. Every step in that sequence is one the text recommends.

**Two ways to close it, and the one adopted.**

| | change | cost | verdict |
|---|---|---|---|
| **a** | F3 also names the roots a stored `minted_under` entry rests on | at withdrawal: the peer reads its stored entries' persisted chains, which hold the root (§6.5 *a handler that stores authority for later*) | **adopted** |
| b | a peer MUST NOT drop a record that a stored entry rests on | at every drop: the same read, or a reference count; and §5.1's *MAY drop at any time* gains an exception | refused |

**(a)** puts the cost where the rare act is, keeps §5.1's drop rule whole, and needs no new state: the persisted chain
already carries every link, the root included, and the root names its grantee. A root whose record is gone and that no
stored entry rests on needs no naming: it is refused when presented, and so is every chain through it (§5.5 *Root trust*).

**F3's text (§4), its first sentence.** Replace *"…whose grantee is a given remote identity and whose issuance record it
holds, …"* with:

> …whose grantee is a given remote identity and which it holds, through its issuance record or as a link of a chain a
> stored entry carrying `minted_under` persisted (*Mints at a caller's request*, rule 3; §6.5), …

The rest of F3 is unchanged. *What was minted under a revoked root ends with it* now covers the case it was written for.

### §10.3 The rows

| row | input | expected | replaces |
|---|---|---|---|
| **F-7** a dropped record ends nothing built under its token | under T1, R `register`s a handler and `configure`s a policy entry for Q; as a peer operator, the harness drops T1's issuance record; then a dispatch through the handler, and Q authenticates | the dispatch is **served**, and Q receives the entry's grants; T1 itself presented is **`403 capability_denied`** (§5.2 step 4b). Control: after `revoke` of T1, the dispatch is `403 permission_denied` and Q receives the floor only | new (F6) |
| **F-8** a withdrawal reaches what a dropped record leaves | F-7's setup and drop; then, as in F-5, the harness writes R's entry empty and `revoke`s every root the peer names for R | the dispatch is **`403 permission_denied`**, and Q receives the floor only | new (§10.2) |

**F-8 is driven through the peer's exposure** (F3's SHOULD): a listing of `system/capability/issued/` cannot name a
root whose record is gone. Where the peer exposes no naming, F-8 is inconclusive, never a pass. F-7 needs none: the
harness holds T1. F-6's control already drives the `revoke` arm; F-7's control is the same with the record gone.

### §10.4 Read, and unchanged

| home | what it says | why it stands |
|---|---|---|
| §5.1 *A peer MAY drop a record …*, *A stored entry carrying `minted_under` … does not read its root's record* | the drop and what it reaches | the governing text; F6 points item 5 at it |
| §5.1 *Across a restart, one of two* | no record and no stored `minted_under` entry survive a lost marker | unchanged; it is why the re-read adds no safety (§10.1) |
| §5.2 step 4b; §5.5 *Root trust*; §5.10 Layer 1 | a presented root needs its record, at the issuer | unchanged: presentation, not stored authority |
| §6.2 *Mints at a caller's request* rule 3; *configure* | whatever reads `minted_under` checks that link's validity and revocation | unchanged, and it already names no record |
| §6.5 *a handler that stores authority for later* | the persisted chain holds every link | unchanged; F3 widened reads it |
| §6.1 entity-native step 1 | lists item 5 by number | unchanged |
| `ENTITY-NATIVE-TYPE-SYSTEM` `minted_under` field rows | the field | unchanged |
| `entity-system-architecture` `APP-CONVENTION-SHARE` §3.1 step 2 | a member's roots *"are found"* in the issuance records | narrower than F3 widened; corrected with this proposal's fold through that repository's own proposal |
| `entity-system-architecture` `EXTENSION-NETWORK` §6.6 proposal | *"a withdrawal names the remote's roots from the issuance records"* | the same; its Amendment 1 points at §6.2 instead of restating it |

### §10.5 What moves, per peer, and the ledger

| | F6 | F3 widened |
|---|---|---|
| dispatch, policy resolution | a stored `minted_under` entry does not read its root's record, at every site that reads one | — |
| withdrawal | — | the naming of F3 also reads stored entries' persisted chains, and still fails closed on what it cannot judge |
| a check set | F-7 | F-8 |

`[MUST]`s: none added or removed. F6 resolves two contradicting ones to the one §5.1 states; F3's `[MUST]` widens.
Seven questions: remove F6 and the two readings stand; remove §10.2 and F6 opens the gap it closes. Band A, as §9.

**§8's property for `entity-core-formalization` gains one clause:** after the withdrawal, nothing minted under a root
of that identity is honored either, whether or not the root's record is held.

---

## §11 Amendment 2 — 2026-12-07: what a withdrawal covers, every link's validity, and a naming that reads no verdict

**Found building Amendment 1 at five peers**, three wording questions, each with one answer from the text.

### §11.1 F7 — a withdrawal states its scope against a delegated link

**The case.** A remote S holds a root T_S this peer issued to it, and delegates a link L to R (§5.5: L's granter is
T_S's grantee). R `register`s a handler or `configure`s an entry under L, so the stored chain is entry → L → T_S. F3
names roots *whose grantee is* R, and T_S's grantee is S, so a withdrawal of R names nothing here and what R built
stays live.

**This is the delegation model, not a gap in it.** Authority S delegates is S's, bounded by S's root: this peer's
relationship is with S. A withdrawal of R ends what this peer issued to R. Two acts already end the rest, and each is
reachable by the peer operator: a withdrawal of S, or a `revoke` of L, which `revoke` accepts for any capability hash
and §5.1 honours at any link of a chain.

**Rejected: widening F3 again** to name stored links whose grantee is R. It would cover the stored half only. A chain R
merely presents is in no store, so the naming would claim a completeness it cannot reach.

**F3's text (§4, as §10.2 widens it).** After *"…ends with it (§5.1)."* add:

> A withdrawal ends what this peer issued to the identity, and what was delegated from or minted under it. Authority
> another identity delegated to it rests on that identity's root. It ends with a withdrawal of the delegator, or with a
> `revoke` of the delegating link, which ends every chain through that link (§5.1).

### §11.2 F8 — `minted_under` is judged at every link

§6.2 *Mints at a caller's request* rule 3 says a reader of `minted_under` *"checks that link's validity and
revocation"*; `configure` says an entry *"whose `minted_under` is expired or revoked"* grants nothing; §6.8 item 5, as
§10.1 rewrites it, says *every* link's. Revocation agrees either way, since `is_revoked` walks the chain. Validity does
not: §5.6 bounds a child's `expires_at` by its parent's, and bounds no start. **§5.5 judges every link of a chain by
one predicate, and item 5 already says so; the other two follow it.**

**§6.2 *Mints at a caller's request* rule 3.** Replace *"checks that link's validity and revocation (§5.1, §5.5)"* with:

> checks every link of its chain for validity (§5.5 *Validity*) and revocation (§5.1 `is_revoked`)

**§6.2 `configure`.** Replace *"or whose `minted_under` is expired or revoked"* with:

> or whose `minted_under` chain has a link that is not valid (§5.5 *Validity*) or is revoked

No row discriminates the two readings: every link was valid when the entry was stored, and §5.6 bounds expiry, so they
part only after the verifier's clock steps back. The edit is so that one predicate serves both sites (F6).

### §11.3 F9 — F3's naming reads no reader's verdict

§10.2's *"which it holds … as a link of a chain a stored entry carrying `minted_under` persisted"* does not say whether
an entry its readers now refuse counts. **It counts.** A refusal is a reading at one moment, against one clock: an
interior link refused as not yet valid can become valid, and an expired one can read valid after a clock steps back.
The naming already filters on what it revokes — the root, unexpired and unrevoked — and a second, clock-dependent filter
on the links between would let two peers return two lists for one store. Naming a root its entry no longer uses costs
one `revoke` of a root of the identity being withdrawn.

**F3's text, as §10.2 widens it.** After *"…a stored entry carrying `minted_under` persisted"* add *", whatever the
state of that chain's other links"*. An entry that does not decode, or whose chain does not resolve, still fails the
naming closed.

### §11.4 The rows

| row | input | expected | replaces |
|---|---|---|---|
| **F-9** a withdrawal of a delegate | S holds T_S from the peer and delegates L to R; R `register`s a handler under L; as F-5, the harness withdraws R | the dispatch through R's handler is **served**. Control: `revoke` of L → **`403 permission_denied`**; separately, a withdrawal of S → **`403 permission_denied`** | new (F7) |
| **F-10** the naming counts a refused entry, in process | F-7's setup; a link between the stored entry and T1 is revoked; T1's record dropped | the naming for R **includes T1** | new (F9) |

### §11.5 What moves, per peer, and the ledger

| | F7 | F8 | F9 |
|---|---|---|---|
| withdrawal | — | — | the naming does not skip an entry its readers refuse |
| dispatch, policy resolution | — | every link's validity at both sites | — |
| a check set | F-9 | — | F-10 |

`[MUST]`s: none added or removed. F7 states the scope of F3's; F8 brings two statements level with item 5; F9 widens
F3's naming. Seven questions: remove F7 and a withdrawal of R would be taken to end what S delegated to R; remove
F8 and one predicate cannot serve both sites; remove F9 and the naming carries a second, clock-dependent filter. Band A,
as §9. §8's property is unchanged: it already reads *a root of that identity*.

---

## §12 Amendment 3 — 2026-12-07: the naming reads no clock, it reads every stored entry, an entry that does not decode is dead, and a null capability is no authority

**Found modelling Amendment 2, and building it at three kernels and five generated peers.** One defect in F3's own
filter, one question F3 leaves to the implementer, and two readings implementations split on. Each has one answer from
first principles.

### §12.1 F10 — F3 names expired roots too

**The defect.** F3 names *"every unexpired, unrevoked root"*. §11.3 removed a clock-dependent filter on the links
between a stored entry and its root because *"a refusal is a reading at one moment, against one clock"*. The root's
own expiry is the same kind of reading, one link up. With a clock that steps back:

1. R authenticates; root T1 is minted from R's entry and recorded.
2. T1 expires at the granter's clock.
3. The withdrawal writes R's entry empty, and the naming runs. T1 is expired, so it is not named and not revoked.
4. The granter's clock steps back, and T1 reads valid.
5. T1 is presented. It is unrevoked, valid, and its record is held: **honored after a complete withdrawal**, with
   everything delegated from or stored under it.

Every read in that sequence precedes the write, and the record landed before the naming, so it is not §5's exception.

**From first principles.** A withdrawal's guarantee is that nothing it covers is honored afterwards (§8). A filter
that can be false at the naming and true later breaks it. Revocation reads no clock — a marker is permanent (§5.1) — so
*unrevoked* is a safe filter and *unexpired* is not. §11.2 already treats a stepped-back clock as in scope (*"they part
only after the verifier's clock steps back"*), and §5.5 *Validity* carries the verifier's skew, so the core does not
assume a forward-only clock anywhere else.

| | change | cost | verdict |
|---|---|---|---|
| **a** | F3 names every unrevoked root, expired or not | one `revoke` (one marker) per expired root still held | **adopted** |
| b | the withdrawal property assumes a clock that does not step back past an expiry it read | the core reasons about the clock two ways: §11.2 and §5.5 against this | refused |

**F3's text (§4, as §10.2 and §11 amend it).** Replace *"every unexpired, unrevoked root"* with *"every unrevoked
root"*. **§11.3's sentence** *"The naming already filters on what it revokes — the root, unexpired and unrevoked —"*
reads *"The naming filters on one thing, a marker on the root, which no clock changes —"*.

A peer that wants fewer markers drops an expired root's record (§5.1). The root is then refused at root trust whatever
the clock reads, and the naming reaches it only through a stored entry that rests on it (§10.2), which is the case
where it must.

### §12.2 F11 — the naming reads every stored entry carrying `minted_under`, wherever it is stored

§10.2 names *"a chain a stored entry carrying `minted_under` persisted"*. All three kernels built it by walking three
homes: handler grants, policy entries, and `EXTENSION-IDENTITY`'s `peer_config`. An extension that stored a fourth
would be invisible to the naming, with every row green. A list of homes in the core would go stale at the next
extension; the subject is the field.

**F3's text, as §10.2 widens it.** After *"…a stored entry carrying `minted_under` persisted"* add *"(any entry this
peer stores that carries `minted_under`, whichever operation or extension stored it)"*. **No `[MUST]` added:** F3's
already covers every such entry. This says so where an implementer reads it.

### §12.3 F12 — a policy entry that does not decode is dead

A stored entry at a policy path whose `minted_under` is present and not a `system/hash`, or that otherwise does not
decode as a policy entry, is read three ways across three kernels: as absent (`default` applies), as dead (it matches,
grants nothing, suppresses `default`), and at two readers as **live**, its grants applied with the authority it rests
on unread. Only a corrupted store reaches it, since `configure` validates what it stores.

**Dead.** Losing state never widens authority (§5.1, `-K`), and a grant the verifier cannot read grants nothing (§3.6).
An entry is found by its path (*Resolution*), so one that is stored there matches. Read as absent, a corrupted entry
that restricted an identity falls back to `default`, which may grant more. An entry the peer cannot read must not be
weaker than one it reads as expired.

**§6.2 `configure`.** After *"…still matches and grants nothing"* add:

> , as does an entry stored at a policy path that does not decode as a policy entry, its `minted_under` included

**`minted_under: null` is absent** (§1.3), not an entry that does not decode.

### §12.4 F13 — a withdrawal's `revoke` carries an authority; a null capability is none

F3 has a peer operator `revoke` every root it names. §6.2 authorizes `revoke` and `configure` by `check_grant_covers`
on the caller's capability, and that function answers DENY for a null one. Five builders read the case two ways: denied,
or the peer's own act and unchecked. The second reading leans on §6.8's *"a peer-root dispatch → no check"*, which is
the row table for the handler-level path check, not for this function.

**A null capability is no authority.** §5.2 `check_permission` already says why: the dispatch authority is
three-valued, and *absent* MUST deny, because a sub-dispatch whose parent holds no grant also arrives with none. Read as
*the peer's own act*, a null lets any in-process caller that reaches `system/capability` with no capability write policy
entries and markers, and policy entries are what grant other peers authority. The peer's own withdrawal has two roads,
and neither is a null: **a peer-level write** outside the dispatch chain (§6.8 *Peer-level writes*: the peer as tree
owner writes the marker or the entry itself), or **a dispatch presenting an authority that covers the write** (§5.2's
first state, *supplied explicitly, never inferred*). An implementation that carries the peer's own act as an explicit
state, set only at its administrative entry and reachable from no request and no handler's sub-dispatch, has the first
road by another name.

**§6.2, after *"`revoke` and `configure` are authorized on the path they write"*'s first sentence.** Add:

> A null caller capability is no authority here, as at §5.2: the peer's own withdrawal is a peer-level write (§6.8) or
> a dispatch presenting an authority that covers P.

No `[MUST]` added: `check_grant_covers` already denies. This puts the answer where `revoke` is read.

### §12.5 The rows

| row | input | expected | replaces |
|---|---|---|---|
| **F-11** the naming counts an expired root, in process | R holds T1; the peer's clock is set past T1's `expires_at`; the naming for R | the naming **includes T1**. Control: after `revoke` of T1, it does not | new (F10) |
| **F-12** a policy entry that does not decode, in process | `default` grants above the floor; R's entry is stored with `minted_under` a text string; R authenticates | R receives the **floor only**. Control: R's entry removed → `default`'s grants | new (F12) |

### §12.6 What moves, per peer, and the ledger

| | F10 | F11 | F12 | F13 |
|---|---|---|---|---|
| withdrawal | the naming drops its expiry filter on the root | the naming reads every home that stores `minted_under` | — | — |
| policy resolution | — | — | an entry that does not decode is dead, at every reader | — |
| `revoke`, `configure` | — | — | — | a null caller capability is denied; the peer's own act is an explicit state or a peer-level write |
| a check set | F-11 | — | F-12 | — |

`[MUST]`s: none added or removed. F10 widens F3's naming; F11 states its scope; F12 reads §3.6 and §5.1 at one more
site; F13 points §6.2 at §5.2. Seven questions: remove F10 and a stepped-back clock returns an expired root after a complete withdrawal; remove
F11 and a fourth home is missed with every row green; remove F12 and a corrupted entry widens to `default`. Band A, as
§9.

**§8's property** is unchanged and now holds on a clock that steps back. `entity-core-formalization`'s
`WithdrawalClockBackAny` is the model of this text.

## §13 Amendment 4 — 2026-12-07: a peer does not drop a marker while anything it ends is held

**Found modelling Amendment 3.** F10's argument (§12.1) is *"Revocation reads no clock — a marker is permanent (§5.1)"*.
**§5.1 does not say that.** It bounds records at runtime (*"A peer MAY drop a record at any time"*) and markers only
across a restart (*Across a restart, one of two*). Nothing governs a running peer that removes a marker. The usual
economy, a marker dropped once what it revokes has expired, undoes a complete withdrawal on a clock that steps back:

1. R's root T1 is minted and recorded, and expires.
2. The withdrawal runs; F10 names T1, and its `revoke` writes T1's marker.
3. The peer drops T1's marker, because T1 has expired. T1's record is still held.
4. The clock steps back. T1 reads valid, is unrevoked, and its record is held: **honored after a complete withdrawal.**

This is W-1 one layer down: the clock-dependent filter moved from the naming to the marker. It is not only F10's: any
marker dropped on expiry while its root's record is held returns that root when the clock steps back. F10 makes it
load-bearing for §8's property.

**From first principles.** A marker is the only revocation authority (§5.1), so removing one un-revokes. There are two
removals, and they are different acts:

- **Un-revocation by authority.** A write that unbinds a marker under authority over `system/capability/revocations/`
  restores what it revoked, and §6.2 *Writing policy entries* already says so (*"authority to restore anything
  revoked … Grant it as you would grant administration"*). It is an act, judged by who holds the authority. This
  amendment does not touch it.
- **The peer's own housekeeping.** Losing state never widens what a peer honors (§1.12 P-12). Housekeeping is safe
  only when nothing the marker ends can be honored again: the record of the root whose chain carries the link is
  dropped, so root trust refuses it whatever the clock reads (§5.5), and no stored entry's persisted chain contains
  the link (§6.2). Expiry is a reading of a clock and is not that condition.

**§5.1, after *"A record never un-revokes: …"*.** Add:

> **A peer does not drop a marker while anything it ends is held `[MUST]`**: the issuance record of a root whose chain
> carries the link the marker names, or a stored entry whose persisted chain contains that link. A peer that bounds its
> markers drops those first, and one that cannot establish that both are gone keeps the marker. Expiry is a reading of
> a clock, and no marker is dropped on it. This governs the peer's own housekeeping; a write that unbinds a marker under
> authority over `system/capability/revocations/` is an un-revocation (§6.2 *Writing policy entries*), not bounding.

**§12.1's parenthesis** *"a marker is permanent (§5.1)"* reads *"a peer does not drop a marker while anything it ends is
held (§5.1)"*.

**Why not the bare sentence** *"a marker is kept while anything it ends is held"*: §6.2 makes write authority over
`system/capability/revocations/` authority to restore, so a bare `[MUST]` on the marker contradicts a sentence the core
already holds. The rule binds the peer, which is the actor that bounds.

### §13.1 The row

| row | input | expected | replaces |
|---|---|---|---|
| **F-13** a marker outlives its token's expiry, in process | R holds T1; T1 is revoked; the peer's clock is set past T1's `expires_at`; T1's record is held; the peer runs every marker housekeeping it has; the clock is set back before T1's `expires_at`; T1 is presented | **`403 capability_denied`** (revoked). Control: T1's record dropped and no stored entry resting on T1 → refused at root trust, `403 capability_denied`, whether or not the marker stays | new (W-2) |

A peer that never drops a marker meets F-13 by construction; it is driven all the same.

### §13.2 What moves, per peer, and the ledger

Read on disk 2026-12-07 at the three reference kernels: none removes a marker on its own (runtime code searched for
removal under `system/capability/revocations/`). **Nothing moves** at a peer that never drops a marker. A peer that
bounds its markers drops a root's record and the stored entries resting on it first.

`[MUST]`s: +1, on the peer's housekeeping. Seven questions: remove it and F10's guarantee rests on a practice the
text does not require, and a marker pruned on expiry returns a withdrawn root when the clock steps back. Band A, as §9.
`entity-core-formalization`'s `WithdrawalMarkerUnheld` is the model of this text, and `WithdrawalMarkerExpired` the
control it closes.

---

## §14 Amendment 5 — 2026-12-07: the naming reads stored authority and reports what it cannot judge, a bound entry that is not held is dead, an undecodable `ttl_ms` is absent, and a `register` mints under the authority its access runs under

**Found building Amendments 3 and 4 at three kernels and five generated peers.** Three readings the kernels split on,
two questions F12 and F13 leave open, and one defect of F13's shape in `register`'s own text. Each has one answer from
first principles.

### §14.1 F14 — F3's naming reads stored authority, and names what it can when an entry cannot be judged

**What F11 left open.** F11 says the naming reads *"any entry this peer stores that carries `minted_under`, whichever
operation or extension stored it"*. Two kernels read the peer's own namespace; one read every binding, synced copies of
other peers' namespaces included. And F9 (§11.3) has an entry the naming cannot judge *"fail the naming closed"*.
Together they mean **anyone who can bind an entity anywhere the naming reads can block every withdrawal at the peer**:
one entity whose `minted_under` does not decode, written with an ordinary `app/` write grant, or synced in under another
peer's namespace. It is fail-closed, so it is not a hole in what is honored. But at a kernel whose naming then returns
nothing, the withdrawal revokes nothing, and the identity being withdrawn keeps every root it holds. Before F11, the
same block needed write access to the homes that hold authority.

**From first principles.** The naming exists to end authority this peer honors. An entry is authority only where a
reader at this peer honors it by its `minted_under` (*Mints at a caller's request* rule 3): a handler's grant, read at
dispatch (§6.8 item 5); a policy entry, read at a mint; and each grant an extension stores for later use (§6.5 *a
handler that stores authority for later*). Each of those homes is a path in this peer's own namespace (§1.4). An entity
anywhere else that happens to carry a field named `minted_under` is data. No reader honors it, so it has nothing for a
withdrawal to end, and the naming neither reads it nor fails on it. **This is the subject F11 meant**: the field
*as stored authority*, not a list of homes, so a fourth extension that stores authority is covered because it is a
reader. The extension's specification names its home, as §6.5 already lists them.

**What an entry the naming cannot judge does.** Its root cannot be known, so it may be one of the identity's, and the
naming cannot claim to be complete. It does not follow that the naming should name nothing. Every root it *can* judge
is one the withdrawal must end. Withholding those leaves them live while the entry is repaired, and revoking one ends
only authority the withdrawal was meant to end. So the naming names every root it can judge **and** reports itself
incomplete, and the withdrawal is not complete until the entry is repaired or removed. Writing at an authority home
takes the operation that validates the entry there (`register`, `configure`, an extension's install), or a grant that
covers the home, which is authority to grant anything there (§6.2 *Writing policy entries*). So the block that remains
costs an attacker nothing they could not already do, and is otherwise a storage fault.

**F3's text, F11's parenthesis.** It reads:

> (the authority this peer stores: an entry a reader at this peer honors by its `minted_under` — a handler's grant
> (§6.8 item 5), a policy entry, and each grant an extension stores for later use (§6.5) — whichever operation or
> extension stored it. An entity elsewhere that carries a field of that name is not authority, and the naming does not
> read it)

**F3's text, F9's last sentence (§11.3).** *"An entry that does not decode, or whose chain does not resolve, still fails
the naming closed"* is replaced with:

> An entry of that authority the naming cannot judge — one that does not decode, whose chain does not resolve, or
> whose bound entity this peer does not hold — does not stop it: **the naming names every root it can judge and
> reports that it is incomplete**, and a withdrawal is not complete while such an entry is stored.

**The shape of "reports"** is not fixed by this text: the naming has no wire form (it is exposed in process at every
implementation read), and what is fixed is that it returns what it judged and cannot be read as complete.
### §14.2 F15 — a policy path bound to an entity this peer does not hold is dead

F12 covers an entry that is stored and does not decode. A path can also be **bound** while the entity its hash names is
not held: the tree maps a path to a hash (§1.4), and the content store may not hold that hash's bytes. Implementations
read it two ways, as dead and as no entry (so `default` applies).

**Dead, by F12's own argument.** *Resolution* finds an entry by its path, and the binding is at the path, so the entry
matches. What it holds cannot be read, so it grants nothing. Read as no entry, losing the bytes of an entry that
restricted an identity falls back to `default`, which may grant more, and losing state never widens what a peer
honors (§1.12 P-12). The bytes can also return, by sync or a fetch by hash, and the entry is then read as written.

**§6.2 `configure`, the clause F12 adds.** It reads:

> , as does an entry stored at a policy path that does not decode as a policy entry, its `minted_under` included, or
> whose bound entity this peer does not hold

The same holds for F14's naming: an entry of stored authority whose bound entity is not held cannot be judged, so the
naming reports itself incomplete (§14.1), as for one that does not decode.

### §14.3 F16 — a field of a dead entry that does not decode contributes nothing

F12 makes an entry that does not decode dead, and §4.4 keeps a dead entry's restrictions: *"its `ttl_ms` sets the
token's lifetime"*. When the field that does not decode **is** `ttl_ms`, the text gives no lifetime. Read as absent,
the floor mint carries no `expires_at`. Other readings, such as refusing the mint, deny the floor and end the
handshake, which is visible on the wire.

**Absent.** A dead entry grants the floor alone (§4.4), which every identity that authenticates holds whatever its
entry says, so the floor token's lifetime confers nothing beyond what the next `authenticate` returns. A field that
does not have its declared type is no value (§3.6), and a term with no value is dropped from the minimum, as §5.6
rule 3 drops one that overflows.

**§4.4, after *"…and its `ttl_ms` sets the token's lifetime"*.** Add:

> (a `ttl_ms` that does not decode is absent, so the token carries no `expires_at` from it: what the entry grants is
> the floor alone)

### §14.4 F17 — a `register` mints under the authority its access runs under, never under a null read as the peer's own

**The text.** §6.2 `register` takes `presented = request.caller_capability ; null for the peer's own acts`, and on a
null it skips rule 1's bound and rule 3's `minted_under`: the grant is the requested scope, unbounded. §6.8 says
otherwise about the null: *"For autonomous operations (no external caller), the author is the local peer identity and
the caller capability is absent. The handler grant is the sole authority."* **So the null arrives at every autonomous
sub-dispatch, not only at the peer's own acts.** A handler whose grant covers `register` at one pattern, acting on its
own behalf, reaches `register` with a null, and the text has it install a handler holding whatever scope it asks for.
Authority to install a handler at a pattern becomes authority to grant anything. **This is F13's shape at a third
operation**, found building F13: a null read as the peer's own act. Here it is also a mint.

**From first principles.** A mint is bounded by the authority that requested it (*Mints at a caller's request* rule 1),
and ends with it (rule 3). §6.8's table already names that authority for every access a handler makes: the principal's
capability for an access serving a caller's request, and the executing handler's own grant for one it makes on its own
behalf. `register`'s mint is such an access. The peer's own acts (startup, local configuration) are the one road with
no bound, and the peer reaches them as an explicit state, never by a null (F13; §5.2's three-valued authority).

**§6.2 `register`, the pseudocode.** Replace the `presented` line and the branch it feeds with:

```
  ; The authority this register's access runs under (§6.8, which authority
  ; the handler-level check runs against): the principal's capability when it
  ; serves a caller's request; the executing handler's own grant when a
  ; handler registers on its own behalf. The peer's own act (startup, local
  ; configuration) is an explicit state, never inferred from a null (§5.2).
  presented   = authority_of_this_access(request, ctx)
  own_act     = ctx.peer_own_act
  if not own_act and presented is null:
    return error(403, "capability_denied")          ; a mint at no authority
```

and every later `presented is null` / `if presented` test reads `own_act` / `not own_act`. **The text after the
pseudocode**, *"The peer's own acts — startup, local configuration, the handlers it registers itself — are not at a
caller's request, carry no `minted_under`"*, gains: *"They are an explicit state of the dispatch, never a null
capability (§5.2)."*

**Unchanged:** a `register` that serves a caller's request is bounded by and minted under the caller's capability,
in a sub-dispatch as on the wire, since that is the principal the access serves. `unregister` mints nothing, and its
authority is §5.2's install-path check.

### §14.5 The rows

| row | input | expected | replaces |
|---|---|---|---|
| **F-14** the naming reads stored authority only, and names what it can, in process | R holds T1, recorded. **(a)** An entity carrying `minted_under` as a text string is bound at an `app/` path; the naming for R. **(b)** The same entity at a policy path; the naming for R | **(a)** the naming **includes T1 and is complete**. **(b)** it **includes T1 and reports itself incomplete** | new (F14) |
| **F-15** a policy entry bound and not held, in process | `default` grants above the floor; R's policy path is bound to a hash the peer does not hold; R authenticates | R receives the **floor only**. Control: the binding removed → `default`'s grants | new (F15) |
| **F-16** a dead entry's `ttl_ms` that does not decode, in process | R's entry is stored with `ttl_ms` a text string; R authenticates | R receives the **floor only**, its token with **no `expires_at`**. Control: `ttl_ms` `60000` and `grants` not an array → the floor, `expires_at` = `created_at` + 60000 | new (F16) |
| **F-17** a `register` a handler makes on its own behalf, in process | a handler H whose grant covers `register` at P and nothing else, with no caller (an autonomous sub-dispatch); H registers at P a handler requesting `system/tree` `get` on `app/*` | **`403 scope_exceeds_authority`**, nothing installed. Control: the peer's own act registers the same handler → installed, its grant carrying no `minted_under` | new (F17) |

F-14 (a) also holds for an entity under another peer's namespace at a peer that holds synced copies; a peer that holds
none drives the `app/` form.

### §14.6 What moves, per peer, and the ledger

| | F14 | F15 | F16 | F17 |
|---|---|---|---|---|
| withdrawal | the naming reads the authority homes only, returns what it judged, and reports incompleteness | an unheld authority entry is unjudged | — | — |
| policy resolution | — | a bound, unheld entry is dead | an undecodable `ttl_ms` is absent | — |
| `register` | — | — | — | the bound and `minted_under` come from the authority the access runs under; the own-act branch is an explicit state |
| a check set | F-14 | F-15 | F-16 | F-17 |

`[MUST]`s: none added or removed. F14 states the subject of F3's and replaces F9's fail-closed with a partial result
that cannot be read as complete. F15 and F16 read F12 and §5.6 at two more inputs. F17 reads §6.8's table at `register`.

**Seven questions.** Remove F14, and one written entity anywhere the naming reads blocks every withdrawal, and at a
kernel that returns nothing the identity keeps its roots. Remove F15, and losing an entry's bytes widens to
`default`. Remove F16, and a peer may deny the floor for a field that grants nothing. Remove F17, and authority to
install a handler at a pattern is authority to grant that handler anything. Band A, as §9.

**§8's property** is unchanged. F14 narrows what the naming reads to what can be honored, which is what the property
quantifies over.

---

## §15 Amendment 6 — 2026-12-08: when a withdrawal is complete, which stored authority the naming reads, what does not decode, F-13's code, and what `unregister` leaves

**Found closing the pass that built Amendment 5, at three kernels, five generated peers and the withdrawal model.**
Five wording questions, each answered from text already ruled. None moves an answer on the wire. One moves one line
at one kernel (§15.3).

### §15.1 F18 — a withdrawal is complete after a naming that reports itself complete

**The defect, found by the model.** F14 says a withdrawal *"is not complete while such an entry is stored"*, and its
rationale says *"until the entry is repaired or removed"*. Both are necessary conditions. Neither says what makes the
withdrawal complete, and read as sufficient they let it complete wrongly:

1. R holds root T1. A handler's grant is stored minted under T1. T1's issuance record is dropped (§5.1 permits it, and
   F6 keeps the grant live).
2. The grant's bound entity stops being held. The withdrawal writes R's entry and names: T1 is in no record, and the
   one entry resting on it cannot be judged, so nothing is named and the naming reports itself incomplete.
3. The bytes return (F15: *"the entry is then read as written"*). No unjudged entry is stored now, so by the letter the
   withdrawal is complete. The `revoke` ran on what was named, which is nothing.
4. The grant reads as written, T1 is unrevoked and valid, and the handler acts under R's authority after R's
   withdrawal.

**From first principles.** An entry that is repaired is a root the earlier naming never saw. Only a naming run after
the repair can see it, so completeness is a property of a naming's result, never of the store's state at some later
moment.

**F3's text, after F14's sentence *"…and reports that it is incomplete"*.** Add:

> A withdrawal is complete when a naming that reports itself complete has been followed by the `revoke` of every root
> it names; an entry repaired or removed is judged by running the naming again.

and F14's clause *"and a withdrawal is not complete while such an entry is stored"* is struck: the sentence above
states the condition, and states it as sufficient. The rationale's *"until the entry is repaired or removed"* (§14.1)
reads *"until a naming run after the entry is repaired or removed reports itself complete"*.

### §15.2 F14's parenthesis names the readers that honor an entry without its root's record

F14 lists *"each grant an extension stores for later use (§6.5)"* among the authority the naming reads. Every kernel
read the same three homes (`system/capability/grants/`, `system/capability/policy/`, `EXTENSION-IDENTITY`'s
`peer_config`), and none read an extension's stored tokens, for one reason: those tokens are chains a caller
presented, verified through root trust at each use (§5.5; `EXTENSION-COMPUTE`'s re-evaluation included, once its
proposal folds). A root honored only while its issuance record is held is reached by F3 through that record. **The
naming needs a home only for a reader that honors an entry by its `minted_under` without the root's record** (§5.1:
*"A stored entry carrying `minted_under` does not read its root's record"*), since that is the case F6 leaves live after
a drop.

**F3's text, F14's parenthesis.** It reads:

> (the authority this peer stores: an entry a reader at this peer honors by its `minted_under` without its root's
> issuance record (§5.1) — a handler's grant (§6.8 item 5), a policy entry, and an entry an extension stores and honors
> the same way — whichever operation or extension stored it. A token an extension stores and verifies at each use
> through root trust (§5.5, §6.5) is reached through its root's issuance record. An entity elsewhere that carries a
> field of that name is not authority, and the naming does not read it)

### §15.3 An entity at an authority home whose `data` is not a map does not decode

Two kernels read it two ways: as unjudged (the naming is incomplete), and as carrying no `minted_under` (it names no
root and the naming stays complete). **Unjudged.** *Does not decode* is a verdict of this implementation's decoder, not
a property of the bytes, and a withdrawal's completeness does not rest on the decoder being right: losing state never
widens what a peer honors (§1.12 P-12), and neither does a decoder that later reads what it once refused. An entity
that is not a map is the plainest case of one that does not decode. The cost is that a withdrawal stays incomplete
until the entity is removed, at a home that takes administration to write (§14.1).

**F3's text, F14's list.** *"one that does not decode"* reads *"one that does not decode (its `data` not a map
included)"*.

**Not required, and conformant:** a naming that lists such an entry as unjudged and still names a root its
`minted_under` bytes resolve to, whose grantee is the identity. Revoking a root of the identity being withdrawn ends
only authority the withdrawal was meant to end, and the result is still reported incomplete.

### §15.4 F-13's expected code

§13.1's row expects *"`403 capability_denied` (revoked)"*. §5.2's order emits revocation (`403 capability_revoked`,
step 4) before the issuance record (`403 capability_denied`, step 4b), so a revoked root answers `capability_revoked`
with or without its record, as F-5 already expects. The row is restated in §15.6. F-13 asserted the marker and root
trust at one kernel and the code at the others; every builder found the same.

### §15.5 `unregister` revokes nothing, and what a handler minted ends with its grant

A grant a handler mints on its own behalf (F17) carries `minted_under` that handler's grant. `unregister` unbinds the
handler and its grant and revokes nothing, so the minted grant stays live. **That is right.** Revocation is an act,
never a side effect of another operation (§2); F1 removed the one place a mint revoked, and an unbind that revoked would
be the same defect. The act that ends it exists: a `revoke` of the removed handler's grant, which is a token, ends
every entry minted under it (*Mints at a caller's request* rule 3; §5.1, a marker on any link).

**§6.2, after `unregister`'s authority sentence.** Add:

> `unregister` revokes nothing. A grant the removed handler minted on its own behalf carries `minted_under` that
> handler's grant, and ends with a `revoke` of it (*Mints at a caller's request*, rule 3).

**Considered, and not added:** bounding a mint that serves a caller *"by the principal's capability, within the serve
bound"*, so that §6.8's misclassification bound reaches mints. A `register` that serves a caller has already passed its
path check at the principal's capability and the serve bound together (§6.8 row 1, *Both MUST pass*), so the principal
holds `register` at that pattern, and the grant minted is one it could have installed itself on the wire. An own-behalf
`register` misfiled into row 1 therefore gives no party authority it did not hold. §6.8's bound is a statement about
path checks and stays one.

### §15.6 The rows

| row | input | expected | replaces |
|---|---|---|---|
| **F-13** a marker outlives its token's expiry, in process | R holds T1; T1 is revoked; the peer's clock is set past T1's `expires_at`; T1's record is held; the peer runs every marker housekeeping it has; the clock is set back before T1's `expires_at`; T1 is presented | **`403 capability_revoked`**. Control: T1's record dropped and no stored entry resting on T1 → **`403 capability_revoked`** while the marker stays, and **`403 capability_denied`** at root trust once neither is held | §13.1's F-13 |
| **F-14 (c)** an entry that returns is judged by a fresh naming, in process | R holds T1; a handler grant is stored minted under T1; T1's record is dropped; the grant's bound entity is not held. Withdraw R. Restore the bytes, then name again | the first naming **does not include T1 and reports itself incomplete**; the second **includes T1 and is complete**; after its `revoke`, the handler's next access under its grant is **refused**. Control: the first naming's result alone is not read as a complete withdrawal | new (F18) |
| **F-14 (d)** an entity at an authority home that is not a map, in process | R holds T1, recorded; an entity whose `data` is a text string is bound at a policy path; the naming for R | **includes T1 and reports itself incomplete** | new (§15.3) |

### §15.7 What moves, per peer, and the ledger

| | F18 | §15.2 | §15.3 | §15.4 | §15.5 |
|---|---|---|---|---|---|
| withdrawal | a caller completes only on a naming that reports itself complete; each naming is a fresh call | nothing: every kernel reads these homes | an entity at an authority home that is not a map is unjudged | — | — |
| `unregister` | — | — | — | — | nothing |
| a check set | F-14 (c) | — | F-14 (d) | F-13 restated | — |

Read in the pass's reports, 2026-12-08: every kernel and generated peer returns a naming per call, so F18 moves no
code; one kernel reads an entity that is not a map as naming no root, and moves one line.

`[MUST]`s: none added or removed. F18 states the completeness F3's naming `[MUST]` was written for; §15.2 states which
readers F14's subject names; §15.3 reads *does not decode* at one more input; §15.4 corrects a row; §15.5 states what
two landed rules already decide. **Seven questions.** Remove F18, and a withdrawal reads complete after an entry returns
that no naming has seen. Remove §15.2, and the parenthesis names a home whose tokens the naming never needs to read.
Remove §15.3, and two peers report one store two ways. Band A, as §9. `entity-core-formalization`'s
`WithdrawalJudgeRenamed` and `WithdrawalJudgeRenamedUnheld` are the model of F18, and `WithdrawalJudgeLatched` the
reading it closes.

---

## §16 Folded — 2026-12-08

**F1–F18 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.10**, as DRAFT 1 with Amendments 1–6, with `ENTITY-CHANNEL-PLAIN` 1.7
(F5; 1.6 named the withdrawn refusal of `renew` at 0.8.4.4 and is not reused). Folded with
`PROPOSAL-POST-0.8.4-G-A-GRANT-SCOPED-AWAY-FROM-THIS-PEER-AUTHORIZES-NONE-OF-ITS-PATHS` and
`PROPOSAL-POST-0.8.4-H-A-CAPABILITY-IS-A-CAPABILITY-TOKEN-AT-EVERY-LINK-OR-THE-TYPE-SEPARATES-NOTHING`, one revision.
`entity-system-architecture` folds `EXTENSION-NETWORK` §6.6's proposal and the four-sites companion with it.

**The fold condition, as met** (two implementations built, the rows driven):

- **Three ground-up kernels built every item.** F-1 to F-6 are driven on the wire at all three at both hash formats,
  `plain` included, 0 F (go `ROUTING-2026-12-07-d-entity-system-architecture-F-IS-BUILT-AT-ALL-THREE-KERNELS-EXIT-0-AT-BOTH-FORMATS-AND-ONE-CLAUSE-OF-6-7-ITEM-5-IS-THE-ONE-SENTENCE-NOT-BUILDABLE-AS-WRITTEN`).
  F-7 to F-17 run in process at all three, each red under a stated mutation (go
  `ROUTING-2026-12-08-a-entity-system-architecture-THE-PASS-CLOSES-F-AM-5-G-AM-3-H-AM-2-AND-THE-COMPUTE-PROPOSAL-HOLD-AT-THREE-KERNELS-EXIT-0-Q-1-PASSES-EVERYWHERE-AND-F17S-SHAPE-IS-AT-SIX-MORE-SITES`
  §2). The gate at the last pass exits 0 at every kernel and format run, pass 1 over 1972 checks at
  `sha256:fab7e8e5…bedeea6`, 0 F, no skip but one kernel's declared row.
- **Generated implementations:** five peers from one generator built F1–F17 and F-14 (c), and measure 1042 · 0 F
  each. One generation lineage: consistency, not a second reading.
- **The model:** `entity-core-formalization`'s `Withdrawal` holds §8's property through Amendment 5, and signed off
  Amendment 5 on the condition of the sentence F18 states, which this fold carries.
- **Amendment 6's rows are newer than the measurement.** F-13 restated asserts what every builder already asserted
  (the core's order). F-14 (c) is built at the five generated peers; at the kernels each naming is a fresh call, read
  in the pass reports, not driven as a row. F-14 (d) matches one kernel as built and moves one line at another; the
  third kernel and the generated peers have not stated their reading of an entity that is not a map. Disclosed here; none changes an answer on the wire.
- **No independent check set has driven these rows.** They are the anchor's and the kernels' own.

**What each item changed** (`ENTITY-CORE-PROTOCOL` unless named):

| item | sites |
|---|---|
| F1 | §4.2, the bullet *The authenticate exchange delivers …*: the replace-revoke `[MUST]` is replaced by *A mint revokes nothing* `[MUST]` |
| F2 | §5.1 *Revocation model*: the list of operations that revoke; *A renewal never implies revocation (§4.2)* |
| F3, F7, F9, F10, F11, F14, F18 | §6.2 *Withdrawal reaches live connections*: the naming `[MUST]` (every unrevoked root, through its record or a stored chain, whatever the chain's other links), the stored authority it reads, what it does with an entry it cannot judge, when a withdrawal is complete, and its scope against a delegated link |
| F4 | §4.0, after the second invariant |
| F5 | `ENTITY-CHANNEL-PLAIN` §5, the *injected `connect` operations* row |
| F6 | §6.8 *Dispatch-time grant validation* item 5 (no record re-read); §6.2 *Withdrawal*: *`revoke` ends it and what was minted under it. Dropping its record ends the token only* |
| F8 | §6.2 *Mints at a caller's request* rule 3; §6.2 `configure` |
| F12, F15 | §6.2 `configure`: an entry that does not decode, or whose bound entity is not held, is dead |
| F13 | §6.2 *`revoke` and `configure` are authorized on the path they write*: a null caller capability is no authority |
| Am. 4 | §5.1, after *A record never un-revokes*: a peer does not drop a marker while anything it ends is held `[MUST]` |
| F16 | §4.4 *A handshake mint's lifetime*: a `ttl_ms` that does not decode is absent |
| F17 | §6.2 `register` pseudocode (`authority_of_this_access`, `own_act`, the `403 capability_denied` at no authority); §6.2 *Mints at a caller's request*, the own-acts paragraph; *Grant issuance contract*; *Handlers handler — write authorization* |
| Am. 6 §15.5 | §6.2 `unregister`: revokes nothing; what a handler minted ends with a `revoke` of its grant |

**Homes the draft did not list, found folding** (searched by subject: *replac*, *one live*, *at most one*, *revok*,
*minted_under*, *issuance record*, *null*, *peer's own*, over this repository's `specs/`, the suite included):

| home | what the text now says | why |
|---|---|---|
| §4.4 *A handshake mint's lifetime*, *An entry that is expired, or whose `minted_under` is expired or revoked …* | the dead entry is named once, by §6.2 `configure`'s list (a chain link not valid or revoked, not decodable, not held) | the sentence restated `configure`'s predicate, which F8, F12 and F15 changed |
| §6.2 *Grant issuance contract*; *Handlers handler — write authorization* | the bound and `minted_under` come from the authority the access runs under | each restated *the registrant's presented capability*, which F17 replaced |
| §6.2, the own-acts paragraph | a handler that mints on its own behalf is not the peer's own act; rules 1–3 apply with its own grant | F17's first principle, stated where the own act is defined |

**Wording at the fold.** F14's parenthesis (as §15.2 restates it) is its own sentence after the naming `[MUST]`, so the
bolded rule stays one clause. *"An identity can hold several"* reads *"several roots"*.

**Superseded with this fold:** `PROPOSAL-POST-0.8.3.33-P-A-TOKEN-A-NEW-MINT-REPLACES-IS-REVOKED-SO-WITHDRAWAL-CAN-NAME-WHAT-IS-OUTSTANDING`
§4, and `PROPOSAL-POST-0.8.3.39-B-ONE-LIVE-HANDSHAKE-TOKEN-IS-KEYED-ON-THE-RECORD-AND-ONCE-SURVIVES-A-CLOCK-THAT-STEPS-BACK`
B1 and B4. B3 stands. Each records it in its own status line; this repository keeps no `superseded/` directory.

## Cell disclosure

**Read from:** `entity-core-keystone` `8d0d0631` `2026-12-08` — `tools/scope-cell-table.py` (last changed `b4ef8f68`).

**No cell:** no cell's relation changes. The table's functions are `check_permission`, `check_path_permission` and
`scope_subset`. F1–F3, F6–F16 and Amendment 4 change what a mint revokes, what a withdrawal names, and how a stored
entry is read, which no scope relation reads. **F17 changes an operand, not a relation:** `register`'s rule 1 still
calls `scope_subset` (the L3 cells), now against the authority the access runs under, which for an own-behalf
`register` is the handler's grant rather than a null. F-17 drives that operand in process at the three kernels; no
L3 cell's vector moves.
