# PROPOSAL — post-0.8.4 -H: a capability is a `system/capability/token` at every link, or the type separates nothing

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.10 (2026-12-08; §12), as DRAFT 1 with Amendments 1 and 2.** Was: DRAFT 1 — 2026-12-07. **For build.** Behaviour, security. It folds when two implementations have built it
and the rows of §6 are driven at them. **Amendment 1 — 2026-12-07 (§10): the type test is exact, a type that
`extends` the token type is not one; H-4.** **Amendment 2 — 2026-12-07 (§11): `check_creator_authority` and every reader of a persisted link read the type too; H-5.**
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** an edit to `ENTITY-CORE-PROTOCOL` §5.5 `verify_capability_chain`, and a sentence at §5.2
`check_grant_covers` and §6.3 `check_path_permission`: every entity a chain collects is refused unless its `type` is
`system/capability/token`.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.9`.
**Requirement:** a signature a holder made over an entity of any other type is never read as a capability link.
**Rests on:** §7.3's signature rule (*"A peer's identity key signs only (a) the content hash of an ECF entity it has
decoded and decided to sign … Domain separation between entities is by type, which is inside the hashed bytes"*) ·
§5.5 `collect_authority_chain` and `verify_capability_chain` · §5.2 `verify_request`'s chain step · M3's structural
checks · `ENTITY-NATIVE-TYPE-SYSTEM` §2.4 (open types keep unknown fields) and §15.1.
**State:** no new type, field, status code or wire shape. One `[MUST]` added.
**Model:** `entity-core-formalization`'s `TypedLink` (ProVerif): H1 at every link holds at every position; the
pin, the presented-link-only reading and the is-a reading each fall (§10).
**Term:** none new.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **H1** | **A link that is not a `system/capability/token` is refused at the chain step**, `403 capability_denied`, with M3's structural checks and before any signature | §5.5 `verify_capability_chain` | one test per collected entity | **behaviour, security** |
| **H2** | *"not decodable as a capability"* at `check_grant_covers` and `check_path_permission` includes the type test | §5.2, §6.3 | nothing beyond H1 | correction |

---

## §1 The defect

`verify_capability_chain` reads each collected entity's `data` (`granter`, `grantee`, `parent`, `grants`, the
interval) and verifies a signature over its `content_hash`. `collect_authority_chain` follows `parent` by hash. Neither
reads `type`. `signature_verifies` is one predicate for every signed entity: a `system/signature` whose `target` is the
hash and whose `signer` is the named key.

The signature rule says separation between entities is by type, *"which is inside the hashed bytes"*. That is true of
the hash, and it separates nothing unless a verifier reads the type. The chain verifier is the verifier where it
matters most, and it does not.

**The attack.** V holds a root from peer P and may delegate under it. A composes an entity of an open type
(`ENTITY-NATIVE-TYPE-SYSTEM` §2.4 keeps unknown fields) whose `data` carries `granter: V`, `grantee: A`, `parent: V's
root`, and the grants A wants, and gets V to sign it for some other purpose: a document, a message, an approval. V
signed the content hash of an entity it decoded and decided to sign, exactly as the rule allows. A presents that
entity to P as a capability. Every test passes: the root is P's and recorded, the link is signed by its granter, the
grants are within the root's. **V's signature on a document is V's delegation to A.**

**Measured** at one generated peer: an entity of type `primitive/any` carrying a token's fields, signed by the local
peer and recorded, passed dispatch, and revoked and configured with `200`. Read on disk at three reference kernels:
two decode a token from any entity without reading its type, at the presented capability and at every parent link;
one tests the presented capability's type and reaches parent links through a decoder that tests it only when
attenuation runs. Nothing in the core profile sends such an entity.

---

## §2 From first principles

1. **A signature means what its type says it means.** One key signs many types, so the type is the only thing that
   tells a verifier which statement a signature makes. A verifier that reads fields without the type takes every
   statement the key ever signed as the one it is looking for.
2. **The type is already committed.** It is inside the hashed bytes, so testing it costs one comparison and needs no
   new field, tag or wire change. The signature rule chose type as the separator; H1 is that choice, enforced.
3. **Fail closed, early.** A link that is not a capability is a malformed chain. M3's structural checks and the
   `NEVER_MATCH` test already refuse a malformed link before any signature, with `403 capability_denied`. H1 is a
   structural check of the same kind.
4. **Every link, not only the presented one.** A parent fetched by hash is attacker-chosen exactly as the presented
   capability is. Testing one and not the others leaves the attack one link up.

---

## §3 The alternatives

| | change | verdict |
|---|---|---|
| **a** | the chain step tests every collected entity's `type` | **adopted** |
| b | a domain-tagged signature input for capabilities | **rejected.** A wire and signature change for what the committed type already gives; and every existing signature over a token would be re-cut |
| c | test the presented capability only | **rejected.** §2 item 4: a parent is as attacker-chosen as the leaf |
| d | a type test at `verify_request` only | **rejected.** Stored authority (§6.5) and §1.4's presented-authority arm call `verify_capability_chain` directly |

---

## §4 Proposed text

**H1 — §5.5 `verify_capability_chain`, the M3 loop.** As the loop's first test, before the multi-granter test:

```
    ; A link is a capability only if it says so. The signature rule
    ; separates entities by type, which is inside the hashed bytes; read
    ; without its type, a signature over any entity the granter signed
    ; for another purpose would verify as a delegation.
    if entity.type != "system/capability/token": return DENY   ; 403 capability_denied
```

and after the pseudocode's prose, add:

> **Every entity a chain collects is a `system/capability/token` `[MUST]`.** One that is not is refused at the chain
> step, `403 capability_denied`, with M3's structural checks and before any signature, at every caller of this function:
> a request's chain, stored authority (§6.5), and §1.4's presented-authority arm. The signature rule separates entities
> by type; this is where a capability's type is read.

**H2 — §5.2 `check_grant_covers` and §6.3 `check_path_permission`.** After *"if capability is null or not decodable as
a capability"* in each, the comment:

```
    ; "decodable as a capability" includes its type: system/capability/token (§5.5).
```

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §7.3 (*A peer's identity key signs only …*) | separation is by type | unchanged; H1 is where it is read |
| `ENTITY-NATIVE-TYPE-SYSTEM` §15.1 | hash before type validation | unchanged; H1 reads a type the hash has already bound |
| §4.4, the `authenticate` response's `grant` | declared `type_ref: system/capability/token` | unchanged; §3.8's params typing already covers it |
| §5.2 `verify_request` | calls `verify_capability_chain` at the chain step | unchanged; inherits H1 |
| `revoke`'s `params.token` | a hash, never decoded as a capability | unchanged: a marker names any hash |

**Regions searched** for an earlier ruling: this repository's `specs/` (the core, `ENTITY-NATIVE-TYPE-SYSTEM`,
`ENTITY-CBOR-ENCODING`) for *type*, *domain separation*, *type confusion*, *system/capability/token* at the chain;
`entity-system-architecture`'s `specs/`, `guides/` and design register for the same terms (domain separation appears
only inside `EXTENSION-SIGNALING` and `EXTENSION-ENCRYPTION`, for their own inputs). The pre-split archive and the
paper corpus were not searched.

---

## §6 Conformance — requirements a check set must meet

| row | input | expected | control |
|---|---|---|---|
| **H-1** a presented entity of another type | a root R the harness holds; a child C with a token's fields and grants within R's, of type `primitive/any`, signed by R's grantee; a request under C that R covers | **`403 capability_denied`** | C as a `system/capability/token`, the same fields → served |
| **H-2** a parent link of another type | as H-1, with the `primitive/any` entity as the middle link of a three-link chain, the leaf a `system/capability/token` | **`403 capability_denied`** | every link a `system/capability/token` → served |
| **H-3** stored authority, in process | a handler grant whose persisted chain has a link of another type | the handler is refused at dispatch-time grant validation, `403 permission_denied` | the link a token → dispatched |

H-1 and H-2 are driven on the wire, on any binding.

---

## §7 What moves, per peer

Read on disk 2026-12-07 at the three reference kernels: two test no type on the chain path; one tests the presented
capability and reaches parent links' type only through attenuation.

| | H1 |
|---|---|
| chain verification | one type test per collected entity, before signatures |
| a check set | H-1, H-2, H-3 |

---

## §8 What it touches elsewhere

- **The suite** carries no row for a link's type; H-1 to H-3 are the check set's.
- **Extensions** that verify a chain call `verify_capability_chain` and inherit H1. Searched across
  `entity-system-architecture`'s `specs/` for `verify_capability_chain`, `collect_authority_chain`, `link.data.` and
  `.data.granter`: the link readers found (`EXTENSION-CONTINUATION`, `-COMPUTE`, `-SUBSCRIPTION`) retain a chain already
  verified, to keep its signatures; `EXTENSION-ROLE`'s `.data.grants` reads role definitions, not links.

---

## §9 Review — the seven questions

1. **Rules added and removed.** Added: H1's `[MUST]`. H2 adds none.
2. **Remove-one.** Without H1, any entity a granter signed whose fields read as a token is a link from that granter.
3. **Derivation.** No new mechanism: the committed `type` and M3's refusal.
4. **Defect first.** §1, under the landed text, measured at one peer and read at three kernels.
5. **The ledger.** `[MUST]`s: +1.
6. **Reduction verdict.** §5 names the regions searched.
7. **Band and regime.** Band A, authority invariants: what a verifier accepts as a delegation.

---

## §10 Amendment 1 — 2026-12-07: the type test is exact

**Found modelling DRAFT 1.** H1's pseudocode compares the type string, which is exact. Its prose, *"Every entity a
chain collects is a `system/capability/token`"*, reads naturally as *is-a*. §2.9 lets any type `extends` another, and
Level 2 type conformance (§2.11) answers *is this a token?* by resolving `extends`. A verifier that reads H1 that way
accepts any type extending `system/capability/token`, such as an application type some holder signs as a receipt, and
the hole is open again. Modelled, the is-a reading falls at every link position that exact H1 holds at.

**H1's prose (§4), after *"Every entity a chain collects is a `system/capability/token` `[MUST]`."*** Add:

> That type exactly: a type that `extends` it (§2.9) is not one, and type conformance (§2.11) is not this test.

**H1's pseudocode comment** gains *"Exact: a type that extends system/capability/token is not one (§2.9)."* **H2's
comment** reads *"'decodable as a capability' includes its type, exactly system/capability/token (§5.5)."*

**§1's exposure, confirmed and not widened.** The same model also accepts an entity the verifier's own peer signed for
another purpose, whose fields read as a root that peer issued. At the core that is refused before H1: a root is honored
only while its issuer holds its issuance record (§5.5 *Root trust*, §5.2 step 4b), and the record is written by *"the
operation that signs the root"*, for a root the peer would honor (§5.1 *Issuance records*). Something a peer signs for
another purpose has no record. Children are not recorded, so §1's form, a holder's signature read as a **delegation**,
is where the exposure is. H1 refuses both at the chain step.

### §10.1 The row

| row | input | expected | control |
|---|---|---|---|
| **H-4** a link whose type extends the token type | as H-1, with C of a type the harness declares to `extend` `system/capability/token`, the same fields | **`403 capability_denied`** | C as a `system/capability/token` → served |

H-4 is driven on the wire where the peer accepts the harness's type definition, and in process otherwise.

### §10.2 What moves, per peer, and the ledger

**Nothing beyond H1**: build its test as a string comparison, never through type conformance. `[MUST]`s: none added;
H1's is stated exactly. Seven questions: remove §10 and an is-a reading of H1 reopens §1 at every link. Band A, as §9.
`entity-core-formalization`'s `TypedLink` is the model of this text; `TypedLinkIsABug` is the reading it closes.

---

## §11 Amendment 2 — 2026-12-07: `check_creator_authority` reads the type too, and so does every reader of a persisted link

**Found building DRAFT 1 at a reference kernel.** H1's `[MUST]` names *"every caller of this function"*, which is
`verify_capability_chain`. `check_creator_authority` (§5.5 *Creator-authorization check*) walks the same chain with
`collect_authority_chain` and never calls it. As written it answers *"is the writer a granter somewhere in this chain"*
over a collection that may hold an entity of another type, and counts the writer present at that entity. The same
kernel's readers of a **persisted** chain or token that look at fields directly, without calling the verifier (a
stored subscription's liveness read, compute's scan for its installation token), read no type either.

**What it exposes, stated at its width.** Neither is a hole in what is honored: a chain with a link of another type is
refused by `verify_capability_chain` wherever authority is exercised (H1), so a stored chain the creator check admitted
fails at its first use. But admission then **persists state that can never verify**, against *"rejected requests do not
contribute to local state"*, and two checks over one chain answer two ways. A link of another type is not a link
anywhere, and the rule that says so is H1's.

**From first principles.** H1 is a property of what a chain *is*, not of one function that reads one: the signature
rule separates entities by type (§7.3), so an entity of another type is never a delegation, whichever reader meets it.

**H1's prose (§4), after the sentence §10 adds.** Add:

> The same holds wherever a chain or a link is read as authority without this function: `check_creator_authority` (below)
> and a reader of a persisted chain (§6.5) refuse an entity of another type as a link exactly as this function does.

**§5.5 `check_creator_authority`, after `if is_error(chain): return (false, [], chain.error)`.** Add:

```
  for entity in chain:
    if entity.type != "system/capability/token":   ; H1, exact (§5.5)
      return (false, [], nil)                       ; no chain: nothing to persist
```

A chain with a link of another type is no chain, so the writer is in none: the second outcome, which callers map to
`403`, with nothing collected to persist. It is not the first outcome (`404`): every entity resolved, and what failed
is what one of them is.

### §11.1 The row

| row | input | expected | control |
|---|---|---|---|
| **H-5** the creator check meets a link of another type, in process | a write that embeds a capability C whose `parent` is an entity of another type, signed by the writer and carrying the writer as `granter` (as H-2's parent link), at an operation that runs `check_creator_authority` (`EXTENSION-CONTINUATION` install, `EXTENSION-SUBSCRIPTION` subscribe, or `EXTENSION-COMPUTE`'s install audit) | **refused `403`**, nothing persisted | the parent as a `system/capability/token` → admitted |

H-5 is **not applicable** at a peer that hosts none of the three operations. A reader of a persisted chain by field is
covered by H-3 where it is the dispatch-time reader, and is otherwise an implementation's own site to align, with no
row of its own.

### §11.2 What moves, per peer, and the ledger

`check_creator_authority` gains the test at every peer that hosts it; a reader of a persisted link by field tests the
type exactly. `[MUST]`s: none added; H1's names its readers. Seven questions: remove §11 and the creator check admits,
and a peer persists, a chain every verifier refuses. Band A, as §9.

---

## §12 Folded — 2026-12-08

**H1 and H2 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.10**, as DRAFT 1 with Amendments 1 and 2, in one revision with
`PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY` and
`PROPOSAL-POST-0.8.4-G-A-GRANT-SCOPED-AWAY-FROM-THIS-PEER-AUTHORIZES-NONE-OF-ITS-PATHS`.

**The fold condition, as met:**

- **Three ground-up kernels built H1, exactly, and Amendment 2.** H-1 and H-2 pass on the wire at all three, in every
  pass that carries them (go `ROUTING-2026-12-07-i-entity-system-architecture-THE-PASS-CLOSES-F-AMENDMENT-3-G-AMENDMENT-1-AND-H-HOLD-AT-THREE-KERNELS-EXIT-0-H-1-AND-H-2-PASS-EVERYWHERE-AND-THREE-READINGS-SPLIT-FOR-THE-FOLD`).
  H-3 to H-5 run in process at all three; at one kernel H-5's input was answered `200` and persisted before this
  pass, and is refused now (go `ROUTING-2026-12-08-a-entity-system-architecture-THE-PASS-CLOSES-F-AM-5-G-AM-3-H-AM-2-AND-THE-COMPUTE-PROPOSAL-HOLD-AT-THREE-KERNELS-EXIT-0-Q-1-PASSES-EVERYWHERE-AND-F17S-SHAPE-IS-AT-SIX-MORE-SITES` §2).
- **Generated implementations:** five peers from one generator pass H-1 and H-2 on the wire and H-4 in process. One
  lineage.
- **The model:** `entity-core-formalization`'s `TypedLink` holds H1 at every link position; `TypedLinkIsABug` is the
  reading Amendment 1 closed.
- **No independent check set has driven these rows.**

**What each item changed:**

| item | sites |
|---|---|
| H1 | §5.5 `verify_capability_chain`, the first test of the M3 loop; the prose after the function: *Every entity a chain collects is a `system/capability/token`* `[MUST]`, exact (Am. 1), and its readers (Am. 2) |
| H2 | §5.2 `check_grant_covers` and §6.3 `check_path_permission`, the comment after the null test |
| Am. 2 | §5.5 `check_creator_authority`: a link of another type is no chain, the second outcome, nothing persisted |

**Wording at the fold.** The prose's sentences are ordered rule, exactness, where it is refused, its other readers,
and why, so that *"exactly as this function does"* follows the sentence that says what the function does.

**The premise, attacked after the build.** The generated-peer seat asked whether this proposal should exist, against
signatures separated by purpose at the signature layer (a capability-only domain in the signed input). §3 (b) is that
alternative. It closes the class once for every signed statement and retires H1's reader obligation, at the cost of
re-cutting every signature on the wire; it is the stronger design if the signature layer is ever revised, and it is
not this fold. H1 enforces the separator §7.3 already chose, with no wire change, and its readers are enumerable today.

## Cell disclosure

**Read from:** `entity-core-keystone` `8d0d0631` `2026-12-08` — `tools/scope-cell-table.py` (last changed `b4ef8f68`).

**No cell:** H1 is a structural test at the chain step, before any scope relation runs. No scope relation reads a
link's `type`.
