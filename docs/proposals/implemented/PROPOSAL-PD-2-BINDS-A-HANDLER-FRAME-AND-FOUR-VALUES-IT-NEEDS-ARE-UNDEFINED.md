# PROPOSAL — PD-2 binds a handler frame, four values it needs are undefined, and the resource-requirement rule contradicts itself in six places

**Status:** **FOLDED 2026-09-10 as `ENTITY-CORE-PROTOCOL` `0.8.2.18`** (`a528d2e`). Seven deltas, all landed.

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` — §1.4's PD-2 enforcement point and presented-authority
arm, §3.3's 400 row, the `register`/`unregister` resource paragraph, and §6.5's envelope-signature
ingestion.

**Provenance.** All three ground-up implementations landed `0.8.2.12`–`0.8.2.17` on 2026-09-09 and drove
it three-way. Every delta below is a question they raised from having built the thing, not a question
this repo derived: `entity-core-go` spec-issues `2026-09-09-a`/`-b`/`-c` and report `2026-09-09-e`;
`entity-core-rust` report `2026-09-09-d`; `entity-core-py` `ROUTING-2026-09-09-to-arch-and-go-…` with
`SA-PY-42`, `SA-PY-43`, `SA-PY-44`. Two of the seven (**D4**, **D7**) were raised by a seat and dropped
by the consolidation that reached us; one (**D6**) is this repo's own defect, landed at `0.8.2.17` and
found by `entity-core-rust` the next day.

**What is NOT here.** No test vectors, fixtures or harnesses — those are a byproduct of implementations
running against each other (`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 4), and all three seats already have
the two-armed check. The conformance-scaffold questions this arc also raised
(`system/validate/dispatch-outbound`'s result shape and its reentry-triple optionality) are **not
core** — they belong to `GUIDE-CONFORMANCE` §7a and file separately.

---

## 1. The state this proposal starts from

`0.8.2.17` landed PD-2 — `check_permission` before a locally-originated sub-dispatch leaves the peer,
two arms, ambient and presented. It is **built and converged at three seats**, driven rather than
reported: the re-based `handlers` register oracle at `60 · 0F · 0S` on both cross-pairs, and the
`origination` PD-2 arms at `4 · 0F · 0S` on all three.

**So this is not a rescue.** The rule is right and it works. What the three implementations found is
that it **names four values it does not define**, **scopes itself with a term whose edge two seats read
differently**, and sits beside two older sentences that `0.8.2.14` invalidated and nobody swept.

Where a delta below records that seats "converged," that is **convergent independent choice, not
evidence the choice is correct** — it is the argument for pinning the value, because three seats
guessing alike is a coincidence the next implementation does not inherit.

---

## 2. D1 — §1.4's `granter` clause means the chain ROOT, and as written it forbids attenuation

**The sentence.** *"The capability's `granter` resolves to the **target peer's** identity (§3.6)."*

**Read at the leaf — which is what the sentence suggests and what a careful implementer reaches
first — that clause refuses exactly the credential that spends least.** The ordinary and *safer*
shape is: the target grants a broad capability, the holder re-attenuates it to one operation on one
subtree, and spends the attenuated leaf. That leaf's granter is the **holder**, not the target. A leaf
reading accepts only the unattenuated grant and refuses every narrowing of it — backwards from every
other attenuation rule in this specification.

**It is not hypothetical, and the cost is measured.** `entity-core-py` shipped the leaf reading:
`convergence.rexec_delivered` FAILed immediately against a 4359-green tree, and ~20 further
`convergence` checks declare it a prerequisite and skipped behind it — pass-1 total `1637 → 1617`. A
control run with the check disabled and nothing else changed restored `PASS` and `convergence 30/30`.
`entity-core-rust` hit the same edge on their standing `follow(Continuation)` leg.

**This is `EXTENSION-CONTINUATION` §4.2 case 3's ordinary shape**, so the leaf reading refuses every
cross-peer continuation advance in the cohort.

**The root reading is the safe one, not a concession.** §5.5's attenuation walk binds every link, so a
leaf can only ever carry what the target granted the root holder. Reading the root loses no property
the leaf reading had.

> **Delta.** §1.4's presented-authority arm: *"The capability's `granter` resolves to the target peer's
> identity"* → **the capability chain's ROOT `granter` resolves to the target peer's identity**, with
> one clause stating that a re-attenuated credential is still a credential the target minted, and that
> the `grantee` clause continues to bind the **leaf**.

All three seats asked for this clause independently, by three different routes.

---

## 3. D2 — which `handler_pattern` a remote sub-dispatch is checked against

Dimension 1 checks the request's handler pattern against the grant's `handlers` scope. On a **local**
sub-dispatch the pattern is the resolved one from the §6.6 tree walk. **On an outbound sub-dispatch
there is no such value: a remote peer's handler table is not resolvable from here, which is what makes
the dispatch outbound.** PD-2 obliges the check and names no substitute.

All three seats chose **the peer-relative path the uri names**. It is the only value available locally,
it is what a grant author writes into a `handlers` scope, and it errs toward refusal.

**The failure mode is the reason to pin it rather than let it settle.** As `entity-core-py` puts it: a
substitute that is too *permissive* passes every probe anyone writes, because **a dispatch that succeeds
cannot tell you the grant was read too loosely.** Three seats picking three substitutes is a silent
ALLOW divergence invisible to the conformance surface.

> **Delta.** §1.4: on an outbound sub-dispatch, Dimension 1's handler pattern is the **peer-relative
> path component of the target uri**, `[MUST]`.

---

## 4. D3 — the presented capability is evaluated in the TARGET's frame

**This one is not a preference; the alternative is incoherent.**

§5.2's Dimension 4 default for an absent `peers` field is `{include: [local_peer_id]}`. A target-minted
credential normally carries no `peers` field at all. **Evaluated in the dispatcher's frame that default
resolves to `{include: [us]}`, tested against a target of `them` — so the presented arm refuses every
credential it exists to accept**, including the one the reentry probe drives.

Two seats reached this independently and each surfaced a different consequence:

- **`entity-core-rust`** — §5.5's root-trust rule (*"the single-sig root's granter must be the local
  peer"*) fails **every** target-minted credential with `NotLocalPeer` if the local frame is passed.
- **`entity-core-py`** — the absent-`peers` default above. In the target's frame it means *"at the peer
  that issued it,"* which is what the minter meant.

`resources` canonicalization already runs in the per-link granter frame (§5.5a). The frame is therefore
**already** the granter's for one dimension and undefined for the rest — which is the actual defect.

**And the failure is quiet in the dangerous direction:** a peer that passes its own id there has an arm
that *looks* implemented and rejects everything. It passes the negative check and fails the positive
one, which is precisely why §9.1's two-arm requirement earns its place.

> **Delta.** §1.4: the presented capability is evaluated **end to end in the granter's (target's)
> frame** — the same frame the chain verifies in and the same answer the credential gets on arrival.
> `[MUST]`.

---

## 5. D4 — PD-2's scope is a handler frame, and both readings on the table are wrong at one edge

**Raised by `entity-core-go` (spec-issue `2026-09-09-c`) and `entity-core-py` (§10) as a live
divergence, deliberately unresolved by both** — each declined to adopt the other on a guess, correctly,
because it is a security-versus-availability choice.

- **`entity-core-go`** gates on being inside an executing handler (`HandlerPattern != ""`). A top-level
  in-process origination is the peer acting as itself and is authorized by the target on receipt.
- **`entity-core-py`** checks **every** locally-originated outbound dispatch, handler frame or not,
  including the extension-execute pathway (subscription delivery, timer pokes).

**The divergence is reachable, so it is not cosmetic.** The case that separates them is a caller
capability the **target would accept** but the **sender cannot fully validate locally** — a chain entity
the target holds and the originator does not. There the sender-side check **refuses a dispatch the
target would have honored.**

### 5.1 Against the every-outbound reading

**The ambient arm confines a DELEGATED authority.** §5.2's own justification is that a handler's
bootstrap grant is a **ceiling** *"a caller must not be able to steer past"* — which presupposes a
deputy. **A peer originating as itself is the root of its own authority: it holds its keys and can mint
any grant the check would test against.** A sender-side check therefore constrains nothing it could not
trivially satisfy. It is fail-closed against a threat model that does not exist, and it costs the
availability case above.

### 5.2 Against the handler-pattern reading

**`HandlerPattern != ""` is not the same predicate as *executing under a handler grant*.** A handler
originating from its **own state** — subscription delivery, a timer, a continuation advance — is
spending exactly the grant the ceiling argument is about. `GUIDE-CONFORMANCE` §7a.6 already names that
class **handler-autonomous origination** and distinguishes it from caller-directed origination on the
same seam. **A gate keyed on a caller-supplied handler pattern under-covers it**, and that is the half
of the every-outbound reading that is right.

> **Delta.** §1.4: the outbound `check_permission` binds every outbound dispatch originated **while
> executing a handler body**, whether that body was entered from an inbound EXECUTE or is acting on its
> own state (autonomous origination — subscription delivery, timer, continuation advance). **A
> top-level origination with no handler frame is out of scope for the ambient arm**, there being no
> handler grant to serve as the ceiling; it is authorized by the target on receipt. `[MUST]`, with the
> autonomous case named explicitly, because it is the one a frame-keyed implementation misses.

**Neither seat can adopt this without a change**, which is the tell that it is a ruling and not a vote.

*Note for `entity-core-py`: their §11 records `convergence.bisync_a_to_b` moving `PASS → WARN`,
attributable to PD-2 by a control run and not localized. They ruled out the obvious suspect (the
subscription pathway carries `peers: ["*"]` and passes either way), so this delta is **not** offered as
the explanation — it is the first thing worth re-measuring after adoption, and no more than that.*

---

## 6. D5 + D6 — the resource-requirement rule contradicts itself, in six places

### 6.1 D5 — absent and ambiguous are different inputs and `0.8.2.14` said so

`0.8.2.14` introduced `path_required` and drew the line: *supply a resource* is a different instruction
from *disambiguate the one you sent*, **and the code is what selects the remedy.** The
`register`/`unregister` paragraph predates that split and still says *"require exactly one resource
target and reject anything else with `400 ambiguous_resource`"* — where *"anything else"* includes zero.

`register` is unambiguously *"an operation whose own specification requires a `resource`"*: it derives
its install path from `EXECUTE.resource.targets[0]`, and that same paragraph says so.

**The two sentences produced a live divergence.** `entity-core-go` answers `ambiguous_resource` for the
absent case on the explicit paragraph; `entity-core-py` flipped to `path_required` on §3.3's general
rule. Both are reading landed normative text.

> **Delta.** The `register`/`unregister` paragraph: *"reject anything else"* → **"reject more than one
> target with `400 ambiguous_resource`, and zero targets with `400 path_required`."** §3.3's 400 row
> gains one clause stating the general form — **absent is `path_required`, more-than-one is
> `ambiguous_resource`, for every operation whose specification requires a resource** — so the rule is
> stated once and the next handler spec does not have to re-derive it.

> ⚠ **The corpus-wide half is NOT in this proposal and must not be forgotten.** The collapsed idiom is
> not a paragraph; it is a **verbatim pseudocode line** — `if ctx.resource is null or
> len(ctx.resource.targets) != 1: return error(400, "ambiguous_resource", …)` — repeated in
> `EXTENSION-ROLE` `assign`, `EXTENSION-COMPUTE` `eval`/`install`/`uninstall`, and
> `EXTENSION-CONTINUATION` `install`. **Six normative homes say `ambiguous_resource` and one
> (`EXTENSION-CONTENT` §6.2/§6.3) says `path_required`.** Eight further sites index
> `resource.targets[0]` with **no guard at all**, and two (`system/tree:put`, `system/inbox:receive`)
> are silent. Those 11 live in `entity-system-architecture` and are tracked there; **ruling the
> sentence here without that sweep re-creates this contradiction in five more places.**

### 6.2 D6 — §3.3's own examples contradict the extension that owns them

**This is this repo's defect, landed at `0.8.2.17`, found by `entity-core-rust` the next day.** §3.3's
400 row closes: *"operations for which no resource is legitimate (`configure`, `create_quorum`) simply
do not carry the requirement."*

**Both named operations are `EXTENSION-IDENTITY`'s, and its §6 gives both a resource target** —
`configure` → `system/identity/peer-config`, `create_quorum` → `system/quorum/{q_hex}` — under *"All ops
follow path-as-resource per ENTITY-CORE-PROTOCOL §3.2 (architectural-side MUST)"*, stated at two
separate tables in that document. **The illustration contradicts the rule it illustrates**, and it
picked the two operations most likely to be swept on its authority.

`system/quorum:verify` is a genuine instance of the class: both operands ride in `params`
(`{entity_hash, quorum_id}`) and it targets no binding.

> **Delta.** §3.3's 400 row: replace the parenthetical's examples with **`system/quorum:verify`**, and
> state the test rather than only the instance — *an operation carries no resource requirement when it
> targets no entity binding, not when it is merely configuration-shaped.*

---

## 7. D7 — §6.5 signature ingestion does not reach the connect response, and it must

**Raised by `entity-core-rust`; dropped by the consolidation that reached us.**

§6.5's envelope-`included` signature ingestion is scoped *"after the included-entity hash validation
step **in the dispatch chain above** (and before handler resolution)"* — **inbound EXECUTEs, and
nothing else.**

**A capability the responder mints during connect arrives in the authenticate response's `included`.**
It is never ingested, so the granter's signature over it is **bound at no path** — unreachable to
`collect_chain_bundle`, which resolves signatures only through the §3.5 invariant pointer. Every chain
rooted at that grant is unverifiable **locally**.

**It shipped invisibly for as long as the code has existed**, because the far side verifies against its
own store, where its own signature is bound. **PD-2's presented arm is the first code that has to verify
a target-minted credential *here***, and it failed `MissingSignature` at the chain root on a legitimate
credential the peer was holding the proof for.

**§5's own rule already requires the outcome this section fails to deliver:** a capability that can
appear as a link in a chain *transported and re-verified away from its issuer* **MUST** have its
signature discoverable at the invariant pointer path. A connection grant is exactly that. **So §6.5 and
§5 disagree, and §6.5's narrower scope is the one that is wrong.**

*Two of three seats already do this and neither does it because the specification says so:*
`entity-core-go` ingests the authenticate response, `entity-core-rust` now does after fixing it,
`entity-core-py` is unmeasured on this row.

> **Delta.** §6.5: the ingestion algorithm applies to the `included` map of the **connect/authenticate
> response** as well as to inbound EXECUTE envelopes, with the same idempotency and the same
> `signature_path_conflict` failure semantics. `[MUST]`.

**A residual tension worth stating and not resolving here.** §1.4 requires the **dispatcher** to
chain-verify, while `EXTENSION-CONTINUATION` §4.3 makes bundled signatures explicitly **best-effort**
(*"B fails closed if it needed it"*). This delta closes the material gap rather than relaxing the
verification, which is the conservative direction; the §4.3 reconciliation is a separate question and
is not folded by this proposal.

---

## 8. Impact on implementations

| Delta | `entity-core-go` | `entity-core-rust` | `entity-core-py` |
|---|---|---|---|
| **D1** root granter | already correct (reasoned, and commented at the call site) | already correct (interim, from the frame argument) | already correct (corrected by measurement) |
| **D2** handler pattern | conformant | conformant | conformant |
| **D3** target's frame | conformant | conformant | conformant |
| **D4** handler-frame scope | **narrow to the grant, widen past the pattern** — audit the autonomous-origination path | audit the same | **narrows** — top-level self-origination leaves scope |
| **D5** absent → `path_required` | one-line change at the register site | unverified on this row — check both `register` and `unregister` | already correct |
| **D6** examples | none | none — they filed it | none |
| **D7** connect-response ingestion | already ingests | already fixed | **unmeasured — check whether the responder's signature is bound at `/{responder}/system/signature/{cap_hex}` or held only in memory** |

**D1, D2, D3 and D6 cost the cohort nothing** — they make landed behavior spec-backed. **D4 and D5 each
move exactly one seat's code in a named direction. D7 is one seat's audit and possibly one seat's fix.**

**Nothing here takes a currently-green check red**, which is the difference between this set and the two
readings rejected at `0.8.2.17`.

---

## 9. Class

**Editorial/consistency reconciliation plus one normative extension.** D1, D2, D3, D6 pin values and
correct examples for behavior already converged; D4 and D5 resolve live divergences by ruling, not by
adopting a majority; **D7 is the only genuine widening of an obligation** — and it widens it to where §5
already required the result.

The locked wire core is untouched ([ADR-0002]). No opcode, frame, or type changes.
