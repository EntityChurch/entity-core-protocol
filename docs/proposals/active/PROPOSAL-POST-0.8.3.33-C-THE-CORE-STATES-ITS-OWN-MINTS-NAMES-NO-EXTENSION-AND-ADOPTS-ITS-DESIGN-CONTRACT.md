# PROPOSAL — post-0.8.3.33 -C: the core states its own mints, names no extension, and adopts its design contract

**Status:** DRAFT 2 — 2026-11-12, **Amendment 1 — 2026-11-21 (§6): what makes an act the peer's own**. For review. 2026-11-13: E4a is withdrawn by `PROPOSAL-POST-0.8.3.33-H-A-PEER-SIGNS-A-ROOT-ONLY-ON-A-ROOT-S-AUTHORITY-AND-WHAT-A-DELEGATE-CAUSES-IS-A-CHAIN` (§5). **2026-11-25: mapped edit by edit against `0.8.3.37`.** E1, E2, E4(b), E5 and E7 depend on `-H`, and E4(b) and E7 conflict with it, so **DRAFT 3 follows `-H` DRAFT 7.** E3, E6, E8, E9 and E10 are independent of `-H`; Amendment 1 is a MUST one reference kernel must change, so §3's *"nothing new to build at a core peer"* no longer holds.
**Tier:** core.
**Requirement:** the core describes the capability kernel and nothing else. It states every mint a peer performs. It
names no extension as part of how authority works. It says, as an extension contract, that an extension states its
decisions through the kernel and never beside it.
**Origin:** the ROLE and IDENTITY mints, and two core proposals written to serve them
(`PROPOSAL-POST-0.8.3.33-A-A-GRANT-MINTED-FOR-A-THIRD-PARTY-IS-PRESENTED-AT-ITS-GRANTER-ENDS-WITH-WHAT-IT-WAS-MINTED-UNDER-AND-IS-DELIVERED-AT-THE-HANDSHAKE`
and `PROPOSAL-POST-0.8.3.33-B-ONE-MINT-MANY-SOURCES-A-PEER-S-GRANTS-ARE-THE-UNION-OF-DECLARED-SOURCES-AND-EVERY-RECORD-NAMES-ITS-WRITER`,
both declined). The 0.8.3.33 text still carries the passages that made extension mints look like part of the core.
**Layer:** core, §0 (new, informative), §1.5a, §3.3, §3.5, §4.4, §5.1, §5.2a, §5.5a, §5.6, §5.10, §6.2, §8 profiles,
§9, §9.0.
**Overturns:** nothing a core peer does. It overturns the core text's sanction of extension mints.
**State:** none. **Removes:** text. **Adds:** two paragraphs naming mints peers already perform (E4a, E10). No type,
field, code or encoding changes.
**Grading** (`PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`): holds every
principle. It restores DC-13 and states DC-20. E4a and E10 add no mechanism: each names an existing mint and binds it
by rules the core already has (§2).

**Term:** named grantee — the peer a `request`-style mint is granted to when it is not the caller (E4a); 0.8.3.33 has no word for it, because `request` and `delegate` grant only to the caller
**Term:** child link — a §5.5 chain link whose parent is a token the signing key holds; the core says *child* and *link*, never the two together
**Term:** dialed counterpart — the peer at the far end of a connection this peer opened (E10); the landed §4.4 speaks only of the connecting peer, from the responder's side

---

## §1 Edits

Each edit names the passage by content, because line numbers move.

### E1 — §0 Design contract (new, informative)

Fold §2 of the design-contract proposal as §0, with DC-1 to DC-20 in their first three columns.

### E2 — §1.5a Identity and Access Management (replace the section body)

> The core provides access management. A peer's identity is its key (§1.5). Authority is a capability chain rooted
> at the peer that honours it (§5.5). The capability handler issues tokens at the handshake and at `renew` from the
> policy table (§4.4, §6.2), mints them at `request`, writes policy entries at `configure`, and revokes by marker
> (§5.1). A holder lends its authority by signing a child link (§5.5–§5.7). The handlers handler grants a handler
> its authority at `register` (§6.8). **An extension that manages access** (bundles of grants, multi-key identities,
> groups) **states its decisions through those operations, and adds only Layer 2 refusals** (§5.10). It does not
> mint, keep its own revocation, or verify authority by its own rules. This section is informative.

The four-extension list, the layering diagram and the paragraphs after them are removed.

*DRAFT 1 opened with "The core is the access-management system" and gave `register` to the capability handler. The
core provides these operations. Whether they suffice for a given access model is that model's rewrite to show, and a
gap found there is a core proposal under DC-20.*

### E3 — §5.1 *Revocation model*

Remove the parenthetical *"(`revoke`, `EXTENSION-ROLE`'s unassign, `EXTENSION-IDENTITY`'s cascade)"*, so the sentence
reads: *"Every operation that revokes writes a marker."*

### E4 — §6.2 *Mints at a caller's request*: the mints are the core's

- *"a handler's grant at `register`, a policy entry at `configure`, a token an extension mints on the caller's
  behalf"* becomes *"a handler's grant at `register`, a policy entry at `configure`"*.
- **Rule 3's readers are closed.** *"whatever reads it — dispatch reading a handler's grant, a mint reading a policy
  entry — checks …"* becomes *"**the two readers of a stored record** — dispatch reading a handler's grant (§6.8), and
  the capability handler reading a policy entry when it mints — check …"*.

  *The failure this prevents:* a rule that holds only if every reader checks it, where the set of readers is open. In
  the core the set is two. It is closed now that an extension writes stored authority only through `configure`,
  `register` and `revoke` (E7).

### E4a — §6.2, after the `request` evaluation contract: a grant for a named grantee (new)

> **A grant for a named grantee.** A peer MAY make `request`'s mint for a grantee other than the caller. The result
> is a root token (`parent: null`) granted to a peer the caller names, so that peer can act at this one, most often
> to deliver into an inbox here. Steps 1 to 4 of the evaluation contract apply unchanged: the caller's presented
> capability and the caller's policy entry are the ceilings, and `expires_at` is step 4's `MIN_DEFINED`. Only the
> grantee differs. The token is presented at this peer and verified here by §5.2, like any capability. Like a token
> `request` mints, it is not stored and carries no `minted_under`, and it is ended by its `expires_at` or by a marker
> on it (§5.1). A mint that grants one delivery SHOULD carry the shortest `expires_at` that delivery allows. When the
> peer makes this mint as its own act, with no caller, it is bounded by what it declares (*the peer's own acts*,
> below).

*Why this is not new authority.* A caller holding capability `P` can already `request` a root for itself, within `P`
and its policy entry, and then sign a child link under that root for the other peer. E4a reaches exactly that
authority, with the same lifetime and one link fewer. Revoking `P` does not end it, unlike a child link under `P`.
Revoking `P` does not end the two-step route's `request` token either, so nothing is lost relative to what the
kernel already permits.

*The failure this prevents:* four extensions each specify their own delivery-credential mint (§3). The landed text
sanctioned those mints through *"a token an extension mints on the caller's behalf"* and rules 1 to 3. Rule 3 is
incoherent for them: it makes a mint stored authority that is never presented, and a delivery credential exists to
be presented.

### E5 — the same sentence at its restatements

- **§5.5a surface 4:** *"`request`, `configure`, `register`, and every extension mint on a caller's behalf"* becomes
  *"`request` (including for a named grantee), `configure` and `register`"*.
- **§5.2a, the request-time row:** *"(`request`, `register`, `configure`, an extension mint)"* becomes
  *"(`request`, `register`, `configure`)"*.
- **§9, the *Mints at a caller's request* row:** *"`request`, `register`, `configure` and every extension mint bounded
  by the caller's presented capability in scope, time and revocation, the last recorded as `minted_under`"* becomes
  *"`register` and `configure` bounded by the caller's presented capability in scope, time and revocation, the last
  recorded as `minted_under`; `request`, including for a named grantee, bounded in scope and time (§6.2 steps 3 and
  4)"*. **The landed row says `request` records `minted_under`. It does not:** `request` mints a root token, and
  §6.2, the normative home, records nothing for it.

### E6 — §5.6 MIN_DEFINED and the nil-vs-finite rule

- **Remove** the sentence beginning *"Implementations that wrap a synthetic capability around a grant-list … per
  `EXTENSION-ROLE.md` §4.3 step 5"*, together with its construction.
- **Rule 1:** remove *"An extension supplying a term to this construction MUST state which shape its term has;
  `role.ttl` is a duration and is converted the same way."*
- **Rule 3:** remove *"An extension whose own construction feeds this minimum (e.g. `EXTENSION-ROLE.md` §5.3's
  `role.ttl`) MUST drop rather than saturate for the same reason."*

The construction's inputs are the core's own: parent, caller capability, the policy entry's `ttl_ms`, and the
request's `ttl_ms`.

### E7 — §5.10 *Extension contract*: issuance as well as verification

Replace the paragraph with:

> **Extension contract (normative).** Extensions MAY install Layer 2 post-gates over Layer 1 verdicts. A post-gate
> refuses and never grants. Extensions MUST NOT introduce a hook into Layer 1 that, on a cross-peer-relevant chain, can
> yield a different verdict than the bare Layer 1 algorithm would. **Extensions MUST NOT create or sign a
> `system/capability/token` except as one of the core's mints:** the handshake and `renew` issuance (§4.4, including
> to a dialed counterpart), `request` (including for a named grantee, §6.2), `delegate`, a multi-sig root (§5.5), or
> a child link signed by a key that holds its parent (§5.5–§5.7). **Extensions MUST NOT write stored authority** (a
> policy entry, a handler grant, a revocation marker) **except through `configure`, `register` or `revoke`, under the
> caller's presented capability.** A raw `system/tree` write to the capability namespace remains the operator's
> administration road (§6.2 *Writing policy entries*). It is not an extension's.

In *Rationale*, remove *"The v3.8 / v3.9 history in `EXTENSION-IDENTITY.md §12.3` is the worked failure case."* In the
revocation-propagation bound, remove the parenthetical *"(the "sync-latency-bounded" convention canonicalized across
`EXTENSION-IDENTITY.md` §9.5 / GROUP / REGISTRY)"*.

*The failure this prevents:* an extension rebuilds part of the kernel privately (issue, index, deliver, re-issue,
revoke), and the trust anyone has in the core says nothing about it. Two extensions did this, and each copy grew its
own defects. *DRAFT 1 listed "a `system/tree` write the caller's capability covers" as an extension route.* An entry
written that way carries no `minted_under` and no rule-2 `expires_at`, so it outlives its writer's revocation, and
that reopened what E4 closes.

### E8 — §6.2 *Writing policy entries* and *revoke*

- Remove *"— same pattern as `system/role:assign` vs raw `tree:put` on role's namespace per EXTENSION-ROLE.md §1.3"*.
- *"The handler does NOT cross-dispatch to `system/role` or any other handler. Role-derived caps are revoked by their
  markers; the underlying role assignment entity … is unaffected"* becomes *"The handler does NOT cross-dispatch to
  any other handler."*
- In the verb list, remove the `system/role:unassign` and `system/role:exclude` items.

### E9 — remaining mentions

- **§3.3 *Authorization-path code discipline*:** *"(an extension's own live in its home, e.g. EXTENSION-ROLE.md
  §5.5)"* becomes *"(an extension's own live in its home)"*.
- **§3.5 *Convention, not requirement — except for chain-participating capabilities*:**
  - *"This binds the extension that *locally mints* such a cap (rather than receiving it): it MUST bind … (it MAY
    *additionally* bind at an extension-private path for its own bookkeeping)"* becomes *"This binds the peer that
    mints such a cap (rather than receiving it): it MUST bind the signature at the invariant pointer path."*
  - Remove *"Surfaced by EXTENSION-ROLE role-derived caps … untransportable."*
  - *"`capability_path_for` (§5.1) resolves an extension/application-issued cap's path via an observational reverse
    index … the verifier need not know ROLE's path scheme because it recorded where it bound things"* becomes
    *"`capability_path_for` (§5.1) resolves a cap bound at a tree path via an observational reverse index … the
    verifier need not know any path scheme because it recorded where it bound things"*. The index still has
    producers: every token bound at a tree path. A handler grant at `register` is the core's own.
- **§5.5a, operator-facing consequence:** in the helper list, remove *"role-derived token helpers"*.
- **§8 profiles, `core`:** remove *"no EXTENSION-ROLE delegation cascades;"*.
- **§9.0 *Oracle-side contract*, the `security` and `authz` carve-out:** *"any check that routes through an
  extension-specific handler (`system/subscription`, `system/role`) or expects an extension-specific code (ROLE §5.5
  `capability_revoked`/401)"* becomes *"any check that routes through a handler outside the core handler set, or
  expects a code the core does not define"*. **Restated, not removed.** It is why a core peer's extension-routed
  checks are skipped rather than scored. Keyed by subject, it selects the same checks.

*DRAFT 1 placed the invariant-pointer passage in §3.6. It is in §3.5.*

### E10 — §4.4, after *Policy-table consultation at authenticate-response*: issuance to a dialed counterpart (new)

> **Issuance to a dialed counterpart.** A peer MAY issue the same grant to the counterpart of a connection it
> dialed, once the authenticate-response has authenticated it: the SHOULD floor ∪ the counterpart's matched policy
> entry, under the same lifetime rule (*a handshake mint's lifetime is its policy entry's*). This is this section's
> issuance, run by the dialer. It is not a mint at a caller's request. It is delivered over the open connection,
> after the handshake.

*The failure this prevents:* a symmetric-establishment extension mints its own copy of the handshake grant. That copy
was measured diverging from the inbound grant (the flat floor instead of the assembled set). Naming it as §4.4's
issuance gives both directions one assembly.

### Not in this proposal

- **§5.8's chain-construction registry row** for `EXTENSION-ROLE` §5.6 `:delegate`. The registry describes extension
  sites as they are, and that row leaves when ROLE's rewrite removes `:delegate`.
- **The `minted_under` field and rule 3 itself.** They are the core's own: they bound `configure` and `register`
  (DC-6). E4 only closes the set of their readers.
- **A wire `grantee` field on `request`.** E4a is a mint the peer makes, at a local extension's call or at a remote
  caller's request that an extension handles. It adds no operation input. A third-party `grantee` on the operation
  stays deferred, together with cross-peer `delegate`.

## §2 Why this is the cleanup and not a redesign

Every mechanism ROLE and IDENTITY built for themselves has a core counterpart: issuance from the policy table,
attenuated mints at a caller's request, the holder-signed chain, marker revocation, and handler grants. The text that
suggested an extension needed its own is the text this proposal removes. **This proposal does not claim the core
suffices for every access model.** Five questions are open for ROLE's rewrite (O-1 to O-5 in arch's kernel review).
The sharpest is that one policy entry records one writer (O-5). A gap found there is proved in its own core
proposal.

E4a and E10 are not new mechanism. Each names a mint that 0.8.3.33 sanctioned only through the sentence E4
removes, and each binds it by the rules the core already applies to the mint it copies: `request`'s steps for E4a,
and §4.4's assembly for E10.

## §3 What changes for peers

**For a core peer: nothing.** Every edit does one of three things: it removes text about extensions, it closes a
reader set that a core peer already meets, or it names a mint that a core peer is not required to perform.

**For the extension tier,** every mint in an extension text maps to a mint E7 names or is a rewrite target (C-3):

| mint E7 names | extension sites, by section content |
|---|---|
| **§4.4 issuance**, including to a dialed counterpart (E10) | `EXTENSION-NETWORK` §6.6 *Session State Entity* (the handshake cap, re-minted when grants change); `EXTENSION-SIGNALING` §6.5 trigger (b) *the reciprocal grant* |
| **`request` for a named grantee, at a caller's request** (E4a) | `EXTENSION-CONTINUATION` §3.6a `mint_result_deliver_token` |
| **a root for a named grantee, as the peer's own act** (E4a, *the peer's own acts*) | `EXTENSION-SUBSCRIPTION` §5.1 *Creation* step 2, §5.3 *Renewal*, §6.2's pre-issued form; `EXTENSION-INBOX` §1.1 step 2 and §5 *Token Scoping*; `EXTENSION-NETWORK` §4.1 `create_deliver_token(…/on-disconnect)`; `SDK-OPERATIONS` reentry carriage and `GUIDE-CONFORMANCE` §7a (the caller's root for the handler peer); `SDK-OPERATIONS` §11.2B rotation re-issuance and §11.6 Q5; `APP-CONVENTION-SHARE` §6 *one token per member*; the deliver-token consumers in `DOMAIN-LOCAL-FILES` §5.1, `EXTENSION-CLOCK` §3.4, `EXTENSION-RELAY` §6.2 |
| **a child link signed by the holder** (§5.5–§5.7) | `EXTENSION-CONTINUATION` §4.2 *system-created continuations* and *cross-peer* items (ii)–(iii); `EXTENSION-SUBSCRIPTION` §6.2's delegated form |
| **a multi-sig root** (§5.5) | `GUIDE-MULTISIG` §4; `EXTENSION-GROUP` §7.1 *Cap issuance* |
| **`register`**, the peer's own act | `SDK-OPERATIONS` §1 *Self-grants* |
| **none: rewrite targets** (DC-20 broken) | `EXTENSION-ROLE` §4.3–§4.5 (own mint, own expiry term, own path), §5.5 re-derive, §5.6 `:delegate` on the role-derived path, §4.4 / §6.1 / §6.5 markers written directly; `EXTENSION-IDENTITY` §6.0a / §6.0e (controller cap, own index), §6.3 `maybe_issue_local_*`, §6.4 markers written directly |

Census at arch `dev` @ `efbe63a`. **Regions:** `specs/` (top level, `extensions/`, `sdk/`, `applications/`,
`bridge-extensions/`) and `guides/`, searched by subject (mint, issue, sign, `deliver_token`, reciprocal,
self-rooted, `parent: null`, `granter:`, the four `system/capability/` paths, attenuate, reentry). No extension
writes `system/capability/policy/*` by raw `tree:put`. **Not searched:** `docs/`, the pre-split archive, the paper
corpus.

**Seven sites need wording once this folds, and none of them changes a peer.** Each names the mint it is.
`EXTENSION-NETWORK`'s `create_deliver_token` is defined nowhere in the corpus. The same is true of the
"create deliver token" step in `EXTENSION-SUBSCRIPTION` and `EXTENSION-INBOX`, of `EXTENSION-GROUP` §7.1, of
`APP-CONVENTION-SHARE` §6, and of the two `SDK-OPERATIONS` helpers. The extension corpus does that work after the
fold, under its own versions.

**One reading to report.** E4a applies `request`'s step 3 in full, so **the caller's policy entry is a ceiling on a
mint for a named grantee**, not only the caller's presented capability. A seat whose delivery-credential mint reads only
the presented capability admits a mint wider than `request` would. That is the one place E4a could change what an
extension host does. Seats that host CONTINUATION, NETWORK or SUBSCRIPTION report whether their mint applies the
ceiling.

## §4 Required checks

| id | setup | must observe |
|---|---|---|
| **C-1** | a sweep of the core text, after the fold, for `EXTENSION-ROLE`, `EXTENSION-IDENTITY`, `EXTENSION-QUORUM`, `EXTENSION-ATTESTATION`, `role`, `extension mint`, `on the caller's behalf` and `system/role` | only §5.8's registry row, until ROLE's rewrite |
| **C-2** | the existing mint-at-a-caller's-request cells | unchanged verdicts |
| **C-3** | a sweep of the extension corpus (`specs/`, `guides/`) for every token mint and every stored-authority write | each maps to a mint named in E7, or is listed in §3 as a rewrite target |
| **C-4** | a mint for a named grantee where the caller's presented capability covers the ask and the caller's policy entry does not | `403 scope_exceeds_authority` |
| **C-5** | a mint for a named grantee, presented at its minting peer by its grantee; then a marker on it | verifies; then `403 capability_revoked` |

## §5 History

- **DRAFT 2 (2026-11-12).** Revised from keystone's review (F224–F228) and go's review (the delivery-token census).
  - **Added E4a and E10.** DRAFT 1's E7 forbade delivery mints that no core operation could replace, and the landed
    rule 3 was incoherent for them.
  - **E7** is narrowed to the core's mints, and the raw-tree-write route is removed (F226).
  - **E2** says what the core provides, not that it suffices (F228), and gives `register` to the handlers handler
    (F227).
  - **E9** adds §3.3 and §9.0, with §9.0 restated by subject rather than removed (F224). It also gives §3.5's MUST
    to the minting peer (F225).
  - **E5** corrects the §9 row's claim that `request` records `minted_under`.
  - **C-3, C-4 and C-5** are added.
- **DRAFT 1 (2026-11-12).** E1 to E9.

## §6 Amendment 1 (2026-11-21): what makes an act the peer's own

From two reference kernels, which read §6.3's *"`presented = request.caller_capability ; null for the peer's own
acts`"* two ways. **One reads every null capability as the peer's own act. The other refuses an operation that serves
no principal.** At the wire the difference is invisible: §5.2 step 3 refuses an absent capability before any handler
runs. **In-process it is the difference between fail-open and fail-closed**, for any road that loses its principal: a
timer, a notification, a continuation, or a recovery acting for a caller.

**The rule `[MUST]`:**

> **An act is the peer's own only when the peer itself started it** — at startup, from local configuration, for a
> handler it registers itself, or to complete an act of its own. **That origin is a property the dispatch carries,
> never one inferred from a capability being absent.** A dispatch that serves no principal and is not the peer's own
> act has no authority: row 1 with a null authority, which §6.3 already answers *"DENY — an absent authority has no
> grants."* **A request that presents any capability value is at a caller's request.** One that does not decode or
> verify is `403 capability_denied`, and it is never read as absent.

§6.3's pseudocode comment becomes *"null only when the dispatch is the peer's own act; a null on any other dispatch
is DENY."* **The security property is that there is no ambient authority:** a missing principal never becomes the
owner.

