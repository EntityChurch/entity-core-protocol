# PROPOSAL — post-0.8.3.33 -D: one door for issuance — the capability handler mints every token, and the peer key signs none elsewhere

**Status:** **DECLINED 2026-11-13.** Replaced by `PROPOSAL-POST-0.8.3.33-F-A-PEER-S-KEY-SIGNS-A-CAPABILITY-ONLY-IN-THE-CORE-S-OWN-OPERATIONS`. Every case this draft built `mint` for has a signer that holds the authority (`-F` §2), so the operations, the terms and the open questions below have nothing to serve. This draft proved no gap in the core, as DC-20 requires, and graded DC-13 by counting its size rather than by asking what could go. Kept as the record.

**Was:** DRAFT 3 — 2026-11-12. For review by `entity-core-go` and `entity-core-keystone`. **Buildable now:** M3's
key custody and M8's carrier, which do not depend on the operations' interface (§6). `-E` is buildable now and
independent. **Not yet buildable:** the interface of `mint`, `mint-own`, `delegate`'s grantee, and `sign`. O-9 (how a
chain is re-rooted) is open.
**Tier:** core.
**Requirement:** every token whose root granter is this peer is issued through one door. A handler reaches an issuing
operation only if its grant names that operation, and gives away only what that grant holds. When the handler is
serving a principal, the core also bounds the issue by the capability it verified for that principal, and the
handler cannot choose, replace or drop that capability. **Authority that outlives a principal's request travels as a
chain the principal signed, never as state the peer keeps for it.** The peer's identity key signs a capability token
nowhere else.
**Origin:** an operator direction (go `ROUTING-2026-11-12-h-entity-system-architecture-the-operator-s-direction-issuance-is-the-capability-handler-s-and-the-peer-key-is-held-by-the-core`),
set on go `AUDIT-2026-11-12-a` (go `ROUTING-2026-11-12-g-entity-system-architecture-issuance-has-no-door-the-per-operation-mint-rule-is-the-cause-of-the-class-and-c-treats-the-symptom`).
DRAFT 2 answered keystone `ROUTING-2026-11-12-c-entity-system-architecture-entity-core-go-the-door-is-right-the-cause-is-the-extension-s-word-a-mint-is-live-or-lent-and-the-no-cause-row-goes`
(F230 to F238). **DRAFT 3 answers** go `ROUTING-2026-11-12-j-entity-system-architecture-entity-core-keystone-d-draft-2-converged-with-keystone-split-mint-request-carries-caveats-and-the-delivery-mint-is-neither-half`
(A-12j-1 to A-12j-6, G-12j-1 to G-12j-4), which carries keystone
`ROUTING-2026-11-12-d-entity-core-go-a-converged-m1-mint-refuses-with-no-live-cause-background-issuance-is-its-own-grant-and-request-already-strips-caveats`
(F239 to F243), and two reviews arch ran on its own text before routing (§2 R-7, R-8).
**Layer:** core, §4.4, §5.10, §6.2, §6.8, §7.3, §9.
**Depends:** `PROPOSAL-POST-0.8.3.33-E-A-ROOT-ISSUED-UNDER-A-PRESENTED-CAPABILITY-CARRIES-WHAT-REMAINS-OF-ITS-DELEGATION-CAVEATS`
(*remaining caveats*, §5.7).
**Overturns:** `-C` DRAFT 2's E4a and E7's token half (§3 below). The landed sanction of *"a token an extension mints
on the caller's behalf"*. go's dispatcher-side mint of delivery tokens (R-2).
**State:** no new type, no new record, no new error code. **One optional field** on an operation's input type:
`delegate-request.grantee`, the third-party delegation landed `delegate` defers *"to a future amendment"* (M1b).
**Adds:** two operations on the existing `system/capability` handler (`mint`, `mint-own`) and one on
`system/signature` (`sign`). **Changes verification:** no.
**Grading** (`PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`): DC-12, DC-13,
DC-17, DC-19, DC-20 below (§4).

**Term:** issuance door — the one code path at which a peer's key signs a `system/capability/token`; the counterpart of §5.10's single Layer 1 entry point
**Term:** live cause — the capability §5.2 verified on the request a dispatch chain serves, carried by the core through that chain's sub-dispatches and never supplied, replaced or cleared by a handler
**Term:** calling handler — the handler of this peer whose sub-dispatch reaches an issuing operation; the sub-dispatch presents its own grant (§6.8)
**Term:** live request — the request a live cause was verified on; a dispatch chain has one when its root is a request §5.2 verified
**Term:** chain origin — how a dispatch chain began, as the core establishes it (the table of origins in M1); a chain the core cannot place is refused by every issuing operation
**Term:** issuing operation — `mint` or `mint-own`, or `delegate` with a `grantee`: an operation by which a handler has this peer sign a token for another peer (M1, M1b)
**Term:** delegation step — an issue for a grantee other than its cause's holder, admitted only where a child of the cause would be (M1 *Caveats*)
**Term:** remaining caveats — as `-E` defines them (§5.7): what a capability's chain still forbids its leaf's holder, carried onto a root issued under it
**Term:** lend — a principal signing, with its own key, a child of a capability it holds, for another grantee (§5.5 to §5.7); the lent token dies with any ancestor
**Term:** lend to the host — a lend whose grantee is this peer, made by a principal so that this peer can later delegate it onward (M1b)
**Term:** peer-held state — authority that is peer-held, below
**Term:** re-rooted chain — a chain that is re-rooted, below
**Term:** re-root — the act of re-rooting a chain, below (O-9)
**Term:** re-rooted — said of a dispatch chain the core re-roots on a standing capability (`EXTENSION-CONTINUATION` §3.6b's advance); it is neither live nor the peer's own (M1, O-9)
**Term:** peer-held — said of a principal's authority this peer keeps in a record of its own, rather than in the principal's own chain; every form of peer-held state failed review (§0 item 6)
**Term:** succession — a statement that transfers this peer's identity to a new key, or retires it; every root the peer issued rests on that identity

---

## §0 What is wrong, measured

1. **Verification has one door and issuance has none.** Landed §5.10 asks for *"a `verify_chain`-style function …
   auditable by inspection of a single function"*. A root token is valid because the peer's identity key signed it,
   so every code path that holds the key is an issuer, and each one applies the caller bound itself or does not.
2. **At all three ground-up seats, extension code gets the whole key.** No seat hands out a sign-only interface, and
   the private key bytes are readable from the object every holder gets. go and rust give it to the handlers wired
   at startup (capability, handlers, identity, role, registry, published root, relay, network, signaling). py gives
   it to every compiled handler and every extension, and dispatches extension calls under a full-access grant.
   *(Read by arch in each tree on 2026-11-12; pins in the packets that carry this draft.)* Landed §7.3 says the key
   signs only an entity it has decided to sign and never a bare hash a caller supplies. **No seat enforces that
   structurally.**
3. **The bound was written one operation at a time:** `request`, then S-15's list (0.8.3.26), then §5.5a surface 4,
   then `-C`'s E4a and E7. Each later site, route or frame that the list missed is a defect. There are about 30 on
   record across the seats (go `AUDIT-2026-11-12-a` §7.3). go's `resume` passed a caller-chosen `deliver_to` to the
   delivery mint, with no bound (go `b4db1aa4`, F-1).
4. **Every design that asked the minting code which authority to check against has failed.** `-C`'s own-act bucket
   misfiled 11 of 14 sites (go `-12-f` R1). DRAFT 1's named `cause` was a parameter the extension chose (F230). DRAFT
   1's no-cause row was always available (F231). DRAFT 2's single `mint` read a lost cause as a background mint
   (G-12i-2). **A bound the bounded code gets to pick, or can make disappear, is not a bound.**
5. **DRAFT 2 still wrote the bound on one operation.** The same handler that `mint` bounds can reach `configure`,
   `register`, `request` and `delegate`, and at a sub-dispatch each read whatever the handler propagated, or nothing
   (R-1). go's `configure` applies no bound at all on a chain whose author is the peer (`AtCallersRequest`,
   `core/capability/caller_bound.go`). go mints delivery tokens in the dispatcher, outside the capability handler,
   so that is a second door (R-2).
6. **Every way of keeping a principal's bound in peer-held state failed review.** Keystone's stored install cause
   and go's policy re-check trust a value the extension wrote (R-3). Arch's own `reserve`, a peer-held token, was
   choosable, copyable, inherited by whoever re-registered the pattern, and had no end (R-8). **The core already has
   one structure that carries a principal's bound forward and that no holder can widen: a chain the principal signed.**

**The failure this proposal prevents (DC-12):** an extension, or one route into it, issues authority wider than what
it was granted or wider than the principal it serves, and nothing that verifies the token can tell.

## §1 Edits

### M1 — §6.2: `mint` and `mint-own` (new)

> **`mint` and `mint-own` — root issuance for a handler of this peer `[MUST]`.** Each is an operation of
> `system/capability` and takes no `resource`, like `request`. Each is reached only by a sub-dispatch from a handler:
> a wire request from another peer, and a peer-root dispatch, are refused **501 `unsupported_operation`**, as
> `delegate` refuses a remote caller (v7.63 F1). **Which it is, is the core's dispatch shape, never the request's
> `author`**, which at a sub-dispatch is the propagated principal (§6.8 *Context propagation*). The 501 follows the dispatcher's scope
> check, as §6.2's status-code rule orders every 501: an unauthorized caller gets 403. Each accepts a
> `system/capability/request` with a **`grantee`** (another peer) and returns a `system/capability/grant`, inline,
> like `request`. The grant-readability rule at mint (§3.6, *"refuse … not readable: `400 invalid_request`"*, before the
> subset bound) applies to both. **`ttl_ms` is required and positive**: one without it is refused **400
> `invalid_params`**.
>
> | | `mint` | `mint-own` |
> |---|---|---|
> | **is for** | a token for another peer, on a principal's behalf | the handler's own issuance, with no principal |
> | **chain** | a live cause (the table of origins) | a chain the core established as the peer's own |
> | **refused when** | no live cause → **403 `capability_denied`** | a live cause, a re-rooted chain, or an origin not established → **403 `capability_denied`** |
> | **1. handler's grant** | `grants` ⊆ it | `grants` ⊆ it |
> | **2. the live cause** | `grants` ⊆ it | — |
> | **3. principal's policy entry** | ⊆ the principal's entry, as `request` step 2 finds it | — |
> | **4. grantee's own policy entry** | when one exists | when one exists |
> | **5. lifetime** | finite, below | finite, below |
> | **caveats** (`-E`, §5.7) | the stricter of the live cause's and the handler grant's, below | a delegation step of the handler's grant, below |
>
> **What can be a live cause `[MUST]`.** A live cause is a capability rooted at this peer (for a multi-granter root,
> one this peer is a signer of and signed, §5.5 M6) whose leaf grantee is another peer: the principal. **A capability
> whose leaf grantee is this peer, or whose root is another peer's, backs no `mint`**, which is refused **403
> `capability_denied`**. A continuation's `dispatch_capability` is granted to the host (`EXTENSION-CONTINUATION` §4.2(iii)), and in the
> cross-peer case rooted at the target, so it is never a live cause here. A
> loopback request, authored by this peer, has no principal, and is the peer's own. **A handler's request to this
> peer's own address is a sub-dispatch, never a loopback**, so it cannot turn a live chain into the peer's own. Each subset is read with each
> side in its own frame (§5.5a surface 4). A grant beyond any of bounds 1 to 4 is refused **403
> `scope_exceeds_authority`**.
>
> **The live cause is re-checked at the issue `[MUST]`**: its chain's expiry and revocation markers as they stand at
> that moment. This is §6.8 *Capability validity* (*"a revoked capability never passes a check, even if the same
> capability passed a check earlier"*) applied at the issue. A lapsed cause is refused **403 `capability_expired`** or
> **403 `capability_denied`**, as §5.5 would refuse it.
>
> **Caveats.** Two capabilities restrict an issue: the live cause L, and the calling handler's grant H (`-E` E3 puts
> the registrant's remaining caveats on H). For each, take its remaining caveats (`-E`, §5.7). **A `mint` for the
> principal** carries the stricter of the two: the lesser remaining depth, `no_delegation` if either sets it, the
> lesser `max_delegation_ttl`, and refusal on an unknown key in either. **A `mint` for any other grantee, and every
> `mint-own`, is a delegation step** (of L and H for `mint`, of H alone for `mint-own`). It is refused **403
> `scope_exceeds_authority`** where `check_delegation_caveats` would refuse a child of that capability with the same
> grants and lifetime, at any link of its chain. Its `delegation_caveats` set `max_delegation_depth` to the lesser
> remaining depth less one, when one is defined, and `no_delegation` when that is 0.
>
> **Lifetime.** `expires_at = MIN_DEFINED(created_at + ttl_ms, the handler grant's expires_at, the live cause's
> expires_at, the expires_at and created_at + the ttl_ms of each policy entry bounds 3 and 4 applied, and, for a
> delegation step, created_at + the max_delegation_ttl of each capability it is a step of)`. This applies *"a mint
> under a live entry gives its token an `expires_at` no later than the entry's"* (§6.2 `configure`). Because
> `ttl_ms` is required, the result is always defined. One whose `expires_at` is not later than its `created_at` is
> refused **403 `capability_expired`**: a peer never issues a grant that is already empty (rule 2).
>
> **Every token is a root** (`parent: null`), its `granter` is this peer, and it carries no `minted_under`.
> **`grantee` is another peer `[MUST]`**: equal to this peer is refused **400 `invalid_params`**. A peer gains no
> authority by granting itself: its handler's own access is authorized by that handler's grant (§6.8 row 2).
>
> **Each issuing operation is reached only by a grant that names it.** The sub-dispatch presents the calling
> handler's own grant (§6.8), and the dispatcher's scope check (§6.1) applies it. **In addition, some entry of that
> grant that admits the dispatch on all four dimensions MUST name the operation in `operations.include` as a literal
> string.** `*` and `prefix/*` do not reach `mint`, `mint-own` or `sign` (M5), and at a sub-dispatch from a handler
> they do not reach `configure`, `register` or `delegate` either (M7). A grant with no such entry is refused **403
> `capability_denied`**. The operation reads the grant it was presented, so §5.2's matcher is unchanged. *Authority to
> reach a path is not authority to give it away.* Under *No default grant*, no handler names one unless it declared
> it.
>
> **The origin of a chain decides which operation applies.** The core establishes it at the chain's root, and every
> sub-dispatch inherits it:
>
> | a chain that begins at | its live cause |
> |---|---|
> | a wire request §5.2 verified, **an inbound delivery included** | the capability §5.2 verified. A delivery's is its `deliver_token`, which is narrow, so a `mint` under it fails closed |
> | a relayed request, at the peer it is addressed to | **a new chain root at that peer**: the capability §5.2 verified there on the request as carried |
> | **a continuation's resume** | the resumer's: a resume is a live request, and dispatches under the resumer's capability (`EXTENSION-CONTINUATION` §3.7). Its delivery is a `mint` under it |
> | **a continuation's advance** | **re-rooted on a standing capability** (§3.6b), which is neither a live cause nor the peer's own. **On it `mint` and `mint-own` are refused**, as are `configure` and `register` (M7). Its `dispatch_capability` is the principal capability for §3.6b's path checks. Its delivery is a `delegate` of the installer's lend to the host (M1b). How the core learns a chain is re-rooted is O-9 |
> | startup, a core timer armed outside any chain, the operator's surface, **an in-process SDK entry**, a loopback request | **none: the peer's own.** Only `mint-own` issues. **A capability an SDK caller supplies is never a live cause** |
> | a core timer, or deferred work the core provides, armed inside a chain | the arming chain's, re-checked at the issue |
>
> Rows are matched on the chain's root. A resume, an advance or any other request that is itself a loopback or an
> SDK entry is the peer's own. A resume's chain depth re-roots (§3.7) and its live cause does not: a capability a
> handler passes to the dispatch never sets the cause (M8).
>
> **A chain the core cannot place in this table is refused by every issuing operation, 403 `capability_denied`.**
> A lost live cause therefore refuses. It never reads as the peer's own, and nor does a re-rooted chain.

*Why two root operations and not one (A-12j-1).* With one `mint`, the meaning of a call depended on whether a value
arrived, so a carrier defect anywhere in the core read as a background mint (G-12i-2). Split, a lost cause makes
`mint` refuse. To issue with no principal behind it, a handler calls a different operation, and the operator must
have granted that operation by name. That is what the operator directed, applied once more: *what may call it is
decided by grants.*

*Why there is no `cause` parameter (F230).* Token bytes are not secret (§4.0), so a cause the extension names is
whichever valid token reached it. The live cause is bound to its holder because §5.2 checked `grantee == author`.

*Why `mint` with no live cause is refused and `mint-own` is bounded, not refused (keystone's F231, go's G-12i-4).*
Both seats converged on the split, and arch takes it. A no-live-cause issue is a real harm a live one cannot do: it
spends the handler's whole grant with no principal behind it (keystone, A-12e-2). The split makes that an explicit,
named grant. **A re-rooted chain is excluded from it**, because a principal chose what that chain does. Counting it
as the peer's own would let any installer launder a no-principal issue through a continuation (R-8 S1-a).

*Why the handler's grant and not its `serve_bound` (F232).* `serve_bound` confers nothing, and `register` copies
`max_scope` unattenuated. A handler grant made at a caller's `register` is already attenuated from the registrant's
presented capability (*Mints at a caller's request*, rule 1), and carries its remaining caveats (`-E`).

*Why both policy entries.* Bound 3 is the one `request` applies, so an issue on P's behalf grants nothing `request`
and a lend would not (D-4). Bound 4 applies because this peer is the token's root granter, so an operator's specific
entry for the grantee is a statement about what this peer issues to it (F237). `default` is excluded from bound 4: as
a ceiling it would cap every issue at the floor offered to strangers.

### M1b — §6.2 `delegate`: a lend to the host, delegated onward (new; replaces DRAFT 2's O-1)

> **`delegate` with a `grantee` `[MUST]`.** `system/capability/delegate-request` gains an optional **`grantee`**
> (`system/hash`). Without it, `delegate` is as landed: self-attenuation, grantee the caller. **With it**, `delegate`
> signs a child of `parent` for that grantee, and:
>
> - **`parent` MUST be a lend to the host**: it passes `verify_capability_chain` at this peer (§5.5, root trust
>   included, so its root is this peer's, or a multi-granter root this peer signed), it has a parent, its leaf
>   grantee is this peer, and its leaf granter is another peer. It is checked at the call. Anything else is refused
>   **403 `scope_exceeds_authority`**. *So a root another peer granted this peer (a connection grant at X), a token
>   this peer granted itself, a handler grant and the §6.9a owner capability are never one: the test is structural,
>   and names nothing.*
> - Landed `delegate`'s two caller tests (*"the caller is the local peer"*, *"`parent.grantee` == the caller"*) are
>   replaced, for this form, by the dispatch shape (M1) and **`parent.grantee == local_peer_id`**.
> - **On a live chain, the lend's leaf granter MUST be the principal**, else **403 `scope_exceeds_authority`**: a
>   handler serving Q does not spend P's lend. On a re-rooted chain any lend the handler holds is admitted (O-5).
> - It is reached only by a sub-dispatch from a handler whose grant lists `delegate` literally (M1), and the child's
>   `grants` are ⊆ the calling handler's grant (bound 1) and ⊆ `parent`, by Layer 1's own attenuation check.
> - `grantee` is another peer; equal to this peer is refused **400 `invalid_params`**. `ttl_ms` is required.
> - Caveats, expiry and revocation are Layer 1's, per link, with no rule added: the child dies with the lend and with
>   every ancestor of it. **A lend the host may only use, and not pass on, carries `no_delegation`**, and Layer 1 then
>   refuses its delegation. That is how a principal tells the two apart.
> - The result envelope carries the child's whole chain, and every granter's identity on it (§5.8), as `request`'s
>   and `delegate`'s results carry theirs.
>
> **What it is for.** A principal that wants this peer to issue for it after its request ends, to a grantee or at a
> time it cannot know, **lends to the host** a child of its own capability, scoped to exactly what may be issued, and
> this peer delegates that lend onward when the grantee is known. **This is the only road by which a principal's bound
> outlives its request.** The peer keeps no record of the principal's authority. The chain is the record.

*Why a chain and not peer-held state (R-3, R-8).* Every bound a principal's authority needs after its request is
already a property of the principal's own chain. The child cannot exceed it (attenuation), dies with it
(ancestry), honours its caveats (§5.7, per link), and expires with it. A handler that holds the lend cannot widen
it, copy it into a wider one, or move it to a different principal, because the principal's signature is in the
chain. Each of R-8's findings against `reserve` was a property peer-held state has and a chain does not.

*The residual, stated.* A handler that holds more than one lend to the host chooses which one it delegates. Each lend is
a principal's explicit grant to this peer, scoped by that principal. Misrouting among them is a defect of the
extension that holds them, and the extension text says how it binds a lend to its use (CONTINUATION: the lend rides
the installed entity, and install checks its granter is the installer). **It cannot reach a scope that no principal
lent.**

*A delivery to this peer itself needs no token (R-9).* When the servicing peer is this peer,
the delivery is a sub-dispatch on the same chain, and its path is checked against that chain's principal capability
(§6.8 row 1): the lend on an advance, the live cause on a resume. M1 and M1b refuse a grantee equal to this peer, and
nothing needs one.

### M2 — §6.2 *Mints at a caller's request*: every token is the door's

- *"Whenever a peer creates or signs authority because a caller asked — a handler's grant at `register`, a policy
  entry at `configure`, a token an extension mints on the caller's behalf —"* becomes *"Whenever a peer creates or
  signs **stored** authority because a caller asked — a handler's grant at `register`, a policy entry at
  `configure` —"*. Rules 1 to 3 then govern stored authority only, so rule 3's `minted_under` is recorded only there.
- A new sentence after rule 3: *"A token returned to its holder — `request`'s, `mint`'s, `mint-own`'s, `delegate`'s
  — is bounded as its operation states, records no `minted_under`, and is ended by its `expires_at` and by Layer 1."*
- The own-act paragraph becomes: *"The peer's own acts are §4.4's issuance, §6.9 bootstrap and the grants it gives
  its own handlers at startup. Every token this peer signs is signed in the issuance door (§5.10)."* **The issuing
  site chooses nothing**, so there is no bucket for it to misfile (B-1).

### M3 — §5.10 *Extension contract* and §7.3: the key

- **§5.10, after the Layer 2 sentence:** *"**The issuance door `[MUST]`.** The peer's identity key signs a
  `system/capability/token` only in the issuance door, and the door has exactly these callers: the connection
  handler's issuance (§4.4 `authenticate` and `renew`, and the grant to a handshake counterpart), the capability
  handler's `request`, `delegate`, `mint` and `mint-own`, and the handlers handler's `register` and §6.9 bootstrap,
  the §6.9a seed capability included. The peer's signature on a multi-granter root (§5.5 M6) is the operator's act,
  outside dispatch, and goes through the door as well. No extension creates or signs a token. An extension that needs
  one calls an issuing operation, or carries one its principal signed."*
- **§5.10 *Implementation guidance (SHOULD)*:** add *"Issuance SHOULD likewise be one function that alone holds the
  key's signing function for capability types, so that what a peer can issue is auditable by inspection of that
  function and its callers. An implementation SHOULD NOT give a handler the private key, or a signing function other
  than `system/signature:sign`."*
- **§7.3:** *"It never signs a bare hash a caller supplies"* gains *"and it signs a `system/capability/token` only
  through the issuance door (§5.10)."*

*Why the door is MUST and its shape SHOULD.* DC-10: the core legislates what a counterparty can observe or what
harms it. The **bound** is observable on the wire and gets checks (§5). Key custody is not observable. It is stated
the way §5.10 already states Layer 1's single entry point. *Why the caller list is closed (keystone G-12i-7).* An open
*"every one of those"* is how the ~30-site list grew. A closed list is what a gate compares `.Sign(` sites against.

### M4 — §4.4: issuance to the handshake counterpart (carries `-C` E10, with go's R5 wording)

> **Issuance to the handshake counterpart.** A peer that ran the handshake's client half on a connection MAY issue
> the counterpart the same grant §4.4 assembles for a connecting peer: the SHOULD floor ∪ the counterpart's matched
> policy entry, with *a handshake mint's lifetime is its policy entry's*. It is this section's issuance, through the
> issuance door (§5.10). How it is carried is the extension's.

*"Dialed" is replaced* because after a punch both peers dial, and over WebRTC the offerer is not the dialer
(SIGNALING §7.4.1). go keys it on the client half (`sendReciprocalGrant`, `core/peer/connection.go`).

### M5 — §6.2: the `sign` operation (new)

> **`sign` — the peer's signature on a statement that is not authority `[MUST]`.** `system/signature:sign` accepts an
> entity a handler of this peer supplies, signs its content hash with the peer's identity key, and returns the
> signature entity. Like each issuing operation, a `sign` authored by another peer, or dispatched by this peer other
> than as a handler's sub-request, is refused **501 `unsupported_operation`**. It is reached only by a grant entry
> that names `system/signature`, the operation `sign` as a literal string, and **concrete** resources
> `system/type/{type}` for the type it supplies. An entry whose resources admit the type only by a pattern does not
> reach it, **403 `capability_denied`**. **`sign` refuses** a `system/capability/*` type (a token or a handler grant)
> and any type the peer's installed specifications declare to be a succession, with **400 `invalid_params`**,
> whatever the grant says. It decodes the entity to read its type, and never signs a bare hash.

*Why those are refused.* Tokens go through the door (M3). A succession transfers the identity every root rests on,
so a grant to sign one is a grant to hold the peer (F238). **Signing a succession or a retirement is the operator's
act, outside dispatch.** *Why concrete types (go A-12e-5).* With the type named and the operation literal, a grant to
sign is an operator's explicit choice per type, so the succession declaration is a backstop and not the control.

### M6 — §5.10 *Extension contract*: stored authority (carries `-C` E7's second half; F233)

> **Extensions MUST NOT write stored authority** (a policy entry, a handler grant, a revocation marker) **except
> through `configure`, `register` or `revoke`, bounded as M7 states.** A raw `system/tree` write to the capability
> namespace is the operator's administration road (§6.2 *Writing policy entries*). It is not an extension's.

*Why it is here.* M3 takes the key away, and stored authority needs no key: a policy entry and a revocation marker
are not signed. Without this sentence, an extension holding tree write over `system/capability/policy/` writes an
entry with no `minted_under` and no expiry, which is the standing escalation landed §6.2 names as *"largest at
`configure`"*.

### M7 — §6.2 and §6.8: the capability and handlers operations at a sub-dispatch (new; R-1)

> **At a sub-dispatch from a handler, every operation that creates authority is bounded as an issuing operation is
> `[MUST]`.**
>
> - **`request` to this peer's capability handler is refused, 501 `unsupported_operation`.** It issues to *"the
>   caller's authenticated identity"*, which at a sub-dispatch is a propagated author no carrier protects. A handler
>   that needs a token for its principal calls `mint` with the principal as `grantee`. (A handler's outbound
>   `request` to another peer is an ordinary request at that peer, and is not affected.)
> - **`delegate` without a `grantee`** takes as `parent` only the calling handler's own grant, else **403
>   `scope_exceeds_authority`**. Landed `delegate` admits any parent granted to this peer, and at a sub-dispatch that
>   is every handler grant, the §6.9a owner capability and every continuation's `dispatch_capability`. **With a
>   `grantee`**, M1b's lend rule applies.
> - **`configure` and `register` are admitted only on a chain with a live cause.** They read that live cause wherever
>   they read *"the caller's presented capability"*, never a capability a handler set, copied or propagated. What they
>   create is ⊆ the calling handler's grant (bound 1), carries M1's stricter caveats (`configure` is refused under
>   any, as `-E` E3 refuses it), has an `expires_at` no later than the calling handler's grant's, and records the live
>   cause as `minted_under`. **A calling handler whose own grant carries `minted_under` is refused, 403
>   `scope_exceeds_authority`:** the record has one field and two sources, and dropping either is a revocation that
>   does not reach (O-7). **On the peer's own chain, on a re-rooted chain, and on a chain the core cannot place, both
>   are refused, 403 `capability_denied`.** Stored authority with no principal behind it is the operator's to write,
>   from its own surface.
> - `configure`, `register` and `delegate` are reached at a sub-dispatch only by a grant entry that names them
>   literally (M1).

*Why one rule over every operation.* §0 item 3 is the defect class: a bound written per operation, and each operation
the list missed is an escalation. `configure`, which every later handshake turns into a bearer token for the named
peer, was unbounded at a sub-dispatch on the peer's own chain at go. `request` at a sub-dispatch issued for the
propagated author. `delegate` at a sub-dispatch could re-cut the owner capability. **The rule is stated on the
dispatch shape, not the operation, so an operation added later is covered when it is added.** *Why stored authority
is refused on the peer's own chain (R-8 S2-4).* A policy entry a handler writes for itself outlives the handler: it
is not ended by revoking or unregistering it, and at every handshake it mints again. Nothing a handler does on its own
behalf needs standing authority for another peer that the operator did not write.

### M8 — §6.8: the core carries the live cause (new; O-2 ruled)

> **The live cause is carried where a handler cannot set, copy or clear it `[MUST]`.** The core sets it at a chain's
> root, from the table of origins (M1), and every sub-dispatch inherits it. A handler can read it. The propagated
> `caller_capability` remains what §6.8 says it is: context, for attribution and for the handler's own decisions, and
> never a gate. **§6.8 row 1's *"the caller's verified capability … never a propagated one"* is this value at every
> depth**, so a deputy's Level 2 check reads the carried cause, or, on a re-rooted chain, the standing capability the
> core re-rooted it on, and never the propagated one. **A principal capability that is absent, or that does not
> decode, refuses 403 `capability_denied` on every chain except one the core established as the peer's own.**
>
> **Implementation guidance (SHOULD).** The carried value SHOULD be of a type extension code cannot construct, and a
> handler SHOULD obtain a dispatch function only from the context of the request it is serving. A handler that holds
> a dispatch function wired at startup can pick it while serving a principal, which escapes the live cause by another
> door (keystone `-12-d` §3).

*Why it is owed whatever happens to the issuing operations (keystone A-K-12d-3, confirmed at go).* Landed §3.6b
already judges a target handler's path check against *"the principal capability … of the chain the handler is
executing in"*. At go any handler can replace that value or clear it, and an undecodable one passed the check until
go fixed it (`9415c039`, `TestLevel2RefusesAnUndecodablePrincipal`). M8 is the carrier that check needs.

## §2 The rulings

### R-1 — `configure`, `register`, `request` and `delegate` were outside the bound (arch; new)

Found while checking the converged M1 against landed §6.2 and go's tree, and widened by the reviews before routing
(R-7, R-8). **Ruled into M7.** The converged table bounded `mint` and `mint-own` only, and M6 sends extensions to
`configure` and `register`, whose sub-dispatch bound was the propagated capability or nothing.

### R-2 — a delivery token is a delegated lend, or a `mint` on a live chain; never a core caller (G-12j-1, A-12j-3)

go is right that DRAFT 2's operations cannot serve the delivery. **Arch does not take the proposed remedy**, a core
caller with no handler-grant bound in the dispatcher. It is a second issuer outside the capability handler, the
shape §0 item 1 exists to remove, and it leaves the operator no control over what a continuation handler roots.

**Ruled, by road:**

| road | the delivery token is |
|---|---|
| **advance**, join, local async (the installer is gone) | a `delegate` of **the installer's lend to the host**, made at install over the installed `deliver_to`, carried in the continuation entity, for the servicing peer resolved at advance, so `target_extract` works |
| **resume** (the resumer is live) | a `mint` under the resumer's live cause, for the resumer's `deliver_to` (§3.7 as landed). go's F-1 is closed by bound 2 |
| a continuation installed **on the peer's own chain** | a `mint-own` by the continuation handler |

The continuation handler's grant declares the delivery reach it roots: `system/capability` `delegate`, `mint` and
`mint-own` literally, as it uses them, and the inbox operation it delivers into. **That grant is the operator's
visible choice of what the continuation handler may root.** *Cost, stated:* the continuation handler's own grant
covers the inbox operation it delivers into, which is authority it holds for itself under row 2. And **an installer
whose deliveries must be deferred must be able to sign a lend**. Every principal of a live request can, because §5.2
verified its signature on that request (keystone `-12-d` §1).

### R-3 — F242's kept cause is the lend, which also answers G-12j-3 (A-12j-5)

Both proposed remedies trust a value the extension wrote. Keystone's keeps the install cause in the continuation,
and the residual it names (*"install stored the value the core gave it"*) is F230 again. go's current-policy re-check
reads the installer's identity from the continuation, and drops per-token revocation. **The lend has both properties
and neither weakness.** Revoking or expiring the installer's capability ends every delivery through Layer 1's
ancestry (F242). The installer's policy is honoured where it should be: the capability the lend is cut from was
issued under it. *Cost, as go measured it (G-12j-3):* a standing continuation stops delivering when the installer's
capability expires. **That is the intended semantics: authority ends with its source.** The installer chooses the
lend's lifetime, within its capability's.

### R-4 — the remaining caveats (F239, G-12j-2, A-12j-2, A-12j-4)

**F239 is ruled as its own proposal, `-E`, buildable now**, because it is a defect in landed `request`, `register` and
`configure` and does not wait for `-D`. go's computation is taken, with one correction: the leaf's own caveats block
is carried whole, so an unknown key in it still fails closed. **On the TTL question:** `max_delegation_ttl` binds its
direct child only. The rest of the chain is bound through §5.7's rule that no link outlives its parent. go's per-link
check is right, and so is landed `check_delegation_caveats`. M1's *Caveats* applies `-E` to `mint` and `mint-own`.
M1b needs no rule: a delegated lend is a chain link.

### R-5 — F240, F241, F243, and the origin list

- **F240 ruled:** `mint`, `mint-own` and `sign`, and at a sub-dispatch `configure`, `register` and `delegate`, are
  reached only by a literal name. Stated on the operation, so §5.2's id-scope matcher does not change.
- **F241 ruled:** the live cause is re-checked at the issue (§6.8 *Capability validity*, applied). A delegated lend is
  re-checked by Layer 1 at every presentation.
- **F243 ruled:** an advance is not a no-live-cause chain. It is re-rooted on a standing capability, its own class.
- **The origin list and the two structural rules** are taken. The first rule is M8's MUST, the second M8's SHOULD.

### R-6 — names

The landed operation names are kebab (`specs/STYLE-NAMING-CONVENTIONS.md`, *Operation name*), so the converged
`mint_own` is **`mint-own`**.

### A-12j-6 — SIGNALING's sealed statement

**Ruled: it becomes an entity**, with the content hash and the rendezvous key as fields, signed through `sign`. It
keeps §7.3's ban on bare-hash signing whole. It is a SIGNALING revision when `-D` folds (§6).

### R-7 — the first review before routing

Before routing, arch had its first DRAFT 3 text attacked by a reviewer that had not written it, against the landed
text and go's tree. **Blocking:** D-1, a named reservation chosen by any handler that could read its bytes, which was
F230 again. D-2, landed `delegate` at a sub-dispatch re-cutting any token granted to this peer, the owner capability
included (→ M7). **Taken:** D-3 (`dispatch_capability` backs no issue → M1 *What can be a live cause*), D-4 (`request`
at a sub-dispatch → refused), D-5 and DE-1 (the calling handler's grant restricts caveats, time and record → M1, M7),
D-6 (an entry's own `expires_at` → lifetime), D-7 (multi-granter roots → M3), D-8 (the admitting entry, and no
`resource`), D-9 (peer-own installs → `mint-own`), D-10 (relayed requests → a new root), D-11 (readability, the 501's
order). E-1 and E-2 went to `-E`.

### R-8 — the second review, of the fixes

A second independent review attacked the fixes. **It found the reservation design unsound in ways no patch closed:**
the advance re-root, asserted by the extension, made every advance the peer's own and turned on `mint-own` for the
target handler (S1-a); resume was moved off the resumer's chain, against landed §3.7 (S1-b); reservations keyed
on a pattern were inherited by the next handler registered there (S1-c); a copied or swapped reservation reopened D-1
(S2-1, S2-2); peer-held state had no bound on count or life (S3). **`reserve` is withdrawn**, and M1b's lend to the
host replaces it, for the reason in M1b. Also taken: every `mint-own` is a delegation step (S2-3); stored authority on
the peer's own chain is refused (S2-4); M2's scope and its own-act sentence corrected (S2-5); a re-rooted chain is its
own origin class and never the peer's own (S1-a); resume keeps the resumer as its principal (S1-b); a multi-granter root
this peer signed can be a live cause, and a loopback request is the peer's own (S3); `-E` E1 is stated for any
capability, not only a presented one (S3).

*Recorded because it is the point of the exercise:* the bound this proposal exists to make unchoosable was choosable
in arch's own first text, by F230's mechanism, and then again, differently, in its fix.

### R-9 — the third review, of the lend design

A third independent review attacked M1b. **It confirmed the chain verifies at this peer under §5.5** (linkage, root
trust, `grantee == author` for the servicing peer, no `minted_under` on any link, per-link expiry), and that a remote
peer forging a lend gains nothing it could not delegate itself. **Blocking, fixed:** S1-1, the lend test did not
require root trust at this peer, so a connection grant this peer holds at another peer could be given away → M1b
requires `verify_capability_chain` at this peer, structurally. S1-2, the 501 gates and landed `delegate`'s caller test
read `author`, which at a sub-dispatch is the propagated principal, so every legitimate call was refused → the
dispatch shape decides, and M1b tests `parent.grantee == local_peer_id`. **Taken:** S2-1 (a delivery to this peer
needs no token), S2-3 (install checks the lend, §6), S2-4 (`no_delegation` separates a lend to use from a lend to pass
on), S2-5 (O-9 widened), S2-6 (on a live chain only the principal's own lend), and the wording points (the
`dispatch_capability` sentence, resume's depth vs cause, row precedence, a handler's self-addressed request, the result
envelope). **Left open:** S2-2, as O-10.

### Still open — for the review to attack

- **O-5 — which lend a handler delegates.** M1b's residual: a handler holding more than one lend chooses among them.
  **Ask:** is there a road where that reaches a scope no principal lent?
- **O-7 — stored authority from a handler installed at a caller's request.** M7 refuses it on a live chain, because
  `minted_under` holds one source and two exist. **Ask go:** does any extension text need it?
- **O-8 — `request` to this peer from a handler.** M7 refuses it. **Ask every seat:** name any code that does it.
- **O-9 — how a chain is re-rooted, and who may re-root it.** §3.6b says the advance is a new root, and only the
  continuation handler knows an advance is happening. Whatever the mechanism, four things MUST hold: the re-root is
  onto a capability the core verifies and that is granted to this peer, never the propagated value; **only a handler
  whose grant lists the re-root literally may do it**, or every lend becomes a principal any handler can adopt; a
  re-rooted chain is never the peer's own; and the handler cannot use it to drop a live cause on a chain it is
  serving. On a re-rooted chain a target handler issues nothing but a `delegate` of a lend, and its `request` to this
  peer is refused (M7). **The asymmetry, stated:** a cross-peer advance reaches the target as a §5.2-verified wire
  request, whose live cause is the `dispatch_capability` and whose principal is the host, so `mint` works there; the
  same continuation aimed at a local target can issue nothing. **Arch's lean:** a dispatch option of the
  sub-dispatch, *"under the standing capability C"*, under a literal grant. **Ask go:** what does your advance road
  need?
- **O-10 — system-created continuations** (CONTINUATION §3.2). Their `dispatch_capability` is the creating handler's
  own grant, attenuated, so it roots at a grant this peer gave itself. Installed while serving a caller (the inbox
  case), there is no lend, because the handler has no key and the caller supplied none. **A remote delivery for one
  has no road in this draft.** A local one needs no token (M1b). **Ask go:** which system-created continuations
  deliver to a remote servicing peer? Arch's lean: the caller lends, or it does not exist.
- **O-6 — wildcards at a sub-dispatch.** **Ask keystone:** does any vector rely on a handler reaching `configure`,
  `register` or `delegate` through a wildcard?
- **D-6 — the record of an issue.** A peer SHOULD be able to name the tokens it issued per grantee, as landed CAP-4
  requires for handshake grants, so an operator can `revoke` one. **No new type is proposed.**

### Closed since DRAFT 2

O-1 (replaced by M1b and R-2). O-2 (M8). O-3 (a registry binding stays a `sign` type, by concrete type and literal
operation). O-4 (the declaration is a backstop, M5). D-2, D-3 and peer-root issue stay as DRAFT 2 ruled them.

## §3 What this does to `-C`

**`-C` does not fold as DRAFT 2.** go's R1 blocks it. **It splits:**

| `-C` edit | goes to |
|---|---|
| E1, E3, E6, E8, E9 | **`-C` DRAFT 3**, the cleanup. Nothing in them is about issuance |
| E2 (§1.5a) | `-C` DRAFT 3, with one sentence changed: *"An extension … states its decisions through those operations"* gains *"and obtains a token only from an issuing operation or from its principal"* |
| E4's reader closure, E5 | `-C` DRAFT 3. E5's §9 correction (`request` records no `minted_under`) stands |
| E4's first bullet, E4a, E7's token half | **replaced** by M1 to M3 here |
| E7's stored-authority half | **moved** to M6 here (F233) |
| E10 | **moved** to M4 here, reworded per R5 |

`-C` DRAFT 3 can fold without waiting for this proposal. **Until `-D` folds, landed §6.2's sanction of extension mints
stands,** and the seats keep the bounds they have.

## §4 Grading

- **DC-12:** the failure is named (§0), with about 30 instances and R-1 found in this round. Every bound is read from
  state the issuing code cannot choose: the presented grant, the carried cause, a principal's lend, the
  policy table and the clock.
- **DC-13:** two operations, one optional field on an operation input, no record. M1b reuses Layer 1 for everything a
  deferred bound needs, which is why it replaces `reserve`.
- **DC-17:** unchanged. Verification is not touched. The literal-name rule is on the operations, not on the matcher.
- **DC-19:** every token is attenuated from a grant someone gave, and every route is the same route.
- **DC-20:** *"an extension never mints with its own machinery"* becomes mechanical for signed authority (it has no
  key, M3) and for stored authority (M6, M7).

## §5 Required checks

| id | check | drives |
|---|---|---|
| **C-D1** | A handler serving a live request mints scope beyond the request's verified capability → `403 scope_exceeds_authority` | M1 bound 2 |
| **C-D2** | Scope inside the live cause but beyond the handler's own grant → `403 scope_exceeds_authority` | M1 bound 1 |
| **C-D3** | A handler whose grant names `system/capability` with operations `*` and not `mint` → `403 capability_denied` | M1, F240 |
| **C-D4** | A principal whose policy entry is narrower than its capability → the entry bounds the mint | M1 bound 3 |
| **C-D5** | `mint` or `mint-own` authored by a remote peer whose grant admits it → `501 unsupported_operation`; whose grant does not → `403`; the same for a peer-root dispatch | M1, F234 |
| **C-D6** | `mint` with `grantee` = this peer → `400 invalid_params` | M1 |
| **C-D7** | `mint` or `mint-own` with no `ttl_ms` → `400 invalid_params`; every issued token carries a finite `expires_at` | M1 lifetime |
| **C-D8** | A grantee with a specific policy entry granting nothing → its mints are refused `403 scope_exceeds_authority` | M1 bound 4 |
| **C-D9** | `mint` on a chain with no live cause → `403 capability_denied`; `mint-own` on a live chain or a re-rooted chain → `403 capability_denied` | M1 split |
| **C-D10** | `sign` on a token, a handler grant or a declared succession → `400 invalid_params`; by a pattern-typed grant → `403 capability_denied` | M5 |
| **C-D11** | `mint` under a live cause carrying `no_delegation`, for another grantee → `403 scope_exceeds_authority`; for the principal → the token carries `no_delegation` | M1 caveats, `-E` |
| **C-D12** | `delegate` with a `grantee`, whose parent is a lend to the host → `200`; the child verifies at this peer and dies when the lend's ancestor is revoked | M1b |
| **C-D13** | `delegate` with a `grantee`, whose parent is a handler grant, the owner capability, or a token this peer granted itself → `403 scope_exceeds_authority` | M1b |
| **C-D14** | A sub-dispatch of `configure` by a handler, beyond the live cause → `403 scope_exceeds_authority`; on the peer's own chain → `403 capability_denied` | M7 |
| **C-D15** | A handler replaces or clears the propagated caller capability, then sub-dispatches to a path the live cause does not cover → refused | M8 |
| **C-D16** | `delegate` without a `grantee`, at a sub-dispatch, whose parent is not the calling handler's grant → `403 scope_exceeds_authority` | M7 |
| **C-D17** | `request` to this peer at a sub-dispatch → `501 unsupported_operation` | M7 |
| **C-D18** | `mint` whose live cause would be a `dispatch_capability` (an advance) → `403 capability_denied` | M1 causes |
| **C-D19** | A handler registered under a capability with `no_delegation`, serving a principal with none, mints for another grantee → `403 scope_exceeds_authority`; and `mint-own` from it → `403 scope_exceeds_authority` | M1 caveats |

Every check except C-D5's remote row is reachable only through a handler that sub-dispatches, so they are
extension-tier cells of the core rule (`GUIDE-CONFORMANCE` §9.0 carve-out), driven through keystone's fixture host
(keystone `-12-d` §5). That is how they are disclosed at the fold.

## §6 What changes for peers, when it folds

- **The core:** `mint` and `mint-own` on `system/capability`, `delegate`'s `grantee`, and `sign` on
  `system/signature`. M7's sub-dispatch rules for `request`, `delegate`, `configure` and `register`. M8's carrier,
  and O-9's re-root once it is ruled.
- **Buildable now, whatever the review finds in M1:** M3's key custody (no handler holds the keypair, and a gate that
  fails on any `.Sign(` of a token outside the closed caller list). M8's carrier and the dispatch-function rule (go:
  the five sites in G-12j-4). `-E`.
- **go's dispatcher delivery mint** (`mintDeliverToken`, `core/protocol/deliver_token.go`) moves into the continuation
  handler: `delegate` of the lend at advance, `mint` at resume (R-2).
- **Extension texts.** Each one that issues declares the operations it calls, literally. **CONTINUATION** §2.1 and
  §3.2 (the continuation entity carries the installer's lend to the host over `deliver_to`; install runs
  `verify_capability_chain` on it at this peer, checks its leaf granter is the installer, compares its scope with
  `deliver_to` in frame, so a lend written peer-relative to the installer is refused at install and not at advance,
  and requires its remaining depth (`-E`) to be at least 1; `dispatch_capability` carries `no_delegation`; a
  continuation installed on the peer's own chain has none), §3.6a (`mint_result_deliver_token` is a `delegate` of that lend; the *Bounded by the installer* paragraph
  becomes this), §3.7 (resume's delivery is a `mint` under the resumer's live cause). SUBSCRIPTION §5.1 and §5.3 (the
  subscriber already supplies `deliver_token`, §1.2, and the serving peer only carries it). INBOX §5. NETWORK §4.1
  (**no token**: the handler's own grant authorizes its own inbox, per M1's `grantee` rule). SDK-OPERATIONS reentry and
  §11.6. APP-CONVENTION-SHARE §6. **SIGNALING:** M4, and the sealed statement becomes an entity signed through `sign`
  (A-12j-6). SDK §11.2B rotation is a `mint-own` by the handler that rotates. DOMAIN-LOCAL-FILES §5.1 is startup
  configuration, the peer's own act. Each extension that signs a non-token statement declares `system/signature`
  `sign` on its concrete type (M5). **Any extension that `configure`s or `register`s on the peer's own chain** moves
  that write to the operator's surface (M7).
- **ROLE and IDENTITY rewrites** use an issuing operation, or lend, if they need tokens at all. An assigner whose
  assignments must end with it makes a lend (F228).

## §7 History

- **2026-11-12, DRAFT 1.** Written on the operator's direction (go `-12-h`) and go `AUDIT-2026-11-12-a` (go `-12-g`).
  Arch's changes to go's framing: the cause is **named**, not taken from the propagated capability (§6.8); the ceiling
  is the calling handler's `serve_bound`; deferred mints take the recorded installer capability.
- **2026-11-12, DRAFT 2.** On keystone's review (F230 to F238) and the operator's ruling that a mint is an ordinary
  operation authorized by grants. **The `cause` parameter is removed** (F230). **The no-cause row is no longer a
  choice** (F231). **The ceiling is the handler's grant, not `serve_bound`** (F232). `ttl_ms` is required (F235).
  Peer-root `mint` is refused (F234). The grantee's specific policy entry is a ceiling and `default` is not (F237). D-3
  is ruled C plus the lent road (F236). D-5 becomes M5 (F238). `-C` E7's stored-authority sentence becomes M6 (F233).
- **2026-11-12, DRAFT 3.** On go and keystone's converged review (go `-12-j`, carrying keystone `-12-d`). **`mint` is
  split** into `mint` and `mint-own` (A-12j-1). **Every issuing operation is named literally** (F240). **The live
  cause is re-checked at the issue** (F241). **The origin table replaces the no-live-cause row**; an advance is
  re-rooted and a resume is live (F243). **Caveats carry**, by `-E`, ruled as its own proposal (F239, G-12j-2).
  **M7** bounds `configure`, `register`, `request` and `delegate` at a sub-dispatch (R-1). **M1b**, a lend to the host
  delegated onward, carries every deferred bound (R-2, R-3), after arch's own `reserve` failed two reviews (R-7, R-8);
  a third review of the lend design (R-9) found two blocking holes, both fixed.
  **M8** states the carrier (O-2). M3's door gets a closed caller list and names the connection handler as §4.4's
  issuer. `mint_own` is spelled `mint-own` (R-6). SIGNALING's sealed statement is ruled an entity (A-12j-6).
