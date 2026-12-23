# PROPOSAL — post-0.8.3.33 -F: a peer's key signs a capability only in the core's own operations

**Status:** **DECLINED 2026-11-13.** Superseded by `PROPOSAL-POST-0.8.3.33-H-A-PEER-SIGNS-A-ROOT-ONLY-ON-A-ROOT-S-AUTHORITY-AND-WHAT-A-DELEGATE-CAUSES-IS-A-CHAIN`. F1 is replaced by `-H` H4, a closed list of where a peer signs a root, stated on what it emits. FF-1 and FF-2 are answered by `-H` H2 and H5. FF-3 and the cohort §6.8 row 1 defects stand against 0.8.3.33 (`-H` §8). The §2 case table is re-sorted in `-H` §6.
F1 is a boundary rule. A peer meets it by not emitting the tokens §0 lists.
**Tier:** core.
**Requirement:** a capability is signed by a key that holds the authority it gives. A token signed with a peer's
identity key comes out of one of the core's own operations, or the peer is non-conformant. Authority that has to
outlive a request is a token the principal signed while it was present.
**Origin:** go `ROUTING-2026-11-13-a-entity-system-architecture-entity-core-keystone-reset-d-extensions-adapt-to-the-core-request-and-delegate-already-cover-every-case-and-mint-goes`
(A-13a-1 to A-13a-7). It replaces
`PROPOSAL-POST-0.8.3.33-D-ONE-DOOR-FOR-ISSUANCE-THE-CAPABILITY-HANDLER-MINTS-EVERY-TOKEN-AND-THE-PEER-KEY-SIGNS-NONE-ELSEWHERE`,
which is declined.
**Layer:** core, §5.5a surface 4, §6.2 *Mints at a caller's request*, §9.1.
**Depends:** none. The SIGNALING row of §2 rests on `-C` E10, which is not landed.
**Overturns:** the landed sanction of *"a token an extension mints on the caller's behalf"*, at all three of its
homes.
**State:** none. **Removes:** text. **Adds:** one paragraph. **Changes verification:** no.
**Grading** (`PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`): DC-12,
DC-13, DC-18, DC-19, DC-20 (§4).

---

## §0 What is wrong, measured

1. **Peers emit capability tokens their key signed outside any core operation**, at every seat. Examples are a
   continuation's result `deliver_token` signed by the host (`EXTENSION-CONTINUATION` §3.6a), and role-derived roots
   (`EXTENSION-ROLE` §4.3). go counts 8 packages that sign, rust 5 modules and py every handler (go `-13-a` §5).
   go's `AUDIT-2026-11-12-a` counts about 30 such sites. Each needs its own bound, and a defect at any one is an
   escalation.
2. **The landed core invites it.** §6.2 *Mints at a caller's request*, §5.5a surface 4 and the §9.1 list each name
   *"a token an extension mints on the caller's behalf"* among the mints the core bounds.
3. **Every case that drove an extension mint has a signer that holds the authority** (§2).

DC-20 already requires an extension to state its decisions through what the core reads, and to prove a gap in a core
proposal first. `-D` proved no gap. It moved the extension mint into the core and named it `mint`.

## §1 Edit

### F1 — §6.2 *Mints at a caller's request*, §5.5a surface 4, §9.1

Delete *"a token an extension mints on the caller's behalf"* and *"every extension mint"* at the three sites. Add, as
the last paragraph of *Mints at a caller's request*:

> **Where a peer's key signs a capability `[MUST]`.** A peer emits a `system/capability/token` signed with its
> identity key only from these operations:
>
> - the handshake and `renew` (§4.4);
> - `request` and `delegate` (§6.2);
> - the handler grant `register` writes (§6.2);
> - the bootstrap owner and seed capabilities (§6.9a).
>
> A token signed with its key that none of these produced is non-conformant at the peer that signed it. **An
> extension that needs a token none of these produces carries one a principal signed** over authority that
> principal holds (§5.5). This is how `EXTENSION-CONTINUATION` carries `dispatch_capability` and
> `EXTENSION-SUBSCRIPTION` carries `deliver_token`.

*`request` leaves this list if
`PROPOSAL-POST-0.8.3.33-G-REQUEST-ISSUES-NOTHING-A-HOLDER-CANNOT-SIGN-AND-ITS-ROOT-ESCAPES-REVOCATION-SO-IT-GOES`
lands.*

**What this does not say.** It does not say where the key is held inside a peer. That is internal architecture,
outside the contract (§1.11). A seat that keeps the key out of extension code makes F1 hold by construction, but
the rule is what the peer emits.

## §2 Every case, and who signs

| case | signer | text it rests on |
|---|---|---|
| Continuation dispatch | the installer, as today | `EXTENSION-CONTINUATION` §3.2, §4.2 |
| Continuation result delivery | **the installer, at install.** The token is a capability rooted at the owner of `deliver_to` that the installer holds, and the installer signs a child of it naming the servicing peer. A remote installer delivering to its own inbox is that root itself | `EXTENSION-CONTINUATION` §4.2 table, `EXTENSION-SUBSCRIPTION` §1.2 (the same shape) |
| Continuation resume | the resumer's own capability. A resume that sets `deliver_to` also carries the resumer's `deliver_token`, which `resume-request` does not have today (extension text, below) | `EXTENSION-CONTINUATION` §3.7 |
| A continuation a system handler creates for a caller | the handler's own grant, as a standing capability under §6.8 row 1 | `EXTENSION-CONTINUATION` §3.2 *System-created continuations* |
| Subscription delivery | the subscriber, at subscribe | `EXTENSION-SUBSCRIPTION` §1.2 |
| SHARE to a third party; ROLE assignment by a holder | **the holder signs a child** naming the recipient | §5.5; `delegate-request` (*"construct + sign child cap locally from the parent"*) |
| **The peer granting to another party as itself**: GROUP §7.1's runtime peer, DISCOVERY §2's admitted candidate, RELAY §5.5's self-poll default, SDK §11.2 `create_grant`, IDENTITY §4.2's agent to its contacts, ROLE's standing grants | **a policy entry through `configure`**, issued at the next handshake or `renew` | §4.4, §6.2 |
| Default grants on first install (REGISTRY §5.2, DISCOVERY §4.1) | seed policy | §6.9a |
| A delivery into this peer's own inbox (NETWORK §4.1, DOMAIN-LOCAL-FILES §5.1) | none. It spends the handler's grant | §6.8 |
| An installed bundle's grant (EMBED §7) | the handler grant `register` writes | §6.2 |
| Key rotation re-issue (SDK §11.2B) | the peer's own act at its operator surface | §6.9a |
| SIGNALING reciprocal grant | the handshake assembly, issued for the dialed counterpart | §4.4; `-C` E10 |
| **ROLE re-derive when a definition changes; IDENTITY on attestation arrival** | **no principal is present.** Each extension designs its road from the rows above, a policy entry most likely, or drops the behaviour | — |

**Signed statements that are not capabilities** (registry bindings, published roots, relay adverts, the SIGNALING
sealed statement) are outside F1. Who in a peer signs them is internal architecture. Whether an extension that
verifies one should accept it is that extension's rule.

**go's fourth edit (`delegate` with a `grantee`) is dropped.** A principal handing authority to someone else signs the
child itself.

### Extension texts this requires (arch's, in its own proposals)

- **`EXTENSION-CONTINUATION`:**
  - §3.6a: the host signs nothing. The result `deliver_token` is the installer's, carried on the continuation, as
    in the row above. The §4.2 table already roots it at the delivery target's owner. §3.6a and §8 have the host
    self-root it.
  - §2.6: `resume-request` gains the resumer's `deliver_token`.
  - Two cases are open: a multi-signature `dispatch_capability` with `target_extract`, whose servicing peer is not
    known at install, and a standing continuation's one token for its whole window.
- **`EXTENSION-ROLE`:** role grants become policy entries or holder-signed children. Re-derive has no signer and
  is redesigned.
- **`EXTENSION-IDENTITY`:** the policy-entry road. Background issuance is redesigned or dropped.
- **`EXTENSION-NETWORK`:** no token.
- **`EXTENSION-SIGNALING` §6.5:** the reciprocal grant is the core's (`-C` E10).
- **`EXTENSION-GROUP`, `EXTENSION-DISCOVERY`, `EXTENSION-RELAY`, `SDK-OPERATIONS`:** policy entries.

## §3 Withdrawn from `-D`, and from this proposal's own earlier text

- **From `-D`:** `mint`, `mint-own` and every term that came with them, the origin table, M1, M1b's lend to the host,
  M5's `sign`, M7, M8, `delegate-request.grantee`, and O-5 to O-10.
- **Drafted for this proposal, withdrawn before routing on arch's own review:**
  - **A `system/signature:sign` operation for statements that are not capabilities.** It existed only to serve a
    key-custody rule, which is outside the contract (§1.11). As drafted it was a signing oracle: it could sign an
    EXECUTE authored as the peer, or a session proof.
  - **A rule for which capability a handler presents.** Landed §6.8 row 1 already states it (*"a standing
    capability a principal armed for this handler … never a propagated one"*), and so does PD-2 (§1.4) for an
    outbound credential. The cohort defects behind it are filed against that landed text (§5).

## §4 Grading

- **DC-12:** the failure is §0.1, measured at three seats.
- **DC-13:** no mechanism. One paragraph is added, and three invitations are removed.
- **DC-18:** every capability a peer signs comes from an operation that peer's owner configured or a principal
  asked for.
- **DC-19, DC-20:** unchanged. F1 gives DC-20 a boundary check.

## §5 Filed against the 0.8.3.33 text, whatever this proposal becomes

These are defects in the 0.8.3.33 text. They are filed for confirmation, not worked here.

- **FF-1. `configure` followed by `renew` rebuilds `request`'s revocation escape.**
  1. O delegates L to P, with no expiry. L covers `configure`.
  2. P configures an entry for itself, with no `ttl_ms`.
  3. P calls `renew` and receives root T, with no `expires_at`.
  4. O revokes L.

  The entry now *"grants nothing"* to future handshakes (§6.2 *configure*), but T is bounded by nothing. CAP-4
  makes T revocable by hand, but nothing revokes it when L is revoked. The class is wider than this sequence: a
  root minted from stored authority outlives the source of that authority.
- **FF-2. A two-hop `minted_under` escape through `register`.**
  1. I registers H, so H's grant carries `minted_under` = I's token.
  2. H, presenting its own grant, registers H2. H2's grant carries `minted_under` = H's grant.
  3. I's token is revoked.

  H stops working, and H2 does not, because nothing marks H's grant revoked. §5.2 step 3's refusal of a presented
  chain carrying `minted_under` may already stop step 2. Whether it does is the question.
- **FF-3. A standing capability laundered by a direct write.** `EXTENSION-SUBSCRIPTION` §1.1 permits a direct
  `tree:put` to `system/subscription/*` that bypasses `subscribe`'s in-chain check. A holder of that write could arm
  a peer-installed engine with a `deliver_token` it was never given. The same shape holds for
  `system/continuation/*`.
- **Cohort, against landed §6.8 row 1 and PD-2:** at every seat a handler can replace the capability it presents
  (go `WithCallerCapability`, rust `ExecuteOptions.capability`, py `caller_capability`). py checks a sub-dispatch's
  capability for scope only, never its chain (`_dispatch_local_execute`). rust's `standing_principal_verifies` has
  no grantee check. py dispatches extensions under a full-access grant (`extension_execute`). go reported these
  from reading the code. arch confirmed the rust symbol at `0d53c4d`. None has been driven.

## §6 Asks — attack this

| id | to | ask |
|---|---|---|
| **A-F-1** | keystone | **Break §2.** Find one case where a peer must sign a capability outside F1's list that no principal could sign instead (go's A-13a-5, carried) |
| **A-F-2** | keystone | Confirm or refute FF-1, FF-2 and FF-3 against 0.8.3.33. For FF-2, does §5.2 step 3 already refuse H's presented grant? |
| **A-F-3** | go | Name the callers of `delegate` at go. F1 keeps it, and the question is whether anything uses it |
| **A-F-4** | keystone, go | **The necessity attack.** Say what breaks if F1 is removed. If nothing breaks, it goes |

## §7 History

- **2026-11-13, DRAFT 1.** Written on go's reset of `-D`. Before routing, arch's own hostile review cut a first text
  of this proposal from three edits to one (§3). It also found FF-1 to FF-3, corrected the continuation delivery row
  (the token is rooted at the delivery target's owner, not always at the installer), and the ROLE row (re-derive has
  no signer).
