# PROPOSAL — post-0.8.3.41 -A: the zero hash has one spelling, and a present `expected_hash` never writes unconditionally

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.42 (2026-12-01; §9), as DRAFT 6.** Z1–Z4 and Z6 fold in the core; Z5 and Z7 fold in `EXTENSION-SUBSCRIPTION` and `EXTENSION-TREE`, citing this proposal. Was: DRAFT 6 — 2026-12-01. For build. **A security fix (integrity: a lost update), in the next release.** DRAFT 2
ruled Q1 (null is CAS-create, as drafted), reworded Z5 so the recipe can satisfy it, corrected §1's reading of §1.3, added
Z6 (a zero value is a present value) and Z-h/Z-i (the zero `grant.token`), and reduced §2 to what a blind check author
may read. **DRAFT 3** takes the second check set's review of DRAFT 2: a malformed `expected_hash` is a parameter fault,
`400 invalid_params`, judged at the precondition step, and a format the peer does not run is `400
unsupported_content_hash_format` as at every other site (Z2); Z6 governs an entity's `data` and never the closed wire
wrapper (§3.1); Z6 gets a wire check, Z-j. **DRAFT 4** takes an implementation's line-by-line review of DRAFT 3: Z2's
order is cited to §4.11, where it lives, not to `put` step 1; Z5 states the recipe's obligation instead of crediting it
with a `select` it does not name; Z-j drives `authenticate`, which is what an initiator sends, and names its codes; Z-i
cites §4.7 step 4; Z1 says what §5.2 already says of `ZERO_HASH` at `grantee`; `EXTENSION-TREE` Appendix A joins the
layer; and the State line names the zero values Z6 newly pins. **DRAFT 5** takes the round's build at three
implementations, which found that Z6 removed one reading of three of those values and left two. Z6 now says what a value
outside an enumerated field's set is (`mode: ""`: `400 invalid_params`; `channel: ""`: no binding), `limit: 0` returns no
entries, and `tree_id: ""` leaves the State line, since no value of `tree_id` has a defined meaning. Row Z-k drives two. **DRAFT 6** records what the fold rests on for this release (§8).
**Tier:** core, with consumer edits in `EXTENSION-SUBSCRIPTION` (Z5) and `EXTENSION-TREE` Appendix A (Z7).
**Requirement:** `tree:put`'s CAS-create (§3.9) means the same thing at every peer: a caller that asks to create
never overwrites, whatever the peer it reaches.
**Proposes:** a named constant `ZERO_HASH` with exactly one byte spelling (§1.2); §3.9's `expected_hash` reads every
*present* value as a condition, including null; §1.3's null-as-absent SHOULD names this exception; the other sites that
say "the zero hash" point at the constant.
**Origin:** finding **CSF-28** of an independent core check set (v0.1 DRAFT, §4.5, read against 0.8.3.40), confirmed
against 0.8.3.41 and against three independently written implementations.
**Model:** none. No formal model covers §3.9's CAS; whether one is warranted is asked with this draft.
**Layer:** §1.2 · §1.3 *Optional fields* · `system/tree/get-request.limit` and `system/transport.channel` (DRAFT 5) · §3.9 `put-request.expected_hash` · §3.6 `grantee` · §5.2 · §5.5 · §6.3 ·
§9.5a `CORE-TREE-PUT-CAS-1` · §4.4 `grant.token` · §3.1 *The wire wrapper is closed* and its schema comment · §4.11 (the
wrapper row) · §9.1 arm (4d) · `ENTITY-CBOR-ENCODING` §5.3 · `EXTENSION-TREE` Appendix A (the `put` rows).
**State:** narrows. Inputs that some peers read as "create" or "overwrite" become one of: create, or a `400`. No
well-formed content hash changes meaning. Z6 removes a reading (a zero value as absent) that the text never gave, and
makes null-as-absent a MUST where it was a SHOULD. **Z6 also pins values the text does not define today**, each now a
present value rather than an absence: `get` `limit: 0` (no entries), `mode: ""` (`400 invalid_params`) and
`system/transport.channel: ""` (names no binding). A peer that read any of them as absent moves.
**Rests on:** §1.2 (the hash wire form: format varint ‖ digest; a format the peer does not run is refused where the value
is used, never read as a miss) · §1.3 · §3.9 · §5.2 *How deep member types goes* (`params.data` is the handler's to judge,
`400 invalid_params`) · §6.3 `put`'s order (path, admission, then the `expected_hash` precondition) and step 1's test of a
`system/hash` · §3.1 *The wire wrapper is closed* · `EXTENSION-SUBSCRIPTION` §2.2 *Mirror recipe* ·
`EXTENSION-CONTINUATION` §2.2 (`select` yields null for a miss).

---

## §0 The verdict

| id | change | home | severity |
|---|---|---|---|
| **Z1** | `ZERO_HASH` is the 33 bytes `0x00 ‖ 0x00×32`, recognized by value at every site that names it, before any format test. No other byte string is the zero hash. It decodes as a `system/hash`; at `grantee` it is not a well-formed one, as §5.2 already says (*"the zero hash is not one"*), so it is `401 unresolvable_grantee` there | §1.2 | security: today three spellings exist |
| **Z2** | A present `expected_hash` is always a condition. `ZERO_HASH` **or null** → CAS-create. Any other value that does not decode as a `system/hash` → `400 invalid_params`; a format the peer does not run → `400 unsupported_content_hash_format` | §3.9 | security: the fail-open is here |
| **Z3** | §1.3's *"SHOULD treat [null] as equivalent to absent"* becomes **MUST**, and yields where a field's definition says what null means; §3.9 does | §1.3 | without it Z2 contradicts §1.3, and a SHOULD lets two peers read one null two ways |
| **Z4** | §3.6, §5.2, §5.5, §6.3 and §9.5a `CORE-TREE-PUT-CAS-1` say `ZERO_HASH` and cite §1.2 | those sections | wording |
| **Z5** | `EXTENSION-SUBSCRIPTION` §2.2: the recipe MUST build `put`'s params so that `expected_hash` is **always present** `[MUST]`: on a created event null or `ZERO_HASH`, both CAS-create (§3.9). A continuation that passes the notification through yields an **absent** key on a created event, which is an unconditional put, and does not satisfy the recipe | `EXTENSION-SUBSCRIPTION` §2.2 | the recipe the CAS exists for |
| **Z6** | §1.3: a **zero value** (`0`, `""`, `[]`, `{}`, `false`) is a present value with its own meaning, never read as absent. Only null is. This governs an entity's `data`; the wire wrapper is framing and stays closed (§3.1: a present `included` that is null or empty is not its shape) | §1.3, §3.1, §4.11 | security: read as absent, a handler's `max_scope: []` (serves no one) becomes *"the handler's own grant is the bound"* (§3.7) |
| **Z7** | `EXTENSION-TREE` Appendix A's `put` rows follow §3.9 and §4.11: a row for `expected_hash` not a well-formed `system/hash`, `400 invalid_params`; the `unsupported_content_hash_format` row covers `expected_hash` as well as the submitted entity; the CAS row cites core §3.9, not §3.6 | `EXTENSION-TREE` Appendix A | wording: the table a tree implementer reads |

## §1 The question

§3.9 defines three cases for `expected_hash`: absent (unconditional), present and non-zero (replace), and present and
*"the ZERO hash (the reserved empty/all-zero value — never a valid content hash …)"* (create). Nothing defines the
zero hash's bytes. *"Empty/all-zero"* admits at least `h''`, `h'00'`, `0x00 ‖ 0x00×32`, and an all-zero string under
another format code.

§1.3 then says of any optional field: *"the presence of an optional field with a null or zero value is semantically
valid … Implementations MUST NOT reject [it] … Implementations receiving null … SHOULD treat as equivalent to absent
for application logic."* The equivalence names **null** only; a zero value is merely not rejected. Applied to
`expected_hash`, a present null read as *absent* is an **unconditional** put, and so is any zero-hash spelling a peer
decodes to "no value". So one input can mean "create only"
under §3.9 and "overwrite" under §1.3. **The text gives one input two answers, and one of them destroys data.**

The case it breaks is the one §3.9 names as its reason: `EXTENSION-SUBSCRIPTION` §2.2's mirror bootstrap threads a
created event's `previous_hash` into `expected_hash` so that the first write is a clean CAS-create. That schema declares
`previous_hash` *"absent on create"*, and the recipe threads it *"as the zero hash"* without saying how. A continuation built with `select` produces
**null** for a source path that misses (`EXTENSION-CONTINUATION` §2.2: *"it produced the specified shape with null
values"*); one that passes the notification through produces an **absent** key. So a conformant recipe sends
`expected_hash: null` or omits it on every created event, §1.3 reads that null as absent (and absent is absent), and the
write is unconditional: it overwrites whatever is at the mirror path, the lost update the recipe exists to prevent.
**This follows from the text alone.**

**The misreading beside it.** Three independent readers of §1.3 (a check-set author, an implementation's zero-hash
predicate, and DRAFT 1 of this proposal) took *"null or zero value … equivalent to absent"* as covering zero values.
It does not, and the misreading is unsafe wherever an empty value is narrower than absence: §3.7's `max_scope` reads
*"Absent = the handler's own grant is the bound"*, so `max_scope: []` read as absent widens a handler that serves no
one to its whole grant. Z6 states what §1.3 already means.

## §2 What implementations do today

Three independently written implementations, three different predicates for the zero hash. **The per-implementation
readings and measurements are not carried here:** this document is read by check-set authors who must stay blind to recorded
outcomes. They are in the routing record between the seats. **No implementation is wrong against the 0.8.3.41 text,
because the text does not say.**

## §3 The design, from what it must protect

1. **A request to create must never overwrite.** That is the whole content of CAS-create. So every ambiguous input
   must resolve towards *refuse* or *create*, never towards *unconditional*.
2. **The sentinel must be one value.** A predicate recognizing "zeros of any length" also recognizes a malformed
   hash as a meaningful one, and each peer recognizing a different set of spellings is what makes two peers answer one
   input differently.
3. **The spelling should be one a peer already decodes.** `0x00 ‖ 0x00×32` is the ECFv1-SHA-256 wire form with an
   all-zero digest. Every peer decodes it, its width is fixed by §1.2, and a content hash equal to it would need a
   SHA-256 preimage of zero.
4. **It is recognized before the format test.** A peer that runs only another format must still read `ZERO_HASH` as
   the sentinel, not as `400 unsupported_content_hash_format`. It names no entity, so the format a peer runs is
   irrelevant to it.
5. **Null in a condition field is a condition.** §1.3's SHOULD is right for application data, where null and absent
   mean the same thing. In `expected_hash` the key's presence *is* the meaning: the caller asked for a conditional
   write. Reading null as create-only fails closed and keeps §1.3's MUST (null is not refused). Refusing null instead
   would also fail closed, but it contradicts §1.3's MUST NOT, and it would refuse the normative mirror recipe's
   bootstrap on every created event (§1), so a mirror would never start. **Q1 is ruled: create.** A field definition
   that gives null its own meaning has a precedent one line above it: `put-request.entity` reads *"Absent or null:
   remove binding"* (§3.9). Z3 names the exception §1.3 already lives with.
6. **A zero value is a value.** An empty scope, a zero count and an empty list each say something absence does not.
   Reading one as absent replaces the sender's narrowing with the field's default, which is wider wherever the default
   is *"no restriction"* (Z6).

## §4 Proposed text

**§1.2, new paragraph after the format-code table:**

> **`ZERO_HASH` `[MUST]`.** The zero hash is the 33-byte value `0x00` followed by 32 bytes of `0x00`. It is never a
> content hash. A peer recognizes it by value wherever this document names it, before any test of the format code, and
> whatever formats the peer runs. No other byte string is the zero hash: an empty byte string, a shorter or longer run
> of zero bytes, or an all-zero digest under another format code is judged as any other `system/hash` is at that site.

**§3.9, the `expected_hash` comment, replacing the three cases:**

> Conditional write (CAS). The key's presence decides whether the put is conditional `[MUST]`:
> - ABSENT: the put is unconditional.
> - PRESENT and `ZERO_HASH` (§1.2), or PRESENT and null: CAS-create. The put MUST succeed only if the path is currently
>   UNBOUND; if a binding exists, return 409 hash_mismatch. A present null is never read as absent (§1.3).
> - PRESENT and any other well-formed `system/hash`: the put MUST succeed only if the current binding at the target
>   path has this content hash; if the hash differs OR no binding exists, return 409 hash_mismatch.
> - PRESENT and not a well-formed `system/hash`, judged as §4.11 *Within hash format, malformed wins* and §9.1's `put`
>   admission row judge a hash: one that does not
>   decode (an empty byte string, a truncated varint, an empty digest), or whose length does not match a format code
>   the peer runs, is 400 invalid_params (§5.2: `params.data` is the handler's to judge); one under a format code the
>   peer does not run is 400 unsupported_content_hash_format (§1.2), whatever its length. Malformed wins (§4.11).
>   Judged at `put`'s `expected_hash` step (§6.3), after the path check and admission.

**§1.3, *Optional fields*, the last sentence, appended:**

> Implementations receiving null MUST preserve it when forwarding (Entity Fidelity, §1.8), and **MUST** treat it as
> equivalent to absent for application logic, **except where the field's definition says what null means (§3.9
> `expected_hash`)**. **A zero value — `0`, the empty string, an empty array or map, `false` — is a present value
> `[MUST]`:** it is never read as absent, and a default stated for an absent field does not apply to it. *MUST NOT
> reject* means the field's presence is never a decode or structure failure; the value is then judged by what the
> field's definition says it means. **A field whose definition enumerates its values, given a value outside that set
> (the empty string included), holds a value the field does not define `[MUST]`:** in a request's `params` it is
> `400 invalid_params` (§5.2, the handler's to judge); in a record it names nothing a reader acts on, as an
> unrecognized value would. These rules govern the fields of an entity's `data`. The wire wrapper (§3.1) is
> framing, not `data`, and is closed.

**Z6's two field comments (DRAFT 5).** `system/tree/get-request.limit`: *"Maximum entries to return. `0` returns no
entries. Default: implementation-defined."* (the default is the absent field's) `system/transport.channel`: *"… Absent means `"ecs"`. A value that names no
registered binding, the empty string included, names an address no binding serves: a dialer does not dial it."* §4.0a's rule, *an address is dialed only over
the binding it names*, already gives that answer once `""` is not read as absent.

**§3.1, *The wire wrapper is closed*, and §4.11's wrapper row:** *"An `included` with no entries"* becomes *"An
`included` that is null or has no entries"*, in both places. A present null `included` is then refused as an empty
one is, `400 invalid_request` with no `request`, and `{root}` keeps exactly one byte spelling, so one name (§3.3). The
same words change in §3.1's schema comment on `included`, §9.1 arm (4d), and `ENTITY-CBOR-ENCODING` §5.3, which restate
the wrapper rule (DRAFT 4).

**Z4:** in §3.6 (`grantee`), §5.2 (*"the zero hash is not one"*), §5.5's pseudocode comment, §6.3 *A removal answers
for the binding it names*, and §9.5a `CORE-TREE-PUT-CAS-1`, "the zero hash" becomes "`ZERO_HASH` (§1.2)". No rule at
those sites changes. In the same §3.9 comment, *"(See EXTENSION-SUBSCRIPTION §2.3 … zero on a created event …)"* becomes
*"(See `EXTENSION-SUBSCRIPTION` §2.2, Mirror recipe, which threads a notification's `previous_hash` into `expected_hash`;
on a created event it is absent and the recipe sends null: CAS-create.)"* (DRAFT 3; the recipe is at §2.2, as §3.3 and
§5.10 already cite it).

**Z5 (`EXTENSION-SUBSCRIPTION` §2.2, *Bootstrap*):**

> a *created* event carries no `previous_hash`. The recipe MUST build `put`'s params so that `expected_hash` is present
> on every event `[MUST]`: on a created event it is null (a `select` mapping `expected_hash` from `previous_hash` yields
> null for the missing source) or `ZERO_HASH` (`ENTITY-CORE-PROTOCOL` §1.2), each of which `ENTITY-CORE-PROTOCOL` §3.9
> reads as CAS-create: the first write succeeds only if the mirror path is unbound. A recipe that passes the notification
> through, so that `expected_hash` is absent on a created event, makes an unconditional put and is not this recipe.

**Z7 (`EXTENSION-TREE` Appendix A, the `put` rows):** a row *"`put` · `invalid_params` · 400 · `expected_hash` is
present and not a well-formed `system/hash` (`ENTITY-CORE-PROTOCOL` §3.9)"*; the `unsupported_content_hash_format` row
reads *"the submitted entity's `content_hash`, or a present `expected_hash`, names a format code this peer does not
run"*; the 409 row's *"`ENTITY-CORE-PROTOCOL` §3.6"* becomes *"§3.9"*.

## §5 The checks this moves

| id | drive | expected | needs |
|---|---|---|---|
| Z-a | `put` at an unbound path, `expected_hash: ZERO_HASH` | `200`, bound | one peer |
| Z-b | the same at a bound path | `409 hash_mismatch`, binding unchanged | one peer |
| Z-c | `put` at a bound path, `expected_hash: null` | `409 hash_mismatch`, binding unchanged | one peer |
| Z-d | `expected_hash: h''`, then `h'00'`, then `0x00 ‖ 0x00×31` | `400 invalid_params` each, binding unchanged | one peer; the third arm at a peer running `0x00` |
| Z-e | at a bound path, `expected_hash`: an all-zero digest under a format the peer runs other than `0x00` | `409 hash_mismatch` (a well-formed hash naming nothing) | a peer running a second format |
| Z-f | at a peer that does not run `0x00`, `put` at an unbound path with `expected_hash: ZERO_HASH` | `200` (recognized before the format test) | a single-format non-SHA-256 peer, if one exists; otherwise not-applicable |
| Z-g | subscription mirror bootstrap onto a path already bound | the mirror's write is `409`, the existing binding survives | `EXTENSION-SUBSCRIPTION` peer |
| Z-h | `authenticate` whose `grant.token` is `ZERO_HASH` | establishes; the grant confers nothing (§4.4: nothing at `authenticate` resolves `token`) | one peer |
| Z-i | `authenticate` whose `grant.token` is `h''` | `400 invalid_request`, named by `request`: a connect field not of its declared type (§4.7 step 4). Not §4.11's boundary row, which reads only the hashes §3.3's naming test reads | one peer |
| Z-j | `authenticate` with `hash_formats: []`; then, separately, `key_types: []` | `400 incompatible_hash_format` (§4.7 step 6); `400 unsupported_key_type` (§4.7 step 7). Not step 4: an empty list has its declared type. Never the absent field's default | one peer |
| Z-k | `get` with `mode: ""`; then a listing `get` with `limit: 0` (DRAFT 5) | `400 invalid_params`; then `200` with no entries. Never the absent field's default | one peer |
| Z-j2 | where constructible: a responder's `hello` with `hash_formats: []`, as the dialer reads it | the dialer does not authenticate under the absent field's default | a check set that can act as responder |

Z-c and Z-d are the arms on which today's implementations diverge (§2). Z-h and Z-i are CSF-14, which is decided only once Z1 gives the zero hash its bytes. Z-j is Z6's wire check: §4.5 gives an absent `hash_formats` and `key_types` a default, and an empty one is a present value that intersects nothing. It drives `authenticate` because a check set is the initiator, and the initiator's declaration is `authenticate` (§4.5); `protocols`' *"absent or empty"* rule (§4.7 step 0) is that field's own and does not carry over. A handler declared with `max_scope: []` is Z6's other case; it is driven where a check set can construct one.

## §6 Open, for review

- **Q1 — ruled: create.** §3 item 5. Null as `400` would refuse the normative mirror recipe's first write.
- **Q2 — ruled: no change.** At `grantee` (§3.6) every reading denies already. `EXTENSION-REVISION`'s `base` is a read
  (`fetch-diff`: the zero hash asks for the full closure), so no reading of it writes. The other CAS users in the
  extension corpus (`EXTENSION-CONTINUATION` §2.3 joins and counted decrements, `EXTENSION-INBOX` §3.4) pass a hash
  they have just read, never null; none is a sibling of this defect.

## §7 Consumers

Every implementation (the zero-hash predicate and `put`), every check set (Z-a to Z-j), any formal model that cites
§3.9's CAS (none is known), and the extensions that name the zero hash: `EXTENSION-SUBSCRIPTION` (Z5),
`EXTENSION-REVISION` and `EXTENSION-IDENTITY`; and `EXTENSION-TREE` Appendix A (Z7). Z6 reaches every reader of an optional field whose stated default for absence is wider than its empty value.

## §8 Fold conditions

Z1–Z4 and Z6 fold together, when two ground-up peers pass Z-a to Z-d and Z-h to Z-k, and a second, independent check set reads the results the same way. **For this release:** the fold rests on the ground-up implementations' passes and a pass over generated implementations. The second, independent check set's blind run follows the release, and the fold discloses it as not yet run. Z5 and Z7 fold in `EXTENSION-SUBSCRIPTION` and `EXTENSION-TREE` in the same cycle, citing this proposal.

## §9 Folded — 2026-12-01

**Z1, Z2, Z3, Z4 and Z6 fold at `ENTITY-CORE-PROTOCOL` 0.8.3.42**, with `ENTITY-CBOR-ENCODING` 1.18 and
`ENTITY-NATIVE-TYPE-SYSTEM` 4.14. **Z5 and Z7 are extension-tier** and fold in `EXTENSION-SUBSCRIPTION` §2.2 and
`EXTENSION-TREE` Appendix A (`entity-system-architecture`), in the same cycle, citing this proposal; this fold does not
carry them. They folded at `EXTENSION-SUBSCRIPTION` 3.23 and `EXTENSION-TREE` 4.16, and Z5's two SDK homes,
which restated the recipe and `put_cas`, at `SDK-OPERATIONS` 1.17 and `SDK-EXTENSION-OPERATIONS` 0.16. §4's proposed text is folded word for word where it gives text; where it gives an instruction (Z4, the
§3.1/§4.11 words), the instruction is applied at every named site and at the homes below.

**§8's condition for this release, as met:**

- **Ground-up implementations:** three independently written implementations pass Z-a to Z-d and Z-h to Z-k at 0
  failures, at both hash formats. §8 asks for two.
- **Generated implementations:** five peers from one generator pass every row applicable to them at 0 failures. One
  generation lineage, so this is consistency within one lineage, not independent convergence; it is reported beside the ground-up
  passes and is not counted as a second reading.
- **Not driven anywhere:** Z-e (needs a peer running a second format at a bound path, with an all-zero digest under
  it) and Z-j2 (needs a check set that can act as responder). **Not applicable,** as the runs report them: Z-f (its input
  needs a single-format peer that does not run `0x00`) and Z-g (an `EXTENSION-SUBSCRIPTION` row; it moves with Z5).
- **The second, independent check set's blind run has NOT run.** §8 makes it a fold condition and, for this release,
  defers it past the release. It is disclosed here as not yet run. Until it runs, the rows above are read by one check
  set only.

**Homes the table did not list, found folding** (searched by subject across `ENTITY-CORE-PROTOCOL`,
`ENTITY-NATIVE-TYPE-SYSTEM`, `ENTITY-CBOR-ENCODING` and `specs/channels/`: *zero hash*, *zero-hash*, *all-zero*,
*ZERO*, `expected_hash`, *CAS*, *non-zero*, *equivalent to absent*, *null* beside *absent*, *empty* beside *absent*,
*no entries*, `limit`, `channel`, *Absent means*, `system/transport`):

| home | what it says now |
|---|---|
| `ENTITY-CORE-PROTOCOL` §9.1, pre-admission arm **(4c)** | the `included` words (Z6) live in arm (4c), *the wrapper is not closed*, not in (4d) as §4 names it. Changed there: *"an `included` that is null or has no entries"*. (4d) does not restate the wrapper rule and is unchanged |
| `ENTITY-CORE-PROTOCOL` §3.1, the paragraph's last sentence | the same paragraph restates the rule a second time (*"a received `included` with no entries is a wrapper that is not this shape"*); both sentences change |
| `ENTITY-CORE-PROTOCOL` §3.9, the tail of the `expected_hash` comment | *"The three cases … the zero hash gates create"* restated the case list Z2 replaces. It now reads *"These cases … `ZERO_HASH` or null gates create"* |
| `ENTITY-CORE-PROTOCOL` §6.3 *A removal answers for the binding it names* | Z4 names it for the wording. By subject it also restates Z2's CAS-create on a removal, so a present null joins `ZERO_HASH` there: both are CAS-create (§3.9), so neither removes anything. No rule moves beyond Z2 |
| `ENTITY-CORE-PROTOCOL` §9.5a `CORE-TREE-PUT-CAS-2` | *"non-zero `expected_hash`"* is Z1's old vocabulary. Now *"a well-formed `expected_hash` other than `ZERO_HASH` (§1.2)"*, §3.9's third arm |
| `ENTITY-NATIVE-TYPE-SYSTEM` §2.4 *Null vs absent* | restated §1.3's SHOULD (*"Validators SHOULD treat null … as equivalent to absent"*). Now MUST with §1.3's exception (Z3), and a zero value is a present value (Z6) |
| `ENTITY-NATIVE-TYPE-SYSTEM` §10.9.3 `get-request` field table | restates `limit`; now *"`0` returns no entries"* (Z6) |
| `ENTITY-CBOR-ENCODING` §5.3 | listed; its schema comment now reads *"absent when it would be null or have no entries, never written null or empty"* |
| `ENTITY-CORE-PROTOCOL` §4.0a *How a connection names its binding*; §4.5's defaults table; `ENTITY-CBOR-ENCODING` §4.7 | unchanged. Each gives a default for an **absent** field only (`channel`, `hash_formats`, `key_types`), which Z6 leaves standing; none reads an empty value as absent |
| `ENTITY-CORE-PROTOCOL` §3.6 *A grant the verifier cannot read*, §5.6 `ttl_ms == 0`, §6.3 `handler_pattern`, §6.3 `no_grant_scope` | unchanged. Each is a field definition saying what its own null or empty value means, which is what Z3's exception and Z6's *"judged by what the field's definition says"* leave to the field |
| `ENTITY-CORE-PROTOCOL` §4.4 `grant.token` | unchanged. Z-h and Z-i read it as it stands (§4.4, §4.7 step 4); §4 gives it no text |

**Words beyond §4's text, one clause:** §1.2's `ZERO_HASH` paragraph adds *"the wire form under ECFv1-SHA-256 with
an all-zero digest"* after the byte spelling. It is §3 item 3's description, and it says why a fixed width is
correct here (the value names its format), which `SPECIFICATION-FORMAT` §8.4.5 asks of any width stated beside a hash.
No rule moves.

**Found folding, not changed:** `ENTITY-NATIVE-TYPE-SYSTEM` §10.9.4 restates `system/tree/put-request` with no
`expected_hash` field at all (and types `entity` as `primitive/any` where §3.9 says `core/entity`). That divergence
predates this proposal, and adding a field to a restatement is not a change §4 makes. It is a finding for its own item. And §9.1's closed-wrapper row (*"④ R's root alone with `included: {}`"*) lists its
drives by example and does not add `included: null`; a new drive in a conformance floor is not a change §4 or §5 makes,
so it is left for the check set's requirements, not written here.

## Cell disclosure

**Read from:** `entity-core-keystone` `b3eeefc6` `2026-12-01` — `tools/scope-cell-table.py` (unchanged since `8260b88f`).

**No cell:** the table's functions are `check_permission` / `check_grant_covers`, `check_path_permission` and
`scope_subset` (chain attenuation, §6.2 mint), over the grant dimensions and their pattern operands. Z1 and Z4 change
how the zero hash is spelled, and its one site on the chain (`grantee`, §3.6, §5.2) is the chain step's
`unresolvable_grantee`, which no scope function reads. Z2 changes `tree:put`'s `expected_hash` precondition, after
admission and outside every scope function. Z3 and Z6 state that a null reads as absent and a zero value as present:
the scope functions' inputs already read that way (`grant_readable` takes a present null as absent; `serve_bound`
tests `max_scope` for presence, so `max_scope: []` admits nothing), so no function's answer moves. The table has no
empty-scope operand, and none is added.

