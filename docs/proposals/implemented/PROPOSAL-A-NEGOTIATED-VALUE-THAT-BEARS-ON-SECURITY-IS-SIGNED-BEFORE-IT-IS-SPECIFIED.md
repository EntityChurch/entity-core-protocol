# PROPOSAL — a negotiated value that bears on security is signed before it is specified

**Proposes:** a §4.5 negotiated field whose selected value bears on the connection's confidentiality or
integrity MUST NOT be specified until that value is bound into the §4.6 `authenticate` signature. A
constraint on this specification's future text; no implementation changes.

**Status:** **FOLDED 2026-09-30 as `ENTITY-CORE-PROTOCOL` `0.8.3.9`** · revision 1. **Revision 3 FOLDED 2026-10-01 as `0.8.3.15`** — §6 corrects §5; read it first. **Revision 2 FOLDED 2026-10-01 as `0.8.3.11`** —
§5 replaces revision 1's mechanism, which could not detect the attack it names.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §4.5, §4.6, §9.3.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: authors of any future negotiated field; implementers of `EXTENSION-ENCRYPTION`'s frame layer.

**Answers:** `entity-core-keystone` `KS-46` (`HANDOFF-TO-ARCH-2026-09-09-b-the-consolidated-open-set` §1;
first carried as item F46 of `PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING` Group E, held there as an
editorial one-liner and folded here on its own).

---

## §1 First principles

§4.6's `authenticate` signs `{peer_id, public_key, key_type, nonce}`. **None of the §4.5 negotiated
values is in it**, so a party on the path can rewrite either hello's lists without detection. That is
harmless today for one reason: every value either peer advertises is a value it accepts, and no
negotiated field changes what an attacker on the path can read or alter — `hash_formats` selects among
algorithms both peers already trust, `key_types` is checked against the identity each peer then proves.

The moment a negotiated field **does** bear on security — a frame-encryption selection (§4.5 already
names an `encryption` field and §9.3 permits *"frame-level encryption via hello negotiation"*), or any
value whose downgrade weakens the connection — an unauthenticated negotiation is a **downgrade attack by
construction**: strip the strong option from the initiator's list, and both peers honestly agree on the
weak one. The fix is the standard one (a signed transcript): the value selected is covered by the
signature that proves identity. Stating it now costs nothing and stops a future field from shipping
without it.

## §2 The delta

| # | site | change |
|---|---|---|
| **D1** | §4.5, after *"Future negotiation fields MUST be classified accordingly."* | *A negotiated value that bears on security is signed before it is specified `[MUST]`* |

`EXTENSION-ENCRYPTION`'s description of frame encryption as already existing was corrected separately
(it names a field; no mechanism is specified).

## Cell disclosure

**Read from:** `entity-core-keystone` `0d484c2c` `2026-09-30` — `tools/scope-cell-table.py` (146 cells).

**No cell:** a constraint on future negotiation fields; nothing in the cell table.

## §3 Conformance

None today: no field is in scope. The obligation attaches to the proposal that first specifies a
security-bearing negotiated field, which MUST extend §4.6's signed data and the conformance requirements
for it — a downgrade check (an initiator list with the strong value stripped in transit MUST fail
`authenticate`).

## §4 Impact

- **Wire:** none. **Implementations:** none.

---

## §5 Revision 2 — the selected value is the wrong thing to sign

Revision 1 required *"the value selected"* to be bound into the §4.6 signature. **That cannot detect the
attack §1 describes.** §1's own sentence is the proof: strip the strong option from the initiator's list
in transit, *"and both peers honestly agree on the weak one."* The initiator signs the weak value; the
responder, which selected it, verifies the weak value; the signature verifies. Revision 1's own
conformance check — *a list stripped of its strong value in transit fails `authenticate`* — could not be
met by any implementation of revision 1's mechanism. Found on review, before routing; keystone's `KS-46`
asked for the negotiation to be **transcript-bound**, which is what this revision says.

**What has to be signed is what each peer OFFERED, as each peer saw it.** The standard construction (a
signed handshake transcript) binds the negotiation inputs, not its output:

- Each peer's `authenticate` signature covers a **negotiation transcript**: every negotiated field of
  **both** hellos — the initiator's as it sent it and the responder's as it received it, or the reverse
  for the responder.
- The verifier reconstructs the transcript **from its own view** — its own hello as sent, the other's as
  received. Any alteration in transit, in either direction, makes the two views differ, the signed target
  differs, and `authenticate` fails `401 authentication_failed` (§4.6 step 2).
- **The initiator's signature alone covers both directions**, because its transcript contains the
  responder's hello as received. The optional reverse leg (§4.1) is not needed for the property.

**`hash_formats` is outside the rule, and the text now says why** rather than leaving it to a reader's
judgement: every format a peer advertises is one it trusts for integrity, so the selection among them is
a preference, not a security level. A peer that does not trust a format does not advertise it.

### §5.1 The delta

| # | site | change |
|---|---|---|
| **D2** | §4.5, the 0.8.3.9 paragraph | *"until the value selected is bound"* → until **the negotiation transcript** — both hellos' negotiated fields, as each peer sent and received them — is bound into each peer's §4.6 signature; the verifier reconstructs it from its own view; `hash_formats` named as outside the rule, with the reason |

### §5.2 Conformance

Unchanged in kind — no field is in scope today — but now satisfiable: a check that strips the strong
value from the initiator's list **or** from the responder's list in transit observes `401
authentication_failed` at `authenticate`, and the same exchange without the alteration succeeds.

### §5.3 Impact

- **Wire:** none today. **Implementations:** none today. It constrains the proposal that first specifies
  a security-bearing negotiated field: that proposal extends §4.6's signed data with the transcript.

---

## §6 Revision 3 — the initiator's signature protects the responder only, and a field list is not reconstructable

`entity-core-keystone` reviewed revision 2 against `0.8.3.13`
(`ROUTING-2026-10-01-a-entity-system-architecture-the-review-you-asked-for-two-rulings-pushed-back-the-connect-order-is-not-total-yet-and-gos-worklist-is-half-done`
§2.2). Both findings reproduced. Folded as `0.8.3.15`.

**§5's *"the initiator's signature alone covers both directions"* is false.** Detection happens at the
**verifier**. The initiator's signature covers a transcript containing the responder's hello as received,
so **the responder** can detect a stripped list in either direction. The initiator verifies nothing in
legs 1–2:

- the reverse `authenticate` is optional (§4.1);
- the `authenticate` response's capability is bound to neither the nonce nor the transcript.

So a party controlling both directions strips the responder's list and answers the initiator's
`authenticate` itself, and the initiator never learns. For a confidentiality field such as `encryption`,
the deceived party is exactly the one that needed protecting. **The rule now requires the responder's
signature over the transcript as well, verified by the initiator against the identity it meant to reach.**
This also answers `entity-core-formalization`'s §3.2 question in
`ROUTING-2026-10-01-c-entity-core-formalization-your-five-core-findings-are-folded-p10-is-now-qualified-and-three-new-orderings-want-a-model`:
no, one signature does not suffice.

**"Every negotiated field … as sent / as received" was not reconstructable.** It left three things open:

1. whether an absent field means its default, so that inserting or deleting `hash_formats: ["ecfv1-sha256"]`
   either changes the transcript or does not;
2. whether fields one peer's version does not know are included;
3. which fields are in scope, `hash_formats` included.

**The transcript is the content hashes of the two `hello` entities.** Hashing is byte-exact, so it settles all
three. Every field is in, unknown ones included, which is safe because a peer signs bytes it received rather than
fields it understands. `0.8.3.14` pins both legs of `hello` to the floor format, so the hashes are deterministic
across peers. `hash_formats` remaining outside the *security* rule is unaffected: the rule governs which field
may not be **specified** without binding, not what the transcript contains.

| # | site | change |
|---|---|---|
| **D3** | §4.5, the 0.8.3.9 paragraph | transcript = the two `hello` entities' content hashes; **each** peer signs it and the other verifies; the over-claim is removed and the reason given; the specifying proposal's check is *detected by the peer that was deceived* |

**Impact:** none today, as before. Nothing in scope is specified yet. The constraint on the first proposal that
specifies a security-bearing field is now stronger: a responder signature is required, which the core handshake
does not yet carry.

**Cell disclosure:** no cell. Nothing in scope is drivable until such a field is specified.
