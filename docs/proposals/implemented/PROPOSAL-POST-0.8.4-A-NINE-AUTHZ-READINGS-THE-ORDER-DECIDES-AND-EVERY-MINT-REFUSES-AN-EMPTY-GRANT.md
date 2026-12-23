# PROPOSAL — post-0.8.4 -A: nine authorization readings — the order decides, and every mint refuses an empty grant

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.11 (2026-12-08; §7), as DRAFT 1.** Was: DRAFT 1 — 2026-12-06. **For build.** Rulings on CSF-78 … CSF-86, the readings an independent check set's
authorization category found where `0.8.4` answers one input two ways. Six are corrections: the normative home already
decides, and a restatement or a description says otherwise. One (CSF-82) is answered by
`PROPOSAL-POST-0.8.3.39-A-THE-FLOOR-IS-AN-INVENTORY-EVERY-ROW-HAS-AN-ID-AND-A-CHECK-SET-NAMES-THE-ROW-IT-DRIVES` and
moves no text here. Two move an obligation: **R4** (a capability that covers the handler is answered `403` on its
resources) and **R8** (`request` refuses an empty grant, as every other mint does). **Note — 2026-12-06:** R9 is
one rule with `PROPOSAL-POST-0.8.4-C-WHERE-A-COPY-DISAGREES-WITH-ITS-HOME-THE-HOME-GOVERNS-AND-FOUR-PLACES-NEEDED-A-RULING`
row 6, and lands once, as `PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND`
E6. R8's input is an empty validity interval (`ttl_ms: 0`), not an empty grant scope.
**Proposes:** eight text edits to `ENTITY-CORE-PROTOCOL` `0.8.4` (§2): the refusal code for each of nine authorization
inputs that the text answers two ways, and one added refusal at `request`.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Model:** none needed for P-6, which it touches through §5.2. No ruling admits a request that `0.8.4` refuses: R1, R3,
R4 and R9 choose between two refusal codes, and R8 adds a refusal. A model of the request order that asserts codes is a
consumer (§4).
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4` — §1.5, §5.2, §5.5, §6.2, §6.7, §7.3, §9.0, §9.1.
**Requirement:** one input, one `(status, code)` at every conforming peer (§5.2: *"so one bad request gets one code
everywhere"*).
**Origin:** an independent check set for `0.8.4`, written from the pinned text alone, ran its authorization items at
five peers of four lineages and logged each place the text did not decide an item's outcome.

## §0 The verdict

| # | finding | ruling | kind |
|---|---|---|---|
| **R1** | CSF-78 · a revoked root presented out of its scope | **`403 capability_denied`.** §5.2's order is the home: scope precedes revocation, and *"MUST emit the first failing step's code"*. §9.1's row is corrected | correction |
| **R2** | CSF-79 · `0xFE` is allocated, and the text calls every allocated code one byte | **Key type 254 is the varint `0xFE 0x01`.** §7.3's encoding is the rule; the one-byte sentences are descriptions written before `0xFE` was allocated, and are corrected | correction |
| **R3** | CSF-80 · an interior granter that does not resolve | **`403 capability_denied`.** The links are tested from the leaf, each in §5.5's order, and the first failing test decides: the leaf's granter test fails before its parent's grantee test is reached. §5.2 states the order it leaves implicit | correction |
| **R4** | CSF-81 · a capability that covers the handler and operation, but not the resource or the peer | **Resource arm: `403 capability_denied` `[MUST]`.** **Peers arm, and a capability that does not cover the handler: `404` MAY mask**, consistently | moves an obligation |
| **R5** | CSF-82 · vector ids | **`CORE-` is the prefix**, by `-39-A` and `SPECIFICATION-FORMAT` §8.5a. §5.2a's `AUTHZ-*` names are one instrument's vectors, not requirement ids; `-39-A`'s conversion replaces that sentence with row ids. Nothing here | answered elsewhere |
| **R6** | CSF-83 · §9.0's ROLE `capability_revoked`/401 carve-out | **Deleted.** Revocation is `403 capability_revoked` everywhere (§3.3), and `EXTENSION-ROLE` uses that code. The handler-routing half of the carve-out stands | correction |
| **R7** | CSF-84 · which row `chain_mid_link_expiry_denied` pins | **No text change.** A leaf that expires later than its parent fails attenuation at the chain step (§5.6), `403 capability_denied`, before validity. A link expired by time cannot sit under a live leaf except through that failure; per-link validity is isolated by an empty interval on the interior link, `403 capability_expired` (§5.5) | no change |
| **R8** | CSF-85 · `request` with `ttl_ms: 0` | **`403 capability_expired`.** `request` is a mint, and §6.2 rule 2 binds it too | moves an obligation |
| **R9** | CSF-86 · an empty interval that starts in the future | **`403 capability_expired`.** An empty interval is valid at no instant, so it is expired whatever its start. §5.5's prose says so; the pseudocode already does | correction |

## §1 Why each is answered this way

**R1.** §5.2's order is `[MUST]` and puts scope before validity and validity before revocation, and its stated reason
covers this case: no earlier step's code depends on state the caller cannot see. §9.1's row calls itself a restatement
of §5.1 and §5.5, and neither orders scope against revocation. A restatement that disagrees with its home is the
restatement's defect. The row's two conditions are revocation and a dropped record: revocation precedes the issuance
record, so a revoked root is `capability_revoked` with its record held or dropped. That stays.

**R2.** §7.3: *"An encoder emits the minimal encoding of a varint and a decoder refuses any other."* A single byte `0xFE`
has its continuation bit set, so it is not a complete varint. Two readers that take the one-byte sentences literally and
two that take §7.3 literally disagree on the readability of the same peer-id in both spellings. A rule outranks a
description, and the descriptions (§1.5's *"all fall in the single-byte range"*, its *"`0xFE` is `0xFE`"*, §7.3's
*"all < 128"*) became false when the seed table allocated `0xFE`.

**R3.** §5.2 fixes the chain step's first three parts (the leaf's grantee tests, collection, `minted_under`), then says
*"then every other link test"* in no order. Two readings answer one chain `401` and `403`. §5.5's loop already has an
order (per link from the leaf: signature, grantee, validity, delegation), and collection already uses the same principle
(*"the first failing link from the leaf decides"*). R3 states it once for the rest. The `401` annotation on the grantee
test gives that test's code when it is the test that fails; it does not make it outrank an earlier one.

**R4.** The masking option protects *"a path the caller is not authorized to know exists"*, and its MUST names one case
the caller already knows: a capability covering the handler for another operation. A capability covering the handler
for **the same** operation on other resources knows it more directly: it can call the handler and be answered. So the
MUST is stated by the general condition, **the presented capability covers the resolved handler at this peer**, for any
operation. A capability whose `peers` excludes this peer authorizes nothing here, so it learns nothing it may not be
hidden from; neither does one that does not name the handler. Both stay under the MAY, and §6.7's consistency rule
applies.

**R6.** Since `0.8.3.26` no profile has a `401` revocation code, and the extension the carve-out names uses `403`. A check
that expects the old code is wrong under every profile, not skipped under one.

**R7.** Measured on the vector as one oracle builds it: the middle link expired, the leaf valid for an hour, so the
leaf's `expires_at` is later than its parent's and the chain step refuses it. That is a real row (attenuation), and it is
the row the name pins. It does not isolate per-link validity. No construction by `expires_at` alone can, because a leaf
expiring with or before an expired parent is itself expired. An empty interval on the interior link can.

**R8.** §6.2's *Mints at a caller's request* says *"`request` says so above (step 3), and this paragraph says it of every
other mint"*, and `request`'s step 4 says *"The mint succeeds"* of a clamped request. So `ttl_ms: 0` (and, within skew,
a presented capability whose `expires_at` is already past `created_at`) mints at `request` and is refused at every other
mint. Rule 2's reason decides it: *"a peer never stores a grant that is already empty."* `request` mints a root this
peer signs, and a peer holds the issuance record of every root it signs (§5.1). An empty `request` token is exactly a
stored grant that is already empty. §5.6's *"`ttl_ms == 0` means expire immediately, not 'no bound'"* stands: `0` is
still a defined bound, and the bound it defines is empty. CAP-6's sentence about such a token stays true as a reader's
rule, for a token from anywhere.

**R9.** §5.5's predicate: valid iff `start < end` and `start − S ≤ now < end + S`. An empty interval fails the first
conjunct at every `now`. *Not yet valid* tells a caller to retry later, and no later succeeds. The pseudocode tests
`start >= end` before `t < start − S`; the prose lists both codes without an order. §5.5's `created_at` test (0.8.3.42)
still precedes both.

## §2 The delta, by section

1. **§1.5**, the paragraph after the peer-id layout: replace *"The currently allocated `key_type` codes all fall in the
   single-byte range (e.g., Ed25519 = `0x01`); `hash_type` values likewise (identity-multihash = `0x00`, SHA-256-form =
   `0x01`). On-wire encoding is byte-for-byte identical to a 1-byte fixed-width field for these values."* with *"Every
   allocated code below `0x80` encodes as one byte (Ed25519 = `0x01`; identity-multihash = `0x00`, SHA-256-form =
   `0x01`), byte-for-byte identical to a 1-byte fixed-width field. `0xFE` (experimental-test) encodes as two,
   `0xFE 0x01`."* And in the wire-format list, replace *"`0xFE` is `0xFE`."* with *"`0xFE` is `0xFE 0x01`."*
2. **§7.3** *Multicodec-style varint encoding*: replace *"The currently allocated code values are all < 128 and encode
   byte-for-byte identically to a 1-byte fixed-width field"* with *"Allocated codes below 128 encode byte-for-byte
   identically to a 1-byte fixed-width field, and `0xFE` encodes as `0xFE 0x01`"*.
3. **§5.2** *The order*, the chain-step paragraph: replace *"Then the `minted_under` test, over that collection; then every
   other link test."* with *"Then the `minted_under` test, over that collection; then every other link test, link by link
   from the leaf, each link's tests in §5.5's order (signature, grantee, validity, delegation): the first failing test
   decides."*
4. **§5.5** *Validity*: replace *"Below `start − S` is not yet valid (**403 `capability_not_yet_valid`**); at or past
   `end + S`, or an empty interval, is expired (**403 `capability_expired`**)."* with *"An empty interval is expired
   (**403 `capability_expired`**) whatever its start. Otherwise, below `start − S` is not yet valid (**403
   `capability_not_yet_valid`**), and at or past `end + S` is expired."*
5. **§6.2** `request` step 4, after *"If no value is defined, `expires_at` is null."*: add *"If `expires_at` is not later
   than `created_at`, the mint is refused, **403 `capability_expired`** (rule 2 of *Mints at a caller's request*)."* And in
   that paragraph replace *"`request` says so above (step 3), and this paragraph says it of every other mint"* with
   *"`request` says so above (steps 3 and 4), and this paragraph says it of every other mint"*.
6. **§6.7** *Masking option*: replace *"A caller whose presented capability covers the handler for another operation
   knows that the handler exists, so under that capability its denied operation is `403 capability_denied` `[MUST]`"*
   with *"A caller whose presented capability covers the resolved handler at this peer, for any operation, knows that
   the handler exists, so under that capability a denial is `403 capability_denied` `[MUST]`, whether the capability
   fails on the operation or on the resource"*.
7. **§9.0**, the `security` and `authz` bullet: replace *"any check that routes through an extension-specific handler
   (`system/subscription`, `system/role`) or expects an extension-specific code (ROLE §5.5 `capability_revoked`/401) is
   skipped"* with *"any check that routes through an extension-specific handler (`system/subscription`, `system/role`) is
   skipped"*, and replace *"three per-check carve-outs"* with *"two per-check carve-outs"*.
8. **§9.1** *Issuance records*: replace *"a root with a marker is refused `403 capability_revoked`, with its record
   re-bound and with its record dropped, including when the request is also out of the root's scope (the two-condition
   row);"* with *"a root with a marker is refused `403 capability_revoked`, with its record re-bound and with its record
   dropped (the two-condition row); out of its scope as well, it is refused with scope's code (§5.2's order);"*

## §3 The checks this moves

| finding | arm | before | after |
|---|---|---|---|
| CSF-78 | a revoked root, out of scope | `capability_denied` PASS, `capability_revoked` inconclusive | `capability_denied` only |
| CSF-79 | a `0xFE` peer-id | the two-byte spelling driven | both spellings driven: two-byte admitted as 254, one-byte read as §7.3 reads it |
| CSF-80 | an interior granter omitted | `403` PASS, `401` inconclusive | `403 capability_denied` only |
| CSF-81 | a capability covering the handler and operation, not the resource | `404` inconclusive | `403 capability_denied` only |
| CSF-81 | the handler and peers arms | consistent `404` accepted | unchanged |
| CSF-85 | `request` with `ttl_ms: 0` | not driven | `403 capability_expired`, and nothing stored |
| CSF-86 | an empty interval starting in the future | `capability_expired` | unchanged |

## §4 Consumers

The kernels (R4 and R8 move what a peer emits; R3 pins an order a peer may not have chosen) · the core oracle (its
authorization checks, and R7's note on what one vector isolates) · the independent check set (every arm in §3) · the
formal models, where they model the request order or `request`'s mint.

## §5 Open, for review

- **Q1.** R4 states the masking MUST by coverage of the handler. Is there a case where a capability covers the handler at
  this peer and a peer must still be able to hide it? None is known; a reviewer who has one brings it.

## §6 Fold conditions

R1, R2, R3, R6 and R9 are corrections: they move the text to what its normative home already requires. They fold when one
kernel and the check set confirm the arm reads as the home says. **R4 and R8 fold when two kernels have built them and
the arms in §3 agree across implementations.**

## §7 Folded — 2026-12-08

**R1–R4, R6, R8 and R9 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.11**, in one revision with
`PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND` (E2–E8) and
`PROPOSAL-POST-0.8.3.38-D-VALIDATE-HAS-ONE-REQUEST-AND-ONE-RESULT-AND-BOTH-ARE-THE-CORE-S`. R9 lands as E6, once. R5 and
R7 move no text. Q1 drew no case in review.

**The fold condition, as met:**

- **R4 and R8: three ground-up kernels built them** (go `841dd826`, rust `0d9cf050`, py `fd88cc9`; R4 needed no code at
  go or rust, which never masked, and was already so at py), each an ancestor of its `dev`, read in go
  `ROUTING-2026-12-08-b-entity-system-architecture-GO-IS-AT-0-8-4-10-EXIT-0-BOTH-FORMATS-THE-THREE-ROWS-ARE-BUILT-HERE-AND-ROWS-2-TO-10-ARE-BUILT-AT-ALL-THREE-KERNELS-FOLD-THEM`
  §3. Each kernel's gate ran exit 0 after them (go oracle `86efe8e0`; rust `8e6cee28`, py `86ca278`).
  `authz_resource_not_covered_403_not_404` and `request_ttl_zero_and_overflow` pass on the wire.
- **The corrections** (R1–R3, R6, R9) read as their homes say at every kernel; R9's empty interval is
  `capability_expired` at all three and at five generated peers.
- **Generated implementations:** five peers from one generator built R4 and R8 and measure 0 F (their
  build report, 2026-12-08). One lineage. No row there drives R4's `404` mask.

**Where each edit landed.** Since `0.8.4`, the suite's scoring moved to `ENTITY-CORE-CONFORMANCE-SUITE.md`:

| item | sites |
|---|---|
| R2 | §1.2's sentence on the codes its table names; §1.5's wire-format list; §7.3 |
| R3 | §5.2 *The order*, the chain step: link by link from the leaf, each link's tests in §5.5's order |
| R4 | §6.7 *Masking option*: the MUST is stated by coverage of the resolved handler |
| R6 | no edit: `ENTITY-CORE-CONFORMANCE-SUITE.md` §2 already states the carve-out by subject, with no `401` |
| R8 | §6.2 `request` step 4, and *Mints at a caller's request* names steps 3 and 4 |
| R1 | `ENTITY-CORE-CONFORMANCE-SUITE.md` §8, *Issuance records* |
| R9 | §5.5 *Validity* and §5.2 step 4 (E6) |

## Cell disclosure

**Read from:** `entity-core-keystone` `78ce9994` `2026-12-08` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**R4 changes the code a denial answers, not a relation.** A capability that covers the resolved handler and fails on
the resource answers `403 capability_denied`, never a mask. It crosses L1's resource-include cells at their denial:

| cell | state | by |
|---|---|---|
| `L1-RES-IN-concrete` | `driven` | `authz_resource_not_covered_403_not_404`, on the wire at three kernels and five generated peers |
| `L1-RES-IN-trailingS` | `named-vector-not-driven` | `resource_scope_denied` drives the relation; no row drives the code under a handler-covering capability at this operand |
| `L1-RES-IN-Sinterior` | `named-vector-not-driven` | as above |
| `L1-RES-IN-bareS` | `named-vector-not-driven` | as above |
| `L1-RES-IN-NEVER_MATCH` | `named-vector-not-driven` | as above |

R1, R3, R8 and R9 decide codes at the chain and validity steps and at a mint, which the scope table does not carry.
R2 is an encoding. **No cell's relation moves.**

