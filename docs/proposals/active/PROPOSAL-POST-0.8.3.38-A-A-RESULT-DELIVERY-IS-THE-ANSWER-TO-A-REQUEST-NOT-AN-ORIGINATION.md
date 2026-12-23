# PROPOSAL — post-0.8.3.38 -A: a result delivery is the answer to a request, not an origination

**Status:** DRAFT 1 — 2026-11-25. For build. It folds when two seats deliver a `deliver_to` result from a handler whose
own grant does not cover `system/inbox:receive`, and the §4 rows agree across two kernels in both directions.
**Tier:** core.
**Proposes:** edits to `specs/ENTITY-CORE-PROTOCOL.md` §1.4 (one sentence) and §9.1 (one clause in a restatement row).
**Requirement:** §1.4's sender-side gate applies to a dispatch that spends a handler's grant. A `deliver_to` result
delivery spends none: it is the responder's answer, routed where the caller asked, and the recipient's `deliver_token`
authorizes it on arrival.
**Origin:** the reference kernels split. Two kernels delivered results on the recipient's token. The third refused, reading §1.4's
*"an engine delivering under a credential the recipient minted is a handler spending its grant"* as covering result
delivery, and the text supports that reading.
**Layer:** §1.4 (*What the check binds is decided by AUTHORITY PROVENANCE*), §3.2 (`deliver_to`).
**State:** removes a refusal at the sender. Adds none.
**Rests on:** §1.4's test (*does this dispatch spend a handler's grant, or the peer's own root authority?*) · §3.2
(*the handler delivers results as an EXECUTE to the delivery URI instead of returning an EXECUTE_RESPONSE*) · §6.6
(dispatch semantics uniform across handlers, `deliver_to` async delivery included) · EXTENSION-INBOX §2.3, §3.2 step 1,
§4.1 (the token authorizes the delivery; the receiver verifies it).

## 1. The problem

§1.4 lists what is in scope of the sender-side gate: *"A **timer** registered by handler `H`, a **subscription**
delivering a notification, a **continuation** advancing — each spends `H`'s grant whenever it fires."* It then says:
*"an engine delivering under a credential the recipient minted is a handler spending its grant."* **The word
*delivering* is not defined** in §1.4 or in EXTENSION-INBOX §4.1, and the two use it in different senses:

- in §1.4, an armed handler that **originates**: it decides when to act and what to send, from data it reads under its
  own grant;
- in INBOX §4.1, the **deferred answer** to a request already admitted: the destination is the caller's, the operation
  is always `receive`, the resource is that one uri, the content is the result, and the authority is the recipient's
  token.

Read in the first sense, a result delivery needs the servicing handler's grant to cover `system/inbox:receive` on
Dimensions 1–3. One kernel built that reading and refuses every result delivery from a handler without an inbox grant.
Two kernels did not.

## 2. Why the answer is out of scope

1. **§3.2 defines `deliver_to` as the route of the response**, *instead of returning an EXECUTE_RESPONSE*. A response
   spends no grant at the responder. Changing its route does not make it an act of the handler's.
2. **§1.4's test answers it.** The handler chooses nothing in a result delivery, so there is no delegated authority
   for the gate to confine.
3. **Applied anyway, the gate bounds nothing.** To answer any `deliver_to` request, every handler's grant would need
   `system/inbox:receive` over `system/inbox/*`, with Dimension 4 relaxed by the token. That admits exactly what the
   token admits and refuses only where the boilerplate grant is missing. §1.4 gives this argument itself for the class
   it puts out of scope: *"a sender-side check constrains nothing there while refusing legitimate traffic the target
   would honor."*
4. **§6.6** makes `deliver_to` async delivery uniform across handlers. A route that works only at handlers holding an
   inbox grant is not uniform.

**What stays in scope, unchanged:** every origination §1.4 names, and **a handler's own sub-dispatch carrying
`deliver_to`** (INBOX §4.3). That dispatch is the handler's act. The delivery of its result, made by whoever services
it, is not.

**What this does not settle, and where it is settled.** Whether the party asking for a delivery is entitled to direct
it to that inbox is the **recipient side's** question, decided by the token. Its binding to the request's author is
INBOX's, in `PROPOSAL-THE-PUBLISHER-CHECKS-THAT-THE-INBOX-S-PEER-MINTED-THE-DELIVER-TOKEN-AND-THE-INBOX-DECIDES-WHAT-IT-COVERS`
Amendment 3. This proposal moves no authority from the recipient to the sender, and none in the other direction.

## 3. Proposed text

**§1.4, after *"A peer MUST NOT exempt the class on the ground that no caller was on the stack."*** Add:

> **A result delivery is not in this class `[MUST]` (0.8.3.39).** When a request carries `deliver_to` (§3.2), the
> EXECUTE that carries its result is the responder's **answer**, sent by the route the caller chose instead of as an
> EXECUTE_RESPONSE. It spends no handler's grant, and the sender MUST NOT refuse it on the grant of the handler that
> produced the result. It is authorized where it arrives, by the `deliver_token` the recipient minted
> (EXTENSION-INBOX.md §2.3). Here, *delivering* means an armed handler originating: it decides when to act and what to
> send. A handler's own sub-dispatch that carries `deliver_to` is an origination and stays in scope. The result of
> that sub-dispatch, when it is answered, is not.

**§9.1 restatement row (*Outbound sub-dispatch authorization*, the one that drifted twice).** In the same commit, after
*"and not one that spends the peer's own root authority"*, add: *"; a `deliver_to` result delivery is an answer and
spends no handler's grant (§1.4)."*

**Version:** 0.8.3.38 → 0.8.3.39 (the fourth component).

## 4. The checks this moves

| row | today | under this proposal |
|---|---|---|
| a request with `deliver_to` to a handler whose grant does not cover `system/inbox:receive` | delivered at two kernels; **refused at the sender** at one | **delivered** at every kernel; verified at the recipient |
| the same, with a token the recipient did not mint | refused at the recipient | **unchanged** |
| a handler's own sub-dispatch with `deliver_to` to a foreign peer, where the handler's grant does not cover the target | refused at the sender (§1.4) | **unchanged** |
| a subscription engine's notification from a handler whose grant does not cover `system/inbox:receive` | refused at the sender | **unchanged** |

The first row is `convergence.bisync_a_to_b`'s case. **Drive it with the kernel under test as the servicing peer**,
since the refusal being removed is the servicing peer's, and in both directions between two kernels.

## 5. Review — the eight questions

1. **Rules added and removed.** One sentence that narrows §1.4's scope. It replaces no landed sentence and reverses
   none: §1.4's examples are all originations, and §3.2 already defines the answer.
2. **Remove-one.** Without it, a fair reading of §1.4 refuses result delivery from most handlers, and the kernels
   split, as they have.
3. **Derivation.** None needed: it applies §1.4's own test to a dispatch the test did not name.
4. **Defect first.** Shown at a kernel: one refuses, two deliver, and the text supports both.
5. **Ledger.** +1 normative sentence in §1.4 and +1 clause in the §9.1 row. It removes a refusal.
6. **Reduction.** *Already covered by §1.4's test*, applied, with nothing new. Searched: this specification; the extension specifications
   and guides; the design register (its entry on autonomous delivery covers originations only); the glossary
   (*delivery* undefined in §1.4 and INBOX §4.1); `PROPOSAL-THE-HANDLER-GRANT-IS-THE-DISPATCH-GATE-AND-A-TARGET-MINTED-CREDENTIAL-RELAXES-ONE-DIMENSION`
   (it never names `deliver_to`).
7. **Band and regime.** Band A: the scope of an authorization gate.
8. **Rests on** the operation `system/inbox:receive` at the recipient, the parameters `deliver_to` and `deliver_token`,
   and the authority of the recipient-minted token. Every term belongs to core or INBOX.
