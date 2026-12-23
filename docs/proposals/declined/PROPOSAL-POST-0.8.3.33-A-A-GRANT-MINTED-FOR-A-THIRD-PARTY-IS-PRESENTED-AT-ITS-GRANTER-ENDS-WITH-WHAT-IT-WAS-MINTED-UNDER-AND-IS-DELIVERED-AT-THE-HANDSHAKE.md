# PROPOSAL — a grant minted for a third party is presented at its granter, ends with what it was minted under, and is delivered at the handshake

**Status:** DRAFT 2 — 2026-11-12. **WITHDRAWN 2026-11-12.** Replaced by `PROPOSAL-POST-0.8.3.33-B-ONE-MINT-MANY-SOURCES-A-PEER-S-GRANTS-ARE-THE-UNION-OF-DECLARED-SOURCES-AND-EVERY-RECORD-NAMES-ITS-WRITER`: with one mint there is no third-party mint to walk and nothing extra to deliver. Do not build. Nothing folds until two implementations have built it
and the conformance anchor has read it (§6). DRAFT 2 carries the first review and the first five-substrate build (§7):
the record a mint is judged by is retained past the mint's revocation, the walk is written into step 3 with one depth
measure, rule 3's readers follow it, and the required checks are restated so that each one discriminates.
**Tier:** core, with one extension half (`EXTENSION-ROLE`, in its own proposal)
**Target:** `ENTITY-CORE-PROTOCOL` §3.6 (`system/capability/token`'s `minted_under` comment; `system/capability/grant`) ·
§4.2 (what the authenticate exchange delivers) · §4.4 (the authenticate response) · §5.2 step 3 and step 4, and the
request-time refusal table · §5.2's order `[MUST]` paragraph (the chain step's list) · §4.10 (b) (what the walk
counts) · §5.10 (Layer-1 inputs) · §6.2 *Mints at a caller's request*, rule 3, its reader sentence included · the
conformance checklist row for mints at a caller's request.
**Byte format:** one optional field, `held`, on `system/capability/grant` (§2). No other type, field or code is added.
A peer that does not know `held` ignores it (open types) and interoperates. **Responses change:** a presented token
that carries `minted_under` and whose granter is the verifying peer goes from **403 `capability_denied`** to judged,
and is **403 `capability_revoked`**, **`capability_expired`** or **`capability_not_yet_valid`** when a link of what it
was minted under is. A handler's grant or policy entry minted under a third-party mint stops granting when what that mint
was minted under ends.
**Term:** third-party mint — a grant a peer mints at a caller's request whose grantee is not the minting peer
**Term:** stored authority — a grant a peer mints at a caller's request whose grantee is the minting peer itself (a handler's grant, a policy entry); the only kind rule 3 contemplated
**Term:** held grants — the third-party mints a peer holds for one grantee that are unexpired and unrevoked; the set `held` lists
**Term:** retained record — the capability a caller presented to a mint, and the chain it was presented with, kept by the minting peer to judge what was minted under it
**Term:** walk — the links a presented chain reaches through `minted_under`, followed through every retained record in turn
**Rests on:** §5.1 (markers are the only revocation authority, read at every link) · §5.5 *Root trust* (a root is
granted by the verifying peer) · §6.2 *Mints at a caller's request*, rules 1–3 · §4.4 and `connect:renew` (the
session's own operations, which need no capability) · §4.10 (declared, finite bounds) · §5.10 (Layer 1 is a function of
enumerated inputs).
**Provenance:** an implementation review of `EXTENSION-ROLE` at `entity-core-go`
(`docs/reviews/2026-11-11-f-role-s-own-defects-verified-and-three-live-at-go`, finding N4 and parts (b), (c)),
re-verified against the go, rust and py trees by arch. The review routed N4 to the core. Arch found that the review's
fixes for (b) and (c) rest on the same core gap, and this draft is that gap.

---

## §0 The gap, in one paragraph

Rule 3 of *Mints at a caller's request* was written for **stored authority**: a handler's grant at `register` and a
policy entry at `configure`, whose grantee is the minting peer itself. It says such a mint records `minted_under`,
that revoking the caller's token revokes it, and that a presented chain any link of which carries `minted_under` is
refused, because stored authority is never presented. Rule 3 also covers *"a token an extension mints on the caller's
behalf"*, and the extension mint that exists is **for someone else**. `EXTENSION-ROLE`'s `assign` mints a capability
for the assignee, at the assigner's request, and the assignee presents it. Such a mint cannot satisfy rule 3 as
written. If it records `minted_under`, its grantee cannot use it. If it does not, revoking the assigner's capability
leaves everything the assigner caused standing. All three implementations take the second branch, so the assigner's
revocation reaches nothing. The same gap leaves the grantee with **no way to receive the capability**. A capability
named only by hash is not presented (§6.5), and every route to the bytes needs a capability, except
the session's own `authenticate` and `renew`, which carry one policy grant.

## §1 Item 1 — a third-party mint is presented at its granter, and ends with what it was minted under

**Replace rule 3's last sentence** (*"What this rule creates is the minting peer's stored authority, never a bearer
credential: …"*) with:

> **What it creates is one of two things, by its grantee.** **Stored authority** has the minting peer as its grantee.
> It is never presented, and a presented chain one of whose links is stored authority is refused **403
> `capability_denied`** (§5.2 step 3). **A third-party mint** has another grantee, and that grantee presents it. It is
> accepted only where its granter is the verifying peer, because nowhere else can its `minted_under` be judged. At that
> peer its `minted_under` is checked on every use **as a link of its own**: the capability it names MUST be a retained
> record of the verifying peer, and the chain of that record joins the presented chain in the walk (§5.2 step 3), whose
> every link is judged for validity (§5.5) and revocation (§5.1), and through any `minted_under` it carries in turn.
> **Revoking the caller's token therefore revokes every third-party mint made under it, wherever that mint has travelled
> since.**

**Rule 3's reader sentence** (*"whatever reads it — dispatch reading a handler's grant, a mint reading a policy entry —
checks that link's validity and revocation"*) **gains:** *"…and judges that capability's chain as the walk of §5.2
step 3 does, so a `minted_under` it carries is followed in turn."* Without it, a handler registered under a third-party
mint keeps running after what that mint was minted under is revoked, while the mint itself is refused on every
presentation. The reader's own refusal is unchanged (§6.8 item 1, **403 `permission_denied`**).

**And add, under rule 3:** *The minting peer retains the presented capability, and the chain it was presented with,
for as long as anything minted under it can still be presented or read: until every grant minted under it is past its
own `expires_at + S`, **whether or not that grant is revoked**, and indefinitely while one has no `expires_at`. A grant
whose `minted_under` the peer does not retain grants nothing.* Retention is keyed on what can still arrive, never on
what is still live. A revoked mint is still presented, and its code is decided by the record (**403
`capability_revoked`**); a peer that had discarded it would answer **403 `capability_denied`** to the same bytes. The
record is the one the mint wrote; retaining it adds no write. A deployment that wants a bounded store bounds its mints
with `expires_at`.

**§5.2 step 3**: the pseudocode loop that refuses any link carrying `minted_under` becomes the walk. It is part of the
chain step: every refusal it makes is emitted at the chain step's place in §5.2's order, before resource admission.

```
  ; The walk (§6.2 rule 3): the presented chain, and through every
  ; minted_under it reaches, the chain of that retained record, each once.
  ; Every link reached is judged by the same three clauses.
  walk = []
  pending = [chain(capability, verify_ctx)]
  seen = {}
  while pending is not empty:
    for link in pending.pop():
      if len(walk) + 1 > max_chain_depth:
        return AUTHZ_DENY(chain_depth_exceeded)  ; 400, §4.10 (b)
      walk.append(link)
      if link.data.minted_under is present:
        if hash_equals(link.data.grantee, local_peer_identity_hash):
          return AUTHZ_DENY                      ; stored authority is never presented — 403 capability_denied
        if not hash_equals(link.data.granter, local_peer_identity_hash):
          return AUTHZ_DENY                      ; a third-party mint is judged only at its granter — 403 capability_denied
        if link.data.minted_under not in seen:
          record = retained_record(link.data.minted_under)
          if record is null:
            return AUTHZ_DENY                    ; not retained — 403 capability_denied
          seen.add(link.data.minted_under)
          pending.push(record.chain)
  if not verify_capability_chain(capability, included, local_peer_id):
    return AUTHZ_DENY
```

**What the walk counts (§4.10 (b)).** The number of links reached, each counted once: the presented chain plus the chain
of every retained record, a record reached twice counted once. The bound is on cost, not termination: a mint's hash commits to
`minted_under`, so the chain of a record cannot contain the mint, and the walk ends on content addressing alone. A retained
record's signatures are not verified again: it was verified when it was presented, and it is addressed by its hash.

**Step 4** runs its two passes over the walk, not over `chain(capability)`: first validity, at one evaluation timestamp
`t`, of every link reached (**`capability_not_yet_valid`**, **`capability_expired`**), then revocation of every link
reached (**`capability_revoked`**). The walked links join the one validity pass and the one revocation pass; no
retained record is judged in a pass of its own. So a presented link that is revoked and a walked link that is expired
draw **`capability_expired`**.

**The granter clause reads bytes before the signature step.** That is sound because a link whose `granter` is forged
fails `verify_capability_chain` with the same code, **403 `capability_denied`**. Every refusal the walk makes before the
signature step MUST share that code, or the walk's code would be decided by unverified bytes.

**The request-time refusal row** changes to match: *"A link the walk reaches carries `minted_under` and is stored
authority, or is a third-party mint whose granter is not this peer, or names a record this peer does not retain →
403 `capability_denied`."* **§5.2's order `[MUST]` paragraph** names at the chain step, in place of *"a presented link
carrying `minted_under`"*: *"a link the walk reaches that is stored authority, a third-party mint judged away from its
granter, or a `minted_under` not retained"*, and adds the walk to the chain-depth refusal.

**§5.10:** add the minting peer's retained records to the enumerated Layer-1 inputs.
Determinism is not at stake, because only one peer can judge such a link: its granter.

**Why it is safe (the whole argument).** Against the current text this item **admits** one class it refuses today: a
presented chain containing a third-party mint, at that mint's granter. The claim that makes it safe is this. **Every
chain the item newly admits contains a link the verifying peer signed itself, and would have been acceptable had that
link carried no `minted_under` at all;** on top of that, the walk adds refusals and no acceptances. Only the verifying
peer can sign as the verifying peer, so no other party can create a chain this item makes acceptable. The granter need
not be the chain's root: in `[R: O→O; T: O→B, minted_under]` it is not, and the argument needs only that the granter's
signature is verified, which `verify_capability_chain` does. The 0.8.3.27 refusal stays in force for the case it was
written for: stored authority still cannot be presented, by anyone, at any position in a chain.

## §2 Item 2 — the handshake and `renew` deliver the grantee's held grants

`system/capability/grant` gains one field:

```
system/capability/grant := {
  fields: {
    token: {type_ref: "system/hash"}
    held:  {array_of: {type_ref: "system/hash"}, optional: true}
           ; The held grants for the authenticated identity: every third-party
           ; mint this peer holds whose grantee it is, unexpired and unrevoked
           ; (minted_under included), at the moment of the response. Each named
           ; token, its granter's identity and its signature are in `included`.
  }
}
```

**§4.2's sentence** *"The authenticate exchange delivers the granter's current grant for that identity under its
current policy"* gains: *"…and its held grants for that identity (§4.4). `connect:renew` delivers the same on a live
session."* **§4.4:** a peer that holds third-party mints **MUST** be able to enumerate them by grantee. It **MUST**
list them in `held` on every `authenticate` response and every `renew`, and never list a revoked or expired one.
`held` is bounded by a declared maximum (§4.10). Past it, the peer lists the most recently minted, and a grantee that
needs the rest uses the minting extension's own read surface. **An empty `held` is written as absent**, as everywhere.

**Why the handshake, and not a read.** The grantee needs the token's bytes, and every read needs a covering
capability. On a first `assign` the assignee holds none. On a re-derive whose old token is revoked as the new one is
issued, the one it holds stops covering the read at exactly the moment the read is needed. `authenticate` and `renew`
are the only operations a peer serves without a capability (§4.2), they already deliver *"the granter's current
grant for that identity"*, and `renew` exists so that a live session can re-ask. A grantee that is refused **403
`capability_revoked`** under a held grant calls `renew` and receives the current set.

## §3 What does not change

The wire core and every code stay as they are. Stored authority is still never presented, and `parent` keeps §5.5's
meaning only, so `minted_under` is still not a chain link for linkage. The handshake's own grant is unchanged: `token`
is still the policy grant, and a held grant is never merged into it, because merging would put a third-party mint's
revocation behind the policy token's. `request` mints are not stored, so they are never held.

## §4 Impact on implementations

- **Every implementation:** §5.2 step 3's walk and step 4's passes over it (§1); the retention rule, keyed on
  expiry and never on revocation; rule 3's readers following the walk; `held` on `authenticate` and `renew`, with an
  index of what it minted for a third party, by grantee (§2). An implementation that already keeps the presented capability and its
  chain beside each mint, and collects nothing on revocation, already meets the retention rule.
- **`EXTENSION-ROLE` implementations:** record `minted_under` on every role-derived token and every delegation. That
  is what rule 3 already requires, and none of the three does it. This work is in the ROLE proposal,
  `PROPOSAL-ROLE-CAPABILITIES-ARE-DELIVERED-AT-THE-HANDSHAKE-A-DELEGATION-IS-MINTED-AT-THE-HOST-AND-BOTH-END-WITH-WHAT-THEY-WERE-MINTED-UNDER`
  (arch `docs/proposals/active/extensions/`).

## §5 Required checks — what an implementation must discriminate

Stated as properties. The fixtures, bytes and harness are the implementations' and the anchor's.

| id | setup | must observe |
|---|---|---|
| **K-1** | peer O mints third-party grant T for B under A's presented capability C_A; B presents T at O | accepted |
| **K-2** | as K-1; O writes a marker for C_A | T refused **403 `capability_revoked`** |
| **K-3** | as K-1; C_A is a delegation whose parent link is revoked at O | T refused **403 `capability_revoked`** |
| **K-4** | D minted at O for C under T (K-1's), T's `minted_under` = C_A; marker on C_A | D refused **403 `capability_revoked`** (the walk's second record) |
| **K-5** | a chain rooted at P whose interior link is a third-party mint granted by O, at a P that also retains that link's `minted_under` | refused **403 `capability_denied`** by the granter clause alone. Only that clause refuses it; it may be in-process where no rig lets O sign under P's root |
| **K-6** | stored authority as an **ancestor**: `[H: O→O, minted_under; L: O→X]`, presented by X | refused **403 `capability_denied`** by the stored-authority clause alone. In-process where the implementation offers no road for O to sign a child of its own handler grant |
| **K-7** | O does not retain C_A (constructed: a conforming peer always retains it while T can be presented) | T refused **403 `capability_denied`** — a defensive row, in-process |
| **K-8** | B authenticates to O, then `renew`s after T is revoked | `held` lists T, then does not; `included` carries T, its granter and its signature. Run twice: T ended by its own marker, and by C_A's |
| **K-8b** | O holds T for B and U for C | B's `held` lists T and not U |
| **K-9** | a peer that does not implement `held` authenticates to one that does | the session establishes; the field is ignored |
| **K-10** | the links the walk reaches, each counted once, exceed §4.10(b) | **400 `chain_depth_exceeded`** |
| **K-11** | a presented link revoked, and a walked link expired | **403 `capability_expired`** (the joined passes) |
| **K-12** | a presented chain of two links, each minted under a retained chain of four, against a bound of 8 | **400 `chain_depth_exceeded`** (10 links reached, longest path 6) |
| **K-13** | T revoked through C_A; T presented after the peer's next store sweep | **403 `capability_revoked`** (the record outlives the revocation) |
| **K-14** | B registers a handler at O under T; O writes a marker for C_A; the handler is invoked | the handler's grant grants nothing (**403 `permission_denied`**) |
| **K-15** | an inadmissible resource path, and a walked `minted_under` not retained | **403 `capability_denied`** (the walk is at the chain step, before resource admission) |

## §6 Open questions

- **Q1 — the bound on `held`.** *Resolved in DRAFT 2: one declared maximum.* Only one extension mints anything for a
  third party, and a bound per extension would add a second number to §4.10's declared set with nothing to bound.
- **Q2 — the order inside the walk.** *Resolved in DRAFT 2* (§1): the walk is part of the chain step, and step 4's two
  passes run over every link it reaches.
- **Q3 — which extension mints carry `minted_under`, and the operational price.** This item is
  needed by any grant a peer mints for a third party at a caller's request. Delegation is the clear case: a grant the
  host mints for C at B's request, under B's token, must end when B's token does. Whether every mint an extension makes
  for a third party is in that class, an assignment that a context's administrator writes included, is the extension
  half's question. The extension proposal carries it, and the answer changes nothing in this item.

## §7 What review and the first build changed (DRAFT 1 → DRAFT 2)

One conformance review read DRAFT 1, and five substrates were built from it. None of the findings reverses the draft.

- **The record a revoked mint is judged by could lawfully disappear.** Retention was keyed on *held*, which excludes a
  revoked mint, so one bad presentation drew `capability_revoked` from a peer that kept the record and
  `capability_denied` from one that did not. Retention is now keyed on expiry, and *retained* names the record, leaving
  *held* to the delivered set.
- **The walk had no place in the order, and two judgments fit it.** Beyond the first hop the walk was prose. It is now
  pseudocode at the chain step. The walked links join step 4's two passes rather than each being judged in turn, and
  K-11 discriminates the two. Every link reached gets the same three clauses, so the clauses no longer differ between
  the first hop and the rest.
- **The depth bound had no measure.** It counts the links reached, each once (K-12).
- **Rule 3's readers stopped one hop short.** A handler registered under a third-party mint ran on after that mint's
  record was revoked. The reader sentence now follows the walk (K-14).
- **Three required checks did not discriminate, and one left out a property.** K-5 and K-6 were refused by checks that
  run first. They are restated so that only the new clause refuses each. K-7 is marked defensive. K-8b covers whose
  grants are listed.
- **The safety argument was stated against the wrong baseline.** It is restated against the current text, which this
  item widens by exactly one class.
- **Q1 and Q2 are resolved**; Q3 is narrowed to the extension half's question.
