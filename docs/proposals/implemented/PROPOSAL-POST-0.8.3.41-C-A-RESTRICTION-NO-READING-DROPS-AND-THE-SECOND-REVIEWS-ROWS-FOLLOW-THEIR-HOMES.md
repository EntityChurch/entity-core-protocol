# PROPOSAL — post-0.8.3.41 -C: a restriction no reading drops, and the second review's rows follow their homes

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.42 (2026-12-01; §7), as DRAFT 7: F1–F10, G9–G13 and R12–R27.** G8 stays withdrawn and §2's items are not folded. With `ENTITY-CHANNEL-TLS13` 1.2 (G13). Was: DRAFT 7 — 2026-12-01. For build. **A security fix (authorization: restrictions a reading drops), in the
next release**, with `PROPOSAL-POST-0.8.3.41-A-THE-ZERO-HASH-HAS-ONE-SPELLING-AND-A-PRESENT-EXPECTED-HASH-NEVER-WRITES-UNCONDITIONALLY`
and `PROPOSAL-POST-0.8.3.41-B-THE-ROWS-FOLLOW-THEIR-HOMES-AND-SIX-INPUTS-GET-ONE-ANSWER`. **DRAFT 2** takes an
implementation's line-by-line review of DRAFT 1. **G8 is withdrawn:** §7.3 already states Ed448's exact verification
(pure Ed448, empty context, RFC 8032 §5.2.7, the four refusals stated for Ed448), so CSF-49's premise is false and the
sentence it would delete is true. F2's `configure` half is named a new rule. F4's code joins §3.3's table. F8 names the
target handler at `check_grant_covers`. G10 cites the home that already decides it. G11 is scoped to `verify_request`,
writes one order with G10 and settles the depth bound's strength. G12 keeps §5.7's target-minted measure. G13 moves no
conformant peer and folds as a correction. **DRAFT 3** takes a second, independent reading of the contested points
and the formal models' re-read. F2 names the form of the `configure` path it checks and orders its `403` after
classification. F8's remote-handler arm is named as new. F9 cites the persistence that keeps the chain it checks. G11
names the one input whose code it moves, amends §5.5's precedence note, and **no longer recasts §5.5's depth sentence**:
DRAFT 2's citation of §4.10(b) would have relaxed it. **DRAFT 4** follows `-41-B` DRAFT 6: G11's leaf order tests whether a
hash decodes before its format (malformed wins, as G9), and G11's *"`check_creator_authority` … keeps its `404`"* is
removed, since `-41-B` G7 now takes that helper's store arm and its codes stay its callers'. **DRAFT 5** takes the
round's build at three implementations. G11's leaf order puts `ZERO_HASH` with the `401` tests ahead of the format
test, as `-41-A` Z1 recognizes it by value before any format test; G10-a gains that arm at a peer that does not run
`0x00`. F9 says which facts its dispatch check re-reads: those that can change after the mint. **DRAFT 6** says where G12's
code is emitted: at validity's step, after the chain step and after scope, as §5.2's order already says of every
validity code. A link that is future-dated and also outlives its parent is the chain step's `403 capability_denied`.
`verify_capability_chain`'s temporal block stays, since extension texts call that function with no step 4 of their own, and gains a
comment. G12-b drives the order. **DRAFT 7:** `get` with `mode: "hash"` leaves §2 for `-41-B` R28, in the release;
§6 says what the fold rests on for this release.
**Tier:** core, with one edit in `ENTITY-CHANNEL-TLS13` (G13).
**Requirement:** every restriction a granter writes is enforced by every algorithm that reads it, so that no reading of
this text grants more than its sender asked; and §9.1's preamble (*"the named section governs and the row is the
defect"*) holds for the rows a second review found.
**Proposes:** **F1–F10**, ten places where a pseudocode, a row or a stray sentence reads a restriction narrower than its
home, or not at all; **G9–G12**, four inputs with two conformant answers, each settled by one sentence and no new
surface; **G13** and **R12–R27**, seventeen corrections that bring a row, a reference or a count back to its home.
**Origin:** findings CSF-38 to CSF-77 of a second, text-only review of the core by an independent check set's authors
(§1–§3, §5–§10, `ENTITY-CHANNEL-TLS13` §1–§6, read at 0.8.3.41), each re-read here against the pinned text. CSF-48 and
CSF-57 are in `-41-A` (Z6, Z4); CSF-56 and CSF-75 are in `-41-B` (G7, R11). §3 says where the rest live.
**Model:** §5.5's validity, §5.7's caveats, §5.2's grantee binding and §4.10(b)'s depth bound are modelled, and were
re-read against DRAFT 2: every modelled property holds. G12 makes two quoted passages stale (*"the three DENY lines"*), and
no property moves. F2, F8, F10 and G11's order are not modelled. DRAFT 6 moves no predicate: it says which step emits G12's code.
**Layer:** §1.4 · §1.7 · §3.6 · §3.7 · §5.2 · §5.4 · §5.5 · §5.7 · §6.1 · §6.2 · §6.3 · §6.8 · §6.10 · §6.12 · §7 ·
§7.1–§7.3 · §9.0 · §9.1 · §9.5 · §9.5a · `ENTITY-CHANNEL-TLS13` §1, §2.
**State:** F1–F10 narrow: each closes a reading under which a peer authorizes, installs or keeps dispatching where the
governing text says it must not. **F2's `configure` half is a new MUST** (§1). **So is F8's arm at
`check_grant_covers` for a handler this peer does not hold** (DRAFT 3), which fails closed. Every other F item states a
rule its home already states. G9–G12 each pick one of two readings; none widens. G13 states what §2 of the binding already pins. R12–R27 change no behaviour.
**Rests on:** §2.10 *A restriction is fail-closed* · §3.6 *id-scope pattern grammar* and *A grant the verifier cannot
read grants nothing* · §3.12 (`requested_scope` is a member of `register-request`; the install path is the resource's) ·
§5.4 *a capability carrying an unmatchable path-scope pattern is invalid* · §5.6 *Constraints and allowances* ·
§6.2 *Mints at a caller's request* rule 3 · §6.2 *Authorization on `revoke`* · §6.3 *Listing filter* · §6.8 row 1 ·
§5.2's order (every code named below is already in §3.3's table, except `manifest_pattern_mismatch`, which §3.12
already defines and F4 adds to the table).

---

## §0 The verdict

### Fail-open — a reading that drops a restriction its home states

| id | CSF | change | home |
|---|---|---|---|
| **F1** | 38 | A `delegation_caveats` that is present, not null and **not a map**, or a defined caveat present, not null and **not of its declared type** (`no_delegation` a boolean; `max_delegation_depth`, `max_delegation_ttl` `primitive/uint`), denies the link **`403 capability_denied`**, as an unknown key does. `check_delegation_caveats` says so before it reads any caveat | §5.7 |
| **F2** | 39 | **`revoke` and `configure` are authorized on the path they write `[MUST]`.** Before it writes, the capability handler runs `check_grant_covers` (§5.2) for the operation on P, with P = `system/capability/revocations/{hex(params.token)}` for `revoke` and `system/capability/policy/{params.peer_pattern}` for `configure`, whatever `EXECUTE.resource` carries; DENY is **`403 capability_denied`**. The dispatcher's check (§6.5) still runs; this one is not replaced by it. The write stays under the handler's own grant. **The `revoke` half brings the pseudocode to §6.2's *"`revoke`'s resource is the marker it writes"*; the `configure` half is a new MUST** (DRAFT 2): no sentence of `0.8.3.41` ties a `configure` caller to `policy/{peer_pattern}` (*Writing policy entries* says only that the handler writes under its own grant, and *Bootstrap of the configure cap* that the caller holds a cap covering `configure`). It is in the release because without it the caller chooses which entry it writes: fail-open. **P's form (DRAFT 3):** P is the path `configure` writes, `policy/{params.peer_pattern}` as written, once classification has decided its form. `configure` never rewrites a pattern into another form, and before first contact the Base58 form is the only one there is for a hashed-key peer (§6.2). A grant covering one form does not cover the other, so a grant meant to follow a peer across first contact (§6.9a.1) covers both. **Order (DRAFT 3):** classification's refusals (§6.2 *Classification order*: `400 invalid_request`, `400 unsupported_key_type`) come first, then F2's `403`, then *Mints at a caller's request*'s `403 scope_exceeds_authority`. A pattern that classification refuses names no path, and it is the caller's own bytes, so §5.2 puts it before authority | §6.2 |
| **F3** | 40 | `process_registration` reads `requested_scope` from the request (`request.data.requested_scope`, §3.12), not from the manifest, which has no such member, in both `grant_scope` and `no_grant_scope` | §6.2 |
| **F4** | 41 | `process_registration` takes the pattern from the resource, as §3.12 and *Resource carries the install path* already require: `pattern` is the `{pattern}` of `effective_targets(EXECUTE.resource, local_peer_id)[0]` = `system/handler/{pattern}`; a present `manifest.pattern` that differs is **`400 manifest_pattern_mismatch`**; the interface, the handler and the grant are stored at that pattern. §3.7's manifest `pattern` is `optional: true`, as §3.12 already says. **"Differs" is byte inequality** of `manifest.pattern` and the derived `{pattern}` (DRAFT 2): §3.12's *"MUST match"* compares a descriptive copy with the value it copies, not a glob with a path. `400 manifest_pattern_mismatch`, defined at §3.12, joins §3.3's `400` table | §3.3, §3.7, §6.2 |
| **F5** | 42 | §5.4 *Structured grants*: *"Specific operation names are exact-matched (no prefix/suffix patterns)"* becomes *"`operations` and `peers` match by §3.6's id-scope grammar (a bare `*`, and a trailing `/*` by literal segment-prefix); `handlers` and `resources` by §5.4's path matcher. An `exclude` matches by the same rule as its dimension's `include`."* The matcher already does this; the sentence read literally makes `exclude: ["compute/*"]` exclude nothing | §5.4 |
| **F6** | 43 | §3.6 *Optional field defaults*: *"The algorithms (§5.5, §5.6, §5.7) treat absent fields as unconstrained — checks are skipped when the field is null"* becomes *"An absent field leaves unconstrained only the link that carries it. It never skips a comparison against another link: §5.6 compares a child's `expires_at`, `constraints` and `allowances` with its parent's whether either is absent, and §5.7 applies a parent's caveats to every child."* With `-41-A` Z3 making null-as-absent a MUST, the old sentence would read as skipping every comparison against a null | §3.6 |
| **F7** | 44 | §9.5a `CORE-TREE-LISTING-1`: *"the bound paths under the prefix the caller's capability covers"* becomes *"the bound paths under the prefix that `check_caller_path` admits: the caller's capability, with the tree handler's serve bound as the ceiling (§6.3 *Listing filter*, §6.8 row 1)"*. §6.3's *Listing filter*, first sentence, says *"checked using `check_caller_path`"*, as its last sentence already does | §6.3, §9.5a |
| **F8** | 45 | The skip §5.6 states (*"a `constraints` key the target handler does not declare … makes that grant entry unreadable for that handler"*) is in the pseudocode of **every** function that decides from a grant entry for a handler: the ones §5.6 names, `check_permission` (the dispatched handler and a §6.8 sub-dispatch) and `check_path_permission` (§6.3, the tree handler; every listing reaches it through `check_caller_path`), and `check_grant_covers` (§5.2), which §3.6 item 2 makes a reader of grant entries too. **At `check_grant_covers` the target handler is the one its `handler_path` names** (DRAFT 2); a handler this peer does not hold declares no `constraint_keys`, so an entry carrying `constraints` is unreadable for it (§2.10: a restriction not understood fails closed). **That arm is new (DRAFT 3):** §5.6 names its targets as the dispatched handler, the tree handler and a §6.8 sub-dispatch, and `handler_path` may name a handler on another peer (its own comment's example is `/{peerB}/local/files`). So a constrained pre-flight against a remote handler now denies. It fails closed, and the remote peer still judges the constraint at its own dispatch. Each, after `grant_readable`: `if not constraints_declared(grant, target handler): continue`, where `constraints_declared` holds when every key of `grant.constraints` (absent or null: none) is in the target handler's `constraint_keys` (§3.7; absent: none). §3.7's two comments cite §5.6 for constraints, not §5.7 | §3.7, §5.2, §6.3 |
| **F9** | 46 | §6.8 *Dispatch-time grant validation* gains item **5. Provenance:** a grant carrying `minted_under` is checked as §6.2 rule 3 says, the capability it names valid and unrevoked (§5.1, §5.5); a failure is **`403 permission_denied`**, as for items 1–4. §6.1's entity-native step 1 lists the five. **The chain is the one the minting peer kept** (DRAFT 3): `register` and `configure` persist every link, its verified signature and its identities (§6.5, *a handler that stores authority for later*), and the check verifies from what was persisted (`-41-B` G7). A chain that is no longer held is not valid, and is `403 permission_denied`. **What the check re-reads (DRAFT 5):** the facts about that chain that can change after the mint: that it is still held, every link's revocation (§5.1 `is_revoked`), every link's validity interval, and the root's issuance record (§5.5 *Root trust*). Its signatures and linkage were verified when it was persisted and cannot change, since every link is named by its content hash; a peer MAY verify them again and is not required to | §6.1, §6.8 |
| **F10** | 47 | `verify_capability_chain`'s per-link loop applies §5.4's rule, with M3's structural checks and before the signature: a link any of whose `handlers` or `resources` patterns canonicalizes to `NEVER_MATCH` is **`403 capability_denied`**. *Not fail-open:* no reading widens, because every matcher and attenuation site fails closed on this pattern: `matches_scope` and `check_resource_scope` by an explicit `NEVER_MATCH` arm, `scope_subset` because `pattern_covers` reaches `matches_pattern`, which is false on `NEVER_MATCH` (DRAFT 2: two arms and one consequence, not three arms). It is here because §5.4 assigns verification a step §5.5 does not have, and the answer a peer gives differs by which net it reaches first | §5.5 |

### Two answers — one input, settled by one sentence, no new surface

| id | CSF | proposed answer | home |
|---|---|---|---|
| ~~**G8**~~ | 49 | **Withdrawn (DRAFT 2).** §7.3's first item states Ed448's exact verification: *"pure Ed448 with an empty context (RFC 8032 §5.2, not Ed448ph), verified per RFC 8032 §5.2.7 with the same four refusals, each stated for Ed448"*. The sentence G8 would delete is true, and deleting it would put every peer that verifies or advertises Ed448 out of conformance. CSF-49 is answered by text that governs; no change | — |
| **G9** | 50 | §6.3 `put` step 1: *"A `system/hash` that does not decode … is `400 invalid_request`"* gains *"whatever its format code: malformed wins, as at the receive boundary (§4.11)"*. The §9.1 row's example reads *"the format byte alone (`h'00'`, or a reserved code such as `h'02'`)"* | §6.3, §9.1 |
| **G10** | 51 | §5.2 `verify_request` step 3, before the grantee comparison: a leaf `grantee` that is absent or not a well-formed `system/hash` is **`401 unresolvable_grantee`**, as §5.2's prose and §5.2a's *"well-formed"* row already say. **`ZERO_HASH` is one** (DRAFT 2): §5.2 already says *"a well-formed `grantee` (the zero hash is not one)"*, and that sentence, not `-41-A` Z1, is the home. A grantee under a format the peer does not run is `-41-B` G4's, `400 unsupported_content_hash_format`, at the same place. **One that does not decode is not well-formed, whatever its code (DRAFT 4):** `h'02'` is `401` here, as G9 makes it `400 invalid_request` at `put` | §5.2 |
| **G11** | 52 | §5.5's walker annotates `ChainTooDeep` as **`400 chain_depth_exceeded`** (§4.10(b)) and `ChainUnreachable` as the chain step's linkage refusal, **`403 capability_denied`**; `depth` counts delegations, a root alone being depth 0. **Scope (DRAFT 2; DRAFT 4):** these annotations are `verify_request`'s. `check_creator_authority` answers a different question with the same walker, and its callers map its outcomes; what it reads is `-41-B` G7's (DRAFT 6). **`depth` here is the walker's `depth` and `max_depth`** (DRAFT 3), not §5.7's `check_delegation_caveats(parent, child, depth)`, which takes a leaf-side index. **§5.5's bound sentences are unchanged** (DRAFT 3): §4.10(b) says only that the default maximum is finite, and its table calls 64 a recommended default, so citing it in place of §5.5's *"MUST enforce the default of 64 unless …"* would relax a peer's obligation. **§5.2 step 3's order, one with G10 and `-41-B` G4:** the leaf's `grantee` tests, which read only the leaf and run *"before anything is resolved"* as §5.2 already orders (absent, does not decode, or `ZERO_HASH` `401` → under a format the peer does not run `400 unsupported_content_hash_format` → otherwise not well-formed (a wrong width) `401` → ≠ `author` `403`; DRAFT 4: malformed wins, as G9 and §4.11; DRAFT 5: `ZERO_HASH` is recognized by value before any format test (`-41-A` Z1), so it is `401` at a peer that does not run `0x00` too) → collecting the chain once, over what the request carries (`-41-B` G7: `ChainTooDeep` `400`, `ChainUnreachable` `403`, a `parent` under an unrun format `400 unsupported_content_hash_format` and one that does not decode `ChainUnreachable`, the first failing link from the leaf deciding) → the `minted_under` test, over that collection → every other link test. **One input moves (DRAFT 3):** a leaf `grantee` that is absent or the zero hash, in a chain that is also too deep or has an unreachable `parent`. `0.8.3.41` answers it `403` (`verify_request` step 3's `hash_equals` fails first), `400` or `403` (§5.5's walker errors first, by its precedence note), or `401` (§5.2's prose). G11 picks `401`. **§5.5's precedence note** reads: *"The leaf's `grantee` tests (§5.2) precede the walker. Of the rest, a collection error (`ChainUnreachable`, `ChainTooDeep`) takes precedence over per-level validation."* No other input `0.8.3.41` ordered moves | §5.2, §5.5 |
| **G12** | 53 | §5.5 *Validity* gains §5.7's rule at the same step: a link whose `created_at` is later than `now + S` is **`403 capability_not_yet_valid`**, whatever its `not_before`. **Its code is emitted at validity's step (DRAFT 6).** §5.2's order puts validity after the chain step and after scope, and the order governs the code emitted, never where the work is done (*"an implementation MAY do the work in any order, and MUST emit the first failing step's code"*). So a link that fails this test and a chain-step test (it also outlives its parent, §5.7) answers the chain step's **`403 capability_denied`**, and one that fails this test and scope answers scope's. `verify_request` step 4's `not_yet_valid` carries the test. `verify_capability_chain`'s temporal block is the same predicate and stays, since extensions call that function with no step 4 of their own; the fold gives it the comment *"on the request path these codes are step 4's, emitted after scope (§5.2)"*. §5.5's interval test is already under the same rule **§5.7's target-minted measure stays (DRAFT 2):** a sender measuring a credential its target minted (§1.4, 0.8.3.39) reads the target's `created_at` uncapped, and this test does not apply there; it is decided before the interval test. The target judges the credential on arrival in its own clock | §5.5, §5.7 |
| **G13** | 55 | `ENTITY-CHANNEL-TLS13` §2: the key-exchange group is `X25519MLKEM768`, and no other group is offered or accepted; §1's *Agility* row reads *"by revision of this binding"*. A second hybrid group is a revision, not a peer's choice. **A correction (DRAFT 2):** §2 already names the group and ends a connection on any other; G13 makes §1's *Agility* row say the same. It moves no conformant peer | `ENTITY-CHANNEL-TLS13` §1, §2 |

### Corrections — a row, a reference or a count back to its home

| id | CSF | change |
|---|---|---|
| **R12** | 58 | §1.7 *"`hash` … (null if unbound)"* → *"(absent if unbound, §3.9)"* |
| **R13** | 59 | §1.4: *"a path with no leading `/`, whatever its first segment"* gains *"other than the reserved `./` and `../` prefixes and the bare peer wildcard `*/` (§5.4)"*; *"`*/rest` … is rejected"* → *"The bare form `*/rest` is refused at admission and at mint (`400 invalid_path`) and matches nothing inside a predicate (§5.4)"* |
| **R14** | 60 | §3.6 M3: *"(not `400 bad_request`)"* is deleted (there is no such code; §3.3); *"rather than `401`"* → *"both refusals are `403 capability_denied` (§5.2, the chain step)"* |
| **R15** | 61 | §3.6 `policy-entry.peer_pattern` comment: one of the three forms §6.2 names (66-hex identity hash, Base58 PeerID §1.5, or `"default"`) |
| **R16** | 62 | §3.6: `revoke` *"unbinds the token (if it has a known storage path) and writes"* → *"writes … and unbinds nothing (§6.2, §5.1)"* |
| **R17** | 63 | §6.2's status-code bullet splits: `403 capability_denied` when the caller's capability does not cover the request; `403 scope_exceeds_authority` only on a mint (`request`, `configure`, `delegate`) that would issue more than the caller holds or the policy entry allows (§5.2a). *"The three status codes"* → *"four"* |
| **R18** | 64 | §6.2 *Registration capability* example: `resources: {include: ["system/handler/local/*"]}` (the install path is the resource, §3.12), and the prose beside it |
| **R19** | 66 | Dangling references: §6.10's *"§6.8a"* → *"§5.2 Verification context"*; §6.10's *"`system/tree:delete`"* → *"`system/tree:put` with `entity` absent or null (§3.9)"*; §6.12's *"§3.3 line 742"* (×2) and §9.5's *"line 2893"* → section citations |
| **R20** | 68 | §9.1 *Grant readability* gains §3.6 item 1's split: `400 unsupported_key_type` when the only defect is a `peers` value in a form §1.5 does not admit |
| **R21** | 69 | §9.0's *"§4.10(a)+(b)"* → *"§4.10's MUSTs ((a), (b), (d), (e)–(h))"* |
| **R22** | 70 | §9.1 *Resource-bounds*: *"closing with no byte past each"* gains *"except `connect:renew` past (h), refused `429 rate_limited` (§4.10(h))"* |
| **R23** | 71 | §9.5a: arms naming `EXTENSION-TREE` §9 operations are driven only where those operations are installed; under the core profile `CORE-PARAMS-PATH-TOTAL-1` has no subject and `CORE-RESOURCE-TWO-EMPTIES-1` is driven through `get` |
| **R24** | 72 | §9.5's count is 54 everywhere (*"the 53"* ×3 → 54); §9.0's *"no others"* → *"and SHOULD NOT publish others (§9.5)"* |
| **R25** | 73 | §7.1–§7.3 pseudocode dispatches as their prose does: the digest from the hash's format code (§1.2's table), signing and verification from the signer's `key_type` (§1.5). An unsupported code is §1.2's existing refusal |
| **R26** | 74 | `check_resource_scope`'s *"all three exclude-reading sites; this is the third"* → *"binds at every exclude-reading site (§5.4: four); this is one"*; §5.4's consumer table gains `matches_scope`'s path-scope exclude arm (*"defines five"* → six) |
| **R27** | 54 | §7's CONFORMANCE: *"the same ALLOW/DENY (or equivalent) result"* → *"the same verdict for every input and, on a refusal, the same `(status, code)` that §5.2's order and §5.2a's table assign"* |

## §1 Why the fail-open items are answered this way

Each F item has a home that already states the safe rule; what is missing is the place a reader implements from. A
pseudocode that omits a skip its prose requires (F8), reads a member from the wrong entity (F3, F4), or never names the
path it authorizes (F2) is what an implementation transcribes. **A restriction that holds only in prose holds only at
peers whose authors read the prose instead of the code beside it.** So every F item is a pseudocode or a sentence
brought to the rule, never a new rule, **except F2's `configure` half**, which is new and is in the release because its
absence is fail-open.

- **F1.** §2.10 makes `delegation_caveats` restriction-bearing: a field not understood fails closed. A caveat of the
  wrong type and a container that is not a map are not understood. `== true` against `1` is false, so the literal
  pseudocode reads `no_delegation: 1` as permission, the one reading that widens.
- **F2.** *"`revoke`'s resource is the marker it writes"* states the intent and leaves the mechanism to the dispatcher,
  whose check runs on `EXECUTE.resource` and skips the dimension when it is absent (§5.2). The handler's own write is
  under its own grant. So a caller authorized to revoke one token revokes any. A caller authorized to configure one entry can
  replace any peer's entry, `default` and the peer-owner's included, with anything within its own scope (rule 1 still
  caps what the entry grants), and `grants: []` withdraws that peer's policy. Checking the derived path with the function extensions already use for a
  pre-flight (`check_grant_covers`) needs no new surface and is the same answer whatever the caller puts in `resource`.
  For `revoke` this is §6.2's own sentence carried into the pseudocode. For `configure` no sentence exists: *"hold a
  cap that covers `configure`"* names the operation and no entry, so F2 writes the rule, by the same reasoning §6.2
  used for the marker.
- **F3, F4.** §3.12 is the register contract; the pseudocode transcribes an older manifest shape. Read literally, F4
  installs at a path the caller was never authorized for: authorization ran on the resource, installation on a field.
- **F8.** Every reader of a grant entry for a handler must apply the skip or the restriction is dropped exactly where
  that reader decides. §5.6 names its targets by handler: the dispatched handler and a §6.8 sub-dispatch
  (`check_permission`), the tree handler (`check_path_permission`, listings). §3.6 item 2 adds a fourth reader,
  `check_grant_covers`. The fix is by the rule's subject, not by any list of functions.
- **F9.** §6.2 rule 3 exists so that revoking a caller's token revokes what was minted under it. A four-item list that
  reads as complete keeps dispatching a handler whose registrant's authority is gone.

## §2 What this proposal does not decide

These were found with the rest and wait past the release, each for the reason given:

- **CSF-65** — the core handler set is stated six ways (§6.1, §6.9, §6.9a item 2, §6.2, §9.0, §9.5). Reconciling them
  chooses which handler a peer MUST install at bootstrap, which moves an obligation.
- **CSF-67** — `CORE-TREE-DELETE-1` and §6.10 assume a listing omits a path bound to a deletion marker; §6.3's filter has
  no such rule and the native type system says the tree layer does not interpret types. Either the tree learns to read
  the marker or the vector changes; both move behaviour.
- **CSF-76** — nothing bounds which `system/type/{name}` a `register` may install or overwrite; needs a rule and a code.
- **CSF-77** — §6.8 item 1's exception reads `requested_scope`, which a stored handler does not carry; either it is
  stored or the exception is restated on `internal_scope`. Pairs with F3.
- **The TLS13 floor line** (no drive for the responder's group check, for unrequested client certificates, for an
  initiator offering no PSK) belongs to `PROPOSAL-POST-0.8.3.39-A-THE-FLOOR-IS-AN-INVENTORY-EVERY-ROW-HAS-AN-ID-AND-A-CHECK-SET-NAMES-THE-ROW-IT-DRIVES`.
- **Sentences that name the reference oracle's interface** as where a rule is checked (`--profile core`, category
  names). Removing them moves where §9 says conformance is measured.

**`get` with `mode: "hash"`** was here until DRAFT 7. It is `-41-B` R28 now, in the release.

## §3 Where the rest of CSF-38 to CSF-77 live

CSF-48 and CSF-57: `-41-A` (Z6 is scoped to `data`, the wrapper stays closed; Z4 corrects §3.9's subscription
citation). CSF-56: `-41-B` G7 (§5.8 and the identity lookups). CSF-75: `-41-B` R11 (every recorded outcome and named
implementation, not seven sentences). **CSF-49: answered by text that governs** (§7.3 states Ed448's verification; G8
withdrawn, DRAFT 2).

## §4 The checks this moves

| id | drive | expected |
|---|---|---|
| F1-a | a child delegated under a parent whose `delegation_caveats` is `{no_delegation: 1}`; then `5`; then `[true]` | `403 capability_denied` each. **Control:** `{no_delegation: false}` verifies |
| F2-a | a caller whose `revoke` grant covers only `revocations/{hex(A)}` revokes token B, `resource` absent; then naming A's marker path | `403 capability_denied` both; no marker for B; a request under B still succeeds |
| F2-b | a caller whose `configure` grant covers only `policy/{X}` configures `peer_pattern: Y` (the new MUST); then `peer_pattern: "00abc*"` | `403 capability_denied`, the entry at Y unchanged; then `400 invalid_request` (classification first). **Control:** `peer_pattern: X` is written |
| F3-a | `register` at a caller's request, `requested_scope` narrower than the manifest's `internal_scope` | the result's `grant.grants` equal `requested_scope` |
| F4-a | `register`, resource `system/handler/local/mine`, `manifest.pattern: "system/tree"` | `400 manifest_pattern_mismatch`; nothing installed. **Arm (b):** no `manifest.pattern` → installed at `local/mine` |
| F5 | — | **no core check:** no core operation name carries a `/`. Driven where an extension operation is installed |
| F6-a | a delegated child that adds an `allowances` key its parent lacks; then a child with no `expires_at` under a finite parent | `403 capability_denied` each |
| F7-a | where constructible: a listing on a prefix holding a path the caller's capability covers and the tree handler's serve bound does not | the path is omitted |
| F8-a | a capability granting `system/tree` `get` on path P whose entry carries `constraints: {k: 1}`, `k` undeclared by the tree handler; `get` of P | `403 capability_denied`. **Listing arm:** add a second, unconstrained entry that covers the listing of P's prefix and not P; list the prefix → P is omitted. **Control:** the first entry without `constraints` serves P and lists it |
| F9-a | `register` at a caller's request under token T; `revoke` T; dispatch the registered handler | `403 permission_denied` |
| F10-a | a capability delegated by the check identity with `resources: {include: ["/*/*"], exclude: ["*/secret"]}`, presented on an operation with no `resource` | `403 capability_denied` |
| G9-a | `put` whose `entity.content_hash` is `h'02'` | `400 invalid_request` |
| G10-a | a leaf capability whose `grantee` is absent; then `h'00'`; then `ZERO_HASH`; then `h'02'` (a reserved code with no digest; DRAFT 4) | `401 unresolvable_grantee` each. **`ZERO_HASH` arm at a peer that does not run `0x00` (DRAFT 5):** the same, `401`; not applicable where no such peer exists |
| G11-a | at a peer at the default depth bound, every chain carried and its leaf granted to the author: a chain of 65 delegations whose links carry `minted_under`; then a chain whose parent does not resolve; then a leaf with no `grantee` whose chain is 65 delegations deep (DRAFT 3) | `400 chain_depth_exceeded`; `403 capability_denied`; `401 unresolvable_grantee` |
| G12-a | a delegated link with `not_before` an hour past and `created_at` a day ahead | `403 capability_not_yet_valid` |
| G12-b | (DRAFT 6) under a parent link whose `expires_at` is an hour ahead: a child with `not_before` an hour past, `created_at` a day ahead and `expires_at` two days ahead; then a child whose `expires_at` is past and later than an expired parent's | **`403 capability_denied`**, both: the chain step's refusal (the child outlives its parent) precedes validity's. **Control:** the first child with `expires_at` half an hour ahead, inside its parent's → `403 capability_not_yet_valid` (its `not_before` keeps the interval non-empty) |
| G13-a | where the check set's stack can offer it: a `tls13` initiator offering only `SecP256r1MLKEM768` | the connection ends, as for any group other than `X25519MLKEM768`. Not applicable where no stack offers a second hybrid group |

G13 and R12–R27 move no check a conformant peer passes.

## §5 Consumers

Every implementation (F1–F4, F8–F10, G9–G12), every check set and oracle (all of §4; R23's scope sentence), and the
`tls13` binding's implementers (G13).

## §6 Fold conditions

R12–R27, G13 and F5 fold when reviewed: they are wording against the home and move no check a conformant peer passes.
Each of F1–F4, F6–F10 and G9–G12 folds when two ground-up peers pass its checks in §4 and a second, independent check
set reads the results the same way. **An item that has not met its condition when the release is cut is named as held
in the fold, never dropped silently, and folds in the next revision.**
**For this release:** the fold rests on the ground-up implementations' passes and a pass over generated implementations. The second, independent check set's blind run follows the release, and the fold discloses it as not yet run.

## §7 Folded — 2026-12-01

**F1–F10, G9–G13 and R12–R27 fold at `ENTITY-CORE-PROTOCOL` 0.8.3.42**, the revision `-41-A` and `-41-B` folded into,
with `ENTITY-CHANNEL-TLS13` 1.2 (G13). The core header does not move. `ENTITY-CBOR-ENCODING` and
`ENTITY-NATIVE-TYPE-SYSTEM` are not edited by this fold. **G8 stays withdrawn**, and **§2's items wait past the
release**, as §2 says. §0's text is folded word for word where it gives text (F5, F6, F7, G9, R13, R17, R24, R27, and
G11's sentence for §5.5's note on error precedence, with `-41-B`'s `UnsupportedHashFormat` kept in it); where a row gives an instruction, the
instruction is applied at every named site and at the homes below.

**§6's condition for this release, as met:**

- **R12–R27, G13 and F5** fold as reviewed corrections against their homes; they move no check a conformant peer
  passes. F5 has no core check (§4).
- **F1–F4, F6, F8–F10 and G9–G12** rest on three independently written implementations passing every §4 row at
  0 failures, at both hash formats, in the release-prep run: F1-a with its control, F2-a, F2-b with its control,
  F3-a, F4-a with arm (b), F6-a, F8-a with its listing arm and control, F9-a, F10-a, G9-a, G10-a, G11-a, G12-a, and
  G12-b with its control. §6 asks for two.
- **Generated implementations:** five peers from one generator pass every row applicable to them at 0 failures. One
  generation lineage, so this is consistency within one lineage, not independent convergence; it is reported beside
  the ground-up passes and is not counted as a second reading.
- **Not driven anywhere:** **F7-a** is not constructible: no peer under test declares a tree-handler serve bound
  narrower than what a caller can be granted in a form a check set can read, so F7 rests on the reviewed text alone
  (it restates §6.3's own last sentence and §6.8 row 1). **G13-a** is the row's own not-applicable case: no check
  set's TLS stack offers a second hybrid group. **G10-a's `ZERO_HASH` arm at a peer that does not run `0x00`**
  (DRAFT 5) is not applicable: no peer under test lacks `0x00`.
- **The blind run of the second check set, written independently, has NOT run.** §6 makes it a fold condition and, for this release,
  defers it past the release. It is disclosed here as not yet run. Until it runs, the rows above are read by one
  check set only.

**What each item changed** (`ENTITY-CORE-PROTOCOL` unless named):

| item | sites |
|---|---|
| F1 | §5.7: the restriction-bearing paragraph gains the non-map container and the mistyped defined caveat; `check_delegation_caveats` tests both before it reads any caveat |
| F2 | §6.2: a new paragraph, *`revoke` and `configure` are authorized on the path they write*, after *Authorization on `revoke`*, with P's form and the order; *Bootstrap of the configure cap* names the entry; §3.6's operation summary says each is authorized on the path it writes |
| F3 | §6.2 `process_registration`: `grant_scope` and `no_grant_scope` read `request.data.requested_scope`, and the comment says why |
| F4 | §6.2 `process_registration`: the pattern is the resource's, a differing `manifest.pattern` is `400 manifest_pattern_mismatch` before anything is installed, and the interface, handler and grant are stored at it; §3.7 manifest `pattern` is `optional: true` with a comment; §3.12 states byte equality; §3.3's `400` list gains the code |
| F5 | §5.4 *Structured grants*, §0's sentence; the next sentence (*"the same pattern matching as `include`"*) is replaced by §0's exclude sentence |
| F6 | §3.6 *Optional field defaults*, §0's sentence in place of the old one |
| F7 | §6.3 *Listing filter*, first and second sentences; §9.5a `CORE-TREE-LISTING-1` |
| F8 | §5.2: `check_permission` and `check_grant_covers` skip an entry `constraints_declared` refuses, after `grant_readable`, and the helper is defined; §6.3 `check_path_permission` likewise; §5.6 *Constraints and allowances* names every reader and `check_grant_covers`'s target; §3.7's two `constraint_keys` comments cite §5.6 |
| F9 | §6.8 *Dispatch-time grant validation* item 5; §6.1 entity-native step 1 lists five; §6.2 rule 3 points at item 5 |
| F10 | §5.5 `verify_capability_chain`, in M3's loop; §5.4's *invalid at verification* sentence names the code and the place |
| G9 | §6.3 `put` step 1; §9.1's width arm example |
| G10, G11 | §5.2's order paragraph (the chain step's order, written once); `verify_request` step 3's leaf tests and the walk's three refusals mapped; §5.2 *Verdict-to-status mapping*; §5.2a a `401` row; §5.5 `collect_authority_chain`'s annotations and `depth` comment; §5.5's note on error precedence |
| G12 | §5.5 *Validity*; `verify_request` step 4's comment; `verify_capability_chain`'s temporal tests gain the test, first, and the comment; §5.7 *A delegate cannot choose its own lifetime* |
| G13 | `ENTITY-CHANNEL-TLS13` §1 *Agility* and §2's first bullet (1.2) |
| R12 | §1.7 |
| R13 | §1.4 *Peer-relative paths* and the `*/rest` sentence |
| R14 | §3.6 M3 |
| R15 | §3.6 `policy-entry.peer_pattern` comment |
| R16 | §3.6's `revoke` summary |
| R17 | §6.2's status-code bullets |
| R18 | §6.2 *Registration capability*: both examples and the prose beside them |
| R19 | §6.10 (two), §6.12 (three: §0 counts two, and the third is the list's last line), §9.5 |
| R20 | §9.1 *Grant readability* |
| R21 | §9.0 *Non-functional floor* |
| R22 | §9.1 *Resource-bounds enforcement* |
| R23 | §9.5a's closing paragraph |
| R24 | §9.0 `core` bullet; §9.5 (three) |
| R25 | §7.1, §7.2, §7.3 pseudocode |
| R26 | `check_resource_scope`'s comment; §5.4's consumer table gains `matches_scope`'s row and reads *six* |
| R27 | §7's CONFORMANCE row |

**Homes the table did not list, found folding** (searched by subject across the three documents and `channels/`:
*caveat*, *constraints*, *constraint_keys*, *revoke*, *configure*, *requested_scope*, *manifest.pattern*,
*minted_under*, *grantee*, *ZERO_HASH*, *chain_depth_exceeded*, *ChainTooDeep*, *created_at*, *not_yet_valid*,
*NEVER_MATCH*, *listing*, *hybrid*, *X25519*, *SHA256*, *ed25519*, *53*, *exact-match*, *bad_request*, *unbinds*):

| home | what it says now |
|---|---|
| §1.2 *Hash computation* pseudocode | the digest from the format code (R25: §1.2's own restatement of §7.1) |
| §3.6 `configure` summary | each of `revoke` and `configure` is authorized on the path it writes (F2) |
| §4.0a `tls13` row | *restricted to one hybrid post-quantum group, `X25519MLKEM768`* (G13) |
| §5.2 *Verdict-to-status mapping* | `INVALID` carries `chain_depth_exceeded` and the walk's format refusal (G11) |
| §5.2a | a `401 unresolvable_grantee` row for the leaf `grantee` tests ahead of the comparison (G10) |
| §5.7 *A delegate cannot choose its own lifetime* | *whatever its `not_before`, emitted at validity's step* (G12) |
| §6.2 *Mints at a caller's request* rule 3 | points at §6.8 item 5 (F9) |
| §9.1 *Restrictions fail closed* | F1's two inputs; F8's skip at every reader, `check_grant_covers` included |
| §9.1 *Revocation at every link* | `revoke` authorized on the marker path whatever `EXECUTE.resource` carries (F2) |
| §9.1 *Mints at a caller's request* | `configure` on its entry (F2); `register` reads `requested_scope` and installs at the resource's pattern (F3, F4); item 5 (F9) |
| §9.1 *A path is absolute iff it begins with `/`* | R13's exception |
| §9.1 *An unmatchable pattern in an `exclude` array* | refused `403 capability_denied` at chain verification (F10) |
| §9.1 *One validity predicate* | G12 |
| §9.1 `system/tree:put` admission | a `content_hash` that does not decode is `400 invalid_request` whatever its code (G9) |

**Words beyond §0's text, for review:**

- **F2** writes the call: `check_grant_covers("system/capability", operation, {targets: [P]}, caller_capability,
  local_peer_id)`. §0 names the function and P, not the argument list.
- **F8's helper is `constraints_declared(grant, handler_pattern, target_peer, local_peer_id)`**, not §0's two-argument
  form: the target handler is named by a pattern and a peer, so that a handler on another peer declares nothing
  without the helper resolving a remote path locally. `check_path_permission` passes the local peer, since the
  handler that owns the access is this peer's.
- **G10/G11's leaf tests** use two predicates the pseudocode had not named: `decodes(h)` (already in
  `unsupported_format`) and `width_matches(h)` (*a wrong width for its format*, §1.2). The `401` arms return
  `AUTHZ_DENY(unresolvable_grantee)`, the carve-out the verdict mapping already states.
- **G11's walker refusals at `verify_request`** are mapped in the pseudocode: `ChainTooDeep` → `INVALID(chain_depth_exceeded)`,
  `UnsupportedHashFormat` → `INVALID(unsupported_content_hash_format)`, `ChainUnreachable` → `AUTHZ_DENY`. Before
  this the pseudocode returned `AUTHZ_DENY` for all three while §5.2's order gave two of them `400`.
- **G12's test is placed first among `verify_capability_chain`'s temporal tests**, as §0's *"decided before the interval test"* says, so a link
  both future-created and outside its interval is `capability_not_yet_valid`.
- **F10's loop** reads every text-string pattern, include and exclude, of `handlers` and `resources` in every grant
  that is a map, and canonicalizes it against `local_peer_id`; whether the result is `NEVER_MATCH` does not depend
  on the frame (§5.4 `canonicalize`), which the comment says.
- **F9** cites §5.1 where §0 cites `-41-B` G7 for *"verifies from what was persisted"*: the spec cannot cite a
  proposal.
- **R18** is applied to both examples, the system-handler one included (`system/handler/system/*`); §0 gives the
  domain one.
- **R14**: §0's replacement is applied to the sentence it names, which now reads *"M3 structural validity is checked
  before signature verification on the same cap; both refusals are `403 capability_denied` (§5.2, the chain step)"*.
- **R25** keeps every signature: `content_hash(entity)` reads the code the entity is authored under (§4.5a);
  `sign_entity` and `verify_entity_signature` dispatch on `key_type_of(...)`, the `key_type` the identity carries.

**Found folding, not changed:** `check_creator_authority`'s outcome comments still give `404`/`403`; G11 leaves its
codes to its callers. `verify_request` still maps every `false` from `verify_capability_chain` to `AUTHZ_DENY`, so the
pseudocode alone does not carry that function's `401 unresolvable_grantee` (a well-formed grantee that does not
resolve) or its temporal codes to the caller; §5.2's order and the comments say which code each is, and G12's
comment covers the temporal half. No §0 row moves the return shape, and no signature changes. `ENTITY-CHANNEL-TLS13` §6 still drives *"a responder that completes with a classical-only
group"*; the drive for a second hybrid group is G13-a, not constructible, and the binding's floor line is
`PROPOSAL-POST-0.8.3.39-A-THE-FLOOR-IS-AN-INVENTORY-EVERY-ROW-HAS-AN-ID-AND-A-CHECK-SET-NAMES-THE-ROW-IT-DRIVES`'s (§2).
`ENTITY-CBOR-ENCODING` Appendix E's `content_hash` and `signature` categories describe their vectors as
`SHA256(...)`: a corpus construction rule, not the algorithm, and R25 does not reach it. §6.1, §6.6 and §6.8 item 1
still read a stored handler's `requested_scope`: CSF-77, §2. An `entity-system-architecture` pointer to §1.4
(`SYSTEM-DATA-EXCHANGE`) moved with R13; it was re-read and still holds, and is re-pinned there, not here.

## Cell disclosure

**Read from:** `entity-core-keystone` `b3eeefc6` `2026-12-01` — `tools/scope-cell-table.py` (unchanged since
`8260b88f`; 146 cells, 12 collapsed, 134 live, 38 with a named vector). The vector column is the table's own source
read of check names, not an execution. Measured outside the table: §6's condition above. That is not the anchor's
table, and the states below are the table's.

**F10, F2 and F3 cross cells.** The notes in the table key to these:

- **F10** refuses, at the chain step, a capability carrying an unmatchable path-scope pattern, so a grant-side
  `NEVER_MATCH` cell is no longer reached through a capability a request presents. The answer at each is unchanged
  (deny). **(a)** L1: on the request path the code is now the chain step's, emitted before resource admission and
  handler resolution; the cell stays reachable from authorities no chain verification reads. **(b)** L2: reachable
  by a serve bound or a handler's own grant, not by the principal's capability. **(c)** L3: no longer reachable
  inside `verify_capability_chain`, which refuses the link before `is_attenuated`. **(d)** L4: not reachable on the
  side of the capability the caller presents; on the side being minted it was already `400 invalid_path` (§5.4).
- **F2** gives `check_grant_covers` (L1) one more subject: the path `revoke` or `configure` writes. Its handlers,
  operations and peers subjects are the ones the dispatcher's `check_permission` already evaluates, so only the
  resources cells meet a new input, and P is concrete and carries no caller exclude.
- **F3** changes what `scope_subset` reads at `register` (L4) as the scope being minted: the request's
  `requested_scope`, where the pseudocode read a field the manifest does not have.

| cell | state | note |
|---|---|---|
| `L1-HAN-IN-NEVER_MATCH` | `named-vector-not-driven` | F10 (a) |
| `L1-HAN-GX-NEVER_MATCH` | `no vector` | F10 (a) |
| `L1-RES-IN-concrete` | `named-vector-not-driven` | F2 |
| `L1-RES-IN-trailingS` | `named-vector-not-driven` | F2 |
| `L1-RES-IN-Sinterior` | `named-vector-not-driven` | F2 |
| `L1-RES-IN-bareS` | `named-vector-not-driven` | F2 |
| `L1-RES-IN-NEVER_MATCH` | `named-vector-not-driven` | F2; F10 (a) |
| `L1-RES-GXC-concrete` | `no vector` | F2 |
| `L1-RES-GXC-trailingS` | `no vector` | F2 |
| `L1-RES-GXC-Sinterior` | `no vector` | F2 |
| `L1-RES-GXC-bareS` | `no vector` | F2 |
| `L1-RES-GXC-NEVER_MATCH` | `no vector` | F2; F10 (a) |
| `L1-RES-GXP-NEVER_MATCH` | `no vector` | F10 (a) |
| `L2-HAN-IN-NEVER_MATCH` | `no vector` | F10 (b) |
| `L2-HAN-GX-NEVER_MATCH` | `no vector` | F10 (b) |
| `L2-RES-IN-NEVER_MATCH` | `no vector` | F10 (b) |
| `L2-RES-GX-NEVER_MATCH` | `no vector` | F10 (b) |
| `L3-HAN-INC-NEVER_MATCH` | `no vector` | F10 (c) |
| `L3-HAN-XIN-NEVER_MATCH` | `no vector` | F10 (c) |
| `L3-RES-INC-NEVER_MATCH` | `named-vector-not-driven` | F10 (c) |
| `L3-RES-XIN-NEVER_MATCH` | `named-vector-not-driven` | F10 (c) |
| `L4-HAN-INC-concrete` | `no vector` | F3 |
| `L4-HAN-INC-trailingS` | `no vector` | F3 |
| `L4-HAN-INC-Sinterior` | `no vector` | F3 |
| `L4-HAN-INC-bareS` | `no vector` | F3 |
| `L4-HAN-INC-NEVER_MATCH` | `no vector` | F3; F10 (d) |
| `L4-HAN-XIN-concrete` | `no vector` | F3 |
| `L4-HAN-XIN-trailingS` | `no vector` | F3 |
| `L4-HAN-XIN-Sinterior` | `no vector` | F3 |
| `L4-HAN-XIN-bareS` | `no vector` | F3 |
| `L4-HAN-XIN-NEVER_MATCH` | `no vector` | F3; F10 (d) |
| `L4-OPE-INC-literal` | `no vector` | F3 |
| `L4-OPE-INC-trailingS` | `no vector` | F3 |
| `L4-OPE-INC-bareS` | `no vector` | F3 |
| `L4-OPE-INC-path-formstring` | `no vector` | F3 |
| `L4-OPE-XIN-literal` | `no vector` | F3 |
| `L4-OPE-XIN-trailingS` | `no vector` | F3 |
| `L4-OPE-XIN-bareS` | `no vector` | F3 |
| `L4-OPE-XIN-path-formstring` | `no vector` | F3 |
| `L4-PEE-INC-literal` | `no vector` | F3 |
| `L4-PEE-INC-bareS` | `no vector` | F3 |
| `L4-PEE-XIN-literal` | `no vector` | F3 |
| `L4-PEE-XIN-bareS` | `no vector` | F3 |
| `L4-RES-INC-concrete` | `named-vector-not-driven` | F3 |
| `L4-RES-INC-trailingS` | `named-vector-not-driven` | F3 |
| `L4-RES-INC-Sinterior` | `named-vector-not-driven` | F3 |
| `L4-RES-INC-bareS` | `named-vector-not-driven` | F3 |
| `L4-RES-INC-NEVER_MATCH` | `named-vector-not-driven` | F3; F10 (d) |
| `L4-RES-XIN-concrete` | `no vector` | F3 |
| `L4-RES-XIN-trailingS` | `no vector` | F3 |
| `L4-RES-XIN-Sinterior` | `no vector` | F3 |
| `L4-RES-XIN-bareS` | `no vector` | F3 |
| `L4-RES-XIN-NEVER_MATCH` | `no vector` | F3; F10 (d) |

**No cell:** F8. It adds a precondition to L1 and L2, `constraints_declared`, before any dimension arm, as
`grant_readable` is; it changes the answer for a grant whose `constraints` carry a key the target handler does not
declare, and the table has no axis for `constraints`. **A requirement on the scope table**, created by this fold: a
precondition axis (`grant_readable`, `constraints_declared`) that the per-dimension cells cannot show. **No cell:**
F1 (`check_delegation_caveats`), F6 (`is_attenuated`'s temporal and `grant_subset`'s `constraints`/`allowances`
comparisons, unchanged), F9 (dispatch-time grant validation), G9–G12 (admission, the chain step's leaf tests and
walk, validity) and F4 (the install path) act outside the table's four functions or before them and change no input
a scope function reads. F5 and F7 restate, in prose, what `scope_value_matches` and `check_caller_path` already
execute. R12–R27 and G13 move no function.

The `no vector` rows above are requirements on the check set created by this fold, and are not discharged by it.
