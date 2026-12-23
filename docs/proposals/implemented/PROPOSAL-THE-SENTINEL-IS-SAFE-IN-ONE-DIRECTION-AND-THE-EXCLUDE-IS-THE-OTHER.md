# PROPOSAL — the sentinel is safe in one direction, the exclude is the other, and a path's channel is not what validates it

**Status:** **RATIFIED and FOLDED — `specs/ENTITY-CORE-PROTOCOL.md` v`0.8.2.21`.** Five deltas.

> **The fold's own gate caught this seat breaking the rule this seat enforces.** `spec check` failed
> with **five `impl-team-ref` errors**: the first draft of the fold named `entity-core-rust` and
> `entity-core-go` inside normative text, attributing findings where the implementers would read them.
> **That is *spec text is not our log*, in the revision correcting three seats' findings.** The
> attribution belongs here, where it is complete and dated and cannot go stale inside a normative
> sentence; the spec now describes the defects without naming who found them. **The ratcheted gate is
> the reason this is a paragraph and not a peer's packet three weeks from now.**

**`H1` is a fail-open this seat introduced at `0.8.2.20`, and it is the reason all five ride together
rather than waiting for a routing cadence.**

**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §5.2 (`matches_scope`, `check_resource_scope`,
`effective_targets`), §5.4 (`NEVER_MATCH`'s consumer table), §6.3 (`check_path_permission`'s authority),
§6.7 (caller-specified paths), §6.8 (`caller_capability`'s purposes), §6.13, §9.1.

**Provenance — three seats, independently, inside four days of the fold they are correcting.**

| finding | filed by | packet (full stem) |
|---|---|---|
| `H1` the sentinel's safety is not uniform over scope positions | `entity-core-rust` | `ROUTING-2026-09-11-b-to-arch-two-asks-from-landing-0.8.2.20-the-deputys-level-2-authority-and-the-never-match-asymmetry` |
| `H2` `effective_targets`' return domain contradicts §6.13's worked example | `entity-core-py` | `ROUTING-2026-09-11-b-to-arch-0.8.2.20-absorbed-and-two-filings` (`SA-PY-50`) |
| `H3` a params-carried path never meets the resource-target pre-validator | `entity-core-go` | `ROUTING-2026-09-11-d-to-arch-a-remote-dos-in-the-store-path-boundary-and-a-wire-vector-ask` |
| `H4` which capability does the handler-level check run against | `entity-core-rust` | as `H1` |
| `H5` the §6.7 write-scope carve-out | arch, owed since `0.8.2.20` | — |

> **`0.8.2.20` was folded four days ago and three of these five correct it. That is the correct
> outcome and it should be said plainly rather than apologised for: the fold made the cohort read
> `check_path_permission`, `canonicalize` and the resource path for the first time as authorization
> inputs, and reading them is what found these. `H1` is a genuine regression this seat shipped; `H2`
> is a genuine self-contradiction this seat shipped; `H3` is a class this seat named in `G6` and swept
> two sites of when it had more. None of the three was reachable by reviewing the proposal — all
> three needed somebody to build it.**

---

## 1. `H1` — ⛔ the fail-open: `NEVER_MATCH` is uniform over OPERANDS, and its safety is not uniform over POSITIONS

**`0.8.2.20` ruled *"`matches_pattern` MUST return false when either operand is `NEVER_MATCH`"* and
argued its safety from the **include** side — a malformed pattern covers nothing, so a grant grants
nothing, so it fails closed. **That argument does not survive being moved one array over.**

| position | `NEVER_MATCH` means | direction |
|---|---|---|
| `resources.include` | covers nothing | **narrows** — fail-closed ✅ |
| `resources.exclude` | carves out nothing | **widens** — fail-OPEN ⛔ |

**The worked case is a plausible spelling, not a contrived one.** A granter writes
`exclude: ["*/secret"]`, meaning *not `secret`, in any peer's namespace*. `*/` is the one form
`canonicalize` maps to `NEVER_MATCH` (it is ambiguous without a leading `/`; the intended spelling is
`/*/secret`). Under the `0.8.2.20` rule that exclusion **excludes nothing**, and the grant is silently
wider than its author wrote — with no error anywhere, because the sentinel's whole design is that it
does not raise.

### 1.1 It is three sites, not one, and one of them is fail-closed BY ACCIDENT

Filed as one site. Measured here at the line, it is three, and **the inconsistency is the sharper
finding** — the same sentinel, the same `exclude` semantics, two dispositions:

| site | code | disposition |
|---|---|---|
| §5.2 `matches_scope`'s exclude loop | `if scope_value_matches(value, pattern, …): return false` | ⛔ **fail-OPEN** — and this is the site every dimension of every grant runs through |
| §5.2 `check_resource_scope`, **concrete** target arm | `if matches_pattern(ct, cge): return false` | ⛔ **fail-OPEN** |
| §5.2 `check_resource_scope`, **pattern** target arm | `if not is_covered_by(cge, caller_exclude, …): return false` | ✅ fail-closed — **by accident**, because the test is negated for an unrelated reason |

**`entity-core-rust` had the fail-closed disposition before this fold and `0.8.2.20` reversed it**,
under a comment in their tree saying exactly why it was written that way: *"never as a silent no-op
that would under-exclude."* **They shipped our ruling anyway and filed the objection, with a
well-formed-exclude control beside the flipped row so it could not be mistaken for having deleted the
exclude arm. That is the right way to disagree with an authority and it is worth saying so.**

### 1.2 The ruling — refuse it where it is written, and fail closed where it is read

**Both halves land. Neither alone is enough, and the reason is this arc's own lesson: a single layer
that can be made vacuous by input is not a gate.**

**(a) A capability carrying an unmatchable scope pattern is INVALID `[MUST]`.** At mint, at
delegation, and at chain verification, a capability any of whose scope patterns canonicalizes to
`NEVER_MATCH` MUST be refused — `400 invalid_path` at an authoring surface, and treated as an invalid
capability at verification. **This is the same argument that moved `canonicalize`'s diagnostic to
admission in `0.8.2.20`: the diagnostic belongs where there is a caller to answer.** A grant is
authored once and evaluated thousands of times; the authoring step is the one with a human and an
error channel, and it is the only place the granter — *the party harmed by the widening* — is still
present.

> **Stated as a MUST and not a MAY, deliberately.** §5.4 says a peer that admits a `*/`-leading
> pattern and matches nothing *is conformant*; that remains true for a **request path**. For a
> **persisted or presented capability** it must not be a choice: two conformant peers would then reach
> **different authorization decisions on the same capability** — one refusing it, one honouring a
> grant wider than written. That is a `MAY` whose readings diverge across a peer boundary, which this
> project's own rule says to pin rather than leave (`AGENTS.md`, *pin the cross-impl-observable
> surface*). `entity-core-rust` proposed exactly this as their option (c) and named it as their
> charter's preference; it is adopted, promoted from *permitted* to *required*.

**(b) An unmatchable pattern in an EXCLUDE array excludes EVERYTHING `[MUST]`.** Where a scope
`exclude` entry canonicalizes to `NEVER_MATCH`, the exclusion is treated as covering every value, and
the scope check DENIES. **This is the safety net for a capability that got in — and it is stated at
the scope layer, not inside `matches_pattern`.**

> **Why not make `matches_pattern` position-aware, which is the obvious fix.** `matches_pattern` is a
> pure two-string predicate with call sites that are not scope checks at all; threading a position
> parameter through it changes every one of them to fix two. **`matches_scope` and
> `check_resource_scope` already know which array they are reading** — the knowledge exists exactly
> where it is needed and nowhere else. The matcher rule stays uniform over operands, which is what
> makes it simple enough to transcribe correctly into 46 languages.

**`matches_pattern`'s rule is unchanged.** It still returns false for either operand. What changes is
that **an exclude's caller reads a `false` from a `NEVER_MATCH` pattern as *deny*, not as *no-op***.

---

## 2. `H2` — ⛔ `effective_targets` returns the RAW survivor, and §6.13's own example is the proof

`0.8.2.20`'s pseudocode is `out.append(ct)` — the **canonical** form. **§6.13, in the same revision,
derives the install pattern from `effective_targets(...)[0]` against the `system/handler/` prefix, and
its own worked example is `resource: {targets: ["system/handler/local/files"]}` — peer-relative.**
Under a canonical return, `effective[0]` is `/{peer_id}/system/handler/local/files` and **the
derivation this document states does not fire.**

**This is a self-contradiction inside one revision, not a cohort divergence**, and that is what
decides it: `entity-core-py` filed it, and both ground-up seats return the raw survivor — but a
cohort implementation is not evidence that a cohort ruling is right (`L18`). **The evidence is
§6.13's own sentence disagreeing with §5.2's own block.**

**Ruled: the return is the RAW survivor; the SKIP is decided on canonical forms.**

```
effective_targets(resource_target, local_peer_id):
  …
  for target in resource_target.targets or []:
    ct = canonicalize(target, local_peer_id)      ; DECIDE on the canonical form —
                                                  ; both layers must agree on WHICH
                                                  ; targets survive, and that is the
                                                  ; whole point of the function
    if is_covered_by(ct, caller_exclude, local_peer_id):
      continue
    out.append(target)                            ; RETURN the raw survivor (0.8.2.21)
  return out
```

- **The security property is unchanged, and this is why it is a one-line correction rather than a
  re-ruling.** The skip is decided canonically, so both layers agree on the surviving set; and the
  canonical form of a raw survivor is a member of the canonical effective set, so
  `subject ⊆ effective_targets` holds under either return.
- **Canonicalizing the return is actively harmful at a second site:** `entity-core-go` records that it
  would double-qualify a bare target through a non-idempotent qualify step. A handler that needs the
  absolute form calls `canonicalize` itself, which is the existing convention everywhere else.
- ⚠ **`validate_absolute_path` is still applied to `ct`, not to the returned value.** The validation
  is a property of the canonical form; nothing about this delta relaxes `G6`.

> **What makes this worth a delta rather than an erratum: it was undetectable.** Every arm of
> `CORE-RESOURCE-EFFECTIVE-1` passes under either reading. **A third seat reading the pseudocode
> literally passes the whole check set and then answers `path_required` where §6.13 expects a
> pattern** — a conformance-green implementation of a rule the document states two ways.

---

## 3. `H3` — ⛔ a path is validated by the BOUNDARY it reaches, never by the channel that carried it

**`entity-core-go` found a wire-reachable remote DoS and fixed it; the spec is why it existed.**
`system/tree:extract` (`paths[]`) and `:merge` (`target_prefix` + source bindings) derive tree paths
from **params**. Their store boundary asserted — panicked — on a malformed path, under a comment
claiming its input was pre-validated. **It was not: the dispatch pre-validator sees
`resource.targets` and nothing else.** Any authenticated peer holding an ordinary grant could crash
the connection task.

**The spec's contribution to that is precise and is ours.** §5.4's validation MUST is written about
*"all tree paths (dispatch, storage, entity data path-reference fields)"* and §6.7's rule names
*"URI, resource targets, params"* — **so the rule already reaches params and the cohort still built a
pre-validator keyed to one channel.** A rule stated over an enumeration of *channels* invites an
implementation that enumerates channels; the property is not about channels.

**Add to §5.4, beside the consumer table:**

> **Path validation is a property of the BOUNDARY, not of the channel `[MUST]` (0.8.2.21).** Every
> path that reaches the location index, the content store or the tree is validated **at that
> boundary**, whatever carried it — a resource target, a URI, a `params` field, an entry of a
> caller-supplied array, or a path the handler constructed by concatenation. **A boundary MUST NOT
> assume its input was validated upstream, and MUST NOT assert on a malformed path.** A store
> boundary that panics, aborts, or invokes undefined behaviour on caller-derived input is a remote
> denial of service, and a comment asserting the input is pre-validated is not an enforcement point —
> it is `G6`'s defect one layer down: *a contract this document declares and no call site honours.*
> **Fail closed: a read at an invalid path is ABSENT, a write to one is an ERROR, and the request is
> answered `400 invalid_path`.**

> ⛔ **This is `G6`'s class and `0.8.2.20` swept two sites of it when it had more.** `G6` named the
> class — *declared failure returns that call sites discard* — and swept `validate_absolute_path`'s
> two. **An `assert`/`panic` on a caller-derived path is the same defect with the verdict not merely
> discarded but converted into a crash**, and it lives one layer below the functions `G6` looked at.
> The transferable rule, stated for the third time in this arc because it keeps being the answer:
> **when a finding names a defect CLASS, the sweep is the class, not the sites the filer happened to
> reach.** `entity-core-rust` routed a panic-shape heads-up, `entity-core-go` followed it into their
> own tree, and that is how this was found — **by a seat acting on another seat's grep, not by arch.**

---

## 4. `H4` — which capability does the handler-level check run against? Landed text answers it, and `0.8.2.20` made one word stale

**`entity-core-rust` asks whether §6.3's `capability` parameter is the CHAIN INITIATOR or the
authority §5.2 authorized THIS dispatch with. They are the same value on the wire and different
values everywhere else, and §6.3's pseudocode cannot tell them apart.**

**Measured, not reasoned, which is why this is a ruling and not a discussion:** implementing §6.3 made
them read `caller_capability` as an authorization input for the first time, and the value arriving at
`system/tree:put` on a continuation's standing leg was **the inbox deliver token** —
`handlers:[system/inbox]`, `operations:[receive]` — four hops after the delivery that minted it.
**`entity-core-go` propagates the same field for the same stated reason and its path check reads it.**
Not a rust shape.

**The answer is in §6.8 and needs no new rule:**

> *"The propagated `caller_capability` exists for exactly two purposes: (a) a caller-specified-path
> authorization check a handler performs **voluntarily** when it acts on a path the caller named, and
> (b) history attribution."*

**So the authority is selected by WHO NAMED THE PATH, not by who initiated the chain:**

| the handler is about to touch | authority |
|---|---|
| a path **the caller named** — a resource target, a URI suffix, a `params` path the caller supplied | **the caller's verified capability** (§6.7) |
| a path **the handler derived** that the caller did not name — a merge expansion, a listing entry, an autonomous write, a continuation's onward leg | **the executing handler's own grant** (§6.8, unconditionally) |
| a peer-root dispatch (§6.8 — the peer acting as tree owner) | **no check** — the capability is informational and checking it would make the handler-level check stricter than the dispatch-level one for the same dispatch |

**Two corrections this forces, both ours:**

1. ⛔ **`voluntarily` is stale and is struck.** `0.8.2.20` promoted the caller-specified-path check
   from *defense-in-depth* to **the enforcement** and made it act-neutral — **and did not sweep §6.8's
   restatement of it**, which still describes the same check as optional. **`L23` again, in the
   revision that swept seven sites of exactly this for `G4`**, and it is the second time in two
   revisions that a correction landed in the rule and missed a restatement. The word is now `[MUST]`.
2. ⛔ **rust's *"a deputy's Level-2 authority has no source in any tree"* is answered: it has one, and
   §6.7's own summary says the context carries it** — *"the handler execution context provides the
   handler with: the handler's own grant (from `system/capability/grants/{pattern}`), the caller's
   verified capability, …"*. **A handler whose context does not carry its own grant cannot implement
   §6.8 at all**, and that is an implementation gap rather than a spec hole. **§6.3's pseudocode is
   amended to take the authority explicitly** rather than a parameter named `capability` that two
   seats filled from attribution.

**What rust shipped meanwhile — scoping their §6.3 check to external dispatches — is conformant under
this ruling** and is the conservative half of it. The widening they held back (§3.6b's Level 2
re-rooting) is now specified, and lands on their schedule, not ours.

---

## 5. `H5` — the §6.7 write-scope carve-out: ruled CLOSED, no carve-out exists

`0.8.2.20` extended §6.7 from *writes* to *reads or writes* and recorded an open caution: **no reason
was found for the original write-scoping, and that was a claim about a search of three sections, not
a proof of absence.** It was routed as owed.

**Ruled: there is no carve-out, and the search is now stated so it is reviewable.** §6.3, §6.7, §6.9a
and the listing-filter paragraph were read; **the listing filter already checks every returned entry
individually against the request's capability**, which is the read path at its highest volume, so a
performance rationale for exempting reads would have had to exempt that too and does not. No cached-
read, no snapshot, no projection carve-out appears anywhere. **The extension stands unconditionally.**

> **A negative is only reviewable if it names the region it searched** — the discipline this seat
> keeps re-earning. Two sections and a paragraph, named. If a seat knows of a rationale, it refutes
> this by citation.

---

## 6. Conformance requirements this proposal creates

**Arch states what a check set must satisfy; the sets are the implementations' and the oracle's
(`GUIDE-EXTENSION-DEVELOPMENT` §7).** These are obligations, not vectors.

1. ⭐ **Malformed grant exclude (`H1`) — and it IS wire-observable, which the filing seat did not
   claim.** Mint a capability with `resources: {include: ["/*/*"], exclude: ["*/secret"]}`; request
   `/{peer}/secret`. **MUST deny.** A peer on the `0.8.2.20` rule allows it. **The discriminating
   control is a well-formed `exclude: ["/*/secret"]` beside it** — without that arm the row cannot
   tell a working exclude from a peer that denies everything.
2. **Unmatchable pattern at capability admission (`H1a`)** — minting or delegating a capability
   carrying `*/`-leading scope patterns MUST be refused.
3. **Malformed params-carried path (`H3`)** — EXECUTE `system/tree:extract` with a **valid** resource
   target and `paths: ["\x01x"]`. **MUST answer 4xx and MUST NOT crash.** Cannot be a false pass: a
   peer that pre-validates only the resource target answers 200 or dies; one that validates at the
   boundary answers 400. **`entity-core-go` carries the portable check** once §7's disposition is
   pinned.
4. **`effective_targets` return form (`H2`)** — not separately drivable, by construction. **Recorded
   as a KNOWN-UNOBSERVABLE row rather than omitted**: §6.13's `register` with a peer-relative target
   is the closest observable proxy, and it is already driven.

> ⚠ **`entity-core-rust` recorded a caveat about requirement 1 of the `0.8.2.20` set that applies to
> all of these and is now standing corpus knowledge: `resource_effective` scores the UNION of the two
> sites this document permits.** They measured it rather than inferring it — a peer scored 6P/0F with
> `targets.first()` restored inside the handler, because their boundary narrowing had already reduced
> the list. **This follows from the ruling and is nobody's defect** (§5.2 does not mandate two sites),
> but **a green row does not attribute which layer earned it**, including for a seat that narrows at
> the boundary and has the per-handler selection wrong. Any report citing the category says so.

---

## 7. What this proposal does NOT do

- **It does not re-open `0.8.2.20`'s subject rule.** `subject ⊆ effective_targets` is unchanged and
  is measured green at three seats over the wire.
- **It does not make `matches_pattern` position-aware.** §1.2(b) is stated at the scope layer, which
  already knows the position.
- **It does not rule `extract`'s malformed SUB-path disposition.** That is `EXTENSION-TREE`'s and is
  ruled in `entity-system-architecture`, in the same session — a core proposal is the wrong home for
  an extension's error disposition.
- **It does not sweep the `403` slot.** `entity-core-py`'s `SA-PY-51` censused thirteen spellings
  absent from both corpora; twelve name conditions needing rows in their owning extension tables, and
  that is authoring work across six specs. **Ledgered, not folded here, and not claimed as done.**
- **It does not measure any sibling.** `entity-core-go` fixed the panic in their tree and states they
  have not measured rust or py for it; that stands, and each seat confirms in its own.
