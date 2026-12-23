# PROPOSAL — the authorizer and the handler count different sets, and the caller chooses the difference

**Status:** **RATIFIED and FOLDED — `specs/ENTITY-CORE-PROTOCOL.md` v`0.8.2.20`, at `6987e87`**, with
the corpus half at `entity-system-architecture` `c163933` (27 sites across 7 documents). **Six** deltas.

> ⚠ **`6987e87`'s own commit message does not name this proposal, so `spec provenance` reports it
> `normative-edit-without-proposal` and will keep doing so.** The finding is a **false positive about
> L1 and a true one about the commit**: the proposal existed, was reviewed by a second seat and was
> ratified before the fold — but **the gate resolves the link through the commit message, and that is
> the only place the link lives**, because `spec text is not our log` keeps it out of the spec. The
> commit is pushed and **amending it would require a force-push, which is never done here**, so the
> linkage is recorded at this end instead and the warning stands as a permanent, explained entry.
> **The rule for the next fold: the commit message names the proposal stem.**
**`G1`–`G4` close a live authorization bypass; `G5` lands the `R11` repair, which is the same code
path and is why the two ride together; `G6` was found during the fold and is `R11`'s defect at a
second function.** §2.1 adds two codes to a closed set that MUSTs one of them and never declared the
other — found while writing `G2`, and reported rather than folded silently.

> **Review and amendment, `2026-09-11`.** `entity-core-keystone` reviewed the draft against
> `entity-core-protocol` `564055f` and returned
> `ROUTING-2026-09-11-a-entity-system-architecture-the-0.8.2.20-review-g1-holds-g4-is-a-three-of-seven-sweep-and-g5-violates-1.4`
> (`6500d947`), verdict *fold `G1`–`G3`, hold `G4` and `G5`*. **Every finding they raised is adopted.
> All of their claims about this document were re-verified here before being acted on** (L22 — the
> party that moves a sentence owns re-checking it); each is pinned at the line below. **Three of their
> findings changed the fold and two changed only its evidence.** The two deltas they held are folded
> in **amended** form:
>
> | | draft | folded |
> |---|---|---|
> | **`G1`** | two layers derive the set | **three** — §9.1's conformance floor derives it a third time, in prose; and the subject rule is stated generally (`subject ⊆ effective_targets`) with `effective[0]` as its single-resource specialization |
> | **`G4`** | three sentences swept; *"the characterization caused three backends to skip the check"* | **seven sites** swept, including two pseudocode comments inside the block that implements the rule; **the causal story is withdrawn** — it is refuted in both corpora |
> | **`G5`** | `NEVER_MATCH = "/\x00never-match"` | **`NEVER_MATCH = "/never-match"`**, and **all three consumers ruled**, not one |
> | **§2.1** | *"`EXTENSION-ROLE` raises it at five sites"* | **one raise**, in `EXTENSION-ROLE` §4.3; tabulated in `GUIDE-ROLE` |
> | **§6** | *"`ocaml` and the generated `python` have no arity check"* | **three backends** — the generated `go` too, and it is in the reproducing set |

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §3.3's 400 row, §5.2 (`check_resource_scope`, and one new
definition), §5.4 (`canonicalize`, `matches_pattern`), §6.3's path-check characterization, §6.7's
caller-specified-paths rule.

**Provenance.** `entity-core-keystone` `ROUTING-2026-09-10-e-entity-system-architecture-f68-reproduces-on-three-of-five-and-the-count-rule-does-not-close-it`
(`0f99563d`), register id `F71`, an **executed five-backend wire probe** answering a question the
architecture seat routed because it could not answer it. The composition it measures (`F68`) was found
by the architecture seat while deriving an answer to an unrelated question from `entity-core-go`. **The
first statement of this ruling was wrong and `F71` refutes it; the corrected form is `G1` below.**

> **This proposal is a correction of the corpus, not of the implementations.** Five of the six
> artifacts that implement §5.2's caller-exclude rule implement it **as written**, and three of them
> disclose an unauthorized entity in consequence. **Where five independent implementations read a
> normative algorithm the same way and the result is a bypass, the algorithm is the defect.**

---

## 0. The finding in one page

`check_resource_scope` (§5.2) **skips** every requested target covered by the **caller's own**
`exclude`, on the stated ground that *"caller targeted it then excluded it — redundant but valid.
Effective target doesn't include it, so no authorization needed."* When **every** target is skipped the
loop body never runs and the function returns **true**.

Every handler specification in the corpus then derives its subject from **`ctx.resource.targets[0]`**.

**Composed: a caller names the path it wants, puts the same path in `exclude`, clears authorization
vacuously, and is acted upon.** The dimension that was supposed to bound it is the one the caller
switched off.

**Measured on the wire** (`entity-core-keystone`, five generator backends, `system/tree:get`, caller's
grant not covering `P`):

| backend | `targets:[P] exclude:[P]` | what came back |
|---|---|---|
| python · ocaml · go | **200** | `system/capability/policy-entry` — **the peer's own seed-policy entity** |
| csharp · typescript | `403 capability_denied` | — |

**The two that refuse do not refuse at §5.2.** All five skip identically; the two safe backends are
saved by a **second, independent authorization site in the tree handler** that re-authorizes the path
it is about to act on. **That site is §6.7's existing MUST, already implemented by peers that were not
aiming at this** — and it is the rule this proposal makes reachable, general, and applicable to reads.

**Scope of the composition, read at the line across the estate:**

| artifact | §5.2 skip | handler-level path check |
|---|---|---|
| keystone python | yes | defined, **called from nowhere** |
| keystone ocaml · generated go | yes | none |
| keystone csharp · typescript | yes | **live — in `TreeHandler` only** |
| `entity-core-rust` | yes | **none anywhere** (exhaustive named search) |
| `entity-core-py` | yes | live |
| `entity-core-go` | **no** — caller excludes unimplemented | live |

**Bound.** The ceiling is the **executing handler's own grant**, not the peer's root — the confused-deputy
shape, and the same bound as `0.8.2.19`'s `F67`. `F68` switches off **Dimension 3 only**: a caller still
needs Dimensions 1 and 2, so `register`'s install derivation is unreachable under the shipped discovery
floor. **The deployment where it bites is the plausible one and is stated as a design claim rather than a
measurement: a host granted `register` and narrowed on resources to its own subtree loses the subtree
bound entirely, because the dimension doing the narrowing is the one that switches off.**

---

## 1. `G1` — one function, called by both parties

**The root cause is not the skip and not the indexing. It is that two layers of this document derive
different sets from one field and neither names the other.** §5.2 computes *targets minus caller
excludes*; every handler counts `targets`. A rule telling both to "use the effective set" would be a
third statement of the same thing and would drift the same way.

**So the effective set becomes a named function, defined once, called by both.**

### 1.1 New — `effective_targets`, in §5.2 beside `check_resource_scope`

```
effective_targets(resource_target, local_peer_id):
  ; The targets a request actually names, after the caller's own exclusions.
  ; THE AUTHORIZER AND THE HANDLER MUST DERIVE THEIR SUBJECT FROM THIS ONE
  ; FUNCTION. It is stated as a function rather than as a rule in prose because
  ; the defect it closes is two layers computing the same set independently and
  ; drifting (F68): check_resource_scope skipped caller-excluded targets while
  ; every handler indexed targets[0], and the difference was the caller's to choose.
  caller_exclude = resource_target.exclude or []
  out = []
  for target in resource_target.targets:
    ct = canonicalize(target, local_peer_id)
    if is_covered_by(ct, caller_exclude, local_peer_id):
      continue        ; caller targeted it then excluded it — not a subject
    out.append(ct)
  return out
```

**`check_resource_scope` is restated in terms of it and its behaviour is unchanged** — it already
computed this set inline; it now names it. (The skip itself is correct and stays: a caller that
excludes a target is not asking for it, and requiring a grant for a path nobody requested would deny
legitimate traffic.)

**The parameter list is the answer to this delta's hardest objection**, which the draft raised against
itself and left open: *a handler specified in a different repository cannot be made to call a function
defined in this one.* Two things make it hold, and only the second was in the draft:

1. **`effective_targets` takes only values a handler already holds** — `ctx.resource` and
   `ctx.local_peer_id`. No grant, no capability, no dispatch state. A function an extension handler
   cannot call is a rule wearing a function's clothes; this one is callable at every site that indexes
   `targets[0]` today, which is what makes the rewrite mechanical rather than a redesign.
2. **It is nameable in the pseudocode both sides copy**, and the copy surface is therefore the
   load-bearing surface — **which is why this delta's sweep (§6) had to be widened past `specs/`, since
   the guides are what an extension author reads.**

### 1.1a §9.1 — the third derivation, and the one a new implementation builds from

**It is not two layers. It is three.** §9.1's MUST Implement floor derives the set a third time, in
prose, with `effective_targets` unnamed: *"full scope checking: effective target scope (targets minus
caller excludes) within effective grant scope."* **A floor row that re-derives the set is this
proposal's own diagnosed defect inside the document that diagnoses it** — and it is the second time in
four commits that a correction landed in a rule and missed §9.1's restatement of it (`05b7f74`, the
PD-2 two-arm framing). The folded row cites the function and is marked **MUST NOT restate its
derivation**.

### 1.4 The subject rule is stated generally, not as its own worked example

**`effective[0]` cannot be wrong at any site that exists** — measured, not reasoned: every pseudocode
block in the corpus that consumes `resource.targets` requires exactly one, in the
`len(targets) == 0` → `len(targets) != 1` form. **It is still the half-rule shape a third time**, and
the moment a set-valued operation is specified the only thing binding it would be prose beside a
block. So the folded rule is the general form with the current corpus as its specialization:

> `subject ⊆ effective_targets(ctx.resource, ctx.local_peer_id)` — **a handler MUST NOT act on a
> target `effective_targets` excluded, and MUST NOT widen the set.** For an operation requiring
> exactly one resource this is `effective[0]` and §3.3's cardinality rule applies; an operation whose
> specification defines a set-valued subject takes the whole list.

### 1.5 The extraction carries the validation step — it does not drop it

`check_resource_scope`'s loop calls `validate_absolute_path(ct)` on concrete targets. **Extracting the
loop head without it would have dropped a normative validation call from the folded text.** It is
carried, and made fail-closed — see `G6`, which is why that call was safe to move.

### 1.2 `§3.3`'s 400 row — the count **and the selection**

**Replace** the row's two-input sentence:

> **An operation that requires a resource answers ABSENT with `path_required` and MORE THAN ONE with
> `ambiguous_resource` (0.8.2.18)**

**with:**

> **An operation that requires a resource resolves it through `effective_targets` (§5.2) and answers
> from that list, never from `resource.targets` `[MUST]` (0.8.2.20):** an **empty** list with
> `path_required`, **more than one** entry with `ambiguous_resource`, and **exactly one** entry by
> proceeding **on that entry**. The two error inputs are different remedies and the code selects
> which; a handler specification that collapses them is non-conformant on the absent case. **An empty
> effective list IS the absent case** — a request naming one target and excluding it asks for nothing.
> **And the selection is the load-bearing half: a handler that counts the effective list and then
> indexes `resource.targets[0]` has implemented this row completely and is still reading a path no
> authorization covered.**

### 1.3 Why a count alone was wrong, stated so the next reader does not re-derive it

**The first form of this ruling said *count the effective set*, and `F71` broke it with one request:**
`targets:[P,Q] exclude:[P]`, where `Q` **is** in the caller's grant. The effective list is `[Q]`, size
one, so the arithmetic says proceed — **and all three reproducing peers returned `P`.**

**The count is the ambiguity rule. It carries none of the authority.** `effective[0]` does.

> **And the count, adopted alone, would have removed a live guard.** On `csharp` and `typescript` that
> request is refused **today** by a raw `Count != 1 → 400`; replacing raw with effective makes it one
> and lets it through, leaving those two resting entirely on their second site — which exists in
> `TreeHandler` and nowhere else in either backend.

---

## 2. `G2` — a pattern target is not a resource for an operation that requires one

§5.2 branches on `is_pattern` three times; **§3.3's row says nothing about patterns.** So one pattern
target counts as exactly one, clears every arity check in the corpus, and the handler treats a pattern
string as a path. **No implementation guards it** — measured across `entity-core-{go,rust,py}`.

**Add to §3.3's 400 row:**

> **A resource-requiring operation takes a CONCRETE path.** Where `effective_targets` yields a single
> entry and that entry `is_pattern`, the operation answers **`400 malformed_resource`** — the code that
> already means *not a usable path for this operation*. Pattern targets remain valid for operations
> whose specification defines a set-valued subject; this row binds only operations that require **a**
> resource.

**Not a bypass on its own** — a pattern target still has to clear grant include-coverage as a pattern.
It is the third undefined input on one field, and a ruling closing two of three would be the half-rule
this document has now shipped twice.

### 2.1 ⛔ Both codes this row MUSTs are missing from the closed set it belongs to

**Found while writing this delta, and it is `CP-10`'s shape inside the row that states `CP-10`'s rule.**
The §3.3 400 row enumerates *"more-specific 400 codes where one applies: `invalid_path`,
`invalid_params`, `unexpected_params`, `chain_depth_exceeded`, `signature_path_conflict`,
`path_required`"* — and then, in its own prose, **MUSTs `ambiguous_resource`, which is not in that
list.**

**Worse: `malformed_resource` does not occur in this document at all** — zero occurrences — while
`EXTENSION-ROLE` **raises it at one site (§4.3, line 547)** and `GUIDE-ROLE` tabulates it.

> ⛔ **The draft said *"five sites in `EXTENSION-ROLE`"* and that was wrong; the defect is not.**
> `grep -rn` returns **five LINES across three documents** — `EXTENSION-ROLE` 3, `GUIDE-ROLE` 1, and
> **our own `docs/DESIGN-REGISTER.md`** 1 — of which exactly one is a raise. Of the other two in
> `EXTENSION-ROLE`, one is prose stating the rule and one is a **cross-reference about a different
> code entirely** (*"the error matches the shape of `400 malformed_resource`"*, at
> `delegator_must_be_local_peer`). **A line count is not a site count, a cross-reference is not a
> raise, and a grep that reaches our own index is not a measurement of someone else's document.**
> Caught by `entity-core-keystone`; verified here. **One raise is strictly enough to carry this
> delta** — the fold states the claim the grep supports.

**The condition is core's**, by this row's own test: `resource` is a §3.2 EXECUTE field,
not any handler's invention, which is the exact argument the row makes for `path_required` being
declared here. **So an extension is raising a code for a core condition that core never declared** —
the same defect the architecture seat ruled against a domain spec (`invalid_resource` at `local/files`)
four days ago, sitting in the row that owns the rule.

**Add both to the enumeration:**

> …more-specific 400 codes where one applies: `invalid_path`, `invalid_params`, `unexpected_params`,
> `chain_depth_exceeded`, `signature_path_conflict`, `path_required`, **`ambiguous_resource`**,
> **`malformed_resource`**.

**`malformed_resource` means: a resource target is present and is not a usable path for this
operation** — a pattern where a concrete path is required (`G2`), or a string that is not a path at
all. It is distinct from `invalid_path` (the path is structurally invalid anywhere) and from
`path_required` (there is no target).

---

## 3. `G3` — §6.7's MUST is scoped to writes, and the measured harm is a read

**§6.7 already carries the general rule as a MUST:**

> *"When a handler **writes** to paths determined by the caller's request (URI, resource targets,
> params), the handler MUST verify the caller's capability covers the write path using
> `check_path_permission`. … If the caller's capability does not cover the path, the write MUST fail —
> the handler MUST NOT substitute its own grant."*

**`F71`'s measured disclosure is a `get`.** Reading an entity the caller's capability does not cover is
the same defect with the same cause and a different verb.

> ⭐ **Corroborated rather than argued, and by the corpus's most complete implementation:
> `entity-core-go` already applies the handler-level check on BOTH verbs** — `core/handler/handler.go:332`
> guards `path` and `:462` guards `writePath`, through the same `capability.CheckPathPermission`. **The
> act-neutral form is already one seat's shipped reading of a rule whose text says *writes*.** Measured
> by `entity-core-keystone` at `entity-core-go` `b320c1e`; recorded with the same weight as a catch.
>
> **One caution, carried forward unresolved:** no reason was found for the original write-scoping — no
> listing-performance or cached-read carve-out appears in §6.3, §6.7 or §6.9a. **That is a claim about a
> search of three sections, not a proof of absence**, and it is stated so a future reader can contradict
> it rather than inherit it. No carve-out is created here.

**Replace "writes to"/"write path"/"the write MUST fail" with the act-neutral form:**

> **When a handler READS OR WRITES at a path determined by the caller's request** (URI, resource
> targets, params), the handler **MUST** verify the caller's capability covers that path using
> `check_path_permission`. The caller's capability is the authorization for that access. **If it does
> not cover the path, the access MUST fail and the handler MUST NOT substitute its own grant** —
> including for a read, where the failure mode is disclosure rather than mutation.

**Add, because this is the sentence the composition needs:**

> **A handler MUST NOT act on a target that `effective_targets` excluded.** Where the two rules are
> both available — the dispatch-level check and the handler-level path check — a peer satisfies this
> one by deriving its subject from `effective_targets` (§5.2); the handler-level check is what makes
> the guarantee hold for subjects derived any other way.

---

## 4. `G4` — ⛔ the characterization that told implementers to skip it

**SEVEN sites describe the handler-level path check as secondary. The draft named three.** Which four
it missed is the finding, not the arithmetic:

| line | site | in the draft? |
|---|---|---|
| 2615 | §5.2 — *"When `resource` is present, this is a secondary defense-in-depth check — the dispatch-level `check_permission` handles the primary resource check."* | ✅ |
| 2615 | §5.2 — **the heading on the same line**: *"**Path scope** (handler-specific, defense-in-depth)"* | ❌ |
| 3501 | §6.3 — *"performs `check_path_permission` as a secondary check"* | ✅ |
| **3508** | §6.3 — **pseudocode comment**: *"; Defense-in-depth: re-checks resource authorization at the handler level."* | ❌ |
| **3511** | §6.3 — **pseudocode comment**: *"; execute.resource is present, this is a secondary check — dispatch"* | ❌ |
| 3695 | §6.7 summary | ✅ |
| **3782** | the §8 layer table — *"2: Handler \| … \| defense-in-depth path checks"* | ❌ |
| **4331** | **§9.1 MUST Implement** — *"defense-in-depth path scope via `check_path_permission`"* | ❌ |

*(Three further occurrences — 955, 2058/2089 — are the `signer` check and the revocation marker.
Correctly out of scope, and listed so the count is reviewable rather than asserted.)*

> ⛔ **Two of the four missed sites are pseudocode comments inside the block that implements the
> rule.** This proposal's own `L23` argument is that *the block is what gets implemented and the prose
> beside it is not* — **and the draft's sweep took the prose.** The third is §9.1, the same
> conformance-floor section `G1` was separately owed an edit in, four commits after a correction in
> this repo landed in a rule and missed §9.1's restatement of it. **A sweep scoped to the sentences
> that read like the rule is the same defect as a search scoped to `specs/`** — both stop at the
> surface where the rule is *argued* rather than the one where it is *executed*. Caught by
> `entity-core-keystone`; re-measured here at the line.

**`F68` is precisely the case where the premise is false.** The dispatch-level check does not handle
the primary resource check when the caller supplies an `exclude` covering its own target — it returns
ALLOW having checked nothing. **A characterization asserting the premise is wrong on its own terms.**

> ⛔ **The draft added *"and three backends took the text at its word"*. That is withdrawn — it is
> measurable after all, and it measures the other way.** Against `entity-core-keystone`'s five
> generator backends, transcription of the *"defense-in-depth"* characterization into peer source
> correlates with **presence** of the handler-level check, not with its omission: `csharp` and
> `typescript` transcribe it and both wrote the check (and both refuse `F68`); `python` transcribes it
> and defined the function; **`ocaml` and the generated `go` never mention it and never wrote it at
> all.** `python`'s dead check has a better-evidenced cause in its own docstring — it was authored as
> a **public seam for extension authors** (`capability.py:638`, naming `EXTENSION-HISTORY` §4.2), which
> is why no tree-handler calls it. **And the corpus contradicts the story two lines below the sentence
> the draft quoted:** §5.2's numbered list ends *"3. Both levels MUST pass. Handler scope alone does
> not authorize any data access."* **A backend that omitted the check omitted it against an explicit
> MUST in the same list. Nobody was told it was redundant.**
>
> **The delta's normative content is unaffected and folds; only its rationale changes, to one
> sentence.** A causal claim about other people's reasoning is cheap to write, unfalsifiable-looking,
> and — here — simply false; the defect needed no theory about who read what.

**Replace all seven with one statement, and put it in §5.2 with the others pointing at it:**

> **The handler-level path check is not secondary. `[MUST]` (0.8.2.20)** The dispatch-level
> `check_permission` authorizes the request the caller *made*; the handler-level check authorizes the
> path the handler is *about to touch*, and these differ whenever any part of the subject is derived
> after dispatch — a caller exclusion (§5.2 `effective_targets`), a path resolved at handler time, a
> listing expanded per entry, a merge resolving snapshot content into individual writes. **Where the
> dispatch-level check can be made vacuous by caller-controlled input, it is not a primary check and
> the handler-level check is the enforcement.** Calling it *defense-in-depth* invited implementations
> to omit it when `resource` is present; that reading is **withdrawn**.

---

## 5. `G5` — `R11`: `canonicalize` is made total, and the sentinel is a GUARD rather than a string

**The defect** (`ROUTING-2026-09-10-a-entity-core-keystone-the-canonicalize-rejection-is-honoured-nowhere-and-neither-party-noticed-why`):
§5.4's `canonicalize` declares two `error(...)` returns and **not one of its normative call sites can
consume them** — `scope_value_matches` ends `return matches_pattern(canonicalize(…), canonicalize(…))`,
`check_resource_scope` does `ct = canonicalize(…)`, and a corpus-wide search for a call site handling a
failure returns nothing. **Five implementations did not err independently: the declared contract is
unimplementable at every call site this document defines.** `*/`-leading patterns reach the matcher
everywhere, failing closed in three artifacts **by accident** and over-granting in a formal model.

**Why it rides here:** it is the same code path — a caller-supplied resource string arriving at the
matcher — and `L23`'s pseudocode axis means the expensive part is the sweep, not the edit. One sweep.

### 5.1 The repair

```
NEVER_MATCH = "/never-match"     ; single-segment absolute path whose first
                                 ; segment cannot be a peer_id (is_peer_id
                                 ; requires >= 46 Base58 chars, and "-" is
                                 ; outside the Base58 alphabet). Star-free,
                                 ; plain ASCII, greppable.

canonicalize(path, local_peer_id):
  ; TOTAL. Return domain is "a canonical path OR NEVER_MATCH". Malformed input
  ; yields NEVER_MATCH rather than an error return no call site can consume
  ; (R11). The diagnostic belongs at admission, where an error channel exists —
  ; not here, where every caller is a matcher.
  if path starts with "./" or path starts with "../":
    return NEVER_MATCH        ; reserved: directory-relative (§1.4)
  if path starts with "*/":
    return NEVER_MATCH        ; ambiguous bare peer wildcard: use /*/rest
  if path starts with "/": return path
  return "/" + local_peer_id + "/" + path
```

> ⛔ **The draft's value was `"/\x00never-match"` and it is withdrawn: a NUL byte in a path is
> forbidden by §1.4, line 349 — *"Paths MUST NOT contain null bytes"* — a MUST 2,170 lines above the
> function being edited, uncited.** `canonicalize`'s declared return is a path. Raised by
> `entity-core-keystone`, verified here, **and it is not academic in their tree: both backends that
> reproduce `F68` validate caller-supplied resource targets by rejecting exactly that byte**
> (`handlers.py:175`, `peer.ml:366`). A sentinel a conformant peer's own §1.4 validator classifies as
> malformed input is indistinguishable in provenance from a rejected caller string. **They also
> measured the transferable hazard twice by accident:** `dart` and `ruby` each wrote a literal NUL
> where they meant the escape, `file` called both `data`, and a cohort survey reported both peers as
> lacking a feature they had. **A control byte 46 implementations must transcribe into 46 languages is
> a deliberate instance of a defect class we have already measured.**
>
> **`/never-match` is chosen over keystone's proposed `//never-match`, and the difference is the point
> of the objection.** `//never-match` is unrepresentable because an existing §1.4 MUST forbids it
> (*"no empty segments"*, the same line as the NUL clause) — **which is the same shape as the value it
> replaces: still a string the spec says a path cannot be.** `/never-match` violates **no §1.4
> character rule at all.** It is unreachable as a *canonical* path for a **structural** reason already
> stated in this document's own `is_peer_id`: its first segment is 11 characters where a peer_id needs
> at least 46, and contains a character outside the Base58 alphabet. **Unreachable by construction
> beats forbidden by prohibition** — nothing new has to be declared, and the sentinel is not a value
> any conformant validator anywhere is obliged to reject on sight.
>
> **And §7 records the corpus making this exact decision once already, in the direction we are now
> going:** the default policy entry is *"stored at the literal path `system/capability/policy/default`
> — not a form, a sentinel; v7.63 `F8` — **renamed from `*`**."* **The corpus has already moved a
> sentinel off a metacharacter and onto a plain readable word.** The draft moved one the other way.
>
> **Checked, because a reviewer will ask: `/never-match` matches only itself under the shipped
> matcher**, with or without the rule below. It is single-segment, so the `/*/` arm returns false for
> want of a second separator (`/*/*` does not match it); the `pattern/*` arm is a prefix test it
> fails; and the bare-`*` arm is not reachable for a top-level operand. A caller who literally supplies
> `/never-match` gets the sentinel back as a fixed point, matches nothing, and is refused at
> validation — which is the correct outcome for a malformed path, not a collision.

**And the rule that makes it a guarantee rather than an accident:**

> **`matches_pattern` MUST return false when either operand is `NEVER_MATCH` `[MUST]`.** The sentinel's
> safety is a **matcher rule**, not a property of the string. Relying on a value being unmatchable is
> the same reasoning that made the error return safe-looking: a grant pattern of `/*/*` matches a great
> many strings, and a sentinel that merely *looks* unmatchable fails closed by accident again.
>
> **The sentinel MUST additionally be star-free** — it contains no `*`. This is the second line of
> defence and it is stated because it is doing real work: `entity-core-formalization` measured
> `matches_pattern` against an independently transcribed matcher over every `(path, pattern)` pair of
> 1–3 segments — **3276 pairs, 108 disagreements, all one-directional, the divergence exactly the
> interior-`*` class, and star-free patterns agreeing 1521 of 1521.** So on a star-free value every arm
> of both matchers collapses to equality: **if the matcher rule above is ever omitted, a star-free
> sentinel still matches only itself.** *(Bounded to 1–3 segments and controlled against this
> document's own examples; not a theorem. Stated as measured.)*

### 5.1a All THREE consumers are ruled, not one

**A total function only relocates the hazard unless every consumer of the sentinel is told what to do
with it — and the draft ruled one of three.** `canonicalize`'s return reaches `matches_pattern`
(§5.4), `validate_absolute_path` (§5.4, whose own MUST says it is called *"on all tree paths —
dispatch, storage, entity data path-reference fields"*), and whatever storage path that MUST reaches.
**Ruling only the matcher would have handed the unconsumable error to the function printed directly
beneath it.** Raised by `entity-core-keystone`, and their framing of it is exactly right and is
`0.8.2.19`'s own transferable lesson pointed at us: *changing what a shared value MEANS re-scopes
every check that reads it, and those readers are listed nowhere — enumerate them before repurposing.*

| Consumer | Folded rule |
|---|---|
| `matches_pattern` | **MUST return false** for either operand — stated as the first arm |
| `validate_absolute_path` | **MUST `error`** — which it already does by construction. **This is not a relocated defect; it is the designed destination.** Its callers, unlike a matcher's, *have* an error channel — that is the whole distinction `R11` turns on |
| Storage / tree access | A path canonicalizing to `NEVER_MATCH` **MUST NOT** be stored, used as a key, or resolved against the tree |

**The in-band sentinel is kept deliberately, over an out-of-band `(ok, value)`.** Out-of-band would
make every call site decide what a failure means — and in a matcher the answer is always *no match*,
written independently at three sites. **That is `F68`'s own shape: one question, answered separately
by each layer, free to drift.** `G1` argues a set should be a named function rather than a rule
restated per layer; the same argument applies to a failure value, and a proposal that made the
opposite choice one section later would be arguing against itself.

### 5.2 The diagnostic moves to admission

A malformed path SHOULD be refused with **`400 invalid_path`** at request admission — §6.5's
canonicalization step, which has a caller to answer — rather than at the matcher, which has none. **A
peer that admits the request and matches nothing is conformant**; the sentinel is what makes that safe.

---

## 5b. `G6` — ⛔ `R11` is a CLASS, not a function: `validate_absolute_path`'s verdict is discarded at both its call sites

**Found while folding `G5`, by reading the block `G1` was extracting rather than the sentence that
named it.** Neither the draft nor the review had it.

`R11` was stated as *"`canonicalize` declares two `error(...)` returns and no call site can consume
them."* **The same defect is one function over, and there it is worse, because the callers CAN
consume and simply do not:**

| site | code | what it does with the verdict |
|---|---|---|
| §1.4 `resolve_path`, line 288 | `validate_absolute_path(canonical)` under the comment `; MUST — reject malformed peer_id segment` | **discards it**, then `return canonical` |
| §5.2 `check_resource_scope`, line 2356 | `validate_absolute_path(ct)` | **discards it**, then falls through to the coverage checks |

**A validator whose verdict is dropped enforces nothing.** The §1.4 site is the sharper of the two: it
is annotated as a MUST, it is the function the whole dispatch path calls to turn a URI into a path,
and it has been in this state while every reader of the line took the comment for the behaviour.

**This is why `G1` could safely move that call into `effective_targets`** — and it is why the
extraction had to carry it rather than drop it. **Folded:** both call sites consume the verdict and
fail closed — `400 invalid_path` where a caller is being answered, `false`/`DENY` inside an
authorization predicate — and the rule is stated once, as a class, in §5.4.

> **The transferable half, and it is the reason this delta exists at all: `R11` was routed, reviewed
> by three parties and folded as a fact about ONE FUNCTION, because that is the function the finding
> named.** The class — *this document declares failure returns that its own call sites discard* — was
> never the search. **Five sites, two functions, one defect.** When a finding is *"X's error is
> unconsumable"*, the sweep is **every declared failure return in the document**, not X's.

---

## 6. The pseudocode sweep — the part that is not a sentence

**`L23`'s pseudocode axis: a block *executes* a rule and shares none of its vocabulary, so
enumerate-by-subject and grep-the-literal both miss it.** Every block below derives a subject from a
resource and MUST be rewritten to call `effective_targets`.

**In this repository:** §5.2 `check_resource_scope` (restated, no behaviour change) · §6.3
`check_path_permission` and the **listing filter** (each entry is a caller-derived path — §6.7's rule
already binds it and the filter already does it; the text should say which rule it is satisfying) ·
§6.5's canonicalization step for `G5`'s admission diagnostic · **§6.13's `register`/`unregister`
block**, which derives the install pattern from `EXECUTE.resource.targets[0]`.

> ⭐ **§6.13 already MUSTs the arity rule, in this document, and THREE generator backends do not
> implement it.** *"The handler MUST require exactly one resource target: **more than one** target is
> rejected with **400 `ambiguous_resource`**, and **zero** targets … with **400 `path_required`**."*
> **`ocaml` (`peer.ml:356`), the generated `python` (`handlers.py:163`) and the generated `go`
> (`handlers.go:231-243`) have no arity check at all** — each takes the head of a list of any length,
> `ocaml` under a comment claiming otherwise. **That is a conformance failure against a landed core MUST
> and it is independent of `F68`**; it is also what makes `F71`'s case D reach `targets[0]` at those
> backends in the first place. The edit here is the `effective_targets` rewrite; the non-conformance is
> already owed.
>
> ⛔ **The draft said *two* backends and the missing one is in the reproducing set.** The generated
> `go`'s `execResourceTarget` tests `len(targets) == 0` and returns `targets[0]`, so `registerPattern`
> (`:622`) takes the head exactly as `ocaml` and `python` do. **The three with no arity check are
> exactly the three that reproduce `F68`, which is not a coincidence: the head selection is what makes
> case D reach `targets[0]`.** `entity-core-keystone` owns this correction — their census published
> *"`ocaml` and `python` have no arity check … `csharp`, `typescript` count"*, which **names four of
> five and leaves the fifth to be inferred into the counting half** — and it rode into this proposal
> and two routing packets before anyone re-derived it. Re-verified in their tree here.
>
> ⛔ **And a second §6.13 non-conformance the arity framing hides: all five backends emit the WRONG
> CODE for the absent case.** §3.3 and §6.13 pin *zero → `path_required`*; **every one of the five
> answers `ambiguous_resource`** — the `>1` code for the `=0` condition, inverted rather than merely
> collapsed. `csharp` and `typescript` have the arity check and still do this, so **having the count
> does not imply having the codes**, and a worklist keyed on arity alone marks two backends done while
> they are still non-conformant. **Against landed text, independent of all six deltas, and it cannot be
> invalidated by this fold** — so it is owed now rather than at the cohort pass.

**In `entity-system-architecture` — folded in the same session as a separate commit, because a fold is
a delivery to everyone who consumes it (`L21`) and a half-landed subject rule is worse than none:**

> ⛔ **The draft scoped this sweep to `specs/` and reported *"the five §2.8 sites and
> `DOMAIN-LOCAL-FILES`"*; a re-measure the previous day made it **22 across 5 documents**; the true
> population is **27 `targets[0]` sites across 7 documents**. Both earlier numbers were the size of a
> search, not of the thing.** The two documents no sweep had reached are **`guides/`** —
> `GUIDE-COMPUTE-PROGRAMMING` (4) and `GUIDE-ROLE` (1) — **and the guides are the copy surface `G1`'s
> whole mechanism rests on**, since a function is only callable by a handler in another repository if
> it is named in the pseudocode that handler's author copies. Caught by `entity-core-keystone`, who
> recounted at **28**; the fourth counting error in this arc, and re-measured here per document:

| document | sites |
|---|---|
| `specs/extensions/EXTENSION-CONTINUATION.md` | 6 |
| `specs/extensions/EXTENSION-ROLE.md` | 5 |
| `specs/extensions/EXTENSION-COMPUTE.md` | 4 |
| `specs/domains/DOMAIN-LOCAL-FILES.md` | 4 — today `tree_path = ctx.resource.targets[0]` with no guard of any kind |
| `guides/GUIDE-COMPUTE-PROGRAMMING.md` | 4 |
| `specs/extensions/EXTENSION-SUBSCRIPTION.md` | 3 |
| `guides/GUIDE-ROLE.md` | 1 |
| **total** | **27** |

**Surveyed and deliberately NOT changed**, so the next sweep does not re-derive it: `EXTENSION-ROLE`
§2.2's per-op block naming §3.3 as its authority (a citation, and §3.3 now carries the rule);
`EXTENSION-SUBSTITUTE`, which consumes `ctx.resource_target` **whole, as a scope for a sub-dispatch
capability check** rather than as a subject to act on — a different use of the field, and widening it
to `effective_targets` is a design question this fold has not studied; `SDK-EXTENSION-OPERATIONS` and
`GUIDE-CAPABILITIES`, which name the field in a type declaration and a dimension table.

---

## 7. Impact on implementations

| seat | what changes |
|---|---|
| `entity-core-go` | **Least.** Caller excludes are unimplemented, so `effective_targets` is new behaviour rather than a correction; the handler-level check is already live at `core/tree/handler.go:169`/`:377`. The restored `content` arity guard is unaffected — effective == raw there until excludes land |
| `entity-core-py` | The `effective_targets` selection in the shared resource helper; the handler-level check is already live at `entity_handlers/tree.py:133` |
| `entity-core-rust` | **Most, and two independent items.** The selection at every site reading `resource.targets` — `role`'s helper is already guarded, `attestation`/`quorum`/`identity`/`core/tree` are not — **and a handler-level path check, which an exhaustive named search finds nowhere in `core/` or `extensions/`**, against a MUST that predates this proposal |
| `entity-core-keystone` | Four generator backends: the selection everywhere; **wire python's dead `check_path_permission`**; add the check to `ocaml` and the generated `go`. **A flag day for the scaffold, and the ordering is theirs** — they have declined moving the 46 ahead of reference-peer convergence, on the ground that the fix is not one shape, and this proposal does not disturb that |

**No wire format changes. No renumbering. The locked core is untouched ([ADR-0002]).** `G1`–`G3` change
which subject a handler may act on; `G4` changes a characterization; `G5` changes a pseudocode return
value no call site could consume; `G6` makes two existing validator calls consume the verdict they
already computed.

**Sequencing — reaffirmed, and it is `entity-core-keystone`'s call on their own scaffold.** Do not move
the 46 generated backends ahead of reference-peer convergence. That was their position before this
review and the review strengthens it: a cohort pass run against the draft would have transcribed a
characterization that is now withdrawn in **four more places** than the draft swept, and a sentinel
that is now a different value. **The §6.13 arity and absent-code non-conformance is the exception and
should be taken on its own** — it is against landed text, predates every delta here, and cannot be
invalidated by this fold.

---

## 8. Conformance-corpus demonstration

**The finding is already demonstrated rather than argued** — `F71` is an executed five-backend probe
with three controls per peer, including the antecedent arm (*same target, no `exclude`, MUST be 403*).
**The conformance obligations this proposal creates are:**

1. **Self-excluded target** — `targets:[P] exclude:[P]`, `P` outside the caller's grant → **`400
   path_required`**. Security vector; today three artifacts answer `200`.
2. **Mixed target with a self-exclusion** (`F71` case D) — `targets:[P,Q] exclude:[P]`, `Q` in-grant →
   proceed **on `Q`**, and the check MUST assert the **field that identifies which target was acted
   on**, because both answers are `200` (`GUIDE-CONFORMANCE` §2.4c).
3. **Two targets, no exclusion** → `400 ambiguous_resource`. Unreachable by accident, which is why
   three implementations shipped the absent arm alone against correct text.
4. **Single pattern target** → `400 malformed_resource`.
5. **`R11`** — a `*/`-leading pattern in a grant matches nothing and does not error.

> ⚠ **Two measurement invariants, both earned by `F71` and both able to invalidate a whole run.**
> ① **Check the grant the target peer is running under.** Every generated peer's harness launches with
> an open seed policy, under which nothing is out of grant and this composition has nothing to bypass —
> a probe run in the census configuration reports the guard holding for a reason unrelated to the
> guard. ② **Case D is decided by a witness field, never by a status.** Both targets answer `200`;
> only the returned entity's type says which one was read.

**Not yet measured:** `entity-core-rust`, predicted to reproduce from a source read. That prediction is
not a measurement and the vector above is the instrument.

---

## 9. Class

**Security correction (authorization bypass) + editorial reconciliation.** `G1`–`G3` are normative and
change peer behaviour. `G4` withdraws a characterization. `G5` replaces an unimplementable contract
with a total function plus a matcher rule.

**This proposal states a rule that already existed and makes it reachable.** §6.7's MUST was landed
text; what was missing was that it applied to reads, that a named function existed for both parties to
call, and that the document did not describe it as optional in the case where it is the only thing
standing.

---

## 10. What this proposal does NOT do

- **It does not remove §5.2's caller-exclude skip.** The skip is correct: a caller that excludes a
  target is not requesting it, and demanding grant coverage for an unrequested path would refuse
  legitimate traffic. **The defect was never the skip; it was that only one layer performed it.**
- **It does not mandate two authorization sites.** A peer deriving every subject from
  `effective_targets` satisfies `G3` without a second check. The second site is one conformant strategy
  — and the one that saved two backends from a rule nobody had written — but requiring both would be a
  design change this proposal has not studied.
- **It does not rule `K-4a`** (whether `matches_pattern` gains an interior-`*` arm or an implementation
  loses one). `G5`'s sentinel is independent of that ruling, which is why it can land without it.
- **It does not write vectors.** §8 states what a check set must satisfy; the sets are the
  implementations' and the oracle's (`GUIDE-EXTENSION-DEVELOPMENT` §7).
