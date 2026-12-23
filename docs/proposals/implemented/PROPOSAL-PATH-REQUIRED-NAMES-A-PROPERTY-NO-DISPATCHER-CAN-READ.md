# PROPOSAL — `path_required` is raised at dispatch on a property that is defined nowhere and declared nowhere

**Status:** **RULED + FOLDED 2026-09-09 as `0.8.2.17` — option (c).** The dispatch-level reading is
withdrawn; `path_required` stays a core-declared code and is raised by the handler, with each
operation's own specification stating whether it requires a `resource`. The manifest field (option
(a)) is a coherent design and files separately on its own merits — it is wire-visible and every peer
re-registers, so it is not something to smuggle in as a defect fix.
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §3.3's 400 row, §3.2's `resource` paragraph, and
`system/handler/operation-spec` (§6.2).
**Finding ID:** **CG-3**, raised by `entity-core-go` while auditing `0.8.2.14` as *"clarify B
placement — is `path_required` required at dispatch pre-handler, or is in-handler raising
conformant? Pin it so the cohort doesn't split."*
**The answer was neither.** The placement *was* stated and **the requirement was not implementable as
written**, which is why the cohort had already split. Ruled (c) and folded — see the status above.

---

## 1. Three statements, and no implementation can satisfy all of them

**§3.3's 400 row (`0.8.2.14`)** — the requirement:

> **`path_required`** is raised when a **directly-callable** op is invoked with no `resource` (§3.2).
> It is raised **at dispatch, before the handler runs**, which is why it is available to every
> handler and is declared here rather than in any one handler's code set.

**§3.2 — the section it cites — says the opposite posture, and does not contain the term:**

> `resource` is optional. … **When absent, no resource check at dispatch; the handler may still
> check internally.**

**`system/handler/operation-spec` (§6.2) — what the dispatcher actually has to read:**

```
system/handler/operation-spec := {
  fields: {
    input_type:  {type_ref: "system/type/name", optional: true}
    output_type: {type_ref: "system/type/name", optional: true}
  }
}
```

**Two fields. Neither says whether the operation requires a resource.**

## 2. The three defects, separately

1. **`directly-callable` is defined nowhere.** It occurs **exactly once in the entire
   specification** — in the row that depends on it — and cites §3.2, which does not contain the
   term. The predicate that decides *which operations the MUST binds* has no definition.
2. **§3.2 and §3.3 now contradict each other.** One says an absent `resource` is fine at dispatch
   and the handler may check internally; the other says the dispatcher raises `400` before the
   handler runs. Both are normative, both landed, and `0.8.2.14` did not sweep the companion
   section.
3. **⛔ There is no declared site the dispatcher can read.** Even granting a definition, a dispatcher
   is *pre-handler* by construction: it has the manifest and nothing else. The manifest carries no
   resource-requirement field, so **the dispatcher cannot evaluate the predicate at the moment the
   MUST requires it to.** The requirement is not merely ambiguous — as specified, it is
   unimplementable.

**This is the standing rule about a normative MUST naming a value or capability**: it does not land
without a declared site a peer can carry, plus a check that drives it. `0.8.2.14` landed the code
and the placement and neither the site nor the predicate.

## 3. The cohort has already split, and the split is evidence rather than sloppiness

`entity-core-go`, audited 2026-09-09: **`system/content` returns `path_required`; `core/tree/handler.go`,
`ext/inbox` and `ext/continuation` still return `invalid_params`.** They raised it as a placement
question about their own inconsistency.

**It is not their inconsistency.** A conformant implementer reading §3.3 looks for the property to
branch on, finds none in the manifest, and does the only thing available — raises it inside the
handlers where the requirement is locally obvious. That is the specification's shape showing
through, and it is a second instance of §6.2's own pattern: an operation *"where no resource is
legitimate"* — `configure`, `create_quorum` — must not be caught by a blanket dispatch rule, and
today nothing distinguishes them.

## 4. Three ways to fix it, and they are genuinely different designs

**(a) Declare it on the operation.** Add `requires_resource: {type_ref: "primitive/boolean",
optional: true}` to `system/handler/operation-spec`, defaulting absent = not required. The
dispatcher reads the manifest it already resolved, and `directly-callable` is deleted in favour of a
field. **Cheapest to check, and it is a wire-visible manifest change.**

**(b) Keep the predicate, define it structurally.** Rule that *directly-callable* means an operation
whose `targets` are not derivable from `params` — i.e. define it against something already in the
manifest. **No new field, but the definition has to be exhibited on every existing operation before
it can be believed**, and §3.2's `targets` lives on the *request*, not the manifest.

**(c) Move it back into the handler.** Retract the dispatch-level claim, restore §3.2's posture, and
let each operation's own spec MUST the code — which is what `EXTENSION-CONTENT` §6.2/§6.3 already
do, and what produced the code in the first place. **`path_required` stays a core-declared code
because the condition is core's; the raising site becomes the handler's.** No manifest change, and
the cohort's current behaviour becomes conformant.

**Recommendation: (c) now, (a) later if a dispatcher-level check is wanted.** (c) is one paragraph,
resolves the §3.2/§3.3 contradiction in favour of the section that was not swept, makes three of
four `entity-core-go` sites correct as they stand, and costs no wire change. (a) is the better
end-state and should be proposed on its own merits rather than smuggled in as a bug fix — it is a
manifest schema change and every peer re-registers.

**RULED (c), 2026-09-09, and folded at `0.8.2.17`.** Defect 3 forces it: a rule no conformant
implementation can execute is retracted, not re-homed. (a) remains the better end-state and files
separately — it is a wire-visible manifest change and deserves to be argued on its own merits.

## 5. Class

**A rule ruled in one section whose companion section was never swept** — the same shape as
`0.8.2.15` and `0.8.2.16`, arriving a third time inside the same week, and this time in a fold that
was *itself* a correction. `0.8.2.14` enumerated `path_required` in §3.3's code table, correctly, and
did not read §3.2 — the section it cites by number in the sentence it added.

***The cheap check this earns: when a fold cites a section, open that section.*** A citation added
during a fold is an assertion about the cited text, and it is the one assertion the fold never
verifies because the citation looks like a reference rather than a claim.
