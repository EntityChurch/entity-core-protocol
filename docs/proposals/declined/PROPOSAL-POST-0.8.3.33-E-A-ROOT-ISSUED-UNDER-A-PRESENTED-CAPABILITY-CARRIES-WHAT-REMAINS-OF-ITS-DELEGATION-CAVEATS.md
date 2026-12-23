# PROPOSAL — post-0.8.3.33 -E: a root issued under a presented capability carries what remains of its delegation caveats

**Status:** **DECLINED 2026-11-13.** Superseded by `PROPOSAL-POST-0.8.3.33-H-A-PEER-SIGNS-A-ROOT-ONLY-ON-A-ROOT-S-AUTHORITY-AND-WHAT-A-DELEGATE-CAUSES-IS-A-CHAIN`. It is a fourth partial copy of `parent` onto a root; under `-H` no root is cut under a presented chain, so there is nothing to carry caveats onto (`-H` §5).
`-D`.
**Tier:** core.
**Requirement:** a holder that may not delegate a capability cannot obtain, from this peer, a token it may delegate.
Every operation that issues root authority under a presented capability carries forward what that capability's chain
still forbids.
**Origin:** keystone F239 (keystone `ROUTING-2026-11-12-d-entity-core-go-a-converged-m1-mint-refuses-with-no-live-cause-background-issuance-is-its-own-grant-and-request-already-strips-caveats`,
carried in go `ROUTING-2026-11-12-j-entity-system-architecture-entity-core-keystone-d-draft-2-converged-with-keystone-split-mint-request-carries-caveats-and-the-delivery-mint-is-neither-half`
§2, ask A-12j-2), and go's G-12j-2 on how the remainder is computed (A-12j-4).
**Layer:** core, §5.7 (E1, and E4's wording), §6.2 (`request` step 4, *Mints at a caller's request*, `configure`, the `register` algorithm).
**Overturns:** nothing that is right today. A root cut under a caveated capability stops being delegable.
**State:** no new type, field or error code. **Changes verification:** no. `check_delegation_caveats` is unchanged.
**Grading** (`PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`): DC-12, DC-13,
DC-17, DC-19 (§4).

**Term:** remaining caveats — the `delegation_caveats` a root issued under a presented capability carries, computed from that capability's chain so that what the chain forbids its leaf's holder, the root forbids its holder

---

## §0 What is wrong, measured

1. **`request` drops the caveats of the capability it is bounded by.** §6.2 step 3 bounds `grants` by the presented
   capability, and step 4 bounds `expires_at` by it. Nothing carries its `delegation_caveats`. The token is a root
   (`parent: null`), so §5.7's per-link check, which is how a caveat binds, never sees the chain the token was cut from.
   *Read at go `ext/capability/handler.go` (`handleRequest`), whose token has no `DelegationCaveats`.*
2. **So a caveat is one call deep.** P holds L with `no_delegation`. P calls `request` for itself and receives root T
   ⊆ L, with no caveats. P lends T to G (a child signed by P, §5.5). Layer 1 checks T's caveats, finds none, and admits
   G. **Every restriction §5.7 defines is defeated this way:** `no_delegation`, `max_delegation_depth`, and
   `max_delegation_ttl`.
3. **`register` and `configure` have the same shape.** `register` mints a handler grant attenuated from the presented
   capability (*Mints at a caller's request*, rule 1) and copies no caveats, so a handler installed under a
   `no_delegation` capability holds a grant that any mint from it treats as delegable. `configure` writes a policy
   entry, which has no caveats field at all, and every later handshake mints a root with no caveats from it (§4.4).
4. **The landed rule for caveats is per link and nothing else.** §5.7 says *"a child … cannot escape a
   parent's constraints because the chain verification checks every ancestor"*. That holds for a chain. A root cut
   under a chain is not in it.

**The failure this proposal prevents (DC-12):** a holder restricted from delegating obtains, from the peer that
restricted it, a token it can delegate.

## §1 Edits

### E1 — §5.7: the remaining caveats of a capability (new paragraph, after the depth example)

> **What a chain still forbids its leaf's holder `[MUST]`.** Let L be a valid capability (presented, or a handler's grant) and
> `[c0 = L, c1, …, cn]` its chain, leaf to root. For each link `ci` whose caveats define `max_delegation_depth = m`,
> the **allowance** of `ci` is `m − i`: the links `ci` still permits below L. The **remaining depth** of L is the
> least allowance over every link that defines one, and is undefined when none does. The **remaining caveats** of L
> are L's own `delegation_caveats` block, carried as it is, unknown keys included, with two changes:
> `max_delegation_depth` is set to the remaining depth when that is defined, and `no_delegation` is set to `true`
> when the remaining depth is 0. When L carries no block and no link defines a depth, there are no remaining caveats. A `max_delegation_depth`
> in L's own block that is not a non-negative integer is unreadable: the block is restriction-bearing (§2.10), and
> an issue under L is refused **403 `capability_denied`**.
>
> *Why only L's own block is carried, and not its ancestors'.* An ancestor's `no_delegation` or unknown key would
> already have refused the link below it, so in a valid chain only L can carry either. An ancestor's
> `max_delegation_ttl` binds its direct child only, by the check above. Every later descendant is bounded by it
> through §5.7's rule that a link never expires after its parent. **`max_delegation_ttl` does not bind every
> descendant link by link, and `check_delegation_caveats` is right as written.** A token issued under L inherits that
> transitive bound through its own `expires_at`, which every issuance below already caps at L's (§6.2 step 4).

### E2 — §6.2 `request` step 4: the token keeps them

> 4. Mints a token with the request's `grants`, with `expires_at` bounded as below, **and with the remaining
>    caveats of the caller's presented capability as its `delegation_caveats` `[MUST]` (§5.7)**. A caller restricted
>    from delegating receives a token it is restricted from delegating in the same way.

And *Never widens* gains: *"Nor can a request shed a restriction: the token carries what the presented capability's
chain still forbids (§5.7)."*

### E3 — §6.2 *Mints at a caller's request*: rule 4 (new)

> 4. **Delegation.** Stored authority minted under a presented capability carries its remaining caveats (§5.7) as
>    its `delegation_caveats`: `register`'s handler grant. (`request`'s token is E2's.) **A policy entry has no
>    `delegation_caveats` field, so a `configure` under a presented capability that has remaining caveats is refused,
>    403 `scope_exceeds_authority`.** Every handshake and `renew` would otherwise mint a root with no caveats from it.

The `register` algorithm in §6.2 gains, after rule 1's check:
`delegation_caveats: remaining_caveats(presented) if presented else absent   ; rule 4`.

*Why `configure` is refused rather than given a field.* A field on `policy-entry` is new state that every handshake
must then carry onto every token it mints, for a case with a simpler answer: the operator who configures policy holds
an uncaveated capability, as it holds administration (§6.2 *Writing policy entries*). Refusal fails closed, and costs
only a caller who holds a restricted capability and was trying to make it standing.

### E4 — §5.7, last paragraph: one stale sentence (wording)

*"Unknown fields in the `delegation_caveats` block follow standard open type rules (§2.10): preserved on forwarding,
not enforced by peers that do not understand them"* contradicts the same section's *"an unknown key in it denies the
link"* (0.8.3.26). It becomes: *"An unknown field in the `delegation_caveats` block is preserved on forwarding and
denies the link at every peer that does not understand it (above)."* E1's reading, that an unknown key fails closed
wherever it sits, rests on the 0.8.3.26 rule, and this removes the sentence that says otherwise.

## §2 Considered and not taken

- **Copying L's block verbatim, with no depth adjustment.** It loses every ancestor's depth limit. A chain three
  links below a `max_delegation_depth: 3` ancestor would issue a root that permits three more.
- **Refusing every `request` under a caveated capability.** It breaks the pure-attenuation flow §6.2 names (*"caller's
  cap → narrower child for same peer"*). A self-issue is not a delegation: the holder is the same, and it may use what
  it got.
- **Recording `minted_under` on `request`'s token** to bind it to L's chain. `request` records none (`-C` E5), and a
  presented chain any link of which carries `minted_under` is refused (§5.2 step 3). It would turn every requested token
  into one that cannot be presented.

## §3 Required checks

| id | check | drives |
|---|---|---|
| **C-E1** | `request` under L with `no_delegation: true` → `200`; the token has `no_delegation: true` | E2 |
| **C-E2** | `request` under L whose parent sets `max_delegation_depth: 2` → the token has `max_delegation_depth: 1` | E1, E2 |
| **C-E3** | A child of C-E1's token, presented → `403 capability_denied` (landed Layer 1, now reachable) | E2 |
| **C-E4** | `request` under L with no caveats in its chain → the token has no `delegation_caveats` | E1 (no change where nothing is forbidden) |
| **C-E5** | `configure` under L with remaining caveats → `403 scope_exceeds_authority`; nothing is written | E3 |
| **C-E6** | `register` under L with `no_delegation: true` → the stored grant carries `no_delegation: true` | E3 |

C-E1 to C-E5 drive over the wire with no extension. Keystone has said it can measure the `request` rows across the
cohort once this is ruled. C-E6 needs a peer that implements `register` at a caller's request.

## §4 Grading

- **DC-12:** the failure is named (§0) and was found in a landed operation.
- **DC-13:** no type, field or code. The remainder is computed from the chain that `request` already verifies.
- **DC-17:** verification is not touched. The fix is at issuance, where the chain is in hand.
- **DC-19:** a token issued under a capability is attenuated from it in every dimension §5 defines, delegation
  included.

## §5 What changes for peers

- **`request`:** one field on the issued token. **`register`:** one field on the stored grant. **`configure`:** one
  refusal. Each is computed from the chain the operation already holds.
- **`-D`** uses the same remainder for `mint` and `mint-own`. This proposal does not depend on `-D`.

## §6 History

- **2026-11-12, DRAFT 1.** Written on keystone F239 and go's G-12j-2. The remainder is the depth computation go
  proposed, with one correction: the leaf's own block is carried whole, so an unknown key in it keeps failing closed.
  The TTL question go asked is answered in E1: `max_delegation_ttl` binds its direct child only, and the rest of the
  chain through expiry. go's per-link check is right, and so is the landed one. Before routing, arch's independent
  audit confirmed the depth formula against §5.5 and added E4 (a stale §5.7 sentence) and the unreadable-depth
  refusal.
