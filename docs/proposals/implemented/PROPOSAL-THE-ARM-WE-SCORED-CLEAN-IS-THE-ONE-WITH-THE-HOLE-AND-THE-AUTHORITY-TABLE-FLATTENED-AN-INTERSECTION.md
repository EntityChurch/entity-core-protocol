# PROPOSAL — the arm we scored clean is the one with the hole, and the authority table flattened an intersection

**Status:** **RATIFIED and FOLDED — `specs/ENTITY-CORE-PROTOCOL.md` v`0.8.2.22`, 2026-09-13.** Four deltas — `J1`, `J2`, `J3`, `J4` — plus **`J5`**, added at fold: §6.3's listing-filter `MUST` read *"when the **tree handler** returns a listing"* while `J2`'s discriminator is general over handlers, so a domain listing was covered by the rule and not by the sentence. Two implementations raised the scope as an open question rather than sweeping it, which is the correct response to a rule narrower than its own principle.

> **Folded in the same pass as `0.8.2.23`** (`PROPOSAL-THE-MAP-KEY-IS-AN-ADDRESS-…`), in that order. No peer observed an intermediate `0.8.2.22` document; every delta carries its revision marker inline so the number still resolves to the rules it named.

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §5.2 (`check_resource_scope`'s pattern-target arm),
§6.3 (`check_path_permission`'s authority comment, the listing filter, the pattern subject),
§6.8 (the authority-selection table).

> **`J1` is a correction to this seat's own analysis, published four days ago and repeated since.**
> `PROPOSAL-THE-SENTINEL-IS-SAFE-IN-ONE-DIRECTION-AND-THE-EXCLUDE-IS-THE-OTHER` §1.1 scored three
> sites and marked the third **✅ fail-closed — by accident**. It is fail-**open**. The scoring error
> is the whole cost: an arm scored compliant is an arm nobody edits, so `0.8.2.21`'s ruling (b) —
> *an unmatchable pattern in an exclude array excludes EVERYTHING* — **landed at two of its three
> sites**, and the third is the one branch that does its own exclude reasoning instead of delegating
> to `matches_scope`.

## Provenance

| finding | filed by | packet (full stem) |
|---|---|---|
| `J1` the pattern arm's fail-closed test is correct and unreachable | arch, re-deriving `0.8.2.21` §1.1 rather than citing it | — |
| `J2` which authority does the listing/entry filter run against (`Q1`) | `entity-core-py` (`SA-PY-55`), `entity-core-rust` (§6.8-vs-§6.3), consolidated by `entity-core-go` | `ROUTING-2026-09-12-b-consolidated-authz-sweep-packet-for-arch-and-keystone` |
| `J3` `check_path_permission`'s subject can be a pattern (`Q2`) | `entity-core-py` (`SA-PY-56`), `entity-core-rust` (pattern-arm departure), consolidated by `entity-core-go` | as `J2` |
| `J4` the scope type is read off the received entity, and nothing validates it (`F72`) | `entity-core-keystone`, from the cell census — **not findable by reading**, because the two readings agree on every well-typed grant | `ROUTING-2026-09-12-a-entity-system-architecture-the-cell-census-146-cells-37-vectors-and-the-frame-question-answered-no` |

**All three seats implemented `J2` and `J3` the secure way before any ruling existed**, which is
evidence of convergence and **not** evidence the ruling is right (`L18`). Both are adjudicated below
from landed text, and in `J3`'s case the landed text is a section that already specifies the answer.

---

## 1. `J1` — ⛔ the pattern arm never reaches its fail-closed test

### 1.1 The code, in full, with the line the last analysis omitted

`0.8.2.21` §1.1's table quoted the pattern arm as one line:

```
if not is_covered_by(cge, caller_exclude, …): return false      ; ✅ fail-closed
```

That reading is correct **about that line** and the line is unreachable. The arm in full
(§5.2 `check_resource_scope`, pattern-target branch):

```
for ge in grant_exclude:
  cge = canonicalize(ge, local_peer_id)
  if not patterns_overlap(ct, cge):
    continue                                      ; <-- the omitted line
  if not is_covered_by(cge, caller_exclude, local_peer_id):
    return false
```

With `cge == NEVER_MATCH`, i.e. `"/never-match"`:

```
patterns_overlap("/{p}/data/*", "/never-match")
  prefix_a = strip_wildcard("/{p}/data/*") = "/{p}/data"
  prefix_b = strip_wildcard("/never-match") = "/never-match"     ; no trailing "/*"
  starts_with("/{p}/data", "/never-match")  -> false
  starts_with("/never-match", "/{p}/data")  -> false
  => false
```

→ `continue`. The coverage test is never evaluated. The arm returns `true`. **ALLOW.**

### 1.2 The discriminating pair, same granter intent, one typo apart

Grant `include: ["/{p}/data/*"]`, caller target `/{p}/data/*` (a pattern target), no caller exclude:

| grant `exclude` | canonicalizes to | `patterns_overlap` | outcome |
|---|---|---|---|
| `["/{p}/data/secret"]` — well-formed | itself | **true** | coverage test runs, caller exclude is empty → **DENY** ✅ |
| `["*/data/secret"]` — the `0.8.2.21` worked spelling | `NEVER_MATCH` | **false** | `continue` → **ALLOW**, target spans `/{p}/data/secret` ⛔ |

**This is `H1` verbatim, in the arm `H1`'s own analysis exempted.**

### 1.3 What it is, and what it is not

**It is not a live exploit, and saying so is part of the finding.** `0.8.2.21` ruling (a) — a
capability carrying an unmatchable scope pattern is INVALID at mint, at delegation, **and at chain
verification** — is total, so on a conformant peer no such capability ever reaches this function.

**What is live is the false sentence.** §5.4 currently reads:

> *"And the scope check fails closed anyway — `matches_scope` and `check_resource_scope` treat an
> unmatchable `exclude` entry as covering everything. **Two layers, because a single layer that
> caller-or-author input can make vacuous is the defect this revision family exists to close.**"*

`check_resource_scope` does not, in its pattern branch. **The revision family's own stated reason for
requiring two layers is the reason this matters**: layer 1 is one implementation's `verify` path away
from being the only layer, and the document asserts a net that has a hole in it.

**And a seat has already reasoned from the absence, correctly.** `entity-core-go`
(`core/capability/check.go`, `CheckResourceScope`, at `c23641e`) carries:

> *"NEVER_MATCH is not special-cased here (per §5.2): an unmatchable grant exclude cannot overlap any
> real target and is caught by the H1 validity gate instead."*

That comment is a **faithful transcription of the landed pseudocode** and a correct statement of why
it is currently safe. It is also exactly the shape §5.4's *"a comment asserting the input is
pre-validated is not an enforcement point"* rule warns about — and the seat cannot be faulted for it,
because the document told them there was no arm to write.

### 1.4 Delta

In §5.2 `check_resource_scope`, pattern-target branch, the sentinel arm goes **first**, before the
overlap test, mirroring `matches_scope`'s exclude loop:

```
      for ge in grant_exclude:
        cge = canonicalize(ge, local_peer_id)
        ; AN UNMATCHABLE EXCLUDE EXCLUDES EVERYTHING (0.8.2.21 ruling (b)).
        ; THIS ARM IS FIRST: the overlap test below CONTINUEs on a sentinel,
        ; which skips the coverage test entirely — so a coverage test that is
        ; correct in isolation is never reached. The ruling applies at all
        ; three exclude-reading sites; this is the third.
        if cge == NEVER_MATCH: return false
        if not patterns_overlap(ct, cge):
          continue
        if not is_covered_by(cge, caller_exclude, local_peer_id):
          return false
```

And §5.4's *"two layers"* paragraph gains **`check_resource_scope`, in both target arms**, so the
sentence names what it now describes.

### 1.5 The transferable half

**Scoring a branch by reading its decisive-looking test is not reading the branch.** The omitted line
was a `continue`, two lines up — control flow, carrying no exclude vocabulary, invisible to a grep
for the rule and invisible to an enumeration of the rule's subject. **That is `L23`'s pseudocode axis
firing on the analysis rather than on the spec**, and it is the fourth instance in a week. The
standing pre-fold step — *sweep the pseudocode blocks* — was not run on `0.8.2.21`; had it been, the
sweep's unit would have been the block and not the line.

---

## 2. `J2` — the authority table asked "which" where the model says "both"

### 2.1 Three homes, one document, two answers

| home | says the listing-entry check runs against |
|---|---|
| §6.3 **Listing filter** prose — three `MUST`s, unconditional | **the request's capability** |
| §6.3 `check_path_permission`'s comment block | *"handler derived it (merge expansion, **listing entry**, onward leg) -> ctx.handler_grant"* |
| §6.8 authority table, row 2 | *"a **listing entry**"* → **the executing handler's own grant** |

All three landed in `5e259e8`. A handler grant is broad by construction, so the second and third
readings make the filter **vacuous** — it filters nothing, and the peer that reaches that branch is
the peer that leaks. The §6.3 pseudocode helper `filter_listing` still names its parameter
`capability`, the spelling `0.8.2.21` renamed to `authority` in the function it calls.

**And the contradiction is not confined to listings.** Row 2's second example is *"a merge
expansion"* — while §6.3's own capability-model paragraph names merge expansion as the case
`check_path_permission` exists to enforce (*"paths resolved at handler time (e.g., merge resolving
snapshot content into individual writes)"*), and `EXTENSION-TREE` §11 requires `put` authorization on
**every path merge writes**. Under row 2 those writes are authorized by the tree handler's own broad
grant, and a narrow caller merges anywhere the tree handler can reach. **Two of row 2's four examples
are wrong, and the one nobody filed is a write.**

### 2.2 Why it happened — the table flattened an intersection

`0.8.2.21`'s measured defect was real and its fix was right: a continuation's standing leg reached
`system/tree:put` carrying an inbox deliver token four hops old, because `caller_capability`
propagates for **attribution**. The rule that closes it is *do not authorize a handler's own onward
work with the caller's token.*

The table generalized that to **"who named the path"**, and then made the answer **exclusive** — one
authority per row. The landed model is not exclusive:

- §6.8 — *"Authority only narrows."*
- `EXTENSION-TREE` §8.1 — *"the intersection of the request capability's grants and the handler's
  `max_scope`. The handler cannot exceed either bound."*
- `EXTENSION-TREE` §8.5 `compile_scope` — checks `request_entries` **and** `handler_entries`, and a
  path is allowed only if **both** allow it.

**A three-row exclusive table cannot express an intersection**, so writing one forced every case into
a single authority, and the cases where both bounds apply landed in whichever row their path's
*origin* matched.

### 2.3 The ruling — the test is whether the access serves a live caller's request

**Derivation is not the discriminator. A path the handler derived is still the caller's access when
its existence, its content, or its effect reaches the caller.** The replacement table:

| the handler is about to touch | the authority is |
|---|---|
| a path **in service of the caller's request** — one the caller **named** (resource target, URI suffix, a `params` path), **or one the handler derived within that request**: a listing entry, an extract or snapshot binding, a merge expansion, a subscription payload | **the caller's verified capability** — and the executing handler's own grant as an additional ceiling. **Both MUST pass** `[MUST]` |
| a path the handler touches **on its own behalf**, serving no caller request — an autonomous write, a continuation's onward leg, a write to the handler's own managed namespace | **the executing handler's own grant**, and only that `[MUST]` |
| a **peer-root** dispatch — the peer acting as tree owner | **no check.** The capability is informational, and checking it would make the handler-level check stricter than the dispatch-level one for the same dispatch |

The confused-deputy rule `0.8.2.21` landed is **unchanged and is row 2**: a handler MUST NOT
substitute the propagated caller capability for its own grant on a path it touches on its own behalf.
What row 1 adds back is the other direction, which the table had deleted: **a handler MUST NOT
substitute its own grant for the caller's capability on a path whose result reaches the caller.**
They are duals, they are both live, and an exclusive table can only state one of them.

### 2.4 Delta

1. §6.8 — replace the three-row table with the one above; carry the *"both MUST pass"* clause
   explicitly, and state the discriminator sentence (*derivation is not the test*).
2. §6.3 — the `check_path_permission` comment block's authority list: strike **`listing entry`** and
   **`merge expansion`** from the handler-grant line; both are row-1 cases. Add them to the
   caller-capability line as the worked examples of *derived within the caller's request*.
3. §6.3 — `filter_listing`'s parameter renamed `authority`, matching the function it calls.
4. §6.7's Layer-2 row gains *"and for a derived subject whose result reaches the caller, the caller's
   capability bounds it too"* so the layer table does not restate the flattened form.

**No new obligation is created for any seat.** Every seat already implements row 1 for listings;
the delta makes the document agree with them and closes the branch a conformant-by-one-section peer
can land on.

---

## 3. `J3` — a pattern subject is already specified, at §5.2

### 3.1 The gap is real

§6.3 describes `check_path_permission`'s `path` as a concrete path: it `canonicalize`s and then
`matches_scope`s. `EXTENSION-SUBSCRIPTION` §2.3 routes a **pattern** into it —

> *"when `include_payload` is set, the subscribe handler MUST additionally verify the caller's
> capability covers the tree read — `check_path_permission("get", resource_path, caller_capability,
> "system/tree", local_peer_id)`"*

— and §2.3's own note says *"the subscription pattern comes from the EXECUTE's `resource` field"*.
So `resource_path` is `data/*`, and `matches_pattern("/{p}/data/*", "/{p}/data/secret")` is a literal
comparison that is **false**: the pattern re-spells past the exclude it spans, the subscribe is
authorized, and the excluded entity's body is pushed on every write, indefinitely.

*(§2.3 also spells the argument `caller_capability`, a third site the `0.8.2.21` rename did not
sweep. It is correct under `J2` row 1 — a subscription payload reaches the caller — and it should be
renamed for consistency, not for meaning.)*

### 3.2 The answer is not new normative text

§5.2 `check_resource_scope` **already specifies pattern semantics**, and §5.4's scope prose already
states the rule in words: *"For pattern targets, caller excludes are part of the dispatch
authorization check: if the grant excludes paths that overlap a target pattern, the caller MUST
exclude them (or a superset) for the request to pass."*

`check_path_permission` has **no `resource.exclude` at its call site** — its subject is a single path,
not a resource target. So the caller-exclude set is **empty**, `is_covered_by(cge, [])` is false for
every `cge`, and the rule reduces to: **any grant exclude overlapping the pattern subject → DENY.**

That is exactly the reduction all three seats implemented independently. **It is a cross-reference,
not an invention**, and stating it as new normative text would create a fourth home for a rule that
already has one (`L23`).

### 3.3 Delta

A paragraph in §6.3 after the `check_path_permission` block:

> **A pattern subject.** `check_path_permission`'s `path` is normally concrete. Where a caller-facing
> rule routes a **pattern** into it — `EXTENSION-SUBSCRIPTION` §2.3's `include_payload` read check is
> the worked case — a concrete exclude test is wrong: `matches_pattern` is a literal comparison, so a
> pattern subject re-spells past a concrete grant exclude it spans. **A pattern subject is authorized
> exactly as §5.2 authorizes a pattern target**, with the caller-exclude set empty — there is no
> `resource.exclude` at this call site. Every grant exclude that `patterns_overlap`s the subject is
> therefore uncovered, and the check **MUST return DENY** `[MUST]`. `J1`'s sentinel arm applies here
> too: an unmatchable grant exclude denies before the overlap test.

---

## 3a. `J4` — the scope type is a property of the dimension, and the algorithm reads it off the wire

**Filed by `entity-core-keystone` as `F72`, verified here at the line, and adopted.** It is the same
shape as `J1` and `J2` — an invariant asserted in prose and not enforced in the block — and it is the
cheapest of the four: **cohort cost zero**, because all 46 generated peers and both ground-up seats
already implement the correct reading and only the spec has the hole.

**The prose is unambiguous.** §5.2 *Scope types*: path dimensions (`handlers`, `resources`) use
`path-scope`, id dimensions (`operations`, `peers`) use `id-scope`, and the two *"**MUST NOT** be
interchanged — a path dimension matched literally, or an id dimension canonicalized, is a conformance
defect (it produced a real ALLOW bug)."* §3.6 pins the binding as a `type_ref` on
`system/capability/grant-entry`.

**The algorithm takes the type from the received entity instead.** `matches_scope` calls
`scope_value_matches(value, pattern, scope.type, local_peer_id)` — and its own comment argues for it:

> *"The scope entity carries its own type, so no call site needs to supply it."*

`scope_subset` then compares `child_scope.type != parent_scope.type`, which is only meaningful if both
are runtime values off the wire. **Nothing validates either against the dimension.** The negative was
checked rather than assumed, and the region is named so it is reviewable: §3.6 declares a `type_ref`,
which is a type definition and not a gate; §6.3 `put` states outright that it *"does not validate
`data` against the type named by `type`"*; M3's chain-walk-entry check is multi-granter shape only;
`verify_capability_chain` covers signatures, linkage, attenuation, caveats, TTL and revocation; and
§5.6's comparison is child-vs-parent, relative rather than absolute — **and a root capability
(`parent: null`) never reaches that function at all.** Only two sites in the document touch
`scope.type`, and neither is a validation.

So a grant carrying `operations: {type: "…/path-scope", include: ["/*/get"]}` gets the canonicalizing
matcher on an id dimension — which §5.2 says *"over-grants on `include` path-form patterns and inverts
the intent on `exclude`"* — and on a foreign-granted chain those bytes are entirely caller-supplied.

**Why twelve days of four seats reading §5 did not surface it: the two readings agree on every
well-typed grant.** They diverge only on a **mistyped** one, which the type system nominally forbids
and nothing checks. Reading cannot separate them; only asking of each cell *what decides this, and who
supplies it* does.

### Delta

- §5.2 — the scope type is a property of the **dimension**, supplied by the call site, never read from
  a received entity. `scope_value_matches` and `pattern_covers` take it as a parameter, which is the
  signature every implementation already has.
- §5.2 — a received `scope` whose declared `type` contradicts its dimension is **refused
  `403 capability_denied`**, per M3's own error-code normalization for a rejected
  `system/capability/token`.
- §5.6 — `scope_subset`'s type-equality check becomes a dimension-supplied parameter rather than a
  comparison of two wire values.

**This makes the specification match the implementations rather than the reverse**, which is worth
stating plainly: the cohort is not being asked to change anything, and the corrected text is the one
every peer already executes.

---

## 4. Conformance impact

| | |
|---|---|
| **`J1`** | A peer whose `verify` path is total sees no behaviour change. A peer whose capability-validity gate misses a chain position changes from allow to deny. **No conformant peer regresses.** |
| **`J2`** | No seat changes: three independent implementations already do row 1. The change closes a readable branch that produces a leaking peer. |
| **`J3`** | All three seats have implemented the reduction; this makes it normative rather than convergent. |

**The check-set requirements this creates** — stated as requirements, not as vectors, per
`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 0:

1. `J1` needs the existing `CORE-EXCLUDE-UNMATCHABLE-1` extended with a **pattern-target** arm. Its
   current text drives a concrete request (`/{peer}/secret`) and therefore exercises the concrete
   branch only — **it cannot witness `J1` at all**, and it would have reported green on the hole.
   The control arm (a well-formed exclude beside the malformed one) is required on the pattern arm
   for the same reason it is required on the concrete one.
2. `J2` needs every per-entry filter arm driven under a **narrow** cap. A broad connection cap makes
   the correct and vacuous readings agree, which is why three green categories never witnessed this.
3. `J3` needs an `include_payload` subscribe on a pattern overlapping a grant exclude → `403`.

**All three are `unobserved-must` at the moment of landing** and must not be recorded as closed on
the strength of three seats agreeing (`L17`, `L18`).
