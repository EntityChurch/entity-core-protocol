# PROPOSAL — post-0.8.3.33 -J: a mint at a caller's request is bounded by the caller's delegation caveats

**Status:** **BANKED 2026-11-16, at DRAFT 1, unrouted.** Shelved by the operator: not worth the work this round. To be picked up after the round, or folded into `-H` DRAFT 7. Not yet walked through the authority scenario set.
**Tier:** core.
**Requirement:** a holder restricted from delegating cannot obtain, from this peer, a token that it, or anyone else,
may use or delegate outside that restriction. The landed rules 1–3 of §6.2 *Mints at a caller's request* bound
scope, time and revocation. **Nothing bounds delegation**, so the one restriction an owner sets explicitly is
bypassed by asking the peer to sign.
**Origin:** arch backlog I-9 (go `ext/role` `assign`, conformant to `EXTENSION-ROLE` 2.9). Carries over
`PROPOSAL-POST-0.8.3.33-E-A-ROOT-ISSUED-UNDER-A-PRESENTED-CAPABILITY-CARRIES-WHAT-REMAINS-OF-ITS-DELEGATION-CAVEATS`
(keystone F239), which was declined only because `-H` was to make it unnecessary. `-H` is not ready, and the hole
is in the landed text now.
**Layer:** core §5.7, §6.2 (`request` step 4; *Mints at a caller's request*; the `register` algorithm).
**Relation to `-H`:** `-H` removes the peer-signed mints this proposal bounds. When `-H` folds, this rule's subject goes
away and its requirement stays. `-H` is graded against it.
**State:** no new type, field or error code. `check_delegation_caveats` is unchanged. Verification is unchanged.

---

## §0 The hole, in two shapes

Let P hold L, whose chain forbids P to delegate (`no_delegation`, or `max_delegation_depth` used up).

1. **A mint for someone else.** P asks the peer to mint for a third party G: a ROLE `assign` naming G, an IDENTITY
   controller capability, or any extension token whose grantee is not P. The mint is a **root**, with no parent, so
   §5.7's per-link check never runs on it. G holds a peer-signed token P could not have signed. *Read at go
   `issueRoleDerivedCap`, `89eeb7a9`.*
2. **A mint for oneself, lent on.** P calls `request` and receives a root T ⊆ L with no caveats. P then signs a child
   of T for G, and Layer 1 finds no caveats on T. `register` has the same shape (a handler grant with none), and so
   does `configure` (a policy entry, which has no caveats field, and from which every handshake mints a root).

**Both shapes defeat every restriction §5.7 defines:** `no_delegation`, `max_delegation_depth` and
`max_delegation_ttl`.

## §1 Edits

### J1 — §5.7: what a chain still forbids its leaf's holder (new paragraph, after the depth example)

`-E`'s E1, unchanged:

> **What a chain still forbids its leaf's holder `[MUST]`.** Let L be a valid capability and `[c0 = L, c1, …, cn]` its
> chain, leaf to root. For each link `ci` whose caveats define `max_delegation_depth = m`, the **allowance** of `ci`
> is `m − i`. The **remaining depth** of L is the least allowance over every link that defines one, and is undefined
> when none does. **What L's chain still forbids** is L's own `delegation_caveats` block, carried as it is, unknown
> keys included, with two changes: `max_delegation_depth` is set to the remaining depth when that is defined, and
> `no_delegation` is set to `true` when the remaining depth is 0. When L carries no block and no link defines a
> depth, it forbids nothing. A `max_delegation_depth` in L's own block that is not a non-negative
> integer is unreadable, and a mint under L is refused **403 `capability_denied`**.

### J2 — §6.2 *Mints at a caller's request*: rule 4 (new)

> 4. **Delegation.** It is bounded by what the presented capability's chain still forbids (§5.7):
>    - **A mint whose grantee is not the caller is a delegation by the caller.** It is refused **403
>      `capability_denied`** wherever §5.7's `check_delegation_caveats` would refuse a child of the presented
>      capability naming that grantee, with the mint's `expires_at`. A mint it admits carries, as its
>      `delegation_caveats`, what that child's chain would still forbid.
>    - **A mint whose grantee is the caller, or this peer** — `request`'s token, `register`'s handler grant — carries
>      what the presented capability's chain still forbids as its `delegation_caveats`.
>    - **A policy entry has no `delegation_caveats` field**, so a `configure` under a presented capability whose chain
>      still forbids anything is refused **403 `scope_exceeds_authority`**. Every handshake and `renew` would otherwise
>      mint a root without them.
>
> A caller restricted from delegating cannot get the peer to delegate for it, and cannot get a token that has shed
> the restriction.

The paragraph's opening sentence, *"it is attenuated from the caller's presented capability"*, already covers every
mint at a caller's request, extension mints included. Rule 4 reaches `EXTENSION-ROLE` `assign` and
`EXTENSION-IDENTITY`'s controller capability without any change to their text, since both cite this paragraph.

### J3 — §6.2 `request` step 4

> 4. Mints a token with the request's `grants`, with `expires_at` bounded as below, **and with what the caller's
>    presented capability's chain still forbids as its `delegation_caveats` (*Mints at a caller's request*, rule 4)**.

### J4 — the `register` algorithm

After rule 1's check: `delegation_caveats: still_forbidden(presented) if presented else absent   ; rule 4`.

### J5 — §5.7, last paragraph (wording)

`-E`'s E4: *"Unknown fields in the `delegation_caveats` block … not enforced by peers that do not understand them"*
contradicts the same section's *"an unknown key in it denies the link"* (0.8.3.26). It becomes: *"An unknown field in
the `delegation_caveats` block is preserved on forwarding and denies the link at every peer that does not understand
it (above)."*

## §2 Considered and not taken

- **`-H`'s H4 now** (close the list of what the peer's key signs). It is the fix by construction, but it takes the
  mints away and so needs `-H`'s chain model. That is the next track, not a fix.
- **Copying L's block verbatim.** It loses every ancestor's depth limit (`-E` §2).
- **Refusing every `request` under a caveated capability.** A mint for oneself is not a delegation. The holder is
  the same, and the caveats travel with the token.

## §3 Required checks

| id | check |
|---|---|
| **C-J1** | P holds L with `no_delegation`. A mint at P's request naming G ≠ P (ROLE `assign`, or any extension mint for a third party) → **403 `capability_denied`**, and nothing is minted |
| **C-J2** | As C-J1 with L at `max_delegation_depth: 2`. The mint is admitted and carries `max_delegation_depth: 1` |
| **C-J3** | `request` under L with `no_delegation` → `200`, and the token has `no_delegation: true`. A child of it, presented → **403 `capability_denied`** |
| **C-J4** | `request` under L whose parent sets `max_delegation_depth: 2` → the token has `max_delegation_depth: 1` |
| **C-J5** | `request` under L with no caveats in its chain → the token has no `delegation_caveats` (no change where nothing is forbidden) |
| **C-J6** | `configure` under L whose chain still forbids anything → **403 `scope_exceeds_authority`**, and nothing is written |
| **C-J7** | `register` under L with `no_delegation` → the stored grant carries `no_delegation: true` |

C-J3 to C-J6 drive over the wire with no extension. C-J1 and C-J2 need ROLE, or another extension that mints for a
third party. C-J7 needs `register` at a caller's request.

## §4 What changes for peers

- **One computed block** (J1) on four mint sites: `request`, `register`, and each extension mint.
- **One refusal** for a third-party mint, and **one** for `configure`.
- No new type, field or code. Nothing in verification changes.
