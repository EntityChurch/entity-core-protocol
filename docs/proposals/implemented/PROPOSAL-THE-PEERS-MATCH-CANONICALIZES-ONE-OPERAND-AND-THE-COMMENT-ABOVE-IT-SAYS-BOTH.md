# PROPOSAL — the `peers` match canonicalizes one operand, and the comment above it says both

**Proposes:** `check_permission` and `check_grant_covers` canonicalize the **target** peer before the
`peers` match, as §3.6 rule 4 already requires and §5.2's own comment already says. `canonical_peer_id`,
called by `resolve_peer_scope` and defined nowhere, is defined once. A public key is **on hand** when this
peer recorded it, **or when an identity-form value of the scope under evaluation embeds it**. A target that
still cannot be canonicalized does not satisfy the grant.

**Status:** **FOLDED 2026-10-01 as `ENTITY-CORE-PROTOCOL` `0.8.3.20`** · revision 2 (2026-10-02: §3 case 1 re-scoped, case 6 added; no spec text moves).
**Mechanism superseded by `0.8.3.21`** (`PROPOSAL-ONE-KEY-ONE-PEER-ID-AND-THE-SECOND-SPELLING-IS-NOT-A-PEER-ID`): the second spelling this proposal resolved is no longer a peer-id. Its property — an `exclude` of a peer excludes every way of addressing it — stands. **§3 case 6 is withdrawn** (that proposal's §4 case 4 reverses it).
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.4, §1.5, §3.6 (cap-pattern peer-reference canonicalization, rules
2 and 4), §5.2 (`resolve_peer_scope`, `check_permission`, `check_grant_covers`), §5.6 (`scope_subset`).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that builds `check_permission` or the outbound sub-dispatch gate from §5.2's
pseudocode, and every conformance seat scoring the `peers` dimension.

**Answers:** `N-2` — `entity-core-keystone`,
`ROUTING-2026-10-01-b-entity-system-architecture-0-8-3-19-costs-m1-nothing-and-two-findings-both-driven-a-core-only-dialer-is-demoted-and-a-peers-exclude-misses-a-sha256-target`
§3. Read from their working tree before they committed it; every text claim below was re-read here
against `0.8.3.19`.

**Supersedes nothing.** Completes
`PROPOSAL-THE-IDENTITY-ENTITY-HAS-EIGHT-HOMES-AND-THE-LAST-SWEEP-TOOK-THE-TWO-THE-PROPOSAL-NAMED`
(`0.8.2.29`), which added `resolve_peer_scope` for the grant operand and stated rule 4 for both.

---

## §0 Summary

| | |
|---|---|
| **The defect** | §3.6 rule 4: *"A verifier MUST therefore canonicalize the pattern value **and the comparand**."* §5.2's comment, in both grant loops: *"§1.5 FORM canonicalization applies to BOTH operands."* The code under the comment resolves `grant.peers` and passes `target_peer = extract_peer(…)` to `matches_scope` raw. |
| **Why rule 2 did not catch it** | Rule 2 says the comparand *"is canonical per the §1.5 mandate plus the wire-acceptance canonicalize-on-storage rule."* That rule covers a `peer_id` **received** on the wire. The `peers` dimension does work only on §1.4's internal-dispatch class, where the target comes from a URI a **handler built**. Nothing received it, so nothing canonicalized it. |
| **Security** | **Fail-open.** `{include:["*"], exclude:[Y]}` admits a dispatch addressed to Y's SHA-256 form. The exclude carves out nothing on the dimension that exists to scope outbound sub-dispatch. |
| **Measured** | The filing seat drove it on five generated peers, at `check_permission` and at the PD-2 gate: four ALLOW in every column; the one that canonicalizes the target from **stored** keys ALLOWs when Y's key is not stored. Control (target in Y's identity form) DENYs on all five. Not driven end to end on the wire. Arch has not measured the ground-up seats. |
| **Second gap** | `canonical_peer_id` is called and never defined. "On hand" is undefined, so two conformant implementations could disagree on whether the same value resolves, and that changes ALLOW. |

---

## §1 First principles

A `peer_id` names an identity in one of two forms (§1.5). The identity form **embeds** the public key, and
every other form is computable from it. The SHA-256 form is a one-way image of the key. Canonicalizing an
identity-form value needs nothing. Canonicalizing a SHA-256-form value whose key type is identity-canonical
needs the key.

The comparison `target ∈ scope` is a question about **identities**, asked with strings. It is answered
correctly only when both strings are in one form. Canonicalizing one side and not the other makes the
answer depend on how the handler happened to spell the address. On an `exclude` that is a fail-open, which
is why rule 4 says *both*.

**What the key source can be.** A SHA-256-form target is decidable against an identity-form scope value
with no stored state: compute that value's SHA-256 form and compare. That is a deterministic function of
the value, not a correlation inferred between observed forms, so §1.5's correlation prohibition does not
apply. It removes the stored-state dependence the haskell column shows. It also means the grant being
evaluated can always decide its own identity-form entries.

**What is left over.** A target still unresolvable after that is a SHA-256-form handle for an
identity-canonical key type. Its key is not stored, and no identity-form value in the scope embeds it. So
it equals no identity-form entry of the scope. It cannot equal a canonical SHA-256-form entry either,
because those name a different key type, and the key type is in the prefix. **Against every literal entry
it is decidably "not this one."** Only `*` and the `trailing/*` operand could match it. Even so, it does not
satisfy the grant. §1.5 requires canonical form for operational use, and a handler that addresses an
outbound dispatch in non-canonical form to a peer this one has never met is already outside that. Refusing
costs a caller who spelled the address wrong. Admitting would bind a capability to a string nobody can
connect to an identity. Rule 4's two existing arms both fail closed, and this one does too.

---

## §2 The deltas

| # | site | change |
|---|---|---|
| **P1** | §5.2, new function `canonical_peer_id(p, local_peer_id, scope_values)` | defined once: already-canonical → returned; identity form → derived; SHA-256 form → recovered from a recorded key, else from an identity-form value in `scope_values`, else null |
| **P2** | §5.2 `resolve_peer_scope` | passes the scope's own values as `scope_values` |
| **P3** | §5.2 `check_permission` | canonicalizes `target_peer` per grant; null → `continue` |
| **P4** | §5.2 `check_grant_covers` | the same, same loop |
| **P5** | §3.6 rule 2 | the false *"is canonical per …"* claim replaced: the comparand is canonicalized at comparison, per rule 4 |
| **P6** | §3.6 rule 4 | states what "on hand" is, and the comparand's disposition when it cannot be canonicalized |

**Searched and not changed.**
- §1.4's PD-2 block, §3.6's `peers` row and the §9.1 PD-2 row each give `target_peer = extract_peer(uri,
  local_peer_id)`. That is the **input**, and it is still right. None of them states the comparison.
- `scope_subset` (§5.6) compares `peers` literally, both operands grant values. A form mismatch there makes
  `pattern_covers` return false, so an attenuation is **refused**. That costs availability, not authority,
  and it is not this defect. Recorded rather than ruled.
- No §9.1 row restates rule 4.

---

## §3 Conformance — what a check must discriminate

The filing seat's table is the case set: grant `{include:["*"], exclude:[Y]}`, `Y` in identity form.

1. **Target `/<Y in SHA-256 form>/…`, Y's key not recorded → DENY**, at `check_permission` and at the PD-2
   gate. It fails on an implementation that matches the target raw. It does **not** discriminate arm (b): with
   the third fail-closed arm in place, an implementation that drops arm (b) cannot resolve the target, skips the
   grant, and also answers DENY. Case 6 is the row that sees arm (b).
2. **The same with Y's key recorded → DENY.**
3. **Control: target in Y's identity form → DENY.** Every seat passed this one, which is why no existing
   check saw the defect.
4. **Positive control: target Z ≠ Y in canonical form → ALLOW.**
5. **Unresolvable target: `{include:["*"]}`, target a SHA-256-form handle for an unrecorded Ed25519 key →
   DENY.**
6. **Arm (b): grant `{include:[X in identity form]}`, target `/<X in SHA-256 form>/…`, X's key not recorded →
   ALLOW.** Arm (b) can only turn a deny into an allow, so only an ALLOW row can observe it. An implementation
   without arm (b) answers DENY here and passes cases 1–5. *(Revision 2 — added after the fold; the filing seat
   measured a plant deleting arm (b) passing cases 1–5 and failing only this row.)*

None of these has a vector at either oracle, by the filing seat's report. They are requirements on the check
set, created by this fold.

---

## Cell disclosure

**Read from:** `entity-core-keystone` `d22c7c24` `2026-10-01` — `tools/scope-cell-table.py` (146 cells; 37
with a named vector, none in the rows below). The vector column is a source read of check names, not an
execution.

⚠ **The fold's change is on an operand the table does not enumerate: the FORM of the value under test.**
The table's `operand` axis varies the pattern, and its `frame` axis is the canonicalization of the pattern.
No axis varies the target's form, so no cell can see this defect. That absence is a requirement on the
scope table, not on the check set.

| cell | state | note |
|---|---|---|
| `L1-PEE-IN-literal` | `no vector` | target now canonicalized before the match |
| `L1-PEE-IN-trailingS` | `no vector` | same |
| `L1-PEE-IN-bareS` | `no vector` | an unresolvable target no longer matches `*` (§1) |
| `L1-PEE-IN-path-formstring` | `no vector` | same as `literal` |
| `L1-PEE-GX-literal` | `no vector` | **the fail-open.** §3 cases 1 and 2 |
| `L1-PEE-GX-trailingS` | `no vector` | target now canonicalized |
| `L1-PEE-GX-bareS` | `no vector` | unchanged outcome; recorded because the operand moved |
| `L1-PEE-GX-path-formstring` | `no vector` | same as `literal` |

`check_grant_covers` is not a layer of the table. Its loop changes identically (P4).

---

## §4 Impact

- **Wire:** none.
- **Implementations: breaking, in the deny direction.** A peer that matches the raw target admits a
  dispatch that is now refused. The filing seat drove five generated peers and found all five fail open in
  at least one column. **Arch has not measured `entity-core-{go,rust,py}`.** The filing seat's go column is
  their generated go peer, not `entity-core-go`.
- **Who notices:** a handler that addresses an outbound sub-dispatch in non-canonical form to a peer this one
  has never recorded. It is refused where it was admitted. §1.5 already required canonical form for that
  address.
