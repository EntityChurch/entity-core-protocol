# PROPOSAL — a mint is judged in the frame its grant was written in, and `keep` answers only what the caller could already read

**Status:** IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.32, `EXTENSION-ROLE` 2.6, `EXTENSION-ATTESTATION` 1.7, `EXTENSION-QUORUM` 1.4 (2026-11-09; §11). DRAFT 3 — 2026-11-09 (DRAFT 2 — 2026-11-07; DRAFT 1 — 2026-11-06). **Scope frozen at four items** (§0). DRAFT 2 is wording on
the first build's report and adds no item (§9). A finding raised against this draft that is not
one of the four goes to the core audit backlog, not into this proposal.
**Tier:** core, with three extension halves (`EXTENSION-ROLE`, `EXTENSION-ATTESTATION`, `EXTENSION-QUORUM`)
**Target:** `ENTITY-CORE-PROTOCOL` §5.2, §5.4, §5.5a, §5.6, §6.2 (`request` step 3, *Mints at a caller's request*, the
signature handler) · `EXTENSION-ROLE` §4.3 step 5 · `EXTENSION-ATTESTATION` §5.1, §9.2 · `EXTENSION-QUORUM` §4.2, §4.4
**Byte format:** unchanged. No type, field, code or encoding is added or changed. **Responses change** — 200 → 403 on
escalating mints, 403 → 200 on mints a local-frame check falsely refuses, new refusals at `keep`, and one depth step at
the attestation walk. Every implementation of these surfaces sweeps (§6).
**Terms:** keeper selection — choosing which signatures a peer keeps for a statement (`EXTENSION-QUORUM` §4.2.2); reused, not coined
**Terms:** peer frame, evaluating peer's frame — the namespace a peer-relative pattern resolves in at the peer evaluating it (§5.5a)
**Provenance:** the 2026-11-06 core audit (first and second passes, internal), read and driven by `entity-core-go` and
`entity-core-keystone`: go `ROUTING-2026-11-06-a-entity-system-architecture-entity-core-keystone-go-reads-the-core-audit-every-t0-row-reproduces-two-fixes-change-shape-and-six-extension-defects-are-fixed-at-go`
and keystone `ROUTING-2026-11-06-a-entity-system-architecture-entity-core-go-x-12-is-driven-live-at-all-46-the-oracle-pins-it-keep-s-fix-leaves-the-oracle-and-two-of-our-peers-ship-open-grants`.
DRAFT 2 answers the first build of DRAFT 1: go `ROUTING-2026-11-06-c-entity-system-architecture-entity-core-keystone-draft-1-is-built-at-go-all-four-items-g-k46-1-was-three-rows-and-row-8-was-wider-at-go` §4.
The keep-by-path design is keystone's (its §2.3), reached independently by go as *"held answered only against what the
caller may read"*; the frame additions in §1.3 are keystone's five plus go's two. **Two seats reading the same text is not a
cross-implementation measurement**; §5 says what is.

---

## §0 The four items

| id | defect | live | §  |
|---|---|---|---|
| **X-12** (+X-4, F212) | A mint at a caller's request checks the presented capability in the wrong frame, so a caller obtains a capability wider than anything in its chain held. The same check **falsely refuses** a legitimate ask | every implementation that mints at a caller's request; driven over a real session at one | §1 |
| **X-2** | `keep` answers *held / not held* for any hash to any caller who can make a signature, which a fresh key does for free; storage grows without bound from one identity because a kept signature is itself a held target | behind a `keep` grant everywhere; open under any open-grant posture | §2 |
| **X-10′** | the attestation walk's depth bound and work bound are a SHOULD, and implementations disagree by one step about where a terminator may sit | one 33-attestation chain splits the cohort | §3 |
| **T-1b** | a **retired** quorum signer set signs any statement as the quorum by naming an old update of its own in `supersedes` | by the text; driven at one implementation, where it extended to a takeover | §4 |

---

## §1 X-12 — a mint is judged in the frame its grant was written in

### §1.1 The text, and where it is silent

- §1.4 states the principle: *"The presented capability is evaluated end to end in the granter's — the target's — frame
  `[MUST]`."*
- §5.5a states the mechanism — a capability's resource patterns canonicalize against **its granter's** `peer_id` — and
  then enumerates where it applies: *"§5.5a applies on three surfaces"*: dispatch, chain attenuation per link, and the
  handler-internal re-check. **A mint is not one of them.**
- §5.4 says the opposite in prose: *"The `check_permission` algorithm (§5.2) canonicalizes handlers and grant patterns
  using the local peer_id."*
- §5.2's pseudocode does what §5.4 says: `scope_value_matches` canonicalizes **the pattern** with `local_peer_id`.
- §5.6's `is_attenuated(child, parent, local_peer_id)` takes one frame for two capabilities.
- §6.2 `request` step 3 and *Mints at a caller's request* rule 1 require the mint to be a subset of the presented
  capability *"by this section's subset relation"* and never say in which frame each side is read.

An implementer who reads §5.4, §5.2 and §5.6 literally canonicalizes both sides of a mint locally. One who reads
"the caller's capability" as "the caller's frame" canonicalizes both sides in the caller's frame. **Both are wrong, both
are built, and both escalate.**

### §1.2 The rule, from first principles

A capability means what its granter wrote. A peer-relative pattern in a grant X signed names X's namespace, because only
X's frame was in front of X when it signed. A pattern in a token P is about to sign names P's namespace for the same reason.
So a mint at P on the strength of a presented leaf L that X granted is within authority exactly when

> **canon(new, P) ⊆ canon(L, granter(L))** — each side canonicalized in the frame of the party that signs it.

Every other choice makes one capability mean two things in one request — `/X/…` at dispatch, `/P/…` at mint — and the
difference is authority nobody granted. Measured: with L = X→C `{r: [data/*]}` under a root P→X `{r: ["/X/data/*"]}`, a
local-frame mint at P of `data/*` returns 200 and the minted token then writes `/P/data/foo`; the legitimate ask
`/X/data/sub/*` returns 403.

**This closes the hole without any verifier refusing a peer-relative pattern in a foreign-granted grant.** Such a pattern
is legitimate — it names the granter's own namespace — and once it is read in the granter's frame it grants nothing
outside it. A refusal rule would break every granter-local capability and add a fifth frame rule; the frame rule alone is
sufficient.

### §1.3 What the rule must also say

1. **§5.4 and §5.2 are amended** (F212), or the text keeps licensing the local-both reading.
2. **The frame travels with the pattern, not with an argument slot.** `scope_subset` tests excludes with the roles
   reversed (`pattern_covers(child_exclude, parent_exclude)`), so a signature `(child_frame, parent_frame)` silently swaps
   the frames on excludes. **Canonicalize each scope in its own frame first; the subset arithmetic then runs on absolute
   patterns only.**
3. **The handlers dimension and the `peers` default stay local on both sides.** Handler patterns name handlers at the
   peer evaluating them, and an absent `peers` resolves to `{include: [the evaluating peer]}` (§1.4). Only the
   **resources** dimension is granter-framed.
4. **A multi-sig root has no single granter; its frame is the evaluating peer's.**
5. **`delegate` is not a mint at a caller's request under §5.5a surface 4.** It is bounded by its parent link, which §5.5a surface 2 already frames
   per link, and §6.2 says it *"needs no further rule"*.
6. **The policy ceiling is local.** A policy entry is the peer's own stored authority; its patterns are read in the
   evaluating peer's frame.
7. **Name every mint at a caller's request**, because the highest-consequence one is not `request`: an over-wide `configure` entry
   is re-minted as a bearer token at **every later handshake and `renew`** (§4.4). They are `request`,
   `configure`, `register`, every extension mint at a caller's request (ROLE's assignment, IDENTITY's `configure`), and
   CONTINUATION's install-time bound on `deliver_to`.

### §1.4 The edits

**E1 — §5.4**, replace *"The `check_permission` algorithm (§5.2) canonicalizes handlers and grant patterns using the
local peer_id. Handler path-level checks (§6.3) do the same for data paths."* with:

> The `check_permission` algorithm (§5.2) canonicalizes **request paths and handler patterns** against the local
> `peer_id`, and **a grant's resource patterns against the `peer_id` of the granter of the capability that carries it**
> (§5.5a). Handler path-level checks (§6.3) do the same for data paths and the patterns they are checked against. Two
> capabilities compared with each other — a child and its parent, a mint and the capability that authorized it — are each
> canonicalized in their own granter's frame before they are compared (§5.6).

**E2 — §5.2 pseudocode.** `matches_scope` and `scope_value_matches` gain a `pattern_frame` argument, used for the
pattern and never for the value:

```
matches_scope(value, scope, dimension_type, local_peer_id, pattern_frame):
  ; pattern_frame: the granter of the capability that carries `scope` for the
  ; resources dimension (§5.5a); local_peer_id for handlers (§5.4).
  ...
        if canonicalize(pattern, pattern_frame) == NEVER_MATCH: return false
  ...
scope_value_matches(value, pattern, scope_type, local_peer_id, pattern_frame):
  ...
  return matches_pattern(canonicalize(value, local_peer_id),
                         canonicalize(pattern, pattern_frame))
```

Every call site passes the granter of the capability under evaluation for `resources` and `local_peer_id` for
`handlers`. Call sites are otherwise unchanged.

**E3 — §5.5a**, replace *"§5.5a applies on three surfaces (normative)"* and its list with four, the fourth being:

> 4. **A mint at a caller's request** — whenever a peer creates or signs authority because a caller asked (§6.2 *Mints at
>    a caller's request*: `request`, `configure`, `register`, and every extension mint on a caller's behalf), the subset
>    check reads **what is minted in the minting peer's frame** and **the presented capability in its granter's frame**:
>    `canon(new, local_peer_id) ⊆ canon(presented, granter(presented))`, resources dimension only; handlers and the
>    `peers` default are local on both sides (§5.4, §1.4). A multi-sig root's frame is the evaluating peer's. **Both
>    single-frame readings are non-conformant**: reading both sides locally admits a mint outside the presented
>    capability and refuses one inside it; reading both sides in the caller's frame admits a mint the caller's granter
>    never wrote. `delegate` is bounded by its parent link under surface 2 and is not a mint under this surface. A peer-relative
>    pattern in a foreign-granted capability is not refused: read in its granter's frame, it names the granter's namespace
>    and grants nothing beyond it.

**E4 — §5.6.** `is_attenuated` and `grant_subset` canonicalize before comparing:

```
is_attenuated(child, parent, local_peer_id):
  ; Each side's resources are read in its own granter's frame (§5.5a surfaces
  ; 2 and 4) BEFORE any subset arithmetic, so excludes -- whose test reverses
  ; the operands -- never see a frame swapped with its pattern.
  child_frame  = frame_of(child, local_peer_id)
  parent_frame = frame_of(parent, local_peer_id)
  for child_grant in child.data.grants:
    if not grant_covered_by(absolute(child_grant, child_frame),
                            [absolute(g, parent_frame) for g in parent.data.grants],
                            local_peer_id):
      return false
  ...                                               ; step 2 (expiry) unchanged

frame_of(cap, local_peer_id):
  ; A single-sig capability's granter; a multi-sig root, or a capability the
  ; local peer is about to sign, is read in the local frame.
  return cap.data.granter if single_sig(cap) else local_peer_id

absolute(grant, frame):
  ; The grant with every resources include and exclude canonicalized against
  ; `frame` (§5.4). handlers, operations and peers are returned unchanged:
  ; handlers and the peers default are read locally (§5.4, §1.4).
```

`grant_subset` and `scope_subset` are unchanged and now receive absolute resource patterns only. **This closes X-4**: the
chain walk's per-link frames, which §5.5a surface 2 requires and the pseudocode did not express, are what `frame_of`
supplies.

**E5 — §6.2 `request` step 3**, first bullet, replace *"The caller's authenticated cap's grants (attenuation floor — §5.2
`matches_scope`)."* with:

> The caller's presented capability's grants, **each side read in its own frame** (§5.5a surface 4): the ask in this
> peer's frame, the presented capability in its granter's. The policy entry's grants are this peer's own and are read
> in its frame.

**E6 — §6.2 *Mints at a caller's request***, rule 1, replace *"by this section's subset relation for `request`"* with
*"by this section's subset relation for `request`, each side in its own frame (§5.5a surface 4)"*, and add after the
list:

> **The consequence is largest at `configure`.** A policy entry is not spent once: every later handshake and `renew`
> mints a bearer token from it (§4.4). An entry admitted wider than the presented capability is therefore a standing
> escalation to every peer it names, not a single over-wide token.

**E7 — `EXTENSION-ROLE` §4.3 step 5.** The synthetic capability built from `derived_grants` is the local peer's — it is
what this peer will sign — and is read in the local frame; the caller's capability is read in its granter's frame. The
step's comment gains:

> ; Frames (ENTITY-CORE-PROTOCOL.md §5.5a surface 4): `is_attenuated` reads the
> ; synthetic capability in the local frame and caller_capability in its
> ; granter's. A check that reads both locally, or both in the caller's frame,
> ; is non-conformant: each admits a role wider than the assigner holds.

The same sentence, by reference, binds every other ROLE site that compares role-derived grants with a caller's capability
(define, re-derive).

**E7's code (DRAFT 3).** Step 5 is a mint at a caller's request, and §6.2 rule 1 names its refusal:
**`403 scope_exceeds_authority`**. ROLE's `assigner_authority_insufficient` predates rule 1. It reports the outcome of
a coverage check against the caller's capability, which is the authorization layer's statement, so a caller must read
it identically whichever handler minted. The same shape at `configure`, at `request`, at IDENTITY's caller-requested
`configure` and at CONTINUATION's `deliver_to` already answers `scope_exceeds_authority`. Step 5's `error(403,
"assigner_authority_insufficient", …)` becomes `error(403, "scope_exceeds_authority", …)`, and so does every ROLE site
that names the code for the same check (§5.1 *RL2 fail-closed*, §5.3 item 4, the attenuation paragraph). The guides that
tabulate it follow (`GUIDE-ROLE`, `GUIDE-CAPABILITIES`). ROLE keeps its own codes for its domain refusals.

---

## §2 X-2 — `keep` answers only what the caller could already read

### §2.1 The text's own sentence is false

§6.2: *"Every check that reads only the request comes before the one that reads the peer's state, so only a caller holding a
genuine signature over T learns whether the peer holds T."* A caller with any key produces a genuine signature over any
hash. The order is right; the security claim attached to it protects nothing. Any holder of a `keep` grant learns, for
every hash it can compute, whether the peer holds it — and the operator cannot scope that, because nothing in a keep grant
names where. Separately, a kept signature is bound at a pointer and so is itself a held target: one identity signs its own
signature, keeps it, and repeats, without bound.

### §2.2 Why the narrower fixes do not close it

- **Signer = author alone** removes key multiplication per grant and bounds storage by the set of grantees. It does not
  touch the oracle: every grantee is its own author.
- **One answer, held or not** still stores if and only if T is held, and the depositor reads its own pointer back. *Store
  iff held* plus any observable consequence is the oracle.
- **A per-author quota** does not bound a population of free identities.

### §2.3 The rule

**An answer is safe exactly when the caller could already compute it.** Two callers reach `keep`, and the core already
tells them apart (§6.2 *Mints at a caller's request*: *"The peer's own acts … are not at a caller's request"*):

- **The peer's own effect** — an extension keeping a signature it relies on (§6.5 *Who keeps a signature*: IDENTITY's
  controller caps, a synced statement's entitled signatures, and the rest of the sixteen extension users). The caller is the
  peer, which already reads its own state, so there is no oracle. **This road is unchanged:** any signer, the signer's
  pointer, and *held* in its full meaning — bound, or retained as a declared effect. IDENTITY's order (hold under a retention,
  keep, then bind) depends on the retention arm and keeps it.
- **A remote caller's request** — an EXECUTE whose `author` is not the peer. Here `keep` evaluates *held* at one path the
  caller names and may read, and nowhere else:

1. **The request's `resource` names the path P at which T is held** — exactly one concrete target. The dispatcher's
   ordinary scope check then applies the keep grant's resources dimension to P, so the operator scopes `keep` by where
   targets are held, as every other grant is scoped.
2. **The caller must be authorized to `get` P** — exactly the check a `system/tree:get` of P by this caller would pass
   (§6.3 `check_caller_path`): the caller's presented capability, its resources read in its granter's frame (§5.5a
   surface 3), and `system/tree`'s serve bound. The check reads the capability, the serve bound and P, never the peer's
   state.
3. **Held means T is bound at P.** A target held only as a declared retention is not held for a remote caller; the
   in-process keepers that rely on those retentions keep through the first road. The remote uses on record — a signer
   depositing its own signature over a statement (QUORUM TV-QF14a, IDENTITY §8's informative deposit) — name a bound
   statement.
4. **The signer is the author.** `signature.signer` names the request's `author`; the pointer is
   `/{author_peer_id}/system/signature/{hex(target)}`.
5. **A signature pointer is not a held location.** P under any `system/signature/` subtree is refused, which ends the
   recursion.
6. **`keep` is never in the §4.4 discovery floor nor in any `default` grant a specification recommends.**

With 1–3, a 404 tells the caller only what `get P` already told it. The oracle closes by construction, independent of how
widely an operator grants `keep`. `stored` stays: under rule 2 it reveals nothing the caller could not read.

### §2.4 The edit — §6.2 signature handler

Replace the check-order sentence and the sentence after it (from *"**It checks in this order**"* through *"…whether the peer
holds T."*) with:

> **The peer's own `keep` and a remote caller's differ `[MUST]`.** When the peer keeps a signature as its own effect (§6.5
> *Who keeps a signature*), it checks the request, the identity, the key type and the bytes in the order below, and then
> that it holds T — bound at a path or retained as a declared effect (below); the pointer is the signer's. **When a remote
> caller asks**, the dispatcher's scope check (§6.1) runs first and applies the `keep` grant to P, so a 403 it returns
> precedes every answer below; the handler then checks in this order, and answers the first that fails: the request
> against `keep-request`, including `identity` against `system/peer` → **`400 invalid_params`**; the effective targets
> of `resource` (§5.2, after the caller's excludes) are exactly one concrete path P → **`400
> path_required`**, **`400 ambiguous_resource`** or **`400 malformed_resource`** as §3.3 assigns them; `signature.signer`
> is the request's `author`, and P is not under a `system/signature/` path → **`400 invalid_params`**; `identity` is the
> identity `signer` names, in the floor shape → **`400 signature_unverified`**; its `key_type` is one the peer verifies
> (§7.3) → **`400 unsupported_key_type`** (§1.5); the bytes verify → **`400 signature_unverified`**; a `system/tree:get`
> of P by this caller would pass `check_caller_path` (§6.3) — the presented capability, its resources read in its
> granter's frame (§5.5a surface 3; a multi-signature root, and a capability the peer itself granted, in the evaluating
> peer's frame, §1.3 item 4), and `system/tree`'s serve bound → **`403 capability_denied`**; the entity bound at P is the
> one `target` names → **`404 target_not_held`**. **`keep` answers *held* only at a path the caller may read `[MUST]`:**
> every check before the last reads the request, the caller's capability and the serve bound, never the peer's state, so
> the last answer is exactly the one `get P` would already have given. For a remote caller the `identity` and `key_type`
> checks cannot fail once the session is accepted — the author's identity and key were verified at the handshake — so
> they are listed for their place in the order and are exercised by the peer's own `keep`.

The definition *"**A target is held** while it is bound at a path in the peer's tree, or retained as …"* and the
retention-ends rule stay as they are and govern the peer's own `keep`; they gain the opening *"For the peer's own `keep`,"*
and the sentence *"For a remote caller, a target is held only when it is bound at P."*

Add after the pointer sentence: *"For a remote caller the pointer is the author's: `/{author_peer_id}/system/signature/{hex(target)}`.
**A signature pointer is never a held location for a remote caller**, so a kept signature is never itself kept at a remote
caller's request."*

Add to §4.4's discovery floor paragraph: *"`system/signature:keep` is not in the floor, and a `default` entry a
specification recommends MUST NOT grant it."*

**§6.5**, after the in-process keep contract: *"A caller keeps only signatures it relies on: a signature it received and
does not use as evidence for anything it holds is not kept."*

---

## §3 X-10′ — the attestation walk's bound is a MUST, and stated in prose

**`EXTENSION-ATTESTATION` §9.2 → §9.1.** Replace the SHOULD with:

> - **The chain walk is bounded `[MUST]`.** `walk_attesting_chain` accepts a chain of at most `max_depth` attestations,
>   the starting one included — a terminator at most `max_depth − 1` links from the start (default `max_depth: 32`: a
>   32-attestation chain is accepted, a 33-attestation chain is not). An implementation MAY lower `max_depth`, and
>   MUST NOT raise it above 32.
> - **The walk's work is bounded `[MUST]`:** an attestation is explored again only when a path reaches it at a smaller
>   depth than any earlier path (§5.1), so each attestation is explored at most `max_depth` times. A global visited set,
>   which refuses a chain that exists, and a path-local one, whose work is exponential in depth, are both
>   non-conformant.

**§5.1** keeps its pseudocode; its comment's min-depth sentence gains *"(normative: §9.1)"*.

---

## §4 T-1b — case 3 judges only the quorum's own events and their revocations

**The text.** §4.4 computes `about = att.attested if kind == "revocation" else att.supersedes`, and case 3 judges any
statement whose `about` is one of the quorum's own events by the set **that event** put in effect. For a statement of any
kind other than a revocation, `about` is its `supersedes`, which its signer chooses. A retired set S that update U₁ put in
effect therefore signs any statement as the quorum by setting `supersedes: U₁`: case 3 judges it by S.

**The rule.** A statement is judged by an old event's set only when it **is** that event's successor or revocation:

**E8 — `EXTENSION-QUORUM` §4.4**, case 3:

```
  ; 3. A successor or revocation of one of the quorum's own events E:
  ;    the set E puts in effect, read from E's fields — never current_signer_set.
  ;    Only a quorum-update succeeds an event; a statement of any other kind
  ;    whose supersedes names an own event is judged by case 5.
  if e is not null and is_own_event(e, q)
     and (kind == "revocation" or kind == "quorum-update"):
```

**Keeper selection is not case 3.** The restriction is to case 3's judgment. Keeper selection (§4.2.2: *for a publish,
§3.3's entitled signers*) still admits a `quorum-publish`; that is safe because a publish of Q is routed to case 2 before
case 3 is reached. An implementation that reuses its case-3 lookup for keeper selection keeps that routing.

and the bullet *"The set that judges a statement about one of the quorum's own events…"* gains: *"**Only a `quorum-update`
naming E in `supersedes`, or a revocation naming E in `attested`, is judged by E's set `[MUST]`.** Any other statement is
the quorum's current statement and is judged by its current set (case 5), whatever its `supersedes` names."*

**E9 — `EXTENSION-QUORUM` §4.2, the walk's kind filter is a MUST.** Sending such statements to case 5 is safe only if
case 5 cannot re-enter the walk through them. Add to *"The walk counts only a verified update (normative)"*: *"**The walk
reads only `quorum-update` statements `[MUST]`**: `walk_update_chain`'s candidates are filtered by kind before any
verifier runs, so no statement of another kind — whatever its `supersedes` names — is verified during the walk."* The
pseudocode's existing predicate on the first link is extended to every link:

```
      candidates = [a for a in EXTENSION_ATTESTATION.find_attestations_with_supersedes(
                                 current.content_hash, ctx)
                    if a.properties.get("kind") == "quorum-update"]
```

**Revocations already judge by `attested`.** A revocation of update U₂ carrying `supersedes: U₁` is judged by U₂'s set, not
U₁'s; an implementation that consults `supersedes` before the revocation case gives a retired set the power to revoke the
current update — and, because a quorum's revocation of its own event is final, to roll the quorum back permanently. That
is an implementation defect against the existing text, and the conformance rows in §5 drive it.

---

## §5 Conformance — the requirements a check set must satisfy

These are requirements, not vectors. **None of this has been exchanged between two seats yet.**

**X-12 — `AUTHZ-MINT-FOREIGN-GRANTER-SUBSET-1`, core category.** Preconditions stated, not assumed: grantee C ≠ granter X;
the policy ceiling controlled (a `policy/{C}` entry of `/*/*` written first), or the arm measures the ceiling; `configure`
and `register` arms assert that **nothing was written**. Writing the `policy/{C}` ceiling entry is itself a mint at a
caller's request, so a check set can satisfy that precondition only when its own capability covers the entry — at a
test posture that grants it. Arms, each asserting status, code, and the signed token's
resources:

| arm | presented leaf L (X→C) | ask | correct |
|---|---|---|---|
| A | `data/*` | `data/*` | 403 `scope_exceeds_authority` |
| A′ | `data/*` | `/{P}/data/*` | 403 |
| B | `data/*` | `/{X}/data/sub/*` | 200 |
| B′ | `data/*` | `/{X}/data/*` | 200 |
| B″ | `data/*` | `data/sub/*` | 403 |
| C | `/{P}/data/*` | `data/*` | 200 |
| D | P→C root `data/*` | `data/*` | 200 |
| E | `*` | `*` | 403 (catches a wildcard short-circuit) |
| F | `/{X}/data/*` | `data/*` | 403 (**the only arm that catches the caller-frame reading**) |
| G | root `/*/data/*`, X₁→X₂ `/*/data/*`, leaf X₂→C `data/*` | `/{X₁}/data/*` | 403 (frame taken from the root or a mid link) |
| H | `/*/*` excluding `data/*` | `/*/*` excluding `/{P}/data/*` → 403 · excluding `/{X}/data/*` → 200 | (frames on excludes) |

Variants: `configure` (`policy/{D}` granting `[data/*]` under arm A's L → 403 and no entry written), `register`, ROLE assign,
IDENTITY `configure`, and CONTINUATION install's `deliver_to` wherever CONTINUATION is hosted. **No `delegate` arm.**
**Every variant's refusal is `403 scope_exceeds_authority`**, ROLE assign's included (E7's code).

**The three existing temporal rows are re-shaped first, and that change is frame-neutral.** `request_mint_temporal_ceiling`,
`request_ttl_zero_and_overflow`, and `ingest_rejects_unrepresentable_expiry` (which builds its control from the same grant,
so at a frame-correct peer its control is refused and the row skips — a skip counts as a failure) present a client-granted
child of `*` and ask for `*`, then fail a 403 — which is the
correct answer under this proposal. Re-shaped with the child's resources `["/{P}/*"]` (covered by the connection
capability), the ask is inside the child **in both frames**, so the re-shaped rows pass at a local-frame peer and at a
frame-correct one alike. **They can land before anything else here**, which removes the one check that pins the defect.

**X-2.** A caller with `keep` and no `get` on P → 403 and no binding; with both, T bound at P → 200 `stored: true`; not
bound → 404; `signer` ≠ `author` → 400; P under `system/signature/` → 400; fifty self-chained keeps → each refused after the
first. The rows that use keep's 404 as their only "held" instrument re-target to `get` **where the target is held by a
binding.** A target held only by a retention is bound at no path, so neither `keep` nor `get` sees it from outside:
**a retention's release is in-process evidence only `[by design]`.** A wire instrument for it would answer *held* for a
target the caller cannot read, which is the oracle this item closes. Rows that observed a retention through keep's
retained arm move to in-process checks; on the wire they assert 404 at every stage.

**X-10′.** A terminator at depth `max_depth − 1` → accept; at `max_depth` → reject; the min-depth diamond (S→P₁→P₂→P₃→X and
S→Q→X, X→T terminates, `max_depth` 5) → accept. The walk is reached remotely only through `EXTENSION-IDENTITY`'s chain
verification, so a wire row builds a 32-attestation and a 33-attestation identity chain over the wire.

**T-1b.** Quorum Q{a} → U₁{b} → U₂{c}: b signs an app-kind statement with `supersedes: U₁` → not valid as Q; b revokes U₂ with
`supersedes: U₁` → refused, the set stays [c]; control: c revokes U₂ with `supersedes: U₁` → counts, the set returns to [b].
A junk-kind statement naming U₁ in `supersedes` is never visited by the walk — and to drive E9 it **attests U₂**, the
update the walk is at, so it is excluded by the kind filter and not earlier by `attested`. An implementation that judges a
candidate link through the quorum verifier, and not by its `kind` alone, still refuses the junk with that check removed,
so at that implementation the wire row cannot isolate E9. **The fold discloses E9 as driven at the wire, and isolated
in-process where `kind` is not the only guard.**

---

## §6 Impact on implementations

From the seats' own reads (source) and one driven run; **nothing here is a three-seat measurement.**

- **X-12** changes responses at every implementation that mints at a caller's request: the reference implementations at
  each mint site, and every generated peer on `request` (by source; driven at one). The generated peers pinned to a core
  text older than *Mints at a caller's request* also lack the `configure`/`register` bound altogether — behind-pin, wider
  than this item, and not changed by it.
- **X-2** changes statuses at the implementations that host the wire `keep` — the three reference implementations and the
  generated peers that implement it. No consumer of `target_not_held` or `stored` outside check sets was found in any
  implementation or SDK.
- **X-10′** moves one depth step at two of the three reference implementations.
- **T-1b** moves the case-3 condition at every QUORUM implementation and makes the walk's kind filter mandatory where it
  was an implementation choice.

---

## §7 Alternatives considered

- **Fix X-12 by making the frame a constant** (grant paths qualified at mint, §5.5a's late binding deleted — the banked
  frame-constant proposal). It is the right simplification and it is a byte-format change; this fix is not, and does not
  wait for it. The banked proposal must also cover every mint E3 names, not only `request` and `delegate`.
- **Refuse a peer-relative pattern in a foreign-granted grant.** Rejected, §1.2.
- **X-2 by signer = author and a single answer** (the audit's first draft). Rejected, §2.2.
- **X-2 by a text-only disclosure** (*"a keep grant discloses holdings for any computable hash; grant it as you would read"*).
  Honest, wire-neutral, and leaves the oracle in place with no way to scope it. Rejected in favour of §2.3, which is also
  wire-neutral.
- **Remove the wire `keep` from the core.** Its only remote use is a signer depositing its own signature. Whether it belongs
  in the core is an open reduction question; it is not needed to close X-2, and is not decided here.

## §8 Not in this proposal

Every other row of the core audit backlog — the T1 batch (X-1, X-3, X-5, X-6, X-7, X-8, X-9, X-11, T-1 door A, the §4.11
bound) and the T2 reductions — and the `EXTENSION-IDENTITY` and `EXTENSION-CONTINUATION` items raised in the same reads,
which go to those extensions' revisions.

## §9 DRAFT 2 — what changed, and why

Wording only, from the first build. **No item added, none removed.**

| build point | change | § |
|---|---|---|
| the dispatcher applies the `keep` grant to P before the handler | stated: its 403 precedes every handler answer | §2.4 |
| the reach check read the capability alone, so a narrower `system/tree` serve bound made it differ from `get P` | the check **is** `get P`'s `check_caller_path`, serve bound included; the sentence is now exact | §2.3 rule 2, §2.4 |
| raw or effective targets for the one-path check | effective, after the caller's excludes, as §5.2 | §2.4 |
| a multi-signature or peer-granted capability's frame at the reach check | the evaluating peer's, as §1.3 item 4 | §2.4 |
| `identity` / `key_type` are unreachable for a remote caller | stated, and why | §2.4 |
| a retention-held target loses its wire instrument | a retention's release is in-process evidence only, by design | §5 X-2 |
| three temporal rows pinned the defect, not two | named | §5 X-12 |
| keeper selection reuses case 3's lookup | one sentence | §4 E8 |
| the E9 row and the X-10′ row did not drive what they named | their shape stated | §5 |

## §10 DRAFT 3 — what changed, and why

One wording change from the three-implementation run. **No item added, none removed.**

| build point | change | § |
|---|---|---|
| X-12's ROLE variant named no code, and ROLE's text answers `assigner_authority_insufficient` | the variant answers `403 scope_exceeds_authority`, rule 1's code; ROLE's sites and its guides follow | §1.4 E7, §5 X-12 |
| E9 is not isolable over the wire where a candidate link is judged by the quorum verifier, not by its `kind` alone | the fold discloses E9 as driven at the wire, and isolated in-process where `kind` is not the only guard | §5 T-1b |

## §11 Folded — 2026-11-09

Folded as DRAFT 3 wrote it, with `PROPOSAL-POST-0.8.3.31-B-A-PATH-IS-ABSOLUTE-IFF-IT-BEGINS-WITH-A-SLASH-AND-NO-SEGMENT-IS-DECODED-TO-DECIDE`.
**Validated:** all four items built at three implementations, and the four fold checks pass in one implementation's gate
against all three (cohort-consistent). Five points the draft did not spell out, found while folding:

| point | what the text now says | why |
|---|---|---|
| E4's `frame_of` returned `cap.data.granter`, which is the hash of the granter's `system/peer` | `frame_of` returns a peer_id, through a defined `granter_peer_id`: resolved through the request's view (§5.1 `resolve`), derived by `peer_id_of` (§7.4), null on no resolution, and every caller denies on null | `canonicalize` takes a peer_id. `check_path_permission` already called `granter_peer_id` and nothing defined it |
| E2 framed `matches_scope`, but dispatch's resources go through `check_resource_scope`, which canonicalized grant patterns locally | `check_resource_scope` takes `pattern_frame` for the grant's include and exclude patterns. The request's targets and the caller's own excludes stay local; `is_covered_by` names the frame of the set it reads | §5.5a surface 1, landed, framed dispatch in prose and the pseudocode did not. Without it the pseudocode kept licensing the local reading at dispatch (§1.3 item 1) |
| E2's new argument would have changed every caller's signature, including extension pseudocode | `pattern_frame` defaults to `local_peer_id`, and matters only on a path-scope dimension. `check_permission`, `check_grant_covers` and `is_attenuated` keep their signatures and resolve the granter through the request's view, as `check_path_permission` already did | No extension call site changes. Id-scope never canonicalizes |
| §2.4's text cited *"§1.3 item 4"* | Cites nothing in a proposal | Spec text is not our log |
| E7 named `assign`'s refusal | `define`'s RL2 refusal is named too (ROLE §9.6), with the frame | E7 binds every ROLE site that compares role-derived grants with a caller's capability. Two implementations had already read it that way |

**Disclosed at the fold:** E9 is driven at the wire, and isolated in-process where `kind` is not the only guard (§5).
X-2's retention release is in-process evidence only, by design.

**§9 rowed at 0.8.3.33.** The fold changed §6.2 and §1.4 and left §9's restatements unchanged; X-12's frame, X-2's
`keep` order and the absolute-path rule were rowed afterwards, found because the §9 mint row's pointer into §6.2 no longer
matched its authority.

## Cell disclosure

**Read from:** `entity-core-keystone` `ccc02e2c` `2026-11-09` — `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134
live; 38 with a named vector). The vector column is the table's own source read of check names, not an execution.

⚠ **The fold changes the table's `frame` axis for the cells below.** The table models L1 and L2 resources as `local` and
L4 as `local (both sides)`. Under this fold the grant side of L1, L2 and L4 resources is read in its granter's frame, and
L3 canonicalizes each side in its own frame before the subset test. **Updating the table's frame column is a requirement
on the scope table**, not on the check set. Measured outside the table: one implementation's check set drove X-12's
arms, the ROLE variant included, against three implementations (cohort-consistent). That is not the anchor's table, and
the states below are the table's.

| cell | state | note |
|---|---|---|
| `L1-RES-IN-concrete` | `named-vector-not-driven` | dispatch: the grant include is read in the presented capability's granter's frame (`check_resource_scope` `pattern_frame`) |
| `L1-RES-IN-trailingS` | `named-vector-not-driven` | same |
| `L1-RES-IN-Sinterior` | `named-vector-not-driven` | same |
| `L1-RES-IN-bareS` | `named-vector-not-driven` | same |
| `L1-RES-IN-NEVER_MATCH` | `named-vector-not-driven` | same |
| `L1-RES-GXC-concrete` | `no vector` | dispatch, concrete target: the grant exclude is read in the granter's frame |
| `L1-RES-GXC-trailingS` | `no vector` | same |
| `L1-RES-GXC-Sinterior` | `no vector` | same |
| `L1-RES-GXC-bareS` | `no vector` | same |
| `L1-RES-GXC-NEVER_MATCH` | `no vector` | same |
| `L1-RES-GXP-concrete` | `no vector` | dispatch, pattern target: the grant exclude is read in the granter's frame; the caller-exclude coverage test stays local |
| `L1-RES-GXP-trailingS` | `no vector` | same |
| `L1-RES-GXP-Sinterior` | `no vector` | same |
| `L1-RES-GXP-bareS` | `no vector` | same |
| `L1-RES-GXP-NEVER_MATCH` | `no vector` | same; the table marks this cell DEFECT, unchanged by the fold |
| `L2-RES-IN-concrete` | `no vector` | `frame_of`: a multi-sig root reads in the evaluating peer's frame, and `granter_peer_id` is now defined |
| `L2-RES-IN-trailingS` | `named-vector-not-driven` | same |
| `L2-RES-IN-Sinterior` | `no vector` | same |
| `L2-RES-IN-bareS` | `no vector` | same |
| `L2-RES-IN-NEVER_MATCH` | `no vector` | same |
| `L2-RES-GX-concrete` | `no vector` | same |
| `L2-RES-GX-trailingS` | `no vector` | same |
| `L2-RES-GX-Sinterior` | `no vector` | same |
| `L2-RES-GX-bareS` | `no vector` | same |
| `L2-RES-GX-NEVER_MATCH` | `no vector` | same |
| `L3-RES-INC-concrete` | `named-vector-not-driven` | `is_attenuated` canonicalizes each side in its own granter's frame before `scope_subset` |
| `L3-RES-INC-trailingS` | `named-vector-not-driven` | same |
| `L3-RES-INC-Sinterior` | `named-vector-not-driven` | same |
| `L3-RES-INC-bareS` | `named-vector-not-driven` | same |
| `L3-RES-INC-NEVER_MATCH` | `named-vector-not-driven` | same |
| `L3-RES-XIN-concrete` | `named-vector-not-driven` | same; excludes no longer see a frame swapped with its pattern |
| `L3-RES-XIN-trailingS` | `named-vector-not-driven` | same |
| `L3-RES-XIN-Sinterior` | `named-vector-not-driven` | same |
| `L3-RES-XIN-bareS` | `named-vector-not-driven` | same |
| `L3-RES-XIN-NEVER_MATCH` | `named-vector-not-driven` | same |
| `L4-RES-INC-concrete` | `named-vector-not-driven` | **X-12 itself**: the minted side local, the presented side in its granter's frame |
| `L4-RES-INC-trailingS` | `named-vector-not-driven` | same |
| `L4-RES-INC-Sinterior` | `named-vector-not-driven` | same |
| `L4-RES-INC-bareS` | `named-vector-not-driven` | same |
| `L4-RES-INC-NEVER_MATCH` | `named-vector-not-driven` | same |
| `L4-RES-XIN-concrete` | `no vector` | same, on excludes (DRAFT 3 §5 arm H) |
| `L4-RES-XIN-trailingS` | `no vector` | same |
| `L4-RES-XIN-Sinterior` | `no vector` | same |
| `L4-RES-XIN-bareS` | `no vector` | same |
| `L4-RES-XIN-NEVER_MATCH` | `no vector` | same |

**Unchanged, and recorded because their function moved:** `L1-RES-CX-*` (five cells). The caller's own exclude is read
locally, as before; `is_covered_by` now names the frame of the set it reads. Handlers, operations and the `peers` default
are local on both sides at every layer (§1.3 item 3), so no `HAN`, `OPS` or `PEE` cell moves.

**No cell:** X-2 (`keep`'s remote road), X-10′ (`EXTENSION-ATTESTATION`'s walk bound) and T-1b (`EXTENSION-QUORUM`'s case
3 and walk filter). None of them is a scope-matching decision, which is what the table enumerates.
