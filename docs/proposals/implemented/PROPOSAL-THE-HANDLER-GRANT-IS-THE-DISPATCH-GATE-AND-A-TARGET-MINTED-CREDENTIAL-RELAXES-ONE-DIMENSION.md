# PROPOSAL — the handler grant is the dispatch gate, and a target-minted credential relaxes exactly one dimension

**Status:** **FOLDED 2026-09-10 as `ENTITY-CORE-PROTOCOL` `0.8.2.19`** (`4242b18`). Four deltas, all landed. **`E1` corrects `0.8.2.17`; `E2` and `E3` correct
`0.8.2.18`; `E4` completes it.**

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §1.4's PD-2 block and §6.5's ingestion rule.

**Provenance.** `entity-core-keystone` `ROUTING-2026-09-10-a-entity-system-architecture-pd2-audited-from-the-ground-up`,
register ids `F63`–`F67`, an **unsolicited** audit run from the spec text and peer sources rather than
from this repo's fold notes. `F67` is filed against **their own ruling** — they proposed γ at
`0.8.2.17` and are not withdrawing it; they found the edge they did not state when they proposed it.

**This proposal REMOVES a rule rather than adding one.** `0.8.2.17` framed the enforcement point as
**two arms — two alternative authorities**. That framing is what opened the hole. The corrected form is
**one gate with one exemption**, which is shorter, matches what §6.8 has always said, and is what
`0.8.2.17`'s own justification actually argued for.

---

## 1. `E1` — the presented arm set aside the whole handler grant, and only Dimension 4 was ever justified

### 1.1 What the text says and what was implemented

§1.4's presented-authority bullet reads: *"**That capability's own four dimensions authorize the
sub-dispatch, and the dispatching handler's `peers` scope is not consulted.**"* The second clause
exempts **Dimension 4**; the first reads as **sufficient**. The reference implementation resolved the
ambiguity as a full bypass — its presented path verifies grantee, root granter, chain, revocation and
the credential's own coverage, and then returns authorized **without consulting the executing handler's
grant at all**.

### 1.2 Why the full bypass is wrong, from the rule that already governs it

**§6.8 states the gate unconditionally, and it is normative:**

> *"The authorization decision for an internal sub-request is made on the **executing handler's grant**
> (§6.5), **never** on the propagated caller capability… An implementation MUST NOT fall back to the
> propagated caller capability to authorize a sub-dispatch that the executing handler's own grant does
> not permit — doing so is a confused-deputy escalation."*

**That rule has two halves, and `0.8.2.17` answered only the second.** It argued — correctly, and this
proposal does not disturb it — that a target-minted credential is **not** the propagated
`caller_capability`: different object, different granter. **It never addressed the first half**, which
is positive and unconditional: *the decision is made on the executing handler's grant.* Nothing in
`0.8.2.17` gives a reason why a different object should displace that gate rather than sit underneath it.

**The corpus already resolves this exact shape, at the extension tier, in a landed normative rule.**
`EXTENSION-CONTINUATION` §3.6b — the cross-peer advance, whose `dispatch_capability` is a credential
rooted at the **target** and armed at install by a **third party** — states a two-level model:

> *"**Level 1 — the dispatch gate.** Decided on the executing handler's grant, never on a propagated
> caller capability… **Level 2 — the handler's own path check.** It consults the caller capability of
> the chain the handler is executing in."*

**A target-minted credential is Level 2. It does not replace Level 1.** `0.8.2.17` made it Level 1 for
the first time anywhere in the corpus, and did so for the one surface — an outbound dispatch to a
foreign peer — where the consequence is largest.

### 1.3 The reachable consequence

With the handler grant bypassed, **any handler at a peer may spend any target-minted credential that
reaches it**, bounded only by that credential's own dimensions. The peer's internal compartmentalization
— which handler may perform which operation on which resources — does not apply on the outbound path.

**And in the shape the ruling was written for, the credential is supplied by the caller.** The
conformance scaffold reads `reentry_capability` out of `params`; capabilities travel in `included` maps
and are content-addressed. So a caller holding a copy of any `T → P` credential can direct `P` to spend
it through a handler whose grant never contemplated `T`. The caller cannot wield it itself — the leaf
`grantee` is `P` — **which is precisely the confused-deputy shape, with the ceiling that was supposed to
bound it removed by name.**

`0.8.2.17`'s defense was that *"a caller can steer the handler only toward peers that have already
granted this peer something, and only within what they granted."* **That bounds the target's exposure,
not the handler's authority.** It answers *which peers*; it says nothing about *which of this peer's
credentials* are spent or *which handler* spends them.

### 1.4 The correction, and why it is a simplification

> **Delta `E1`.** Replace the two-arm framing with one gate and one exemption:
>
> **Every locally-originated outbound sub-dispatch is authorized by the executing handler's grant, all
> four dimensions (§6.8 Level 1). A valid target-minted credential relaxes Dimension 4 — and only
> Dimension 4 — to the peers that credential covers, and must additionally cover the request on its own
> four dimensions.** The target answers ***where***; the handler's grant still answers ***what***.
>
> A credential failing any verification is not presented authority and the sub-dispatch is decided on
> the handler's grant alone, unrelaxed.

**This keeps the whole of γ's motivation.** γ answered *"the party that decides what may be done at a
peer is that peer."* `peers` is the *where* dimension and it is the only one that asks the dispatcher's
grant to have anticipated the target. Dimensions 1–3 ask what **this handler** may do, which is the
dispatching peer's own business and about which the target has no standing to speak.

**Rule count goes down, not up.** Two alternative authorities become one authority with a scoped
relaxation, and the relaxation is on the single dimension whose exemption was argued.

### 1.5 The cost, stated so the ruling is made knowing it

`entity-core-keystone` reports that generated peers mint bootstrap handler grants with an **empty
`grants` array**, so a Dimensions 1–3 intersection refuses the conformance scaffold across the cohort
until those grants carry real dimensions.

**Verified rather than accepted: an empty handler grant IS conformant** — §6.8 and the `0.8.1` CAP-1
ruling bless it explicitly as *"the ceiling of nothing"*, to admit the pure-functional entity-native
handler class. So this is not a latent non-conformance being discovered.

**But the same rule says what follows from it:** *"every impure operation in the expression then fails
its own per-op capability check."* **Originating an outbound EXECUTE is an impure operation.** A
`dispatch-outbound` handler holding a ceiling-of-nothing grant should therefore already fail its
outbound dispatch — and `0.8.2.17` is what made that unenforceable, by removing the grant from the
decision. **`E1` does not impose new work; it restores a rule the previous fold suspended.** The
scaffold handler needs a real grant, which §6.2's five-write registration contract already provides for.

---

## 2. `E2` — `0.8.2.18`'s scope criterion is temporal, and the edge it names is not

`0.8.2.18` (`D4`) states the test as **dynamic extent** — *"originated **while a handler body is
executing**"* — and then names as its in-scope edge three cases in which **no handler body is
executing**: subscription delivery, a timer firing, a continuation advance.

**The paragraph contradicts itself, and it does so in the direction that under-covers.** Dynamic extent
is the obvious implementation — a thread-local current-grant — and it is exactly what does not survive
the registration boundary. A careful implementer transcribes the criterion, gets the caller-directed
case right, and misses the edge the paragraph explicitly says implementations miss.

**The invariant meant is authority provenance, not timing:** *does this dispatch spend a handler's
grant, or the peer's own root authority?* A timer registered by handler `H` spends `H`'s grant whenever
it fires, whether or not `H`'s body is on a stack. `EXTENSION-CONTINUATION` §3.6b says this in its own
words — the advance *"is a new chain root: the continuation was armed at install with a stated
authority."*

**And the provenance phrasing makes the top-level carve-out fall out for free** rather than needing its
own sentence: a dispatch that spends no handler's grant has no ceiling to confine, which is the whole
argument for exempting it.

> **Delta `E2`.** Restate the criterion as **authority provenance** — *the check binds every outbound
> dispatch that spends a handler's grant* — with the executing-body case demoted to the common
> instance rather than the test, and autonomous origination named as the same rule rather than as an
> exception to it.

**Cost to the cohort: nil, and that is the finding.** All three named cases are extension surfaces, so
a core-profile peer cannot reach them and **no core check set can discriminate this edge.** The
under-covering reading would ship, pass, and be found by whoever first built on it.

---

## 3. `E3` — the ambient arm's canonicalization frame is unstated, and `0.8.2.18` made it load-bearing

`0.8.2.18` (`D3`) pins the evaluation frame for **the presented capability** — correctly scoped. But
(`D2`) is **unconditional about both arms** and newly makes Dimension 1's input a *peer-relative
string*, which `canonicalize` must qualify with some peer id. **On the ambient arm nothing says which.**

An implementer who reasonably generalizes `D3` canonicalizes the value in the **target's** frame while
the local grant's pattern canonicalizes in the **local** frame. Dimension 1 then never matches for any
foreign target, and the ambient arm refuses even a handler legitimately scoped `peers: {include: [T]}`
— **`D3`'s own *"looks implemented and denies everything"*, reproduced in the other arm by generalizing
`D3`.**

> **Delta `E3`.** One sentence: on the ambient arm **both sides canonicalize in the local frame**,
> because the grant being evaluated is local; the target is carried by Dimension 4 alone.
>
> **Sub-clause, fails closed:** *"the chain's ROOT `granter` resolves to the target peer's identity"* is
> undefined when the root is a §3.6 `multi-granter`, and M3 makes multi-signature **root-only** — so
> that is exactly where one lands. State that a K-of-N-rooted credential satisfies the root-granter
> check when the target is a constituent signer set of that root, or explicitly that it does not and
> falls back. **Under-acceptance rather than a hole**, but it is undefined today.

Wrong-frame canonicalization has produced **four** measured defects across the generated cohort, and it
fails silently in one direction. That is the argument for spending a sentence on a clause this small.

---

## 4. `E4` — ingestion is a property of a received envelope, not of a surface

`0.8.2.18` (`D7`) extended §6.5's signature ingestion from inbound EXECUTEs to the connect/authenticate
response. **It named one carrier of a target-minted capability and the deliberate one is the other.**

§6.2's `request`/`delegate` result envelope carries **the same three entities** — the issued token, its
signature *at the §3.5 invariant-pointer path*, and the granter identity — and says so citing the very
precedent `D7` extended: *"(Mirrors the §4.4 authenticate-response precedent.)"* And §6.2 states which
carrier is the deliberate one: the capability handler is *"the runtime entry point for in-band
capability management, while §4.4 covers initial-grant delivery."*

**So a peer that goes and acquires a target-minted credential in order to make a presented-authority
sub-dispatch acquires it through `request`/`delegate` — and an `EXECUTE_RESPONSE` is neither an inbound
EXECUTE nor a connect response, so §6.5's ingestion does not reach it.** The credential arrives by the
intended route with its signature bound at no path, which is the identical defect `D7` closed one
surface earlier.

**The older instance is what makes this findable and is the argument against a third enumeration:**
§5.1's `v7.44` paragraph already asserts the receive case is handled *"via envelope ingest, which
§2656 already binds correctly"* — a sentence that was **already false for the connect response**, which
is what `D7` proved, and is still false here.

> **Delta `E4`.** State the rule over **any received envelope carrying an `included` map** — inbound
> EXECUTE, connect/authenticate response, `EXECUTE_RESPONSE`, and async-delivery and
> subscription-notification envelopes, which are the same shape — rather than per-surface. Idempotency
> and `signature_path_conflict` semantics generalize unchanged.

**Two surfaces have now been enumerated one at a time, each after a failure.** The third is already
identified; enumerating it and stopping repeats the method that produced the first two.

---

## 5. `F63` — not folded here, and what it needs is a check, not text

**Not a spec delta.** `0.8.2.12 → .18` adds five cohort-wide MUSTs; **one has a vector and that one does
not discriminate.**

- **(a)** Nothing anywhere drives a presented capability that **fails** a verification — no check
  supplies one whose root `granter` is not the target, whose leaf `grantee` is not the local peer, which
  is expired or revoked, or whose dimensions do not cover the request. §1.4 says those verifications are
  required *"or it is forgeable"* and §9.1 says a check set MUST discriminate both arms. **Arch owns the
  requirement; the oracle owns the vector** (`GUIDE-EXTENSION-DEVELOPMENT` §7). The cheapest
  discriminating input is a correctly-signed capability the **dispatcher minted to itself**, covering
  the request — root `granter` ≠ target.
- **(b)** The ambient check passes **vacuously** on a peer whose handler grant is empty: *"refuses
  everything"* and *"implements Dimension 4"* are the same observation. **The check must be driven from
  a handler whose grant carries a real `peers` scope that excludes the target; where a peer cannot
  present one, the result is UNMEASURED and MUST SKIP rather than PASS.** That is `GUIDE-CONFORMANCE`
  §7a.2's *"absence is honest"* discipline applied to a check that already exists, and it is a guide
  edit, not a core one.

This is the recurring shape in which a normative obligation lands with no discriminating check — worth
raising in priority as systemic rather than treating each instance as local.

---

## 6. Impact

| Delta | What moves |
|---|---|
| **`E1`** | The reference implementation's presented path must intersect the handler grant's Dimensions 1–3. Generated peers need real dimensions on scaffold handler grants — **owed under §6.8 already**, not new |
| **`E2`** | Wording; an implementation keyed on dynamic extent must re-key on provenance. Reachable only at the extension tier |
| **`E3`** | Wording. Prevents a defect rather than fixing one — no seat is known to have generalized `D3` yet |
| **`E4`** | One further ingestion site per implementation (`EXECUTE_RESPONSE`), and the rule stops needing extension |

**`E1` is the only delta that changes an authorization outcome**, and it changes it in the
**restrictive** direction — no currently-refused dispatch becomes permitted.

**Sequencing note:** the reference implementation has landed `0.8.2.17`/`.18` and has **not** propagated
to the other two seats. This is the window in which `E1` costs one seat an edit rather than three.

## 7. Class

**Correction.** `E1` narrows an over-broad exemption to the one dimension its own justification
supports and restores §6.8's gate; `E2` and `E3` fix a self-contradicting criterion and an unstated
frame introduced one revision ago; `E4` replaces a per-surface enumeration with the invariant.

The locked wire core is untouched ([ADR-0002]). No opcode, frame, or type changes.
