# PROPOSAL — the refusal is what puts the mechanism back, and the ceiling we named is not the one that binds

**Status:** **RATIFIED and FOLDED — `specs/ENTITY-CORE-PROTOCOL.md` v`0.8.2.24`, 2026-09-14**, with the
extension-tier half in `entity-system-architecture` (`EXTENSION-TREE` v4.10). Six deltas, `N1`–`N6`.

**Evidence base:** `entity-core-keystone`'s 45-peer wire census (`F78`, `F79`, `F82`, `F86`) and the
two-peer vanguard that took `go` and `python` to `0.8.2.23`; `entity-core-go`'s three-way consolidated
packet (Rulings 1–4, all three ground-up seats measured on the wire); and arch's own line-reads, taken
independently before either packet was opened.

**Target sites:** §3.3 (the 400 row), §4.9(c)/§4.10(a) (deliver-or-signal), §5.2 (*Scope types*,
`matches_scope`), §5.2a (the decode-boundary corollary), §6.8 (the authority table's row 1).
Extension-tier half in `entity-system-architecture`: `EXTENSION-TREE` §8.5 and the `get` operation row.

---

## 0. The thesis — this is mostly a RETRACTION round, and the retractions share one cause

**Four of these six deltas withdraw, narrow or re-home normative text this corpus landed in the last
three revisions.** That is not a failure rate to be embarrassed about; it is what happens the first
time an arc gets measured on the wire instead of reviewed on the page. But the four have **one shape**,
and naming it is worth more than any individual delta:

> **When a finding says *nobody validates X*, the fix is a rule about who SUPPLIES X — and the
> temptation is to also demand a refusal when X arrives wrong. The refusal is what puts the mechanism
> back.**

That sentence is `entity-core-keystone`'s (`C-8`), written about a clause they asked for and now ask us
to unship. It is the **third instance in three days**:

| instance | the supply rule (kept) | the refusal that put the mechanism back |
|---|---|---|
| `K1.5`/`K1.7` (`0.8.2.23`) | resolve authority by verified hash | a uniform disposition that outlawed the key-discarding peer — **caught pre-fold, by keystone** |
| `J4` (`0.8.2.22`) | the scope type is the dimension's, supplied by the call site | *refuse a contradicting `scope.type` `403`* — **`N1`, and it shipped** |
| `0.8.2.21` | an unmatchable exclude excludes everything | the guard applied to a dimension where the sentinel measures nothing — **`N2`, and it shipped** |

**The remaining two deltas are the opposite shape and they matter more.** `N4` and `N5` are places the
corpus said **too little**: a landed `[MUST]` that binds, that no implementation has built, and that
no check set can see. Those are not retractions — they are the arc's actual debt.

---

## 1. Provenance — and the three independent confirmations of `N1`

**No seat's implementation is evidence that a ruling here is right (`L18`).** Every claim below was
re-checked against landed text, and every build-state claim was read at the line in the live tree.

| delta | filed by | packet (full stem) |
|---|---|---|
| `N1` withdraw `J4` clause 2 | `entity-core-keystone` (`F78`, 40-peer wire census) **and** `entity-core-go` (Ruling 2, three-way) **and** arch's own line-reads | `ROUTING-2026-09-14-a-entity-system-architecture-the-arc-measured-on-the-wire-and-the-one-clause-we-asked-for-that-costs-forty-eight-of-forty-nine` · `ROUTING-2026-09-13-j-consolidated-three-way-cohort-closed-four-rulings-stand` |
| `N2` the `NEVER_MATCH` guard reaches id-scope | `entity-core-keystone` (`F82`) | `ROUTING-2026-09-14-b-entity-system-architecture-the-arc-swept-and-the-control-that-found-a-bigger-hole` |
| `N3` the decode-boundary code | `entity-core-keystone` (`F79`) | as `N1`'s keystone packet |
| `N4` the decode-boundary response SHAPE | `entity-core-go` (Ruling 1, three-way measured) + keystone's 5 transport-drop peers | `ROUTING-2026-09-13-j-…` §2 |
| `N5` §6.8 row 1's ceiling | `entity-core-go` (Ruling 4, all three concur) + keystone's undriven-surfaces list | `ROUTING-2026-09-13-j-…` §5 |
| `N6` does `get` require a `resource`? | `entity-core-keystone` (`F86`, from taking two peers to `0.8.2.23`) | `ROUTING-2026-09-14-c-entity-system-architecture-the-last-two-zeros-driven-and-a-layer-with-no-working-instances` |

**`N1` is the strongest-evidenced delta this corpus has landed.** Three parties reached it
independently, by three different methods, and none of them had read the others:

- **keystone, by wire census** — `200` on **40 of 40** measured peers, `403` on **zero**, and the
  no-`type`-at-all differential answered identically. Nothing in 45 generated peers reads the field in
  any direction.
- **`entity-core-go`, by three-way source read** — go's grants are a struct of named dimensions; rust
  types scope by dimension into distinct Rust types; py drops wire keys at decode.
- **arch, independently, 2026-09-13**, before either packet was opened —
  `entity-core-go` `core/capability/h1_scope_test.go:266` states in its own comment that
  `CapabilityScope` carries only `{Include, Exclude}` and a wire `type` key is *dropped at decode*;
  `entity-core-rust` `core/capability/src/lib.rs:36,70` carries distinct `PathScope`/`IdScope` structs
  and a test named `scope_type_is_fixed_by_dimension_so_a_mismatched_pair_is_unrepresentable`.

**The population is not "2 of 3 seats." It is ~48 of 49 implementations, and what makes them safe is
precisely that they do not read the field.**

> **Whose error this was, stated plainly because it affects nothing and clarifies the record.**
> Keystone's `F72` tracker row asked for clause 2 (*"plus a malformed disposition for a scope whose
> declared type contradicts its dimension"*), arch folded it verbatim, and arch then told
> `entity-core-go` the build impact was zero — true of clause 1, false of clause 2. **Keystone is
> carrying it as theirs (`C-8`) and arch is not accepting that framing in full.** A proposal is where a
> supplied sentence gets tested against the model before it becomes a `[MUST]`, and that test is arch's
> job, not the filing seat's. **The shared lesson is the one in §0 and it belongs to neither seat.**

---

## 2. `N1` — withdraw `J4` clause 2; keep clause 1

### The defect

`0.8.2.22` landed two sentences in §5.2's *Scope types* paragraph. Clause 1:

> The scope type is a property of the DIMENSION and is supplied by the call site `[MUST]`. An
> implementation MUST NOT take the dispatch type from a received entity's `scope.type` field.

Clause 2:

> A received `scope` whose declared `type` contradicts its dimension is a malformed token and MUST be
> refused `403 capability_denied` `[MUST]`.

**The two are in direct tension and clause 2 is unsatisfiable for a conformant implementation.**
Clause 1 tells an implementer the field is not an input — the correct implementation drops it at
decode and has no `type` to consult. Clause 2 tells that same implementer to parse the field, compare
it against a dimension→type table, and refuse. **An implementation that ignores `scope.type` entirely
— the one clause 1 calls correct — cannot detect the contradiction at all.** Satisfying clause 2
requires re-introducing the exact field whose absence is the safety property, plus a targeted
MUST-ignore exception, in order to reject a shape **no implementation in the ecosystem produces**.

**This is `K1.5`'s defect one revision earlier and in a different currency: a mechanism-shaped `[MUST]`
that specifies the structurally immune implementation into non-conformance.**

### The edit

**Delete clause 2** from §5.2's *Scope types* paragraph and from the `matches_scope` comment block that
restates it (`; A received `scope.type` contradicting its dimension is a malformed token, refused per
the rule below`). **Clause 1 is untouched and is correct** — it costs zero, as measured.

**Replace with an admission-site `MAY`**, which is where a disposition costs nothing:

> A peer **MAY** reject a `system/capability` whose declared scope `type` contradicts its dimension at
> **admission** (`put`, §6.3), where a caller exists to answer and the field has not yet been dropped.
> It **MUST NOT** be required at the matcher: an implementation that discards `scope.type` at decode —
> the shape clause 1 prescribes — cannot observe the contradiction, and is conformant.

**`put` already declines to validate `data` against `type` (§6.3) and `M3` is multi-granter shape
only**, so this is a permission, not a new obligation, and nothing in the cohort changes.

---

## 3. `N2` — the `NEVER_MATCH` guard is a PATH-SCOPE concept and measures nothing on id-scope

### The defect, confirmed at the line

§5.2's `matches_scope` exclude loop, as landed:

```
if scope.exclude is not null:
  for pattern in scope.exclude:
    if canonicalize(pattern, local_peer_id) == NEVER_MATCH: return false
    if scope_value_matches(value, pattern, dimension_type, local_peer_id):
      return false
```

**The sentinel test sits before and outside `scope_value_matches`, which is where the `dimension_type`
dispatch happens.** So for `operations` and `peers` — the id-scope dimensions — an exclude pattern is
put through `canonicalize`, a §5.4 **path** transform, in order to classify it. That is precisely what
the same block forbids fourteen lines below: *"MUST NOT apply the §5.4 path transforms: no leading-`/`
universal-scope reading, no `/*/` interior peer-wildcard, no peer-relative qualification."*

**Keystone reports it transcribed literally into all 45 peers** — which is what the text says.

### Why "rule it deliberate" is the wrong answer

Keystone offers the alternative that this is defensible as a **predicate over the pattern** rather than
a transform of the **value**, and that reading is coherent. **It fails on what the guard is for.**

`0.8.2.21`'s rationale, in the block's own comment, is position-dependent safety: an unmatchable
exclude *"carves out nothing → the grant is SILENTLY WIDER than its author wrote."* The guard exists to
detect **that hazard**. On an id-scope dimension, `canonicalize(pattern) == NEVER_MATCH` does not
measure that hazard — it measures *"this string, read as a path, escapes the root,"* which is unrelated
to whether the pattern carves anything out under the id-scope grammar. **The guard is measuring the
wrong property, and its consequence is `return false` — denying the entire dimension.** That is not a
conservative reading; it is a denial of a correct grant for a reason that has nothing to do with the
risk. Keystone's observable: an `operations` exclude of `*/apply` — a literal matching nothing under the
id-scope grammar — canonicalizes to the sentinel and **denies everything on that dimension**.

### The edit

Move the sentinel test **inside the path-scope arm**:

```
if scope.exclude is not null:
  for pattern in scope.exclude:
    ; AN UNMATCHABLE EXCLUDE EXCLUDES EVERYTHING (0.8.2.21; SCOPED to
    ; path-scope 0.8.2.24). NEVER_MATCH is a §5.4 PATH-canonicalization
    ; sentinel and has no meaning on an id-scope dimension -- applying it
    ; there puts an id pattern through the path transforms that §5.2's
    ; id-scope arm forbids, and denies the whole dimension on a property
    ; unrelated to whether the exclude carves anything out.
    if dimension_type == "system/capability/path-scope":
      if canonicalize(pattern, local_peer_id) == NEVER_MATCH: return false
    if scope_value_matches(value, pattern, dimension_type, local_peer_id):
      return false
```

### The residual, named rather than folded

**The underlying hazard is real on id-scope and this delta does not close it.** An author who writes
`operations.exclude: ["*/apply"]` intends to exclude something and excludes nothing, so the grant is
silently wider than written — the same fail-open `0.8.2.21` was about. **But §5.4's sentinel is not the
instrument**, because under the id-scope grammar every non-`*` pattern is a literal and a literal is
never *structurally* unmatchable; it is only unmatchable against the operation names that happen to
exist. **Detecting it requires a vocabulary the matcher does not have.** Filed as an open question, not
ruled: cohort cost is zero either way, and inventing a second sentinel to close it would be §0's
pattern a fourth time.

---

## 4. `N3` — `400 hash_mismatch` binds at the decode boundary, and it must be said in the imperative

### The measurement

Keystone drove `K1`'s forgery across 45 peers. Of those that refuse at the decode boundary,
**32 answer `400 non_canonical_ecf`** — not the `400 hash_mismatch` that `0.8.2.23` pins there.
Right property, divergent code. Their ask: is the pinned code binding, or is any 400 conformant?

### The ruling, from the corpus's own definition

**`non_canonical_ecf` is the wrong code, and the corpus already says what it means.**
`ENTITY-CBOR-ENCODING` §5.4 defines it for **CBOR tag-policy violations** — *"any CBOR
major-type-6 item encountered in a data-field position."* A mis-keyed `included` entry contains no
tag. **Its CBOR is perfectly canonical; what is false is the claim the key makes.** So the 32 peers are
refusing correctly under a name the corpus defines for a different condition, and the name misdirects
an honest caller toward their encoder.

**`hash_mismatch` is binding.** It is the code `EXTENSION-CONTENT` §6.3 and `EXTENSION-TREE` Appendix A
already define for exactly this condition, the remedy it selects (*fix the key*) is the right one, and
the code is cross-peer observable — which is this corpus's own test for leaning `MUST`.

### The edit, and why it is a mood change

§5.2a's corollary, as landed at `0.8.2.23`, says a decode-boundary refuser **"answers `400
hash_mismatch`."** That is the **indicative**, with no `[MUST]` marker — and this arc has now produced
direct evidence that the mood is load-bearing rather than stylistic:

> **Keystone's `F79`: the 7 peers on which `K1`'s forgery reproduces are exactly the 7 whose `included`
> lookup is a `memcmp` on wire bytes — *"they implemented §3.1's indicative sentence as the description
> it was."* Forty-five independent readings of one sentence, and the 7 that read it as description are
> the 7 that are vulnerable.**

Restate in the imperative:

> A peer that refuses at the decode boundary — before the envelope becomes a request — **MUST** answer
> **`400 hash_mismatch` `[MUST]`**, the code `EXTENSION-CONTENT` §6.3 and `EXTENSION-TREE` Appendix A
> already define for a mis-keyed `included` entry. **`400 non_canonical_ecf` is non-conformant here**:
> `ENTITY-CBOR-ENCODING` §5.4 defines it for CBOR tag-policy violations, and a mis-keyed entry carries
> no tag — its encoding is canonical and its claim is false. A check set MUST accept either the decode
> refusal or the per-site row and MUST NOT require both.

**Cohort impact: 32 of 45 generated peers, one code constant each. Keystone owns the repair and has
already said so.** The three ground-up seats are unaffected — go closes, rust answers `400
hash_mismatch`, py answers per resolution site.

---

## 5. `N4` — the decode boundary is BEFORE admission, and a bare close signals nothing

### What is already landed, because two-thirds of this ask is a restatement

`entity-core-go`'s Ruling 1 asks arch to *"name a silent drop explicitly non-conformant"* and cites
**§4.1's *"every EXECUTE receives an EXECUTE_RESPONSE."*** **That citation does not carry the weight
put on it.** §4.1's sentence is indicative, inside a paragraph narrating the handshake diagram, and
carries no `[MUST]`. §4.6 had to **restate it as a `[MUST]`** to bind the connect-auth case — which is
the `N3` mood problem again, in the sentence the cohort reached for as authority.

**The rule they want mostly exists one section over, and it is stronger than what they asked for.**
§4.9(c), landed:

> **Deliver or signal — never silently drop.** For every request the peer admits, it MUST either
> complete it and respond, or emit an explicit failure signal (an error response, a
> back-pressure/refusal status, **or a connection close carrying a coded error** per §4.7/§6.12).
> Admitting a request and discarding it with no response and no error is non-conformant.

So, against the cohort's three recommendations:

1. *"Name a silent drop non-conformant"* — **already landed**, for every admitted request.
2. *"Keep close-or-coded a peer's choice"* — **already landed**, and narrower than they state: §4.9(c)
   permits a close **carrying a coded error**. `entity-core-go`'s measured behaviour is *connection
   CLOSE, no status*, which carries nothing. **A bare close is not one of the two options.**
3. *"SHOULD emit coded rather than close when the connection multiplexes"* — **this is a consequence of
   §4.9(c) and is already a MUST, not a new SHOULD.** Closing a multiplexed connection destroys
   unrelated **admitted** requests, each of which then receives no response and no error. §4.9(c)
   forbids that *for those requests*. rust's point is the strongest thing on the cohort's record and it
   does not need a new rule — it needs the existing one read.

### The genuine gap

**§4.9(c) is scoped to *"every request the peer admits."* A frame refused at the decode boundary was
never admitted** — that is the whole point of refusing there. So the decode-boundary refusal is covered
by neither §4.9(c) nor §4.6, and **that narrow seam is where keystone's 5 transport-drop peers
(`datalog`, `node-red`, `rust-wasm`, `rust-wasm-wasmtime`, `smalltalk`) and go's bare close both sit.**
The cohort found a real hole; they framed it three times wider than it is.

### The edit, using the shape the corpus already has

**§4.10(a) already solves the structurally identical problem** — a refusal that may precede a reliable
`request_id`:

> the peer SHOULD emit a `413` EXECUTE_RESPONSE correlated by `request_id` when the id is available, and
> otherwise MAY close the connection after a **best-effort coded frame**

Add to §5.2a's decode-boundary corollary, generalizing that shape:

> **A decode-boundary refusal is a REFUSAL, not silence `[MUST]` (0.8.2.24).** §4.9(c)'s
> deliver-or-signal rule is scoped to requests the peer **admits**, and a frame refused at decode was
> never admitted — so this seam is stated here rather than inherited. A peer that refuses at the decode
> boundary **MUST** emit the coded response (`N3`) correlated by `request_id` where the id is
> available, and otherwise **MUST** make a best-effort coded frame before closing, per §4.10(a)'s
> emission shape. **Dropping the frame with no response and no close, or closing with no coded frame,
> is non-conformant**: a bare socket close is indistinguishable from a network fault (§4.6), and on a
> **multiplexed** connection it additionally discards unrelated admitted requests, which §4.9(c)
> independently forbids. **Whether the peer then closes is its own choice** — §5.2a's landed `[MUST]`
> that a uniform verdict MUST NOT be required is untouched.

**Cohort impact:** go (bare close → coded frame first), keystone's 5 transport-drop peers. rust and py
already conform.

---

## 6. `N5` — §6.8 row 1's ceiling is the HANDLER'S OWN GRANT, which is never absent

### The ask, and why all three seats reached the wrong answer together

`entity-core-go` Ruling 4, with rust and py concurring: the ceiling half of §6.8 row 1 is *"not owed
absent view trees"*, because `EXTENSION-TREE` §8.5 says the dual-check **reduces** to the single caller
check when `max_scope` is absent, and `max_scope` is advertised-only at every seat. They ask arch to
confirm the reduction or state a distinct MUST. **They also note, correctly and unprompted, that the
convergence is weak — one shared sentence across three seats (`L18`).** That caution is the right one.

### The ruling: the reduction does not reach row 1, and row 1 binds

**Two different ceilings are being conflated, and §6.8 row 1 names the one that is mandatory.**

| | `EXTENSION-TREE` §8.5's `max_scope` | §6.8 row 1's ceiling |
|---|---|---|
| what it is | a **view-tree** field on the handler manifest | *"the executing handler's own grant"* |
| optional? | **yes** — §8.5: *"When `max_scope` is absent, the dual-check reduces to the single request capability check"* | **no** |
| absent → | single check | **impossible.** §6.8's dispatch-time grant validation, check 1: the grant entity **MUST** exist at `system/capability/grants/{pattern}`; absent → `permission_denied`. The dispatcher **MUST NOT** fall back to the caller's capability |

**A handler grant is mandatory at every dispatch. The ceiling in row 1 is therefore never absent, and
"Both MUST pass `[MUST]`" always binds.** §8.5's reduction is a statement about the *optional view-tree
optimization*, and it does not generalize to the thing row 1 actually names.

**And row 1's own provenance note says so**, which is why this reading is a recovery rather than a new
rule: `0.8.2.22` derived row 1 *from* §8.5 — *"`EXTENSION-TREE` §8.1/§8.5 authorize a path only if the
request capability **and** the handler's `max_scope` both allow it"* — and generalized `max_scope` to
*the executing handler's own grant*. **The generalization carried the conjunction and left the
reduction behind, correctly, because the thing it generalized to cannot be absent.** Nobody wrote that
down, so three seats read §8.5's reduction as still attached.

### The consequence, stated honestly

**This is unbuilt at all three ground-up seats and undriven across 46 generated peers.** Keystone
reports the same surface from the other side, independently: *"§6.8's handler/caller authority
**intersection** for derived paths — the discovery floor grants whole subtrees, so it cannot produce a
partially covered listing and `filter_listing` has nothing to filter."* **So the honest state is:
landed, binding, implemented nowhere, and observable by nothing.** That is `F73`'s `unobserved-must`
class on a `[MUST]` two revisions old, and confirming the reduction would have closed it by making the
rule mean less — which is `L25`: *a tightening that closes no hole is not conservative*, run backwards.

### The edits

**Core (§6.8), one clarifying sentence on row 1:**

> The ceiling in row 1 is **the executing handler's own grant**, which §6.8's dispatch-time grant
> validation makes **mandatory at every dispatch** — a handler with no valid grant does not run. It is
> **not** `EXTENSION-TREE` §8.5's optional `max_scope`, and §8.5's reduction (*absent `max_scope` →
> single check*) **does not reduce this row** `[MUST]` (0.8.2.24). A view tree is one *mechanism* for
> enforcing the intersection structurally; it is not the condition under which the intersection
> applies.

**Extension tier (`EXTENSION-TREE` §8.5), the matching sentence at the other end** — because the
reduction clause is what three seats read, and a rule has every normative home it is stated in
(`L23`):

> This reduction is scoped to `max_scope`, the view-tree mechanism. It does **not** reduce
> `ENTITY-CORE-PROTOCOL` §6.8 row 1, whose ceiling is the executing handler's own grant and is present
> at every dispatch.

---

## 7. `N6` — `system/tree:get` does not require a `resource`, and the two empties are not the same empty

### Half the ask is already answered, in `get`'s own specification

Keystone asks whether `system/tree:get` requires a `resource`, and reports the two readings disagree:
§6.3's grammar routes a listing off a **trailing-slash target**, which argues `get` requires one — yet
every peer answers an absent `resource` with a root listing and nothing in 778 checks objects.

**§3.3 delegates this question explicitly** — *"**Which** operations require one is stated by each
operation's own specification"* — and **`get`'s own specification answers it, at two sites:**

- `EXTENSION-TREE`, the operation table: `get | (path) → entity? | listing |` **Path ending with `/`
  or empty: listing.** Otherwise: read entity at path.
- `ENTITY-CORE-PROTOCOL` §5.2's pseudocode comment: `; Trailing "/" or empty string on resource: return
  listing.`

**The grammar reads *"trailing `/` **or empty string**"*, and the second half is exactly the
omitted-resource case.** Keystone's reading dropped that clause. **`get` does not require a `resource`;
the cohort's root-listing behaviour is conformant with landed text; the vanguards' choice to keep it is
correct.** No change is owed on that half — this is `L10`, check the framing of a routed finding.

### The half that is a real defect, and it is fail-open

**The vanguards also answer `400 path_required` for an **empty effective list**, and they are right to
— but §3.3 as landed licenses the opposite reading, and the opposite reading is a disclosure.**

§3.3: *"**An empty effective list IS the absent case** — a request naming one target and excluding it
asks for nothing."* Read alongside `get`'s *"empty → listing"* grammar, an implementer following both
rules concludes: `targets:[qA] exclude:[qA]` → empty effective list → **is the absent case** → absent
resource on `get` → **root listing**. **The caller named one path, excluded it, and is served the
tree.** A request that asks for nothing is answered with everything.

**The two empties are different and only one of them is a request for a listing:**

| input | what the caller expressed | answer |
|---|---|---|
| `resource` **genuinely absent** | *list from the root* — the operation's own absent-case behaviour | the root listing |
| `resource` **present**, effective list empty | *this specific path* — and the exclusion removed it | **`400 path_required`** |

§3.3's sentence is sound as **rationale** for why a resource-**requiring** operation answers
`path_required` on an empty effective list (both inputs mean *asks for nothing*). It is fail-open when
carried to a resource-**optional** one, where the absent case is a real behaviour rather than an error.

### The edit

Amend §3.3's 400 row:

> **An empty effective list IS the absent case** for an operation that **requires** a resource — a
> request naming one target and excluding it asks for nothing, and the answer is `path_required`.
> **For an operation that does NOT require a resource, the two are distinct `[MUST]` (0.8.2.24):** a
> **genuinely absent** `resource` takes the operation's own absent-case behaviour (for `system/tree:get`,
> the root listing), while a `resource` that is **present** and whose effective list is empty **MUST**
> be refused **`400 path_required`** and **MUST NOT** be served the absent-case behaviour. The caller
> named a target and the exclusion removed it; answering the wider thing is §5.2's subject rule — *a
> handler MUST NOT widen the set* — reached through the front door.

**Cohort impact: measured at 45 × `200` acting on the excluded target**, which is already
non-conformant against `0.8.2.20`'s ladder for an independent reason. This delta adds the arm the
ladder does not cover: the resource-optional operation. **Both vanguard peers already implement the
ruled behaviour** — this writes down what they built.

---

## 8. Conformance requirements

**No test vectors are authored here** (`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 0/4 — vectors are a
byproduct of implementations running against each other, canonicalized afterward). What follows is the
requirement set a check set must satisfy.

| # | requirement | delta | constructible today? |
|---|---|---|---|
| 1 | A `system/capability:request` whose `operations` scope declares `path-scope` is **accepted** (`200`); the mirror with `resources` declaring `id-scope` likewise. A peer refusing either is non-conformant | `N1` | ✅ keystone `C1`/`C2`/`C3` already drive it, inverted |
| 2 | An `operations` exclude of a path-shaped literal (`*/apply`, `../x`) denies **only** what the id-scope grammar matches — never the whole dimension | `N2` | ✅ no new fixture |
| 3 | A mis-keyed `included` entry refused at decode answers `400 hash_mismatch`; `400 non_canonical_ecf` is a FAIL | `N3` | ✅ keystone's `K1` probe, one assertion added |
| 4 | A mis-keyed frame produces a **coded frame** on the wire before any close. Silence is a FAIL; a bare close is a FAIL. **Positive control required**: the same connection's other in-flight requests must be shown unaffected, or the multiplex arm measures nothing | `N4` | ✅ three-way measured; go/rust/py dispositions all already differ |
| 5 | With a handler grant **narrower** than the caller's capability, a path inside the caller's grant but **outside the handler's** is refused on a **derived** subject (listing entry, merge expansion, subscription payload) | `N5` | ⛔ **needs the split-capability fixture — see §9** |
| 6 | `get` with `resource` absent → root listing (`200`). `get` with `targets:[qA] exclude:[qA]` → `400 path_required`. **Both arms required**: either alone is passed by a peer that gets the other wrong | `N6` | ✅ keystone drives row 1 of the ladder today |

**Requirement 5 is the only one that is not constructible with existing fixtures, and it is the same
fixture three independent findings now converge on** — see §9.

---

## 9. The split-capability fixture — three findings, one artifact

**`N5`, `K4`/`K5`'s owner-frame arm, and `entity-core-rust`'s handler-frame vector all need the same
thing: a peer where the executing handler's own grant is narrower than the caller's.** It does not
exist anywhere today, and each seat found that out separately:

- **keystone:** *"§6.8's handler/caller authority intersection… needs a handler whose own grant is
  narrower than the caller's, which no core peer ships"*, and *"`K4`/`K5`'s owner-frame — a core peer
  has one path-resource handler, so owner and runner coincide at every reachable site."*
- **`entity-core-go`:** *"161 cross-impl rows across four categories cannot witness the §6.3 frame —
  every delegated grant makes the two candidate frames agree."*
- **`entity-core-rust`:** built `core/peer/tests/handler_frame_vector.rs` — a real wire vector, a
  capability minted and signed by the server and presented on the EXECUTE, with both mutations
  reddening rows in **opposite** directions and two fixture obligations documented (put-before-bind;
  empty-200 ≠ 403).

**Arch's siting ruling is in §10 of the routing packet, not here** — a fixture's home harness is a
routing decision, and this proposal does not author vectors. What belongs in the proposal is the
requirement (§8 row 5) and the observation that **one artifact discharges three findings**, which is
the argument for building it before the next revision rather than after.

---

## 10. What this proposal deliberately does NOT do

- **It does not invent a second unmatchability sentinel for id-scope** (`N2`'s residual). The hazard is
  real, cohort cost is zero, and minting a mechanism to close it would be §0's pattern a fourth time.
- **It does not resolve `F60`'s error-code vocabulary.** `N3` pins **one** code at **one** boundary on
  the corpus's own existing definition. The broader question — seven wire-visible codes defined
  nowhere, the cohort spelling things four ways — is `F60` and is not folded here.
- **It does not touch `J4` clause 1, `0.8.2.21`'s totality ruling, or the §3.3 ladder's first three
  rows.** Keystone measured all three at 0-of-45 adoption and filed **no ask** on them: landed text the
  cohort is behind, not defects. Implementing them is keystone's worklist.
- **It does not author test vectors** (§8).
- **It does not adopt the cell table** (`F73`). That is a process ruling about when a fold may land,
  it is bigger than this round, and deciding it inside a retraction round would bury it.

---

## 11. Impact summary

| delta | ground-up seats | generated cohort (45) | direction |
|---|---|---|---|
| `N1` withdraw clause 2 | **removes** an obligation none of the three could satisfy | removes one none could satisfy | strictly relaxing |
| `N2` scope the sentinel | none — none reached the arm | removes a latent whole-dimension denial | relaxing |
| `N3` pin `hash_mismatch` | zero (go closes, rust/py already conform) | **32** peers, one code constant each | tightening; keystone owns |
| `N4` decode-boundary refusal | **go** — bare close → coded frame first | **5** transport-drop peers | tightening |
| `N5` the ceiling binds | **all three** — unbuilt | undriven; `filter_listing` has nothing to filter | tightening; blocked on §9's fixture |
| `N6` the two empties | all three (the arm is unspecified today) | 45 measured non-conformant for an independent reason | tightening; both vanguards already conform |

**Four of six are retractions or clarifications that cost the cohort nothing. The two that cost
something — `N4` and `N5` — are the ones that were under-specified rather than over-specified, and
`N5` is the only item in this round that cannot be checked by anything that exists.**

---

## 12. Found at fold — two things the gates caught, recorded because both are process, not content

**① `L23`'s MOOD AXIS fired, and it was the expensive direction.** `N2` was drafted against the
`matches_scope` pseudocode alone. The standing pre-fold sweep found the same rule stated a second time
as **prose**, at §5.4: *"a capability any of whose scope patterns canonicalizes to `NEVER_MATCH` MUST
be refused — `400 invalid_path` at an authoring surface."* **Dimension-blind, and worse than the
pseudocode arm**: the block denies one dimension at match time, the prose refuses the whole capability
**at mint**. Fixing only the block would have left a prose `MUST` mandating exactly what the block had
just stopped doing. Both are now scoped, and the three sibling homes were checked and are correctly
path-domain (`matches_pattern`, `validate_absolute_path`, `check_resource_scope`, storage/tree access —
all four consumers in §5.4's table range over paths by construction, as does
`CORE-EXCLUDE-UNMATCHABLE-1`, whose fixture uses `resources`). **The sweep is what made `N2` correct
rather than half-correct.**

**② A pre-existing gate failure in `ENTITY-CBOR-ENCODING`, fixed here rather than filed.**
`spec standards` reported `header-narrative` at `ENTITY-CBOR-ENCODING.md:4` — a **v1.6 changelog line
wedged into the header block**, between `**Version**` and `**Status**`. It is the *spec text is not our
log* rule, in the corpus that most repeats it. **It predates this round** (the file is byte-identical to
HEAD in this working tree, so no edit here could have caused it) and it entered at the `0.8.2.10` fold.
**Its content was the only surviving record of what v1.6 changed** — no proposal, no `CHANGELOG` entry,
no history section — so it was **relocated, not deleted**, to §5.4's three-acts paragraph as an inline
provenance parenthetical, which is this corpus's actual house convention for version provenance.

> ⚠ **The transferable half is about SCOPE, and it is this toolkit's fifth instance.** The preceding
> session reported *"thirteen gates green"* and *"all gates exit 0"* while this error stood. **Both are
> true statements about the arch corpus and neither was a statement about `entity-core-protocol`** —
> `spec check` resolves its corpus from `--corpus` → `$SPEC_CORPUS` → cwd, and every invocation
> documented in `AGENTS.md` runs it from the arch tree. **This is `spec address`'s `--namespace-root`
> defect and `spec provenance`'s `--proposal-root` defect a third time, on a third gate: the sibling
> corpus we own is graded by nothing unless someone points the instrument at it.** The two-corpus
> invocation belongs in `AGENTS.md` beside the other two, and is `KB-15`.
