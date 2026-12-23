# PROPOSAL — post-0.8.3.33 -I: the sender checks that the target minted a presented credential, and the target decides what it covers

**Status:** IMPLEMENTED — DRAFT 1 with the §6 amendment folded at `ENTITY-CORE-PROTOCOL` 0.8.3.37 (2026-11-25; §8). **§7 did not fold:** it is built nowhere, and folding it found a defect in its own table, so it moved to its own proposal, `PROPOSAL-POST-0.8.3.37-A-AT-THE-SENDER-A-CHAIN-CHECK-THAT-READS-THE-CLOCK-IS-THE-TARGET-S` (§8). Was: DRAFT 1 — 2026-11-16, amended 2026-11-17 (§6) and 2026-11-19 (§7), for build.
**Tier:** core.
**Requirement:** on an outbound sub-dispatch, the sending peer confines **its own handler** (§6.8), and the target
decides **its own credential**. No rule may require the sender to evaluate something only the target can evaluate.
**Origin:** `entity-core-go`
`ROUTING-2026-11-16-f-entity-system-architecture-both-fixes-and-the-subscription-fix-are-built-and-checked-at-three-seats-and-building-them-found-two-spec-gaps`
§3.1 (G-16f-1), found by building EXTENSION-SUBSCRIPTION §1.2's presented `deliver_token`.
**Layer:** core §1.4 (the PD-2 block: the boxed rule, *The presented credential MUST be verified*, the frame
paragraph), §9 (the *Outbound sub-dispatch authorization* row).
**Supersedes:** in part, the coverage clause of `PROPOSAL-THE-HANDLER-GRANT-IS-THE-DISPATCH-GATE-AND-A-TARGET-MINTED-CREDENTIAL-RELAXES-ONE-DIMENSION`
(`E1`, folded 0.8.2.19). `E1`'s gate, that the handler's grant decides all four dimensions, is kept whole.
**State:** removes one requirement. Adds none.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **I1** | A presented credential relaxes Dimension 4 to the target when the target **minted it for this peer**: the chain verifies, its root is a single-signature root whose `granter` is the target, and its leaf `grantee` is this peer. **The sender MUST NOT refuse on the credential's own dimensions, expiry or revocation.** Those are the target's to judge, on arrival | §1.4 PD-2 |
| **I2** | The frame paragraph binds only what the sender still reads: the root-trust rule, in the target's frame | §1.4 |
| **I3** | The §9 row restates I1 | §9 |

## §1 The defect: the sender is required to evaluate an input it cannot have

§1.4 requires a presented credential to *"additionally authorize the request on its own four dimensions"* at the
**sender**. Dimension 1 is a handler pattern, and the target resolves that pattern by walking **its own** handler
table (§6.6). The sender cannot see that table, which is why §1.4 already says that on an outbound sub-dispatch
*"Dimension 1's handler pattern is the peer-relative path component of the target uri"*.

The two peers then read the same credential against different inputs. A delivery to `/{T}/system/inbox/alice`
resolves at the target to the handler at `/{T}/system/inbox`.
- A credential naming `system/inbox` matches at the target. At the sender it is compared with `system/inbox/alice`
  and fails (§5.4: an exact pattern matches only itself).
- A credential naming `system/inbox/*` matches `system/inbox/alice` at the sender. At the target it is compared
  with `system/inbox` and fails.

**No credential passes both checks.** Any uri that carries a suffix past the handler's location hits this: an
inbox delivery, and any other request that addresses a sub-path. It surfaced only when a seat first presented a
`deliver_token`, since every earlier presented credential named an exact handler path.

## §2 Why the clause is there, and why that reason no longer applies

The clause comes from `0.8.2.17`'s γ ruling, where the presented credential **was** the authority: *"authorized by
that capability's own four dimensions, and the handler's `peers` scope is not consulted"*. While it was the
authority, the sender had to check that it covered the request.

`0.8.2.19` (`E1`) changed that. **The handler's grant decides all four dimensions, and the credential relaxes
Dimension 4 only.** `E1`'s own argument for relaxing Dimension 4 is that *"the party that decides what may be done
at a peer is that peer and it has already decided"*, and γ said the same: *"the receiver is the granter. It knows
exactly what it authorized, to whom, and for which handler and operation."* The coverage clause carried over from γ,
and once `E1` had made the credential a relaxation instead of an authority, nothing argued for it any more.

## §3 What the sender still has to check, and why

The sender's check exists to confine **this peer's handlers**: which handler may send what, and to which peers.
Dimensions 1–3 of the handler's grant answer *what*, unchanged. Dimension 4 answers *to which peers*, and it bounds
where a handler can send this peer's data. A credential relaxes it only if it proves **the target invited this
peer**. That is a property of the credential's origin, and the sender can decide it alone:

- the chain verifies (§5.5's signature and attenuation walk);
- the root is a **single-signature** root whose `granter` is the target (the multi-signature rule of 0.8.2.19
  stands unchanged);
- the leaf `grantee` is this peer.

Without these checks, any well-formed credential would let a handler send to any peer, and the check would confine
nothing. With them, a handler reaches only peers that minted this peer a credential, and only with what its own
grant allows.

**Everything else is the target's.** Whether the credential covers this request, whether it has expired, and
whether it has been revoked are all decided at the target, which holds the handler table, the revocation markers
and the clock that count (§5.5; revocation at the sender is already advisory, 0.8.3.26). A sender that also judged
them would hold an opinion the target need not share. That is the cross-peer divergence §1 measures.

## §4 What this costs, stated so it is ruled knowing it

- **A request the target will refuse now leaves the sender.** An expired, revoked or non-covering credential
  that the target minted for this peer gets a `403` from the target instead of a local refusal. The data in that
  request reaches a peer that once invited this one. It is still bounded by the handler's grant on Dimensions 1–3.
- **No new acceptance anywhere.** The target's check is unchanged, and so are the handler's grant and the
  confused-deputy rule (§6.2, and the paragraph after the PD-2 block).
- **A sender MAY still choose which of its credentials to present** (§9 *Remote capability management*, internal to
  the implementation). Choosing is not refusing: a sender that holds a credential the target minted for it does not
  refuse the dispatch because its own reading of that credential's dimensions found no match.

## §5 Proposed text

**§1.4, the boxed rule.** Replace:

> … relaxes Dimension 4 — and only Dimension 4 — to the peers that credential covers, and must additionally
> authorize the request on its own four dimensions `[MUST]`.

with:

> … relaxes Dimension 4 — and only Dimension 4 — to the target `[MUST]`. **What the credential covers is the
> target's to decide, on arrival.**

**§1.4, *The presented credential MUST be verified*.** Replace the paragraph's list with:

> The capability **chain verifies** (§5.5); its **ROOT** is a single-signature root whose `granter` resolves to
> the **target peer's** identity (§3.6); and its **leaf** `grantee` resolves to the **local peer's** identity. **A
> credential failing any of these is not presented authority**, and the sub-dispatch is decided on the handler's
> grant alone, unrelaxed. **The sender MUST NOT refuse a credential that passes them on its own `handlers`,
> `operations`, `peers` or `resources`, its expiry, or its revocation:** the target holds the handler table, the
> markers and the clock those checks read, and a sender's reading of them is an opinion the target need not
> share. On an outbound sub-dispatch the sender cannot know which handler the target resolves (§6.6), so no
> sender-side reading of Dimension 1 agrees with the target's on a uri that carries a suffix.

**§1.4, the frame paragraph.** Keep the rule (*evaluated in the target's frame*) and scope it to the root-trust
read: drop the sentence on Dimension 4's default for an absent `peers` field, which the sender no longer evaluates.

**§9, *Outbound sub-dispatch authorization*.** In *"The credential MUST be verified — … valid, not revoked (…),
and covering the request on its own four dimensions"*, replace from *"valid"* to *"dimensions"* with *"its chain
verified; its validity and what it covers are the target's"*. The COMPOSE / BYPASS vector stands unchanged: a
valid credential presented to a handler whose own grant does not cover the request MUST be refused.

## §6 The checks this moves

| row | today | under -I |
|---|---|---|
| credential rooted at a peer other than the target | refused at the sender | **unchanged** |
| leaf `grantee` is not this peer | refused at the sender | **unchanged** |
| handler's grant does not cover the request, valid credential (COMPOSE/BYPASS) | refused at the sender | **unchanged** |
| credential the target minted, **revoked** at the target | refused at the sender, or at the target (advisory) | **sent; refused at the target**, `403` |
| credential the target minted, **expired** | refused at the sender | **sent; refused at the target**, `403 capability_expired` |
| credential the target minted, **not covering** the request | refused at the sender | **sent; refused at the target**, `403` |
| delivery to `system/inbox/{name}` under a `deliver_token` naming `system/inbox` | **refused at the sender**: no token passes both | **delivered** |
| credential the target minted, a single grant whose `peers` or `constraints` is **unreadable** (§3.6) | refused at the sender | **sent; refused at the target**, `403`. Readability is a question about what a grant authorizes, and §3.6 rule 2 applies it at every authority decision. The sender no longer decides authority from the credential's grants, so it has nothing to apply it to. The target does, on arrival |
| delegated credential whose child link carries an **unreadable** grant | refused at the sender | **unchanged: not presented authority.** The chain walk's attenuation step (`grant_subset`, §5.6) is a structural check the sender keeps, and §3.6 rule 2 fails an unreadable link there |

A row that measures what reaches the target, or what the target does, is unaffected by the move. A row that
asserts the sender refused will change verdict, and it is the row that changes, not the peer.

## §7 Amendment (2026-11-19): what *"the chain verifies"* keeps at the sender

**Keystone F283**, from building this five times: *"the chain verifies (§5.5)"* names expiry among what the sender
drops and says nothing of `not_before`, `max_delegation_ttl`, or a child's `expires_at` against its parent's. Five
peers read it four ways. No check observes the difference today; the target refuses on arrival either way.

**The line is the one §3 already draws: a check the sender keeps compares signed values with each other; a check it
drops reads the sender's own clock.** The first kind has one answer everywhere, because it reads only the bytes. The
second has the target's answer at the target, against *"the clock that counts"* (§3), and the sender's opinion of it
is the divergence §1 measures.

| check (§5.5, §5.6) | reads | at the sender |
|---|---|---|
| signatures, linkage, the grantee resolves, depth (§4.10 (b)) | the bytes | **kept** |
| attenuation, `grant_subset` (§5.6) | the bytes | **kept** (as §6's last row already says) |
| a child's `expires_at` no later than its parent's; `max_delegation_ttl` against the child's own `created_at` and `expires_at` | the bytes | **kept** |
| `expires_at` against now, `not_before` against now, a `created_at` later than now plus `S` | the sender's clock | **dropped: the target's, on arrival** |

**Proposed text, added to §5's §1.4 replacement**, after *"…its expiry, or its revocation"*: *"Of the chain's checks
(§5.5), the sender keeps those that compare the credential's signed values with each other: signatures, linkage,
attenuation, depth, and the delegation caveats' bounds between a link and its parent. It MUST NOT refuse on any check
that reads its own clock: `expires_at`, `not_before`, or a `created_at` later than now plus `S`."*

**What moves:** nothing at the target. At the sender, a peer that refused on `not_before` stops; one that kept
`max_delegation_ttl` or the parent-expiry bound is already right. A row for it drives a target-minted credential whose
`not_before` is in the sender's future and asserts that it reaches the target.


## §8 Folded — 2026-11-25 (DRAFT 1 and §6; §7 moved out)

**Validated.** DRAFT 1 is built at the sender at all three reference implementations, read in source at go `58f25044`,
rust `4f091e3`, py `5c1f580` (2026-11-25): each one's presented-credential predicate checks the leaf `grantee`, verifies
the chain's structure in the target's frame, and refuses a multi-signature root, and none judges the credential's
dimensions, expiry or revocation. The §6 rows, by how each is driven:

| §6 row | driven across implementations, with the seat under test as the SENDER | otherwise |
|---|---|---|
| rooted at a peer other than the target | ✅ at all three (one implementation's gate, core profile pass) | unit at all three |
| leaf `grantee` is not this peer | — | unit at two |
| COMPOSE / BYPASS | ✅ at all three | unit at all three |
| revoked at the target | only with one implementation as the sender; the row asserts *not delivered*, not where | unit at two |
| expired | — | unit at all three |
| not covering | — | unit at all three |
| delivery to `system/inbox/{name}` under a credential naming `system/inbox` | only with one implementation as the sender | unit at one |
| a single grant with an unreadable `peers` or `constraints` | ✅ at all three | unit at one |
| a delegated credential whose child link is unreadable | — | — |

**So the rule's acceptance half is driven across implementations only where one implementation sends.** The other two
build it, and by inspection their predicates cannot refuse on a dimension, because they no longer read one. That is
a claim from source, not from a check, and it is the fold's open debt: rows for *expired*, *not covering*, *revoked* and
the inbox delivery, each with every seat as the sender. That is cohort-consistent at best, not independent convergence.

**Points the draft did not spell out, found while folding:**

| point | what the text now says | why |
|---|---|---|
| §6.2 *Capability validity* — *"whenever a capability is checked … at a sub-dispatch — it MUST be valid"* | a credential a sender presents to another peer is the exception: its validity is the target's | **a second home §5 did not list.** Unamended, it restates exactly the sender-side expiry check I1 removes |
| §1.4's paragraph on which frame each arm canonicalizes in — *"on the presented credential, both sides canonicalize in the target's frame"* | the presented credential's dimensions are not read at the sender; its chain verifies in the target's frame | the canonicalization it governed no longer happens |
| §1.4's paragraph on the credential's frame | scoped to the chain's verification, and the Dimension 4 default sentence dropped | I2, as §5 said |
| §4's *"a sender MAY still choose which of its credentials to present"* | in §1.4 beside the rule | it is what keeps *choosing* from being read as *refusing* |
| §9.1's row | the §6 rows as what a check set drives | the floor is what an implementer builds from |

**Second homes read, and unchanged.** §1.4's *Presented* bullet and the authority-provenance paragraph say *relaxes
Dimension 4* and nothing about coverage. §1.4 *Dimension 1's handler pattern is the peer-relative path* still binds the
handler's grant. `EXTENSION-CONTINUATION` §4.2 validates a cross-peer `dispatch_capability` at the target (*"advance-time
`VerifyChain` at B"*), which is this rule. `GUIDE-CONFORMANCE` §7a's COMPOSE / BYPASS discriminator stands. Searched by
subject (*presented*, *target-minted*, *relaxes*, *covers*) across this corpus's `specs/` and
`entity-system-architecture`'s `specs/` and `guides/`.

**Not folded here, and why.**
- **`EXTENSION-SUBSCRIPTION` §3.1 step 2** (`grants_access(deliver_token, deliver_to.uri, …)` at subscribe) is this
  rule's extension instance and carries §1's defect at subscribe time. Its fix is
  `PROPOSAL-THE-PUBLISHER-CHECKS-THAT-THE-INBOX-S-PEER-MINTED-THE-DELIVER-TOKEN-AND-THE-INBOX-DECIDES-WHAT-IT-COVERS`
  (`entity-system-architecture`), which has its own fold condition: a cross-peer delivery row in both directions.
- **§7.** It is built nowhere and no row drives it. Folding it found that its table classes `max_delegation_ttl` as a
  check that reads the bytes, while §5.7 measures `child_ttl` from `min(created_at, now + S)`, a read of the clock for
  any link dated past `now + S`. One implementation also refuses that link at the sender, as §5.7's *a delegate cannot
  choose its own lifetime* reads when nothing scopes it. Both go to
  `PROPOSAL-POST-0.8.3.37-A-AT-THE-SENDER-A-CHAIN-CHECK-THAT-READS-THE-CLOCK-IS-THE-TARGET-S`.

## Cell disclosure

**Read from:** `entity-core-keystone` `95a7f7da` `2026-11-23` — `tools/scope-cell-table.py`.

**No cell:** the fold removes the sender's reading of a presented credential's dimensions, expiry and revocation. The
handler's grant is still evaluated by `check_permission` with all four dimensions, through the cells the table already
holds (the `L1-*` cells, whose `peers` rows the table notes are live only on the outbound class), and no scope-matching
decision on any grant changes. The table enumerates scope evaluation of a grant; which capability a call site
evaluates is not one of its axes.
