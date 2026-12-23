# PROPOSAL — the id-scope pin never reached the pseudocode: `matches_scope` and `scope_subset` canonicalize what §5.2 forbids canonicalizing

**Status:** **FOLDED 2026-09-09 as `0.8.2.16`.** Reference proposal, written after the fold.

> **The sweep §5 proposes was RUN before folding, and it is complete for this rule.** 14
> `canonicalize` call sites in `ENTITY-CORE-PROTOCOL`: two in `matches_scope` and two in
> `scope_subset` were the defect; `dispatch_path`, `check_resource_scope`, `is_covered_by`,
> `check_path_permission` and `canonicalize`'s own definition are all genuinely path-scope and
> correct. **No third site.** That bounded, completable result is the argument for the enforcement
> point — a term grep would have returned nothing at all, because none of these blocks contains the
> words *scope type*, *literal identifier* or *conformance defect*.
>
> **One thing the sweep corrected in this proposal's own reasoning:** an early read of `grant_subset`
> saw `scope_subset` called on handlers, operations and resources and concluded the `peers` dimension
> was **unchecked during delegation** — a much larger finding. It is checked; the call sits four
> lines below the other three, with the `{include: [local_peer_id]}` default applied to both sides.
> **A three-line grep window manufactured a missing security check.** Read the block, not the match.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §5.2 `matches_scope` and §5.5a `scope_subset`.
**Would land as:** the arch-managed fourth component. **One edit, two sites.**
**Finding IDs:** **F49** and **F50**, filed separately by the conformance-anchor seat as *"a spec
defect"* and *"a ruling owed."* **They are one defect.** Nothing needs ruling — §5.2's prose already
ruled it and calls the alternative a conformance defect by name.

---

## 1. The rule is landed and unambiguous

`ENTITY-CORE-PROTOCOL` §5.2, **Scope types** (0.8.1, F40):

> The `matches_scope` algorithm (§5.2) accesses these fields structurally but matches each dimension
> **by its scope type**: `path-scope` values (handlers, resources) are canonicalized to absolute
> paths (§1.4) before comparison; `id-scope` values (**operations, peers**) are compared as literal
> identifiers. The two MUST NOT be interchanged — a path dimension matched literally, **or an id
> dimension canonicalized, is a conformance defect.**

The **id-scope pattern grammar** paragraph immediately below restates it normatively: id-scope
**MUST NOT** apply the §5.4 path transforms, and *"applying it to `id-scope` is the F40 defect."*

## 2. Both normative code blocks do exactly what the prose forbids

**§5.2 `matches_scope`** — its own comment declares the error:

```
matches_scope(value, scope, local_peer_id):
  ; Uniform scope check for all grant dimensions.        <-- the defect, stated
  for pattern in scope.include:
    if matches_pattern(canonicalize(value, local_peer_id),
                       canonicalize(pattern, local_peer_id)):
```

`canonicalize` is applied **unconditionally, to both value and pattern**, in the include arm and
again in the exclude arm. There is no scope-type branch anywhere in the function.

**And it is called on all four dimensions**, id-scope and path-scope alike — `operations` and
`peers` among them, at three separate call sites in §5.2 and §6.5. *"Uniform"* is precisely the
property §5.2's prose spent two paragraphs prohibiting.

**§5.5a `scope_subset`** — the same defect, on delegation:

```
scope_subset(child_scope, parent_scope, local_peer_id):
  for child_pattern in child_scope.include:
    cc = canonicalize(child_pattern, local_peer_id)
    if not any(matches_pattern(cc, canonicalize(pp, local_peer_id))
               for pp in parent_scope.include):
```

Called on `handlers`, **`operations`** and `resources`. The `operations` argument is id-scope.

## 3. Why this is not cosmetic, and the failure is invisible

An implementation reading the prose is conformant; one reading the pseudocode is not, and **the
pseudocode is what gets transcribed.** The measured instance is a generated peer that had exactly
this and **failed in both directions at once** — an `include` over-granted (a path-form pattern
matched a bare identifier it should not have) and an `exclude` over-denied — *and neither is visible
while both are present*, because the over-grant and the over-deny partially mask each other's
symptoms. That is the `ALLOW`-bug class §5.2's own parenthetical names.

**`scope_subset`'s arm is worse than `matches_scope`'s** because it governs **delegation**: a
child grant judged a subset of its parent under the wrong matcher widens authority down a chain, and
the chain is exactly where nobody re-checks.

## 4. The edit

Both functions take the dimension's **scope type** and branch on it. The prose already specifies the
two behaviours precisely, so this is transcription, not design:

- **`path-scope`** (`handlers`, `resources`) — canonicalize value and pattern, then `matches_pattern`,
  exactly as today.
- **`id-scope`** (`operations`, `peers`) — compare the **raw value as a literal string**, with the two
  wildcard forms the grammar paragraph allows: bare `*`, and a trailing `/*` matching by literal
  segment-prefix. **No** §5.4 transforms — no leading-`/` universal-scope reading, no `/*/` interior
  peer-wildcard, no peer-relative qualification.

`matches_scope`'s `; Uniform scope check for all grant dimensions` comment is deleted; it is the
sentence that taught the defect.

**No conformance row is added** — §9.1's F40 row already covers the rule. What changes is that the
normative pseudocode stops contradicting it.

## 5. The class, and the enforcement point this earns

**This is the third instance in one week of one failure mode: a rule ruled in PROSE whose normative
PSEUDOCODE was never swept.**

| Instance | Prose home | Pseudocode that never took it |
|---|---|---|
| the `system/peer` hashable basis (`0.8.2.15`) | §3.5's type system + its `MUST NOT` | §4.6's `peer_entity` block |
| **this** | §5.2's Scope-types + grammar paragraphs | §5.2 `matches_scope`, §5.5a `scope_subset` |
| unknown-field preservation (`0.8.2.10`) | one rule, thirteen homes | two `ENTITY-CBOR-ENCODING` blocks at the wrong strength |

**A pseudocode block shares none of its governing rule's vocabulary.** It contains `canonicalize`,
`for`, `return` — not *scope type*, not *literal identifier*, not *conformance defect*. So neither a
subject enumeration nor a literal-string grep reaches it: the first looks for documents that argue
about the rule, the second for documents that state it, and a code block does neither. It *executes*
it.

> ***The enforcement point, and its virtue is that it is finite:*** **`ENTITY-CORE-PROTOCOL` contains
> ~40 pseudocode blocks.** One pass, block by block, each read against the prose rule that governs
> it, would have caught all three rows above. That is a bounded, completable sweep — unlike the
> literal-grep habit it complements, which is unbounded and still misses this class entirely.
> **Proposed as a standing pre-fold step for any normative change, and as a one-time sweep now.**
