# PROPOSAL — the request signs itself, and ingestion bound that signature forever

**Proposes:** §6.5's envelope-signature ingestion skips the signature whose `target` is the envelope's own
root entity. That signature is consumed by `verify_request` from `included`, and binding it persists one
tree entry per request, which §4.10(b) forbids.

**Status:** **FOLDED 2026-10-01 as `ENTITY-CORE-PROTOCOL` `0.8.3.18`** · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §4.10, §5.2, §6.5.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements envelope ingestion.

**Answers:** `entity-core-keystone` `KS-45`, re-raised in
`ROUTING-2026-10-01-a-entity-system-architecture-the-review-you-asked-for-two-rulings-pushed-back-the-connect-order-is-not-total-yet-and-gos-worklist-is-half-done`
§1. Arch had declined it on two grounds, and both misread the text (§1).

---

## §1 Why the decline was wrong

Arch declined `KS-45` with two arguments:

1. *"Unbinding is garbage collection, and §6.3 makes GC implementation-defined."* §6.3's sentence is
   about a content-store entity **after a `put` removed its binding**. It does not license dropping a
   binding §6.5 mandates, and a bound entity is not collectable. So the cost was not answerable locally.
2. *"§6.5's cross-peer sync equivalence … identical post-state."* That paragraph says the verifier reads
   one path whichever **route**, ingestion or sync, put a signature there. It is route equivalence into
   one verifier, not a requirement that two peers hold identical state.

Keystone also pointed out that the two arguments contradict each other: if a peer may collect the
binding, post-state is not identical either.

## §2 First principles

- **What the binding is for.** §6.5 binds signatures at `/{signer}/system/signature/{hex(target)}` so that
  later validation can find them by tree lookup. The case that motivated it is a target-minted credential
  verified locally, whose root signature must be reachable at the invariant pointer.
- **What the request's own signature is for.** `verify_request` (§5.2) finds it with
  `find_signature(execute.content_hash, included)`, from `included`, never from the tree. Its target is the
  EXECUTE entity, which is not stored. Nothing dereferences the binding afterwards. A search of both
  corpora for a lookup of `system/signature/{hex(request hash)}` finds one candidate,
  `EXTENSION-REGISTRY`'s register request, and its target is a **params** entity (`request`), not the
  envelope root.
- **What the binding costs.** One tree entry and one content-store entity **per request**, forever.
  §4.10(b): *"memory … MUST NOT grow without bound under sustained load … A per-request … resource leak is
  non-conformant."* So the landed rule obliges a peer to do what §4.10 forbids.

So the binding is unbounded and buys nothing. The remedy that keeps post-state identical across peers is a
**MUST NOT bind**, not a MAY: an optional binding would make `get /{signer}/system/signature/{reqhash}`
answer on one peer and not another, which was arch's original concern and is correct as far as it goes.

## §3 The delta

| # | site | change |
|---|---|---|
| **D1** | §6.5 `ingest_envelope_signatures` | skip a signature whose `data.target` equals the envelope root's `content_hash`, in the content store and the tree alike |
| **D2** | §6.5, *Scope (uniform)* | one sentence: the request's or response's own signature is consumed from `included` and is not ingested; why |

## §4 What this does NOT do

- **It does not change `verify_request`.** It already reads `included`.
- **It does not exempt any other signature.** Every signature on an `included` entity is still bound, on
  every envelope type the `0.8.2.19` generalization names, including a capability's root signature.
- **It does not add a GC rule.** None is needed once nothing per-request is persisted.

## Cell disclosure

**Read from:** `entity-core-keystone` `d22c7c24` `2026-10-01` — `tools/scope-cell-table.py` (146 cells, layers
L1 `check_permission` · L2 `check_path_permission` · L3/L4 `scope_subset`). Written after the fold: the section
as landed carried no source line and no statement the gate could read.

**No cell:** the fold changes §6.5's signature ingestion, which binds a signature at a path. No layer of the
table is an ingestion step, and the fold changes no scope-algebra function. §5's two cases are
requirements on the check set for the §9.1 ingestion row, which the table does not enumerate.

## §5 Conformance

1. After a signed EXECUTE is served, `get /{author}/system/signature/{hex(execute.content_hash)}` →
   **not found** (`404`, or the §6.7 masking answer).
2. **Control:** a signature in the same envelope over an `included` capability **is** bound and found.

## §6 Impact

- **Implementations:** a seat that binds the request's own signature stops. A seat that already skips it
  changes nothing. **Census not taken.** Case 1 takes it.
- **Wire:** none.
- **Breaking:** for a client that read back its own request signature from the peer's tree. No
  specification defines that read.
