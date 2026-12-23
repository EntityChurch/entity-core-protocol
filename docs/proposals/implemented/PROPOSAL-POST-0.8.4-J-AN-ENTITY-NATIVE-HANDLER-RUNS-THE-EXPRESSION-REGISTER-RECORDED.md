# PROPOSAL — post-0.8.4 -J: an entity-native handler runs the expression `register` recorded

**Status:** FOLDED at `ENTITY-CORE-PROTOCOL` 0.8.4.13 — 2026-12-09 (§9). DRAFT 1 — 2026-12-08. ⛔ **A security fix to landed text.** **For build.** Behaviour. It folds when two
implementations have built it and the rows of §6 are driven at them, together with `entity-system-architecture`'s
`PROPOSAL-EXTENSION-COMPUTE-CODE-THAT-ARRIVES-AS-DATA-RUNS-WITH-NO-AUTHORITY-AND-AN-INSTALLATION-RUNS-THE-EXPRESSION-IT-AUDITED`.
That proposal closes the same defect for a compute installation and for code an evaluation reaches through the tree.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one optional field on `system/handler` (§3.7), its write in `register` (§6.2), and one check in §6.1's
entity-native dispatch.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.12`.
**Requirement:** a handler's grant runs only the body `register` installed. A party that can write the handler's
`expression_path`, and cannot `register`, cannot change what runs under that grant.
**Rests on:**
- §6.1 *Entity-native dispatch*: the grant is the expression's authority. The entity-native handler's grant is
  *"the only evidence that the code came through `register`"* (§6.2, §6.8 item 1).
- §6.8 *A hash a principal placed is never made a peer's own act by being followed later under a handler's grant*.
- §6.8 *Authority only narrows*.
- §6.2 `register`'s writes.
**Model:** P-6 — a request executes only under authority its author holds; P-13's home (§6.8) is cited for its reasoning and is not changed. No row's mechanism changes. The check is
local to the dispatching peer and refuses with a code §3.3 already has. §1.12 states no property for code a handler
runs, and this proposal does not add one (§8 item 6).
**State:** one optional field on a stored entity, written by `register` and never on the wire. No new code, status,
operation or context field. One `[MUST]`.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **J1** | **`register` records the hash of the expression bound at `expression_path`, and dispatch runs only that expression.** A binding with any other hash, or a binding where `register` recorded none, is `403 permission_denied`, and the evaluator is never invoked. Changing an entity-native handler's body is a `register` | §3.7 `system/handler`; §6.2 write 2; §6.1 *Entity-native dispatch* | `register` reads one binding; dispatch compares one hash | **behaviour** |

---

## §1 The defect

§6.1: *"When the handler manifest includes `expression_path`, dispatch evaluates the compute expression at that path."*
The steps then set `ctx.capability = handler_grant`. §6.2's write 2 stores `expression_path`, a path, and nothing
records which expression `register` saw. So the body that runs under the handler's grant is whatever is bound at that
path when a request arrives.

The core already names this threat, and closes only half of it. §6.8 item 1 refuses an entity-native handler with no
grant: *"it runs code from the tree, and its grant is the only evidence that the code came through `register`, so
without the refusal a party holding tree write at a path, and not `register`, could make tree-supplied code
dispatchable there."* The grant shows that **a handler** came through `register`. It says nothing about **which code**
did. After a valid `register`, a party holding tree write at `expression_path`, and not `register`, rebinds the path,
and its code runs under the handler's grant at the next dispatch. That is the outcome the refusal exists to prevent,
reached one step later.

**Read in the implementations, 2026-12-08.**
- go `04b454a9` loads the body by path at every dispatch (`(*Handler).EvaluateAtPath`, `ext/compute/handler.go`:
  the location index at `exprPath`, then the store) and runs it under the handler grant.
- rust `e9f088de` does the same (`dispatch_entity_native_async`, `extensions/compute/src/lib.rs`: the location index
  at the qualified `expression_path`).
- py `db02032` builds the entity-native wrapper from the stored `expression_path` (`_handler_for_tree_entity`,
  `entity_core/peer/peer.py`).
- Nothing in the three records which expression `register` saw.
- The generated peers' entity-native seam evaluates only `compute/literal`, loaded by path at each dispatch. The guides teach the rebinding as
a feature (*hot-swap*), and a check set exercises it as one.

---

## §2 From first principles

1. **`register` is the act that chooses the code.** The registrant names `expression_path` in a request the peer
   authorizes, and that request is the decision to run the expression bound there. A later write to the path is a
   different party's act, and authority to `put` at a path is not authority to `register` (§6.8 item 1's own
   reasoning).
2. **A binding is data from whoever wrote it** (§6.8, *a hash a principal placed … follows it for that caller*).
   Code is that rule's strongest case: following it is running it.
3. **Content addressing makes the record cheap.** One hash names the expression and every sub-expression it reaches
   by hash. Comparing the binding's hash with the recorded one is the whole check, and the binding keeps the entity
   held, so nothing new must be retained.
4. **Refuse rather than run the recorded expression silently.** A dispatch that ran the recorded expression while
   the path showed another would answer from code nobody can see at the handler's declared location. A refusal names
   the condition, and `register` resolves it.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| **a** | record the hash at `register`; refuse another (J1) | **adopted** |
| b | record the hash and evaluate it whatever the path holds | rejected (§2 item 4); and the entity would then need a retention of its own |
| c | require `expression_path` under the handler's own managed namespace | rejected. It moves the question to who may write there, and §6.8 *Write authority over a handler's managed namespace* already says that write is the handler's authority. That would make every such writer a registrant |
| d | run the rebound expression with no authority | rejected. A dispatch answers its caller with that expression's value, so the path's writer would choose the handler's response |

---

## §4 Proposed text

**J1 — §3.7, `system/handler`**, after `expression_path`:

> ```
>     expression:      {type_ref: "system/hash", optional: true}
>                      ; The content hash of the expression bound at expression_path
>                      ; when register ran (§6.2). Dispatch runs only that expression
>                      ; (§6.1). Absent when expression_path is absent or was unbound.
> ```

**J1 — §6.2, `register`'s write 2**, the handler entity's `data` gains:

> ```
>       expression:      bound_hash(manifest.data.expression_path)   ; absent when none is bound
> ```

**J1 — §6.1 *Entity-native dispatch*.** Between step 1 (*Verify handler grant exists*) and step 2, add:

> 2. **Run the expression `register` recorded `[MUST]`.** The binding at `expression_path` MUST have the hash the
>    handler's `expression` records. A binding with another hash, or a binding where `register` recorded none, is
>    refused **403 `permission_denied`** (§3.3) without invoking the evaluator. The code did not come through
>    `register`, and the grant is evidence only for code that did (§6.8 item 1). An unbound `expression_path` is
>    §6.1's *No runnable body*, unchanged. A handler's body is changed by `register`.

and renumber steps 2–5 as 3–6.

**§6.8 item 1**, after *"could make tree-supplied code dispatchable there"*, add: *"For the same reason a dispatch runs
only the expression `register` recorded (§6.1)."*

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §6.1 *No runnable body* | `expression_path` naming no entity → `501` | unchanged |
| §6.8 item 1 | an entity-native handler without a grant → `403 permission_denied` | unchanged; J1 extends its reason from the grant to the body |
| §6.8 *Write authority over a handler's managed namespace* | a `put` there carries what the handler follows from it | unchanged. J1 narrows what a `put` at `expression_path` carries: the body is no longer followed |
| §6.6 *Uniformity across handler shape* | dispatch outcomes do not branch on compiled vs entity-native | unchanged. J1 is a check on the body, like *No runnable body*, and it runs after the grant validation every handler gets |
| the manifest (`system/handler/manifest`) | carries `expression_path` | unchanged. The hash is read by `register`, never taken from the request |

**Regions searched**, by subject (*the handler body is pinned*, *expression changed after register*, *hot-swap*):
`ENTITY-CORE-PROTOCOL`; `entity-system-architecture`'s `specs/` and `guides/`; the pre-split design archive, full
text; the paper corpus, full text. The archive defers hash-pinning of handler bodies as *"not needed for V1"*, and
gives no authority reasoning. No region holds a rule on it.

---

## §6 Conformance — requirements a check set must meet

Driven **on the wire**: `register`, a `tree:put` at `expression_path` by a principal holding `put` there and not
`register`, then an `EXECUTE` to the handler.

| row | input | expected | control |
|---|---|---|---|
| **EN-PIN-1** rebound body | register a handler whose `expression_path` holds `literal(1)`; rebind the path to `literal(99)`; dispatch | `403 permission_denied`; nothing evaluated | without the rebinding: `1` |
| **EN-PIN-2** re-register | as EN-PIN-1, then `register` again | `99` | — |
| **EN-PIN-3** bound after `register` | register with `expression_path` unbound; bind it; dispatch | `403 permission_denied` | dispatch before binding: `501` |

---

## §7 What moves, per peer

| | go `04b454a9` | rust `e9f088de` | py `db02032` | generated peers |
|---|---|---|---|---|
| `register` records `expression` | the register write | the register write | the register write | the register write |
| dispatch compares the binding's hash | `EvaluateAtPath` | `dispatch_entity_native_async` | the wrapper `_handler_for_tree_entity` builds | the entity-native seam |
| a check set | EN-PIN-1…3; any row that swaps the body and expects the new one is restated as EN-PIN-1 | | | |

---

## §8 Review — the seven questions

1. **Rules added and removed.** One `[MUST]` (§6.1 step 2). None removed.
2. **Remove-one.** Without it, tree write at `expression_path` is the handler's grant, and §6.8 item 1's refusal
   guards a door that the next write reopens.
3. **Derivation.** §6.8 item 1's reasoning applied to the body rather than the grant, and §6.8's *a hash a principal
   placed* applied to code.
4. **Defect first.** §1, read at go and in the generated seam.
5. **The ledger.** `[MUST]`: +1. One optional stored field.
6. **Reduction verdict.** Already covered in reason by §6.8 item 1; J1 completes it. §1.12 has no property for *code a
   handler runs*. Whether it should is a question for the model, not this fold.
7. **Band and regime.** Band A: whose authority runs which code. The regime is security.

---

## §9 Folded — 2026-12-09

**J1 folds at `ENTITY-CORE-PROTOCOL` 0.8.4.13**, with `entity-system-architecture`'s
`PROPOSAL-EXTENSION-COMPUTE-CODE-THAT-ARRIVES-AS-DATA-RUNS-WITH-NO-AUTHORITY-AND-AN-INSTALLATION-RUNS-THE-EXPRESSION-IT-AUDITED`
(DRAFT 1 + Amendment 1), which folds at `EXTENSION-COMPUTE` 3.41.

| item | site |
|---|---|
| J1, the field | §3.7, `system/handler`'s `expression` |
| J1, the write | §6.2, `register`'s write 2 |
| J1, the check | §6.1 *Entity-native dispatch*, step 2; steps renumbered 3–6 |
| J1, the reason | §6.8 item 1, its last sentence |

**The fold condition, as met: built at three kernels**, each an ancestor of its `dev`: go (oracle `a72593ae`), rust
`989f8b93`, py `37c7d0d`. EN-PIN-1…3 pass at each, at SHA-256 and SHA-384, on the reference oracle at `a72593ae`;
each was red at its kernel's parent. `en_pin_reregister_runs_new_body` passes at each.

**What building it settled, read and unchanged:** an unbound `expression_path` is §6.1's *No runnable body*, `501`. Two
kernels answered `404` there before the build; both answer `501` now. A builder that registers an entity-native handler
from an unnamed manifest registers it under its pattern, so the handler has a stored `system/handler` to pin.

**Generated implementations:** none has built J1. Their entity-native dispatch runs whatever is bound at the path, and
the oracle's EN-PIN rows are red there until they build it.

## Cell disclosure

**Read from:** `entity-core-keystone` `a4bae8cd` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's 138 cells are relations of `check_permission` (42), `check_path_permission` (32) and
`scope_subset` (64). J1 compares a stored hash with a binding at entity-native dispatch. It calls none of the three and
moves no code a cell names.

