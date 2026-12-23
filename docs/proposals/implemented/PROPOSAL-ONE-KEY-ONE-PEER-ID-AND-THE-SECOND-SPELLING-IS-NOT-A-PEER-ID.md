# PROPOSAL — one key, one peer-id, and the second spelling is not a peer-id

**Proposes:** remove §1.5's **wire-acceptance carve-out**. For each `key_type` the canonical `hash_type`
is the only one a peer-id may carry; a value that decodes with any other is not a peer-id, is never
constructed, and is refused wherever a peer-id is presented. Every comparison of peer-ids becomes byte
equality, and the machinery that existed only to reconcile two spellings of one identity is deleted:
§3.6 rules 1, 3 and 4 (mint-time, lazy and comparison-time canonicalization), `pending-canonicalization`,
§5.2's `canonical_peer_id`, `resolve_peer_scope` and the undefined `recorded_public_key`, the
include/exclude asymmetry, the "third fail-closed arm", §4.6 step 3's binding-versus-form split, and
§1.5's correlation prohibition and multi-form scope.

**Status:** **FOLDED 2026-10-02 as `ENTITY-CORE-PROTOCOL` `0.8.3.21`** · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.4, §1.5, §3.x (`system/peer-id`), §3.6, §4.6, §4.7, §5.2, §5.4,
§6.2, §7.4 · `ENTITY-NATIVE-TYPE-SYSTEM.md` (absolute path validation) ·
`test-vectors/ecf-conformance/conformance-vectors.diag` (`peer_id.1`, `peer_id.2`).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements the handshake, `check_permission`, the capability handler, or path
validation, and every conformance seat scoring the `peers` dimension or the handshake.

**Answers:** two filings that are one question — which public keys count as "on hand" when resolving a
SHA-256-form peer-id (`canonical_peer_id` arm (a) calls `recorded_public_key`, which `0.8.3.20` never
defined; the filing seats measured three readings across their implementations) — and an audit of the
whole area that the question opened. **Supersedes the mechanism of**
`PROPOSAL-THE-PEERS-MATCH-CANONICALIZES-ONE-OPERAND-AND-THE-COMMENT-ABOVE-IT-SAYS-BOTH` (`0.8.3.20`) and of
`PROPOSAL-THE-IDENTITY-ENTITY-HAS-EIGHT-HOMES-AND-THE-LAST-SWEEP-TOOK-THE-TWO-THE-PROPOSAL-NAMED`'s
`resolve_peer_scope` (`0.8.2.29`). Their **properties** stand and are now met trivially: an `exclude` of
a peer excludes every way of addressing it, and no unreadable value widens a grant.

---

## §0 Summary

A peer has one key. §1.5 gives each `key_type` one canonical encoding of it — the key itself for
Ed25519 (identity form), its SHA-256 for long keys. The carve-out let a peer-id arrive in the **other**
encoding: SHA-256 of an Ed25519 key. That spelling cannot be turned back into the key, so comparing it
against the canonical spelling needs the key from somewhere else. Every recent `peers` defect lives in
that "somewhere else":

| Revision | What it had to add because two spellings existed |
|---|---|
| `0.8.2.29` | a received non-canonical `exclude` excluded nobody → `resolve_peer_scope`, asymmetric dispositions |
| `0.8.3.20` | the target was matched raw, so `exclude:[Y]` admitted Y's SHA-256 form → target canonicalization, `canonical_peer_id`, a third fail-closed arm |
| this filing | `canonical_peer_id` calls `recorded_public_key`, defined nowhere → three implementations, three answers |

Each fix was correct and each created the input for the next. The carve-out's only stated purpose is
backward compatibility with older implementations. There are none.

## §1 First principles

**What a peer-id is for.** It names one identity, as a string, in paths, grants and handshakes. The
property every consumer relies on is *one identity, one string*: §1.5's own argument for a canonical
form says so (*"the operator's mental model ('this identity has this permission') diverges from system
behavior"* when forms differ).

**What the carve-out costs.** A second spelling breaks that property, and restoring it at comparison
time needs the public key. The key is not in the SHA-256 spelling, so it must be looked up — in a
handshake record, in the scope being evaluated, in the peer's own identity. Which of those counts is a
policy every implementation answers differently, and a key the evaluating peer has not seen makes the
value undecidable, which then needs a disposition per scope position. None of that is about
authorization. It is all about spelling.

**What it buys.** The history is unambiguous. The proposal that made identity form canonical for
Ed25519 recorded that *"the cohort has no deployed pre-v7.64 SHA-256-form peers in production … the
carve-out is hygienic compatibility, not load-bearing"*, and that strict-from-day-one was *"viable;
equivalent … with the MAY removed."* The lazy path was kept only for a paste-any-form operator
convenience. No legitimate party holds only the SHA-256 form of an Ed25519 key: construction has been
canonical-only since v7.65, and identity form carries the key, so pre-contact policy never needs the
hash. The corpus's authoring rule is that there is no installed base and no backward compatibility.

**What remains true.** SHA-256 form is still the **canonical** form for long-key types (Ed448, ML-DSA,
`0xFE`) and is untouched. Those peer-ids do not carry the key, which is why §6.2's Base58 policy key
stays: it is the pre-contact handle for them, not a second spelling of anything.

**The disposition of an unreadable value.** A received capability is signed and cannot be repaired. If
its `peers` scope holds a value that is not a peer-id, the verifier cannot know what its author meant,
so the grant carrying it satisfies nothing — in either scope position. That is one rule where there
were two, and both old directions were already fail-closed; the new one is never wider than either.

## §2 Searched before ruling

`ENTITY-CORE-PROTOCOL.md`, `ENTITY-CBOR-ENCODING.md`, `ENTITY-NATIVE-TYPE-SYSTEM.md` and
`test-vectors/`; the extension corpus `specs/` and `guides/` — **no extension produces, stores or relies
on a non-canonical form**, and `EXTENSION-SIGNALING` already refuses one (*"including a well-formed but
non-canonical `hash_type` — → `unusable_key` … else one key presents two peer-ids"*); the pre-split
archive's `v7.0-core-revision/` (the v7.64 and v7.65 peer-id proposals); and non-test source in the three
ground-up implementations — **none constructs a non-canonical peer-id outside test fixtures.** The
"cross-form correlation lives in IDENTITY/REGISTRY/POLICY layers" sentence in §1.5 pointed at machinery
that exists in none of those specifications.

## §2a Options weighed

| | Option | Verdict |
|---|---|---|
| A | Define `recorded_public_key` (own key + handshake record) and keep the carve-out | Closes this filing; keeps every input that produced the last three. Rejected |
| B | Drop arm (a) only: resolve from the scope and the local identity | Deterministic, still two spellings, still asymmetric dispositions. Rejected |
| **C** | **Remove the carve-out: one form per `key_type`** | **Chosen.** Deletes the class |

## §3 The deltas

1. **§1.5** — the wire-acceptance carve-out, the correlation prohibition and the multi-form scope are
   replaced by **"One form per `key_type` `[MUST]`"**: a non-canonical value is not a peer-id; never
   constructed; refused `400 unsupported_key_type` in a `peer_id` field or a `peers` value, and
   `400 invalid_path` as a path's first segment.
2. **§3.6** — rules 1–4, the lazy-canonicalization paragraph and the two-canonicalizations paragraph are
   replaced by two rules: **at mint**, refuse a `peers` value that is neither `*` nor a peer-id; **at
   comparison**, literal equality, and a grant whose `peers` scope holds an unreadable value satisfies no
   dispatch, as does a target that is not a peer-id.
3. **§4.6 step 3** — the derivation runs in the canonical form; the binding-versus-form and
   strict-deployment paragraphs are replaced by one sentence placing the form refusal before the step.
4. **§4.7 step 7** — the form refusal is a key-type fact, refused there, `400 unsupported_key_type`.
5. **§5.2** — `canonical_peer_id` and `resolve_peer_scope` are replaced by `is_canonical_peer_id` and
   `peers_scope_readable`; `check_permission` and `check_grant_covers` match the target literally after
   both checks.
6. **§5.4** — `validate_absolute_path` refuses a first segment that decodes as a peer-id in another form.
7. **§1.4, §3.x, §6.2, §7.4, `is_peer_id`'s comment, `ENTITY-NATIVE-TYPE-SYSTEM`** — text that described
   the second spelling as current is corrected.
8. **Vectors `peer_id.1`, `peer_id.2`** encode the SHA-256 form of an Ed25519 key, which is no longer a
   peer-id. **Marked known-divergent in the corpus changelog, not regenerated here** — arch does not
   write vectors. The correction is a re-key to Ed448, whose canonical form is SHA-256, with the same
   digests; expected values are offered there for the regenerating seat to confirm independently.

## §4 Conformance — what a check must discriminate

1. **Handshake:** a `hello` whose `peer_id` is the SHA-256 form of an Ed25519 key → `400
   unsupported_key_type`, at §4.7 step 7. Never `200`, never `401 identity_mismatch`.
2. **Exclude:** grant `{include:["*"], exclude:[Y]}`, internal dispatch targeting Y's SHA-256 form → DENY
   (the target is not a peer-id). Same verdict as `0.8.3.20`'s case 1; the reason is now the target.
3. **Unreadable exclude:** a received capability whose grant is `{include:["*"], exclude:[Y in SHA-256
   form]}`, target Z ≠ Y in canonical form → DENY. Discriminates an implementation that drops the
   unreadable exclude and admits.
4. **Unreadable include:** grant `{include:[X in SHA-256 form]}`, target X in canonical form → DENY.
   **This reverses `0.8.3.20`'s case 6** (ALLOW via the scope-embedded key), which existed only to
   observe arm (b). Arm (b) is gone.
5. **Positive control:** grant `{include:[X]}`, target X, both canonical → ALLOW.
6. **Mint:** `configure` / `request` / `delegate` with a `peers` value in SHA-256 form for Ed25519 → `400
   unsupported_key_type`.
7. **Path:** an absolute path whose first segment is an Ed25519 peer-id in SHA-256 form → `400
   invalid_path`.

`0.8.3.20`'s cases 1–5 keep their verdicts; case 6 is withdrawn by case 4. These are requirements on the
check set. **Checks that assert acceptance of a non-canonical form now assert a non-conformance** and
are withdrawn: canonicalize-on-storage, lazy mint, canonicalize-on-first-contact and "strictness is not a
conformance surface" rows, wherever a seat holds them.

## Cell disclosure

**Read from:** `entity-core-keystone` `b7987aa1` `2026-10-02` — `tools/scope-cell-table.py` (146 cells). The
vector column is the table's own source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L1-PEE-IN-literal` | `no vector` | an unreadable `include` value now voids the grant instead of being dropped (§4 case 4) |
| `L1-PEE-IN-trailingS` | `no vector` | `peers_scope_readable` runs first; outcome otherwise unchanged |
| `L1-PEE-IN-bareS` | `no vector` | a target that is not a peer-id does not match `*` (as at `0.8.3.20`) |
| `L1-PEE-IN-path-formstring` | `no vector` | a path-form value is not a peer-id: the grant now satisfies nothing |
| `L1-PEE-GX-literal` | `no vector` | **the fail-open class.** Closed by the target predicate (§4 cases 2, 3) |
| `L1-PEE-GX-trailingS` | `no vector` | as `literal` |
| `L1-PEE-GX-bareS` | `no vector` | unchanged outcome; recorded because the operand predicate moved |
| `L1-PEE-GX-path-formstring` | `no vector` | an unreadable exclude now voids the grant (was: refuse the grant — same verdict) |

**No cell:** the L3/L4 `scope_subset` `peers` cells — `scope_subset` still compares literally, and with one
form per identity literal comparison is now exact rather than conservative. **No cell:** the handshake
key-type refusal (§4 case 1) and the path refusal (§4 case 7) — the table enumerates scope evaluation, not
admission. The table has no axis for the form of the value under test, which the filing seat recorded as
its own to decide.

---

## §5 Impact

- **Every implementation:** delete form canonicalization; refuse the non-canonical form at the handshake
  (all three ground-up implementations currently accept it, and all three appear to store the
  **presented** form rather than the canonical one, which this removes as a possibility); `peers`
  matching is literal after the two predicates. Most of the code `0.8.2.29` and `0.8.3.20` asked for is
  removed rather than added.
- **The `exclude` fail-open** that `0.8.3.20` closed in text and that is still live in at least one
  ground-up implementation's matcher is closed by the target predicate alone.
- **Generated peers** carrying lazy-canonicalization or arm (a)/(b) code delete it.
- **Breaking** for any deployment that relied on presenting the SHA-256 form of an Ed25519 key. There is
  no such deployment.
