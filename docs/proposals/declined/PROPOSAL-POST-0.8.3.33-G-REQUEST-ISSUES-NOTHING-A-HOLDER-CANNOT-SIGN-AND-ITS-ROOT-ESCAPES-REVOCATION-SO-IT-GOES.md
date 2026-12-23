# PROPOSAL — post-0.8.3.33 -G: `request` issues nothing a holder cannot sign, and its root escapes revocation, so it goes

**Status:** **DECLINED 2026-11-13.** Superseded by `PROPOSAL-POST-0.8.3.33-H-A-PEER-SIGNS-A-ROOT-ONLY-ON-A-ROOT-S-AUTHORITY-AND-WHAT-A-DELEGATE-CAUSES-IS-A-CHAIN`. Folded into `-H` as H1. Its §0 overstated the exposure: with a matched policy entry the root is within what the entry already issues at `renew`. V1 needs a peer with no matching entry (`-H` §3).
removal waits on §5's asks. The defect in §0 is real in landed text today, whatever is decided.
**Tier:** core.
**Requirement:** a token issued under a presented capability stops working when that capability is revoked, and
forbids what that capability's chain forbids. `request` cannot meet the first: it issues a root, and a root carries no
link to the chain it was cut from. A holder already has a way to get a narrower token that meets both by
construction: it signs a child of the token it holds (§5.5).
**Origin:** the reset of `-D` (go `ROUTING-2026-11-13-a-entity-system-architecture-entity-core-keystone-reset-d-extensions-adapt-to-the-core-request-and-delegate-already-cover-every-case-and-mint-goes`).
That reset asks that every operation have a case no other operation serves. arch applied the same test to `request`.
**Layer:** core, §4.4 (the default floor), §6.2 (`request`, its evaluation contract, *Mints at a caller's request*).
**Overturns:** the `system/capability:request` operation.
**State:** removes one operation and its request type. Adds nothing.
**Changes verification:** no.
**Grading** (`PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`): DC-12,
DC-13, DC-16, DC-19 (§4).

---

## §0 What is wrong, measured

1. **`request` never grants more than the holder already holds.** Step 3 holds the ask to a subset of **both** the
   presented capability and the policy entry. If no entry exists, the presented capability alone bounds it.
2. **A holder can already cut that same narrower token itself.** It makes the token a child of the one it holds, signed by itself, with itself
   as grantee (§5.5). Landed `delegate-request` says so for the remote case: *"Cross-peer self-attenuation is
   performed client-side (construct + sign child cap locally from the parent)."*
3. **So the one thing `request` produces that a child does not is a root.** A root differs from the child in three
   ways:
   - **It is shorter.** One link replaces the chain.
   - **It drops the chain's delegation caveats.** This is keystone F239, fixed by `-E`.
   - **It drops the chain's revocation.** §6.2 *Mints at a caller's request* applies its three rules to *"every other
     mint"*, and `request` keeps only scope (step 3) and time (step 4). Nothing ties the root to the presented
     capability's hash. `APP-CONVENTION-SHARE` records the consequence as a property: a `request`-minted token is
     *"not recallable … the token's own `expires_at`"* is its only bound. go `e82fb5fd` `handleRequest`
     (`ext/capability/handler.go`) builds the token with granter, grantee, grants and `expires_at`, and nothing
     else.

**The failure, concretely.** O delegates L to P, with no `expires_at`, and no policy entry for P sets a `ttl_ms`. P
calls `request` under L and receives root T, which has no expiry. O revokes L. Every child of L is dead at its next
presentation (§5.1). **T is valid for ever.** The only way to stop it is to withdraw the policy for P entirely, and
that only bounds future tokens: a token already issued keeps its own `expires_at`, here none. This breaks DC-16:
revocation is read at every link, but T has no link to L.

The landed text half-saw this. It bounds `request` in time so that *"temporal attenuation is [not] the one dimension
a requester can escape"*. Revocation is a second such dimension, and delegation caveats a third.

## §1 Edits

### G1 — §6.2: remove `system/capability:request`

Remove the operation, its evaluation contract (steps 1 to 4 and the CAP-5 clamp), its implementation note, the
`system/capability/request` type, and *"`request` says so above (step 3)"* in *Mints at a caller's request*. That
paragraph then governs every mint the core still performs, with no exception.

**Every site in the core that names `request`**, each of which is removed or rewritten without it:
- §3.6: the `policy-entry` type comments (*"§6.2 request step 4"*, the withdrawal latency *"on the `request` path"*,
  *"Consulted by the capability handler's request op"*), and the prose *"The `request` operation accepts…"*.
- §4.4: the worked example.
- §5.5a surface 4.
- §6.2:
  - the handler table, and *"provide all four operations"*;
  - the result envelope shape;
  - the `403 scope_exceeds_authority` bullet;
  - *Cap-pattern peer references*;
  - *Never widens* and *Subset-validation*;
  - the CAP-4 tail (*"A token `request` mints is not stored…"*).
- §6.9a.0: the `default` entry. §6.9a.1: *"Subsequent `capability:request` operations"*.
- §9.1, and the §9.5 floor manifest and its note.
- Outside §6: `ENTITY-NATIVE-TYPE-SYSTEM.md` §9.12. In the design contract, DC-20's list of roads loses `request`.

### G2 — §6.2, after *Mints at a caller's request* (new paragraph)

> **A narrower token is a child the holder signs `[MUST]`.** A holder that wants a token narrower than one it holds
> signs a child of it (§5.5, §5.6). A child is bounded by its parent in scope, time, delegation caveats and
> revocation, because Layer 1 reads every link. A holder whose chain forbids a further link (`no_delegation`, or a
> `max_delegation_depth` already reached, §5.7) cannot cut a narrower token, and it presents the one it holds.

### G3 — §4.4 and §6.2: the policy table has one trigger point

- The §4.4 default floor drops `system/capability:request` invoke.
- *The two-trigger-point story* becomes one trigger point. A policy entry is read at the handshake and at `renew`
  (§4.4), as a union term. The per-peer *ceiling* reading existed only for `request`, and it goes with it. The
  empty-entry paragraph keeps its handshake half.
- The withdrawal-latency sentence (*"the entry's `ttl_ms` is the withdrawal latency for tokens already issued"*)
  leaves step 4. Its handshake reading is already stated in §4.4, *A handshake mint's lifetime is its policy
  entry's*.

### G4 — `-E`: E2 is withdrawn

`-E` E2 (`request` step 4 carries the remaining caveats) has no operation to apply to. E1, E3 and E4 stand: `register`
and `configure` still issue authority under a presented capability. **The `-E` build at every seat stays as it is,
except that the `request` half is removed with `request`.**

### Extension texts this requires (arch's, not in this proposal)

- **`EXTENSION-SIGNALING` §6.5** says widening beyond the reciprocal grant is *"by `system/capability:request` in
  the reciprocal direction"*. That is already wrong against landed step 3, which cannot widen. Widening is a policy
  entry at the granting peer, read at the handshake.
- **`APP-CONVENTION-SHARE`**: the recall table loses its `request` row.
- **`GUIDE-CAPABILITIES` §4a row 3** repeats SIGNALING's *"widen via reciprocal `capability:request`"*, which is
  wrong today for the same reason.
- **`APP-CONVENTION-SHARE` §3.1** says nothing bounds a `request` token's lifetime, which has been stale since CAP-5.
  The section goes with `request`.
- **Core §4.4 *The two-trigger-point story*** says `request` asks for *"additional"* grants, contradicting §6.2's
  *Never widens* two paragraphs later. G3 removes the sentence.

## §2 Considered and not taken

- **Keep `request`, and give its root a link to the presented capability.** The landed design keeps this out
  deliberately. A `minted_under` on a presented link is refused (§5.2 step 3), because what it marks is the peer's
  own stored authority, never a bearer credential (`-E` §2 considered and refused the same). Linking a root to its
  source means the verifier must still check every original link's validity and revocation. The only thing saved
  is the signature checks, and it costs a new field. **No case names that cost.**
- **Keep `request`, and have it issue a child instead of a root.** The peer cannot sign one. A child's granter
  must be its parent's grantee, which is the caller (§5.5 linkage). The `delegate-request` comment states this.
- **Keeping narrowing for a holder that may not delegate.** A holder under `no_delegation`, or at its depth
  bound, can narrow today only through `request`. Narrowing by root is exactly F239: the root drops the caveat, and
  the holder can then delegate it. Losing this is intended. Such a holder presents what it holds, and least privilege
  for it is the granter's choice when it cuts the token.
- **Chain compression as a feature.** A long chain costs one signature check per link and its bytes. The depth
  bound is 64, and no peer has reported verification cost as a problem. If one does, a verifier can keep a link's
  verified signature by the link's content hash, since neither changes. It still reads validity and revocation at
  every link. That is a local choice with no wire effect and needs no text here.

## §3 Required checks

| id | check | drives |
|---|---|---|
| **C-G1** | `system/capability:request` invoked under a capability that covers it → `501 unsupported_operation` (`501` is reachable only after `check_permission`, §6.5) | G1 |
| **C-G2** | O delegates L to P; P signs T, a child of L, for itself; O revokes L; P presents T → `403 capability_revoked` | G2 (landed Layer 1, now the only road) |
| **C-G3** | The §4.4 floor issued at the handshake carries no `system/capability:request` grant | G3 |

C-G2 already passes at every conformant peer. It is listed because it is now the only way to get a narrower token.

## §4 Grading

- **DC-12:** the failure is named (§0). A revoked chain leaves a live root, and no expiry can be set on it after it
  is issued.
- **DC-13:** removes one operation and one type. What it did is done by §5.5, which every peer already verifies.
- **DC-16:** `request`'s escape is removed. **The class is not closed:** `configure` followed by `renew` mints a
  root from stored authority that outlives the authority's source. That is filed as FF-1 in
  `PROPOSAL-POST-0.8.3.33-F-A-PEER-S-KEY-SIGNS-A-CAPABILITY-ONLY-IN-THE-CORE-S-OWN-OPERATIONS` and is not fixed here.
- **DC-19:** a child is attenuated from its parent in every dimension, by construction.

## §5 Asks — attack this

| id | to | ask |
|---|---|---|
| **A-G-1** | keystone, go | **Name a holder that cannot sign a child of a token it holds and has a right to narrower authority**, and so needs the peer to issue one. A holder under `no_delegation` is answered in §2. If none exists, G1 stands |
| **A-G-2** | keystone | Name a case where the per-peer policy *ceiling* at `request` refuses something no other rule refuses. If none, G3 stands |
| **A-G-3** | go | Name the code that calls `system/capability:request` at go, inside the peer or from a client, and what it uses the token for |
| **A-G-4** | keystone | Confirm §0's failure by driving it: request under L, revoke L, present T |

## §6 History

- **2026-11-13, DRAFT 1.** Written after the `-D` reset. go's reset kept `request` as one of the core's issuing
  operations. Asking of `request` the question the reset asks of `mint` shows that it adds a root and nothing else,
  and that the root is the cause of F239 and of §0's revocation escape. Before routing, arch's own hostile review
  found that `configure` with `renew` has the same escape (now FF-1 in `-F`). It also showed that a holder under
  `no_delegation` loses narrowing, which is intended (§2), and completed G1's list of sites.
