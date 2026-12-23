# PROPOSAL — post-0.8.3.38 -D: `validate` has one request type and one result type, both the core's, and `system/envelope` matches its twin

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.11 (2026-12-08; §7), as DRAFT 1 with Amendment 1.** Was: DRAFT 1 — 2026-11-27, **Amendment 1 — 2026-11-27 (§6): §9.5 is a home, and it gains the type handler's class**. **Note — 2026-12-06:** D4 lands with
`PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND` E2b, where
`system/envelope` extends `core/envelope`; Amendment 1's class is stated there for the signature handler too. For build. It folds when two implementations publish §3 below and a check set that
measures descriptors against the core's type blocks reads `validate-request`, `validate-result`, `violation` and
`system/envelope` with no difference at either.
**Tier:** core.
**Requirement:** each type name has one block, and that block agrees with every other text that defines the same
name.
**Proposes:** edits to `ENTITY-CORE-PROTOCOL` §3.10 (`system/type/validate-request`, `system/type/validate-result`,
and `system/type/violation` moved in) and §3.1.1 (`system/envelope`), with the matching `ENTITY-NATIVE-TYPE-SYSTEM`
Appendix B entries. **Extension target:** `EXTENSION-TYPE` §8.3–§8.5 become references to §3.10, and its §2.3
pseudocode reads `type_name`.
**Origin:** a check set that measures every peer's published types against the specification's own type blocks.
It found one name defined two ways (`validate-result`), one field under two names (`validate-request`), and one
block that disagrees with the sentence beneath it (`system/envelope`). Read against 0.8.3.38.
**Layer:** §3.10 *Types Handler Types* · §3.1.1.
**State:** changes published type definitions. Changes no byte an implementation that follows `EXTENSION-TYPE`
emits for `validate-result`. Renames one request field.
**Rests on:** §6.2 (the types handler's `validate` is the core's operation, SHOULD) · `SPECIFICATION-FORMAT` §8.2
(an extension does not redefine a core type) and §8.4.2 (nor restate one) · §3.1 (`system/protocol/envelope`) ·
`ENTITY-CBOR-ENCODING` §5.3 (`included` is absent when it has no entries).
**Term:** none new.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **D1** | `validate-request` names its type `type_name`, **optional**; absent, the entity's own `type` is used; both absent is `400 invalid_request` | §3.10 |
| **D2** | `validate-result` is `{valid, violations?, unevaluated_fields?}`. `errors` is removed | §3.10 |
| **D3** | `system/type/violation` is a core type, `{field, kind, constraint?, reason}`. The core's `validate` reports only `kind: "structural"`; `constraint` and `unknown_constraint` are the type extension's | §3.10 |
| **D4** | `system/envelope`'s `included` is `optional: true`, as its section says it is | §3.1.1 |

## §1 The question

**`validate` is the core's operation** (§6.2). `EXTENSION-TYPE` re-registers it with constraint checking added, and
in doing so restates both its types in a different shape:

| | core §3.10 | `EXTENSION-TYPE` §8.3–§8.4 |
|---|---|---|
| request: the type to check against | `type_name`, required | `type_path`, optional; absent, `entity.type` |
| result: what failed | `errors: [string]` | `violations: [system/type/violation]`, `unevaluated_fields: [string]` |

One name, two shapes. A peer that validates against §3.10 refuses what a peer following §8.3 sends, and a caller
reading `errors` finds nothing in a result built under §8.4. `SPECIFICATION-FORMAT` §8.2 and §8.4.2 already forbid
the restatement, so the defect is not which shape is better. It is that there are two.

**`system/envelope`** is declared with `included` required. The sentence under the block says it is *structurally
identical to `system/protocol/envelope`*, whose `included` is optional and *absent when it has no entries*.
`ENTITY-CBOR-ENCODING` §5.3 says the same, and so does `core/envelope` in `ENTITY-NATIVE-TYPE-SYSTEM` §5. The block
is the outlier.

## §2 From first principles

- **The owner of an operation owns its types.** `validate` is the core's, so its request and result are §3.10's. An
  extension that adds checks adds a value to a closed set the core defines (`kind`), not a second result type.
- **The field names a type, so it is `type_name`.** Its value is a `system/type/name`, and the core's examples already
  send `type_name`. `type_path` names something it does not hold.
- **The type to check against defaults to the entity's own.** Every entity names its type, and checking it against
  that type is the common case. A required field would make every caller repeat it. The field exists for the other
  case: checking an entity against a type it does not claim. With both absent there is nothing to check against.
- **A diagnostic a caller can act on is structured.** `errors: [string]` cannot say which field failed or whether the
  check ran at all. `violation.kind` separates *the value does not satisfy the type* from *the validator could not
  evaluate this check*, and that is the distinction a caller decides on. A core validator meets only the first kind:
  a field missing or of the wrong type. That is why the type belongs in the core, with the other two kinds reserved
  for the extension that can produce them.
- **`valid` is the cross-peer answer. The rest is diagnostic.** Two conformant validators MUST agree on `valid` for a
  check both can evaluate. They need not produce the same `reason` text.

## §3 Proposed text

**§3.10, replace the two blocks with:**

```
system/type/validate-request := {
  fields: {
    entity:    {type_ref: "core/entity"}                       ; the entity to validate
    type_name: {type_ref: "system/type/name", optional: true}  ; absent: entity.type
  }
}

system/type/validate-result := {
  fields: {
    valid:              {type_ref: "primitive/bool"}
    violations:         {array_of: {type_ref: "system/type/violation"}, optional: true}
                        ; absent when valid is true
    unevaluated_fields: {array_of: {type_ref: "primitive/string"}, optional: true}
                        ; fields the validator could not interpret; absent when none
  }
}

system/type/violation := {
  fields: {
    field:      {type_ref: "primitive/string"}                 ; the field where the check failed
    kind:       {type_ref: "primitive/string"}                 ; "structural" · "constraint" · "unknown_constraint"
    constraint: {type_ref: "system/type/name", optional: true} ; the constraint type that failed; absent for structural
    reason:     {type_ref: "primitive/string"}                 ; for a person; not compared across peers
  }
}
```

**§3.10, after the blocks, add:**

> **`type_name` absent means the entity's own type `[MUST]`.** With `type_name` and `entity.type` both absent, the
> answer is `400 invalid_request`. **`kind` is a closed set.** The core's `validate` reports `structural` only: a
> required field absent, or a field not of its declared type. `constraint` and `unknown_constraint` are reported by a
> validator that runs constraints (`EXTENSION-TYPE`). **Two validators agree on `valid`** for every check both
> evaluate. `reason` is for a person and is never compared.

**§3.1.1, `system/envelope`:** `included: {map_of: {type_ref: "core/entity"}, key_type: "system/hash", optional: true}
; absent when it has no entries`.

**`ENTITY-NATIVE-TYPE-SYSTEM` Appendix B:** the same four definitions.

**`EXTENSION-TYPE`:** §8.3, §8.4 and §8.5 each become one line naming `ENTITY-CORE-PROTOCOL` §3.10 as the type's home.
§2.3's `resolve_type(params.type_path or entity.type)` reads `params.type_name`. Its constraint rules, and its mapping
from a constraint's outcome to `kind`, stay where they are.

## §4 The checks this moves

| row | asserts | mode |
|---|---|---|
| **D-a** | each peer's published `validate-request`, `validate-result`, `violation` and `system/envelope` match §3.10 and §3.1.1 | descriptor census, one peer |
| **D-b** | `validate` with `type_name` absent checks the entity against its own `type` | one peer |
| **D-c** | `validate` with `type_name` and `entity.type` both absent answers `400 invalid_request` | one peer |
| **D-d** | an entity missing a required field: `valid: false`, one violation, `kind: "structural"`, `field` naming it, at two peers | two peers |

## §5 What each implementation changes

Every implementation that follows `EXTENSION-TYPE` §8.3 renames one request field, `type_path` to `type_name`. Its
result type is already §3's. An implementation that publishes `errors` removes it.

## §6 Amendment 1 (2026-11-27): §9.5 is a home, and it gains the type handler's class

A review of DRAFT 1 found that D3 makes `system/type/violation` a core type and never names §9.5's Core Type Floor,
which §9.0 scores `type_system` against and every implementation pins by count. **Re-reading §9.5 for it showed that the
gap predates this proposal:** §3.10 already defines `system/type/validate-request` and `system/type/validate-result` as
core blocks, and neither is among the floor's 54. The `system/type` handler is a SHOULD (§9.0, §9.2), so a core peer
that registers it publishes types the floor says it SHOULD NOT publish, and a peer that does not register it has no
need of them. The floor has no class for a SHOULD handler's types.

**Added to §3 (homes):** §9.5 gains one class after *Type-system bootstrap*:

> **Type handler (3), when `system/type` is registered** — §3.10: `system/type/validate-request`,
> `system/type/validate-result`, `system/type/violation`. Required at a peer that registers the `system/type`
> handler, and matched-if-present at one that does not.

The floor stays **54 unconditional types**. The oracle-scoring paragraph names the conditional class. **And three
counts are corrected in the same edit:** §9.5's header and total say 54, and its *Full-peer publication*, *Oracle
scoring* and *Publication semantics* paragraphs say 53. The listed classes sum to 54, so the three are stale.

## §7 Folded — 2026-12-08

**D1–D3 and Amendment 1 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.11**, with D4 as
`PROPOSAL-POST-0.8.4-E-RENEW-IS-SIGNED-EACH-FLOOR-TYPE-HAS-ONE-DEFINITION-AND-THE-LIVE-TREE-IS-TYPE-BLIND` E2b, in one
revision with that proposal and `PROPOSAL-POST-0.8.4-A-NINE-AUTHZ-READINGS-THE-ORDER-DECIDES-AND-EVERY-MINT-REFUSES-AN-EMPTY-GRANT`.
`EXTENSION-TYPE`'s references and its §2.3 pseudocode fold in `entity-system-architecture`'s companion.

**The fold condition, as met — in the form that can precede the fold.** Three ground-up kernels publish §3's request
type and read `type_name` (go `841dd826`, `ValidateRequestData.TypeName`; rust `0d9cf050`, `type_name`; py `b95db7b`,
`type_name`), and each answers both-absent `400 invalid_request`. Their result types were already `EXTENSION-TYPE`
§8.4's, which §3 adopts. The core oracle's descriptor census holds `validate-request` and `validate-result` open until
this fold, warning rather than failing on a difference from `0.8.4.10`'s blocks; one kernel's two warnings there are
the new shape measured against the old block. **The census against the folded blocks is not yet run**: it is the
oracle's re-pin to 0.8.4.11, and this record does not claim it. **Generated implementations:** none of the five
implements `validate`, an optional operation (§9.3, type system Level 2); each registers the `system/type` handler, so
Amendment 1's class binds its publication.

**Where it landed:** §3.10 (the three blocks and the paragraph); §3.1.1 (`system/envelope` extends `core/envelope`,
E2b); §9.5 (the conditional class, stated for `system/type` and `system/signature` together, beside the 54);
`ENTITY-CORE-CONFORMANCE-SUITE.md` §5 (oracle scoring names the class); `ENTITY-NATIVE-TYPE-SYSTEM.md` Appendix B (each
of the four a reference to its home, which E2a's one-home rule makes of every core-home type).

## Cell disclosure

**Read from:** `entity-core-keystone` `78ce9994` `2026-12-08` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** D1–D4 cross no cell of the scope table: they are type publication and an optional operation's request and result.
**No cell's relation or answer moves.**

