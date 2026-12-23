# PROPOSAL — post-0.8.4 -L: the code names what the peer cannot do — a `params` it cannot hash, and a key it cannot verify

**Status:** FOLDED at `ENTITY-CORE-PROTOCOL` 0.8.4.14 — 2026-12-09 (§10). DRAFT 1 — 2026-12-08. **For build.** Both rows move a code on the wire: every measured implementation
answers the other reading today. It folds when two implementations have built L1 and L2 and §6's rows agree at them.
**Amendment 1 — 2026-12-09** (§9): L2 states that a `key_type` string with no supported code is
`400 unsupported_key_type`, and KEYTYPE-AUTHOR-1 gains that arm; L1 reaches §4.7 steps 1 and 1a, and *a format the
peer runs* is the peer's own set; PARAMS-FMT-2's `resource.targets` arm is recorded.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one sentence each in §1.8's table, §3.4, §5.2 (*The order*, *How deep member types goes*, step 2), §5.2a
(the `INVALID` mapping and two rows), §1.5 (*Where this binds*), §5.5 (the per-link signature test and the
multi-signature count); a scope clause in §4.11's table and cause order and in `verify_request`'s precondition.
Amendment 1: one sentence in §1.5 (*Where this binds*, under L2's text); §4.7's refusal order, steps 1 and 1a.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.12`, read after `PROPOSAL-POST-0.8.4-K-A-CAVEAT-BINDS-DELEGATION-FROM-ITS-CARRIER-THE-CHAIN-STEP-RUNS-ITS-PASSES-IN-ONE-ORDER-AND-A-BIGNUM-NEVER-REACHES-A-TOKEN`
K2, which names §5.5's passes in §5.2. Neither row depends on K2's fold; L2's chain clause is written against its
pass 4.
**Requirement:** a refusal whose cause is that the peer cannot run something (a hash format, a signature algorithm)
carries the code for that cause, at the step that needs it, at every site where the verdict rests on it.
- a `params` whose `content_hash` is under a format the peer does not run is `400 unsupported_content_hash_format`;
- an identity whose `key_type` the peer does not verify, where a verdict rests on verifying it alone, is
  `400 unsupported_key_type`.
**Rests on:**
- §1.2 (*"An implementation receiving a `content_hash` whose format code it does not support SHALL return
  `unsupported_content_hash_format`"*).
- §1.5 (*"Impls receiving a `key_type` they do not support MUST return `400 unsupported_key_type`"*) and §7.3 (*"refuses
  one wherever it must verify with `400 unsupported_key_type`"*).
- §4.11 (*"The frame obligation belongs to the class; the CODE belongs to the cause"*; *"Within hash format, malformed
  wins"*).
- §5.2 (*"Every address `verify_request` resolves is tested for its format where it sits"*; the `author` format arm at
  step 2) and §5.2a (the format rows).
- §5.5's multi-signature loop (a signer whose identity is not carried is not counted).
**Model:** P-6, P-10, P-12 (§1.12). No row adds a mechanism; each moves one code to the cause the text already names
elsewhere. **P-6:** nothing refused today is admitted: L1 and L2 change the code of a refusal, and L2's uncounted signer
was already uncounted (`signature_verifies` fails closed). **P-10:** no signature under an algorithm the peer does not
verify is ever counted as valid. **P-12:** no state is read.
**State:** no new type, field, code or operation. `[MUST]`s: ±0.
**Origin:** a blind read of the `0.8.2.31` → `0.8.4.11` text, crossed against seven generated implementations
(findings F344, F346), verified against `0.8.4.12`. The reference oracle's implementer had logged F344 as an ambiguity.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **L1** | **A `params` whose `content_hash` is under a format the peer does not run is refused at member types, `400 unsupported_content_hash_format`, carrying `request`.** Malformed wins inside member types: every member's type is judged first, so the code never depends on which formats a peer runs. §4.11's *"every `content_hash`"* is the root's and each `included` value's | §5.2 *How deep member types goes*; §1.2 | an implementation answering `400 invalid_request` for this input: the code changes; status, step and `request` do not | moves an obligation |
| **L2** | **An identity whose `key_type` the peer does not verify (§7.3) is refused `400 unsupported_key_type` wherever a verdict rests on verifying it alone**: the request's `author` (§5.2 step 2, after it resolves, before its signature is checked) and a single-sig `granter` (§5.5, the link's signature test). **In a multi-granter, a signer whose `key_type` the peer does not verify is not counted**, as a signer whose identity is not carried is not; a threshold left unmet is `403 capability_denied` as today | §1.5 *Where this binds*; §5.2; §5.5 | an implementation answering `401 authentication_failed` (author) or `403 capability_denied` (granter) for this input | moves an obligation |

---

## §1 The defects

**L1.** Four statements reach a `params` whose `content_hash` names a format the responder does not run:

- §1.8's table, the `params` row: *"MUST at member types (§5.2) · 400 `invalid_request`"*, for a `params` *"whose
  embedded hash does not bind"*. §3.4 and §5.2 say the same of a hash that does not bind.
- §1.2: an implementation receiving a `content_hash` whose format code it does not support *"SHALL return
  `unsupported_content_hash_format`"*.
- §4.11's table: *"A `content_hash` or `included` key under a format code the responder does not run → 400
  `unsupported_content_hash_format`, no `request`"*. Its cause order says *"hash format, over every `content_hash` and
  every `included` key"*, and `verify_request`'s precondition says *"every `content_hash` … is under a format the peer
  runs"*. Read literally, these put the test at the receive boundary, with no `request`.
- `ENTITY-CORE-CONFORMANCE-SUITE` §8 (4d) puts *"a hash in `params`"* where its operation reads it, on the malformed
  arm only.

A responder cannot compute a hash under a format it does not run, so it cannot know whether the hash binds. Reading
*"does not bind"* to cover *"cannot tell"* is what §1.2 forbids (*"rather than silently failing"*). The four
statements give four answers: `invalid_request` at member types, `unsupported_content_hash_format` at member types, at
the operation, or at the receive boundary with no `request`. Every measured implementation answers the first.

**L2.** Two homes give opposite answers for an `author`, or a chain `granter`, whose `key_type` is allocated and not
one the peer verifies (Ed448 at a peer that verifies only Ed25519):

- §7.3: a peer *"refuses one wherever it must verify with `400 unsupported_key_type` (§1.5)"*. §4.5 says the same, and
  §6.2 `keep` orders the arm before its byte check.
- §5.2 step 2 is `if not signature_verifies(...): return AUTH_DENY` (401). `signature_verifies` fails closed on a
  signature it cannot verify. §5.5's per-link test is an unannotated `DENY` (403). §5.2a's `INVALID` mapping names no
  `unsupported_key_type`, its table has no row for it, and its discriminator puts *"no/bad author"* in auth-class.
- §1.5's *"Where this binds `[MUST]`"* names only *"a `peer_id` field at `hello` or `authenticate`"*.

The input is reachable: `author` need not be the session's peer, and the floor's only `key_type` is Ed25519. Every
measured implementation answers 401 for the author and 403 for a granter.

---

## §2 From first principles

1. **The code belongs to the cause (§4.11).** A `401` says the request could not be authenticated, and a `403` that its
   authority does not cover it. A peer that cannot run the algorithm judged neither. An honest caller who reads `401`
   re-signs; one who reads `400 unsupported_key_type` or `400 unsupported_content_hash_format` knows to use a format or
   a key the peer runs, which `hello` already advertises (`hash_formats`, `key_types`). The same reasoning already gave
   an `author` under an unrun format its named `400` (§5.2a).
2. **The test sits where the value is judged.** §5.2 tests every address *"where it sits, never only where it is
   looked up"*. `params.content_hash` is judged at member types, where its binding is checked (§3.4). The receive
   boundary judges the envelope's wrapper: the root and each `included` value (§3.1). Extending it into `root.data`
   would put every entity nested in any `data` under the boundary, with no bound. The operation reads `params.data`,
   not `params.content_hash`. So L1's test is at member types.
3. **Malformed wins, everywhere a format is tested.** §4.11 and §5.2's grantee test both judge malformed before
   unrun-format, so two peers that run different formats give one input one code. Inside member types the same holds:
   a request with a mistyped member is `invalid_request` at every peer, whichever formats it runs.
4. **A count is judged, not a signer.** A multi-granter's verdict is whether K signers verify. A signer the peer cannot
   verify contributes nothing to that count, exactly as a signer whose identity is not carried contributes nothing
   (§5.5's loop: `continue`). The answer stays independent of list order, because no signer's test ends the loop
   except reaching K. A single identity whose key the peer cannot verify is different: the whole verdict rests on it, so
   the refusal names it.
5. **Nothing leaks.** `hash_formats` and `key_types` are in `hello`. The new codes tell a caller nothing about authority
   or existence, and both refusals precede every authority step that could.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| L1-a | `400 invalid_request` at member types (what is built) | rejected (§2 item 1): it tells an honest caller its bytes are wrong |
| **L1-b** | `400 unsupported_content_hash_format` at member types, with `request` | **adopted** |
| L1-c | at the operation | rejected (§2 item 2): §3.4 binds `params.content_hash` at member types, and the operation reads only `params.data` |
| L1-d | at the receive boundary, no `request` | rejected (§2 item 2): the boundary judges the wrapper, and reaching into `data` has no bound |
| **L2-a** | `400 unsupported_key_type` where the verdict rests on one identity; uncounted in a multi-granter | **adopted** |
| L2-b | `401` author, `403` granter (what is built) | rejected (§2 item 1) |
| L2-c | every listed signer of a multi-granter tested, any unverifiable one refusing the root `400` | rejected: one signer under an algorithm a peer does not verify would make every K-of-N containing it unusable there, though K others verify. The format rule tests every listed signer because an unrun-format address cannot even be looked up; an identity under an unverified algorithm can be |
| L2-d | as L2-a, and `400 unsupported_key_type` when the uncounted signers would have met K | rejected: whether they *would* have verified is the one thing the peer cannot know |

---

## §4 Proposed text

**L1.**

- **§5.2 *How deep member types goes***, after *"`params` is an entity whose `content_hash` binds it (§1.8), and a
  `params` whose hash does not bind is refused here."*, add:

  > A `params` whose `content_hash` is under a format the peer does not run cannot be bound, and is refused here,
  > **`400 unsupported_content_hash_format`** (§1.2), never as a hash that does not bind. **Malformed wins `[MUST]`:**
  > member types judges every member's type first, a `content_hash` that does not decode included, and only a request
  > whose members all have their declared types reaches this test, so its code does not depend on which formats a
  > peer runs.

- **§5.2 *The order***, the member-types clause gains, after *"`deliver_to` included)"*: *"; a `params` under a format
  the peer does not run, `400 unsupported_content_hash_format`, §1.2"*.
- **§1.8's table, the `params` row**, the code cell becomes *"400 `invalid_request`; under a format the peer does not
  run, 400 `unsupported_content_hash_format` (§1.2, §5.2)"*.
- **§3.4**, after *"a `params` whose hash does not bind is `400 invalid_request`."*, add: *"One under a format the peer
  does not run is `400 unsupported_content_hash_format` (§5.2)."*
- **§4.11's table**, the format row's cause becomes *"A `content_hash` of the root or of an `included` value, or an
  `included` key, under a format code the responder does not run"*. **§4.11's cause order** reads *"hash format, over
  the root's and every `included` value's `content_hash` and every `included` key"*. **`verify_request`'s
  precondition** reads *"the root's and every `included` value's `content_hash`, and every `included` key, is under a
  format the peer runs"*. A hash inside a `data` is judged where its reader reads it: `params` at member types, the rest
  by their operations.
- **§5.2a**: the `INVALID` mapping's list gains *"a `params` (member types)"*; a row is added under the member-types
  row: *Pre-dispatch (§5.2 member types) · `params.content_hash` under a format the peer does not run, after every
  member is well-typed · 400 · `unsupported_content_hash_format` · format (§1.2)*.

**L2.**

- **§1.5 *Where this binds***, *"a peer refuses an unsupported `key_type` where it must **verify** the identity — a
  `peer_id` field at `hello` or `authenticate` (§4.7 step 7)."* becomes:

  > a peer refuses a `key_type` it does not verify (§7.3) where a verdict rests on verifying that identity alone: a
  > `peer_id` field at `hello` or `authenticate` (§4.7 step 7), a request's `author` (§5.2 step 2), a single-sig
  > `granter` in a chain (§5.5), and `keep`'s `signer` (§6.2). Where a verdict counts signers (a multi-granter, §5.5),
  > a signer whose `key_type` the peer does not verify is not counted, and nothing is refused for it.

- **§5.2 *The order***, the signature clause gains, after the `author` format arm: *"; an `author` whose `key_type` the
  peer does not verify, `400 unsupported_key_type`, §1.5"*. **§5.2 step 2's pseudocode**, after
  `if author is null: return AUTH_DENY`:

  ```
    if not verifies_key_type(author.data.key_type):   ; §7.3: the peer verifies it
      return INVALID(unsupported_key_type)            ; 400, §1.5
  ```

- **§5.2 *The order***, the chain clause (as K2 states it), pass 4 reads *"link by link from the leaf, each link's
  signature (a single-sig `granter` whose `key_type` the peer does not verify, `400 unsupported_key_type`), grantee,
  validity and delegation"*.
- **§5.5**, the single-sig branch of the per-link signature test, before `signature_verifies`: the same test, returning
  `INVALID(unsupported_key_type)`. The multi-sig loop, after `if candidate_identity is null: continue`:

  ```
        if not verifies_key_type(candidate_identity.data.key_type): continue   ; not counted (§1.5)
  ```

- **§5.2a**: the `INVALID` mapping's named codes gain *"`unsupported_key_type` for an `author` or a single-sig
  `granter` whose `key_type` the peer does not verify (steps 2 and 3, §1.5)"*. Two rows, under the format rows:
  *Request-time (§5.2 step 2) · `author` resolves, its `key_type` is not one the peer verifies · 400 ·
  `unsupported_key_type` · key type (§1.5)*; and the same at step 3 for a single-sig `granter`. The discriminator's
  sentence *"Two rows below are neither default"* becomes *"Four rows below"*, naming both.

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §5.2 grantee tests, ZERO_HASH | malformed wins, ZERO_HASH by value | unchanged; L1 applies the same order inside member types |
| §5.2 *Every address … is tested for its format where it sits* | every listed signer tested for **format** | unchanged; L2 is a **key-type** test, which needs the identity resolved and does not apply to unresolved signers |
| §7.3 *A key type is verifiable only once its verification is exact* | ML-DSA-65 is verified nowhere | unchanged; under L2 an ML-DSA-65 author is `400 unsupported_key_type` at every peer |
| §7.4 `peer_id_of` | an unallocated `key_type` string derives no `peer_id` | unchanged; that case is a root check's deny, before any signature |
| §6.2 `keep` | the key-type arm before the byte check | unchanged; L2 states the same at the request path |
| §6.5, a response's signature at the caller | discarded when it does not verify | unchanged; a caller has no code to return, and discards it |

---

## §6 Conformance — requirements a check set must meet

| row | input | expected | control |
|---|---|---|---|
| **PARAMS-FMT-1** | an otherwise valid request whose `params.content_hash` is under a reserved format code | `400 unsupported_content_hash_format`, carrying `request` | `params.content_hash` that does not bind, under SHA-256 → `400 invalid_request` |
| **PARAMS-FMT-2** | as PARAMS-FMT-1, and `uri` is not text | `400 invalid_request` (malformed wins) | `uri` text → PARAMS-FMT-1's answer |
| **KEYTYPE-AUTHOR-1** | a request whose `author` is a `system/peer` with an allocated `key_type` the peer under test does not advertise in `key_types`, signed under it | `400 unsupported_key_type`, carrying `request` | the same request, author absent from `included` → `401 authentication_failed` |
| **KEYTYPE-GRANTER-1** | a two-link chain whose delegating link's single-sig `granter` has a `key_type` the peer does not verify | `400 unsupported_key_type` | the same chain, that link's signature tampered under Ed25519 → `403 capability_denied` |
| **KEYTYPE-MULTI-1** | a 2-of-3 multi-granter root co-signed by the peer and one Ed25519 signer, the third signer's `key_type` not verified by the peer, listed first | admitted | the Ed25519 signer's signature removed → `403 capability_denied` |

**Satisfaction mode:** on the wire, at the request path. The key-type rows need an allocated `key_type` the peer does
not verify: ML-DSA-65 is one at every peer (§7.3). A row is **not applicable** at a peer that verifies every allocated
type, with the type named.

---

## §7 What moves, per peer

- **L1.** Every measured implementation answers `400 invalid_request` for PARAMS-FMT-1 and moves to
  `unsupported_content_hash_format`. Status, step and `request` are unchanged.
- **L2.** Every measured implementation answers `401` for KEYTYPE-AUTHOR-1 and `403` for KEYTYPE-GRANTER-1, and moves to
  `400 unsupported_key_type`. KEYTYPE-MULTI-1 is already the answer at an implementation whose `signature_verifies`
  fails closed on an unverifiable signer and keeps counting.
- **The reference oracle** adds the five rows. An expired request with an unrun format in its chain is unaffected:
  the author's deadline precedes the chain (§5.2).

---

## §8 Review — the seven questions

1. **Rules added and removed.** None added. Two codes move to the cause their homes already name; one scope clause
   (§4.11's *"every `content_hash`"*) is narrowed to what the boundary reads.
2. **Remove-one.**
   - Without L1, one input has four defensible answers, and the built one tells an honest caller its bytes are wrong.
   - Without L2, §7.3 and §5.2 disagree, and §1.5's *Where this binds* omits the request path.
   - Without L2's multi-signature clause, one unverifiable signer would decide a K-of-N root by list order or refuse it
     outright.
3. **Derivation.** §4.11's *the CODE belongs to the cause*; §5.2's *where it sits*; §5.5's count.
4. **Defect first.** §1: four statements disagree for L1, two homes for L2.
5. **The ledger.** `[MUST]`: ±0 (one added inside member types, *Malformed wins*; §1.5's is widened in place).
   Normative sentences: four rewritten, three added, two pseudocode lines.
6. **Reduction verdict.** Already covered by §1.2, §1.5 and §7.3; this makes §5.2, §5.2a and §5.5 say what they say.
7. **Band and regime.** Band A: what a verifier refuses, and with which code.

---

## §9 Amendment 1 — 2026-12-09: a `key_type` string with no supported code, L1 on the connect path, and a sharper PARAMS-FMT-2

Origin: the three kernels built DRAFT 1 against `0.8.4.13` and the reference oracle at `3871582d`: go `-09-f` §4
(A-L-1, SA-PY-157) and §5; rust `-09-d` §3 (A-L-1); py `-09-b` §3 item 4 (SA-PY-157). Each was read against
`ENTITY-CORE-PROTOCOL` 0.8.4.13. Every item here is one the text already decides; none moves a measured kernel's
answer.

### §9.1 A `key_type` string with no supported code (A-L-1; wording)

All three kernels answer `400 unsupported_key_type` for an identity whose `key_type` string names no code the peer
supports. The text decides it, in three places: §1.5 (*"Impls receiving a `key_type` they do not support MUST return
`400 unsupported_key_type` (§4.7) — and a **Reserved** `key_type` is one no peer supports"*); §7.3 (*"refuses one
wherever it must verify with `400 unsupported_key_type` (§1.5)"*); and §4.7's table (*"Unsupported / unknown key
type"* → `unsupported_key_type`, 400). A string §1.5 does not list has no code at all (§7.4: *"an unallocated string
maps to null"*), so no peer verifies under it. L2 states it where it binds.

**L2, §1.5 *Where this binds*** (DRAFT 1's text in §4), after *"…a signer whose `key_type` the peer does not verify is
not counted, and nothing is refused for it."*, add:

> A `key_type` string whose §1.5 code is Reserved, or that §1.5 does not list (§7.4's `key_type_code` is null), is one
> the peer does not verify, and is refused the same: `400 unsupported_key_type`. A chain root is the exception: there
> `peer_id_of` is null and root trust denies first (§5.5, §7.4), `403 capability_denied`.

The exception is the one §5 already gives (*"§7.4 `peer_id_of` | an unallocated `key_type` string derives no
`peer_id` | unchanged; that case is a root check's deny, before any signature"*). KEYTYPE-AUTHOR-1 gains an arm (§9.3).

### §9.2 L1 reaches §4.7 steps 1 and 1a, and *a format the peer runs* is the peer's own set (SA-PY-157)

**Step 1a inherits L1's code.** §4.7 step 1a is *"**Member types** (§5.2's first step, here too `[MUST]`)"*, and says
*"every EXECUTE path shares this one rule"*. L1's `params` arm is part of member types (§5.2 *How deep member types
goes*), so on the connect path a `params` under a format the peer does not run is `400
unsupported_content_hash_format` at step 1a, after every member is well-typed. That is py's reading. **Step 1 is
narrowed with §4.11, as the same rule's restatement.** Step 1 names *"an entity whose `content_hash` names a format the responder does not
support, `400 unsupported_content_hash_format` (§1.2)"*. L1 narrows §4.11's *"every `content_hash`"* to the root's and
each `included` value's; step 1 is the same rule's restatement on the connect path, and is narrowed the same way.

**"A format the peer runs" is the peer's own set.** It is `runs_format` (§5.2's `unsupported_format`; §7.2
`validate_hash`): the formats the peer supports (§1.2: *"selects the corresponding decoder/verifier from its supported
set"*). It is never what a session advertised or negotiated. A peer may advertise fewer formats than it runs (§4.5a's
last paragraph: *"A peer that wishes to interoperate broadly SHOULD advertise every format it supports"*), and content
entities *"carry their own home-format (§1.2) `content_hash` and travel self-describing; the receiver validates them by
their declared format byte"* (§4.5a item 2). A test against the session's set would refuse, as unrun, a format the peer runs.

- **L1's target gains §4.7 steps 1 and 1a.**
- **§4.7 step 1**, *"and an entity whose `content_hash` names a format the responder does not support, `400
  unsupported_content_hash_format` (§1.2)"* becomes *"and the root's or an `included` value's `content_hash`, or an
  `included` key, under a format the responder does not support, `400 unsupported_content_hash_format` (§1.2, §4.11)"*.
- **§4.7 step 1a**, after *"typed to the depth §5.2 states: `400 invalid_request`"*, add *"; a `params` whose
  `content_hash` is under a format the peer does not run, once every member is well-typed, `400
  unsupported_content_hash_format` (§5.2)"*.
- **L1, §5.2 *How deep member types goes*** (DRAFT 1's text in §4), after *"…so its code does not depend on which
  formats a peer runs."*, add: *"A format the peer runs is one in its own set (`runs_format`, §7.2), never one read from
  what a session advertised or negotiated (§4.5, §4.5a)."*

**What moves:** nothing measured. Py already answers step 1a this way. Go's L1 row is at §5.2 only, so the connect path
is unmeasured at go. Rust did not report on it. No row drives step 1a's arm yet.

### §9.3 Rows

| row | input | expected | control |
|---|---|---|---|
| **KEYTYPE-AUTHOR-1**, arm b | as KEYTYPE-AUTHOR-1, the `author`'s `key_type` a string §1.5 does not list | `400 unsupported_key_type`, carrying `request` | KEYTYPE-AUTHOR-1's control |
| **PARAMS-FMT-2**, arm b | as PARAMS-FMT-1, and `resource.targets` is `5` | `400 invalid_request` (malformed wins) | `resource.targets` a list of paths → PARAMS-FMT-1's answer |

**PARAMS-FMT-2's arm b** was py's point (SA-PY-157): a serve loop that types `uri` before member types passes the `uri`
arm even under a format-first ordering defect, and `resource.targets` is typed only at member types. Go added it at
`bfbe86a4` (`cmd/internal/validate/format_params_wire.go`), and py reports it red under a format-first mutation (py
`-09-b` §3 item 4). §6's PARAMS-FMT-2 row stands; arm b is added beside it.

### §9.4 What moves, per kernel

| item | go | rust | py |
|---|---|---|---|
| §9.1 unlisted `key_type` string | nothing | nothing | nothing |
| §9.2 step 1a, the peer's own set | unmeasured | not reported | nothing |
| §9.3 rows | built (`bfbe86a4`, arm b of PARAMS-FMT-2) | — | — |

The cells come from the packets named above; none was measured here. **Fold condition:** DRAFT 1's stands. Amendment 1
is wording and folds with L1 and L2.

---

## §10 Folded — 2026-12-09

**L1 and L2 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.14**, as §4 proposes, with Amendment 1 (§9.1, §9.2).

| item | site |
|---|---|
| L1 | §5.2 *How deep member types goes*; §5.2 *The order*, the member-types clause; §1.8's `params` row; §3.4 *Validation*; §5.2a, the `INVALID` mapping and the member-types row |
| L1 scope | §4.11's format row and cause order; `verify_request`'s precondition |
| L2 | §1.5 *Where this binds*; §5.2 *The order*, the signature clause and pass 4; §5.2 step 2's pseudocode; §5.5's single-sig branch and multi-sig loop; §5.2a, the mapping, the discriminator and two rows |
| Am. 1 §9.1 | §1.5 *Where this binds*, after L2's text (*"this section's table"* for *"§1.5"*, since the sentence is in §1.5) |
| Am. 1 §9.2 | §4.7 steps 1 and 1a; §5.2 *How deep member types goes*, the `runs_format` sentence |

**One placement differs from §4's wording, not its answer.** §4 has §5.5's single-sig test *"returning
`INVALID(unsupported_key_type)`"*. `verify_capability_chain` returns only `DENY` and names each refusal's code beside it
(its format pass: *"Each is DENY with 400 unsupported_content_hash_format, named"*), so the test is written that way:
`return DENY ; 400 unsupported_key_type, named (§1.5)`. §5.2a's step 3 row and the mapping state the code.

**The fold condition, as met: built at three kernels**, each an ancestor of its `dev`. PARAMS-FMT-1, PARAMS-FMT-2,
KEYTYPE-AUTHOR-1, KEYTYPE-GRANTER-1 and KEYTYPE-MULTI-1 pass at SHA-256 at each: go on its own oracle at `a1b25734`
(pass 1 exit 0), rust `a19c4b30` and py `d4ee5be` on the oracle at `3871582d` (pass 1 exit 0 at each). **At SHA-384 only
go is measured** (`bfbe86a4`, exit 0): the three KEYTYPE rows failed at py under SHA-384 because of a defect in the
oracle's harness, fixed at `bfbe86a4`, and neither rust nor py has re-run SHA-384 since. Every kernel moved for L1 and
L2 (§7).

**What the fold carries that no row drives:** §9.2's step 1a arm on the connect path (go's L1 row is at §5.2 only; rust
did not report it). §9.3's two arms are built at go (`bfbe86a4`). Authored; not yet exercised at every kernel.

**Generated implementations:** none has built L1 or L2. They answer the pre-fold codes, as every measured implementation
did, and the oracle's five rows are red there until they build it.


## Cell disclosure

**Read from:** `entity-core-keystone` `2057f7eb` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are relations of `check_permission` / `check_grant_covers`, `check_path_permission` and
`scope_subset` (chain attenuation and §6.2 mint). L1 moves a code at member types, before the address gate, and narrows
the receive boundary's format cause; L2 moves a code at §5.2 step 2's signature test and §5.5's per-link signature test,
and stops counting an unverifiable signer in the multi-sig loop. None calls the three, and no code a cell names moves.
