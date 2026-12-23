# PROPOSAL — a path is absolute iff it begins with `/`, and no segment is decoded to decide

**Status:** IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.32 (2026-11-09; §7). DRAFT 1 — 2026-11-09. **Validated:** built at three implementations, and one wire check passes at all three
(§3). Folds with `PROPOSAL-POST-0.8.3.31-A-A-MINT-IS-JUDGED-IN-THE-FRAME-ITS-GRANT-WAS-WRITTEN-IN-AND-KEEP-ANSWERS-ONLY-WHAT-THE-CALLER-COULD-READ`.
**Tier:** core
**Target:** `ENTITY-CORE-PROTOCOL` §1.4 (*Three addressing forms*, *Peer-relative paths*)
**Byte format:** unchanged. **Pseudocode:** unchanged; §5.4 `canonicalize` already decides by the leading `/` alone, and
this proposal brings §1.4's prose to it.
**Provenance:** the core audit backlog's X-13, read at one implementation's source and then measured at three.

---

## §1 The defect

§1.4 states the path model three times, and they disagree.

- *"**Peer-relative paths** do not start with `/`"* (the path grammar).
- `canonicalize` (§5.4): *"Already absolute — pass through. `if path starts with "/": return path`. Peer-relative —
  resolve to local peer."* Nothing else is tested.
- *Peer-relative paths*: *"A peer-relative path has no leading `/` **and no peer_id as its first segment**."* The
  *Three addressing forms* table says the same thing: *"Caller convenience — no peer_id segment."*

The third reading leaves `{X}/a` unclassified when `X` is a peer_id: it is not peer-relative, and it has no leading `/`.
An implementer who fills that gap with *"then it names X's namespace"* has built a second path model. A peer then checks a
caller's permission with one model and stores with the other.

**Why this is a security defect and not wording.** Take a caller holding a grant over `/{local}/*` that writes at `{X}/a`.
Where the capability check canonicalizes by the leading `/` and storage guesses from the first segment, the permission is
checked at `/{local}/{X}/a` and the write lands at `/{X}/a`. That is the reader's cached view of X's namespace, which the
caller's grant does not cover, and which other readers trust as X's (the universal address space, local-view authority).
Where the two are reversed, a write the grant covers is refused. Two of three implementations had written the guess
down, one failing open and one failing closed, and at one of them two of the sites decided **which peer a request is
routed to**.

## §2 The rule

**A path is absolute iff it begins with `/` `[MUST]`.** Every other path is peer-relative and is qualified to
`/{local_peer_id}/…`, whatever its first segment. Nothing decodes a segment to decide. This is the rule `canonicalize`
already executes, and the path grammar already states.

### §2.1 The edits

**E1 — §1.4 *Three addressing forms*, the peer-relative row.** *"Caller convenience — no peer_id segment. Resolved to
local peer's namespace."* becomes *"Caller convenience — no leading `/`. Resolved to the local peer's namespace."*

**E2 — §1.4 *Peer-relative paths*, first sentence.** *"A peer-relative path has no leading `/` and no peer_id as its first
segment."* becomes:

> A peer-relative path is a path with no leading `/`, **whatever its first segment** `[MUST]`: `{X}/a` is
> `/{local_peer_id}/{X}/a` even when `X` is a peer_id. Whether a path is absolute is decided by its leading `/` alone
> (§5.4 `canonicalize`); a path is never classified by decoding a segment. A path checked under one classification and
> used under another is checked at one address and acts at another.

Nothing else in §1.4 changes. *"A path like `/alice_id/system/tree` is NOT peer-relative — it already has a leading `/`
and a peer_id segment"* is true under the rule and stays.

## §3 Conformance — what a check set must drive

A caller holding `/{local}/*` writes at `{X}/data/a`, with `X` a string that is a well-formed peer_id → **200**. The binding
is at `/{local}/{X}/data/a`, and `/{X}/data/a` stays unbound. The same write by a caller whose grant covers
`/{X}/data/*` and not `/{local}/*` → **403 `capability_denied`**.

**Measured: the first arm only.** It exists, and passes against three implementations in one implementation's gate.
Before their fixes, one implementation stored the write at `/{X}/data/a`, and another answered `403` to the caller the
grant covered. **The second arm is owed.** It is the first arm's control from the other side: the grant that a guessing reader would
think covers the write does not. **Cohort-consistent:** one seat's check against three seats, not independent
convergence.

## §4 Impact

- Implementations that classify a path by its first segment anywhere: capability checks, storage, dispatch qualification,
  routing, signature-pointer construction, an inbox target. The measured sites included a builder that wrote
  `{signer}/system/signature/{hex}` without its leading `/` and relied on the guess to place it. **Every path a peer
  builds from a peer_id carries its leading `/`.**
- No wire format, type or code changes.

## §5 Alternatives

- **Keep the clause and define the gap** (*`{X}/a` with `X` a peer_id is `/{X}/a`*). This makes a peer's classification
  depend on whether it can decode a segment, and a segment that is a peer_id under a future `key_type` (§1.5) would change
  meaning when a peer upgrades. It also requires every caller-facing layer to agree on the decoder. Rejected.
- **Refuse `{X}/a` when `X` is a peer_id.** This is a guard where none is needed, and it refuses a legitimate local path
  (a namespace may hold any segment). Rejected.

## §6 What is not claimed

- The three implementations were measured by one implementation's check, cohort-consistently.
- Two of the three implementations' pre-fix behaviours are their own measurements.

## §7 Folded — 2026-11-09

E1 and E2 as written. **Found while folding: the corpus wrote the rule's counter-example as its own notation.** Twelve
sites across six documents spelled a peer-first path without its leading `/`, as a template for an absolute path:
§3.5's own invariant-pointer definition (`{peer_id}/system/signature/{content_hash_hex}`), the read recipe's pointer, and
pointers or head paths in `EXTENSION-IDENTITY`, `EXTENSION-TREE`, `EXTENSION-NETWORK`, `EXTENSION-CONTINUATION` and an
application convention. Read literally under §2's rule, each one names a path in the local namespace. At one
implementation a signature-pointer builder was written from that template and relied on the guess to place it. All
twelve carry their leading `/` now. This is notation, so no obligation moved and no version moved for it. Two lines that
describe an earlier version's placement are history and are unchanged.

## Cell disclosure

**Read from:** `entity-core-keystone` `ccc02e2c` `2026-11-09` — `tools/scope-cell-table.py` (146 cells; 134 live).

**No cell:** the fold changes how a request's PATH is classified before canonicalization, in prose only: §5.4
`canonicalize` already classified by the leading `/`, and it is unchanged. The table's `operand` axis varies the
pattern, not the form of the value under test, so no cell sees the classification. The fold's check is a tree-write
row, not a scope cell.
