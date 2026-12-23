# PROPOSAL — post-`0.8.3.30` D: an address names a peer or is refused, and a removal of nothing is not found

**Proposes:** an amendment of `0.8.3.30` §3.6 and §5.2 (`extract_peer`) and §6.3 (`put`'s removal, and the order of
`put`'s checks), and of
`EXTENSION-TREE` §2 and Appendix A (`entity-system-architecture`), which restate §6.3.
**Status:** **FOLDED 2026-11-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.31`** (with `ENTITY-NATIVE-TYPE-SYSTEM` 4.11), at DRAFT 4. Built at the reference implementation and at both other reference implementations under its gate (exit 0 at every seat), and measured at the conformance anchor: `942 · 0F` on all five of its peers, executed set `1634746f…`. **Was:** **DRAFT 4, 2026-11-03.** DRAFT 4 states the satisfaction mode of one §4 row; nothing to build (amendment
log). DRAFT 3 places `put`'s admission: after the path check, before the
precondition. DRAFT 2's *"After admission"* read as admission first (amendment log). DRAFT 2 orders `put`'s checks: the path check runs before anything that reads
the tree at the path, the `expected_hash` precondition included, for a write as for a removal. DRAFT 1's item 2 put
the precondition first, which contradicted its own §1 (amendment log). From the conformance anchor's review of the
stabilization fold: F195 (the peer a fully-qualified uri targets when its authority is not a peer_id) and F191 (what
a removal answers). Neither is a design change. Each rules an input the text left open, where conformant
implementations already answer differently.
**Next:** the reference implementation builds it with C DRAFT 8, the other two reference implementations build it with
C, and the conformance anchor measures. It folds with `PROPOSAL-POST-0.8.3.30-B-ONE-FLOOR-PEER-REACHES-EVERY-OTHER-AND-THE-CORE-STABILIZES-ON-IT`
and `PROPOSAL-POST-0.8.3.30-C-A-SIGNATURE-MEANS-WHAT-ITS-MATH-SAYS-AND-THE-INVARIANT-POINTER-IS-WHERE-YOU-LOOK`.
**Configuration space:** no change.
**Research:** none. Both rulings follow from text that is already landed: §1.4's URI grammar and `dispatch_path`,
§3.3's status table, §3.9's `expected_hash`.
**Term:** finding — a defect a seat filed against the text, by its F-number; not a term of the spec.
**Term:** authority — the `X` of `entity://X/…`, the URI component that names a peer; RFC 3986's word, not a term of
the spec.
**Term:** conformance anchor, reference implementation — the implementation others measure against, and one that
builds a draft first; not terms of the spec.
**Term:** removal — a `put` with `entity` absent or null (§6.3); plain English.
**Term:** amendment log — this document's closing section; ordinary words.
**Term:** `NO_PEER` — the pseudocode terminal `extract_peer` returns for a uri that targets no peer; a pseudocode
value like `NEVER_MATCH`, never on the wire.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor.

**Requirement:** one input gets one answer at every peer. A uri that names no peer is refused, never read as the
local peer, and a removal says whether the binding it names was there.

---

## §0 The verdict first

1. **`entity://X/p` where `X` is not a peer_id is not a URI.** §1.4's grammar is `"entity://" peer_id "/" path`.
   The dispatch chain already refuses it: `dispatch_path` normalizes it to `/X/p`, absolute paths pass through
   canonicalization unchanged, and `validate_absolute_path` refuses a first segment that is not a peer_id, `400
   invalid_path`. **The one place that reads it differently is `extract_peer`**, which takes the raw uri, calls a
   `first_segment` the text never defines, and returns the **local** peer for anything that is not a peer_id. So
   the address check and the permission check disagree about the same input, and a peer that follows the
   pseudocode treats a foreign-looking authority as itself.
2. **`extract_peer` is defined as the first segment of `dispatch_path`'s result.** A peer-relative uri still
   targets the local peer, because canonicalization qualifies it with `local_peer_id`. A uri that `dispatch_path`
   refuses targets no peer (`NO_PEER`), and §3.6's existing rule that *a comparand that is not a peer-id satisfies
   no grant* refuses it. No call site changes.
3. **A removal of an unbound path is `404 not_found`.** §3.3's table is the complete set of statuses and has no
   success code for *nothing was there*. A `200` would say the caller's operation happened. The `404` is the
   domain outcome the table's own row describes (*"the requested entity, binding or hash is absent"*).

## §1 Why each ruling, and what it closes

**F195. Why the authority is refused, not read as local.** The local fallback exists for peer-relative input:
`system/tree` names the local tree. A fully-qualified uri is written precisely to name a peer, so a fallback there
substitutes a target the caller did not write. On internal dispatch that is the class Dimension 4 exists for
(§1.4, *where the `peers` dimension is evaluated*): a sub-dispatch that names a malformed foreign authority would
be checked against the local peer's scope, which every unscoped grant covers. It is fail-open only when the
implementation also routes the request locally, but it is never right, and three implementations already disagree
on it (one treats `X` as local, two return `X` itself as the target). **Why defined through `dispatch_path` and not
beside it.** Two parsers of one uri are how the disagreement arose. With one, `extract_peer` and the dispatch chain
cannot disagree, whatever input they are given.

**F191. Why `404`, not `200 {removed: false}`.** A removal is a request about a binding the caller names. When that
binding is absent, the true answer is that it is absent, which is what `get` answers for the same path. A success
with a flag puts the outcome in a field a check must read, and makes `200` mean two different things for one
operation. A retry of a removal whose response was lost answers `404`, and the caller can read that as *the path is
unbound*, which is what it asked for.

**Why the path check runs before anything that reads the tree at the path.** A caller not authorized to write a path
learns nothing about the tree there, because no answer it can get depends on what is bound. That holds only if every
check whose outcome depends on the binding runs after `check_path_permission` (§5.4). The `expected_hash`
precondition is such a check. Run before the path check, it answers a caller that may not write `P`: the zero hash
gives `409` on a bound `P` and `403` on an unbound one, and a non-zero hash gives `403` when it equals the bound
entity's hash and `409` when it does not, which confirms a guessed hash of an entity the caller may not even read.
After the path check, every such caller gets `403`. §3.9 says the precondition *"applies to both write and remove"*,
and it names no order. This proposal names it, once, for both.

**Why admission comes after the path check and before the precondition.** §5.2's order runs every authority step
before the handler, and stops at `params.data`, which is the handler's to judge. The path check is the handler's
authority step (§6.3, *not a secondary check*), and `put` admission judges `params.data`. So the path check comes
first, as the dispatch-scope check does, and a caller refused either authority gets `403` whatever it sent. Nothing
forces the other order: §5.2 refuses input before authority only where the authority step reads it (member types
before the address gate; an empty `targets`, which would make the scope check vacuous), and the path check reads no
part of `entity`. Admission then comes before the precondition, because a submission that is not an entity fails
on every retry, and a `409` tells the caller it lost a race it can win by retrying.

## §2 Ruled — the text

1. **§5.2, `extract_peer`, replaced:**

   ```
   extract_peer(uri, local_peer_id):
     ; The peer a uri targets: the first segment of its dispatch_path (§1.4).
     ; One parser, so this function and the dispatch chain cannot disagree.
     ; A peer-relative uri targets the local peer because canonicalization
     ; qualifies it with local_peer_id. A uri dispatch_path refuses targets
     ; NO peer: an `entity://` authority that is not a peer_id is not a URI
     ; (§1.4 grammar), and it is never read as the local peer (0.8.3.31).
     canonical = dispatch_path(uri, local_peer_id)
     if canonical is error: return NO_PEER
     return split(canonical[1:], "/")[0]
   ```

   **§3.6's id-scope rule, *"a comparand that is not a peer-id satisfies no grant `[MUST]`"*,** gains one clause:
   *"`NO_PEER` is not a peer-id."* On the dispatch chain, `dispatch_path` has already run and refused such a uri
   (§6.5's address gate), so `NO_PEER` reaches `check_permission` only through a caller that skipped the gate.
   Through `check_grant_covers` it is a `DENY`.

2. **§6.3, `put`, after *"When `entity` is absent or null: removes the binding at the path…"*:**

   > **The path check comes before anything that reads the tree at the path `[MUST]` (0.8.3.31).** Once §5.2's
   > order has admitted the request, `put` checks in this order: the path check (§5.4), then, for a write, `put`
   > admission (structure, then hash, above), then the `expected_hash` precondition (§3.9), then, for a removal,
   > whether a binding is at the path. A caller the path check refuses gets `403` whatever is bound there, whatever
   > `expected_hash` it sent, and whatever `entity` it sent.
   >
   > **A removal answers for the binding it names `[MUST]` (0.8.3.31).** When a binding is at the path, it is
   > removed and `put` answers `200`, the same success a write answers. When no binding is at the path, `put`
   > answers **`404 not_found`** and changes nothing. The zero hash in `expected_hash` therefore never removes
   > anything: on a bound path it is `409 hash_mismatch`, and on an unbound one `404`.

3. **`EXTENSION-TREE`** (`entity-system-architecture`), restating item 2:
   - §2's operation table, `put`: *"Entity absent/null: remove binding."* → *"Entity absent/null: remove the
     binding; `404 not_found` if none (`ENTITY-CORE-PROTOCOL` §6.3)."*
   - Appendix A, a row: `put` · `not_found` · 404 · *"A removal (`entity` absent or null) of a path with no
     binding. Reached after the path check and the `expected_hash` precondition. `ENTITY-CORE-PROTOCOL` §6.3 is
     the authority."*
   - Appendix A, the existing `put` · `hash_mismatch` · 409 row gains: *"Reached only after the path check: a
     caller that may not write the path gets `403` whatever it sent (`ENTITY-CORE-PROTOCOL` §6.3)."*

## §3 Rejected

- **`extract_peer` normalizes, and its local fallback stays for any non-peer_id first segment.** It keeps a second
  parser of the uri and a fallback that reads a malformed authority as local.
- **`extract_peer` returns `X` itself.** Two implementations do this. It fails closed today because `X` matches no
  scope, but it calls a string that is not a peer a target, and leaves the function disagreeing with dispatch.
- **`200 {removed: false}`** for an unbound removal. See §1.
- **`200` with no flag, idempotent.** The caller cannot tell a removal from a no-op, and nothing in the text needs
  them to be the same.

## §4 What a check set must drive

- **A malformed authority is refused.** An internal sub-dispatch at `entity://X/system/tree` where `X` is not a
  peer_id → `400 invalid_path`, and nothing is dispatched. **Control:** the same sub-dispatch at the local peer's
  own `entity://{local}/system/tree` → dispatched.
- **`check_grant_covers` agrees.** The same uri, probed → `DENY`, under a grant whose `peers` scope is absent (which
  covers the local peer).
- **A removal of nothing.** `put` with no `entity` on an unbound path the caller may write → `404 not_found`, and the
  tree is unchanged. **Control:** the same on a bound path → `200`, and a `get` then answers `404`.
- **The path check first.** A removal on an unbound path the caller may not write → `403`, the same as on a bound one.
- **The path check before the precondition, zero hash.** A caller that may not write `P` sends a `put`, once a write
  and once a removal, with the zero hash in `expected_hash`: on a bound `P` → `403`, on an unbound `P` → `403`.
  **This is the row that tells the two orders apart:** under the precondition-first order the bound case is `409`.
- **The path check before the precondition, guessed hash.** The same caller, on a bound `P`, sends the bound
  entity's hash, then a different non-zero hash → `403` both times.
- **The precondition before the binding test.** A caller that may write `P` sends a removal with a non-zero
  `expected_hash` on an unbound `P` → `409 hash_mismatch`, not `404`.
- **The path check before admission.** A caller that may not write `P`, with a covering dispatch grant and a
  narrower serve bound, sends a write whose `entity` does not hash to its `content_hash` → `403`. **Control:** a
  caller that may write `P` sends the same → `400 hash_mismatch`. **Satisfaction mode: in-process, by design.** The
  handler's path check differs from the dispatch check only by the serve bound, and on a stock peer `system/tree`'s
  serve bound is its own grant, which no operation narrows. Over the wire, dispatch refuses such a caller first (§5.4),
  so the row passes under either order and cannot fail. A seat drives it against its tree handler with a serve bound
  narrower than the caller's capability. No posture is added to reach it on the wire.
- **Admission before the precondition.** A caller that may write a bound `P` sends a write whose `entity` does not
  hash to its `content_hash`, with a stale `expected_hash` → `400 hash_mismatch`, not `409`.

## Cell disclosure

**Read from:** `entity-core-keystone` `785ef691` `2026-11-06`, `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134 live). The vector column is the table's own source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L1-PEE-IN-literal` | `no vector` | Item 1: a uri whose `entity://` authority is not a peer_id has comparand `NO_PEER`, which satisfies no grant. It was the local peer, which a grant naming the local peer satisfied |
| `L1-PEE-IN-bareS` | `no vector` | Item 1: `NO_PEER` does not satisfy `*` either. This is the cell where the old reading allowed |
| `L1-PEE-GX-literal` | `no vector` | Item 1, in the exclude position: the grant fails closed whatever it excludes |
| `L1-PEE-GX-bareS` | `no vector` | Item 1, in the exclude position |

**No cell:** item 2 orders `put`'s checks and states a removal's answer; item 3 restates item 2 in `EXTENSION-TREE`. Neither changes an operand or an outcome of scope evaluation.

## Amendment log

- **DRAFT 1, 2026-10-26.** F195 and F191, from the conformance anchor's review of the stabilization fold.
- **DRAFT 2, 2026-10-29.** From the reference implementations' build of DRAFT 1. Item 2 put the `expected_hash`
  precondition before the path check, so a caller that may not write a path could learn whether it is bound and
  confirm a guessed hash of what is bound there. That contradicted §1, which says such a caller learns nothing.
  Item 2 now orders `put`'s checks for a write and a removal alike: path check, precondition, binding test. §1 gives
  the reason, item 3 adds the Appendix A clause, and §4 replaces *the precondition first* with three rows, one of
  which tells the two orders apart.
- **DRAFT 3, 2026-11-03.** From the reference implementations' build of DRAFT 2 and the conformance anchor's F200.
  Item 2's *"After admission"* was read as *`put` admission first*, ahead of the path check, while every reference
  implementation checks the path first. Item 2 now names the order in full: path check, admission, precondition,
  binding test. §1 gives the reason, and §4 adds two rows.
- **DRAFT 4, 2026-11-03.** From three reference implementations' builds of DRAFT 3. §4's *path check before
  admission* row is unreachable on the wire on a stock peer, and all three drive it in-process. That is the row's
  satisfaction mode, and §4 now says so. No text in §2 changes.
- **FOLDED 2026-11-06** as `0.8.3.31`. Item 3 is folded in `EXTENSION-TREE` 4.15, with the companion.
