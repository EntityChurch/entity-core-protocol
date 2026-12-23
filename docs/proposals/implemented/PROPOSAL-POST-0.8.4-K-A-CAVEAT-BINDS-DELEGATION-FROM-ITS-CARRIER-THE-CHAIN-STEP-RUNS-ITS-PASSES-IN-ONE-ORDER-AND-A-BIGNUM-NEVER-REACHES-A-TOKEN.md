# PROPOSAL — post-0.8.4 -K: a caveat binds delegation from its carrier, the chain step runs its passes in one order, and a bignum never reaches a token

**Status:** FOLDED at `ENTITY-CORE-PROTOCOL` 0.8.4.13 — 2026-12-09 (§10). DRAFT 1 — 2026-12-08. **For build.** K1 moves an obligation (every measured peer refuses more than the text
asks). K2 and K3 are corrections: the text already decides, and two sentences said less than it does. It folds when
two implementations have built K1 and §6's rows agree at them.
**Amendment 1 — 2026-12-09** (§9): §7's K2 line was true of no implementation measured; K2 moved all three
kernels, and two rows join §6.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one sentence of §5.7; the chain-step clause of §5.2's order; one sentence of §5.6's *Ingest* paragraph.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.12`.
**Requirement:** one input gets one answer at every peer, and the answer is the one the governing statement gives.
- an unknown caveat on a link refuses what a caveat can restrict, which is delegation from that link;
- a chain with two faults in two passes is refused by the earlier pass;
- the ingest rule names only inputs that can reach it.
**Rests on:**
- §2.10 (*A restriction is fail-closed*).
- §5.7: the caveats' definition, *"constrain how a capability may be further delegated"*; `check_delegation_caveats`,
  which reads the parent's caveats; *"A child MAY set its own delegation caveats (which constrain its delegates)"*.
- §5.5 `verify_capability_chain`, its passes.
- §5.2 *The order* (*"MUST emit the first failing step's code"*).
- §5.6 *Ingest*.
- `ENTITY-CBOR-ENCODING.md` §6 (*"conformant implementations MUST reject any received frame containing CBOR tags on
  data fields with `400 non_canonical_ecf`"*).
- §4.11 (the receive boundary precedes admission).
**Model:** P-6. No row's mechanism changes. K1 changes which link a caveat it cannot read refuses, and never admits
authority a link's grants do not give.
**State:** no new type, field, code or operation. `[MUST]`s: ±0.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **K1** | **An unknown, unreadable or mistyped caveat denies every link delegated from the link carrying it, and never the carrier itself.** §5.7's opening sentence is made to say what its pseudocode and its own closing paragraph say | §5.7 | a peer that refuses a presented link for its own unknown caveat admits it. The reference oracle's check of this case passed at every implementation it measured on 2026-12-07, so each refused it then | moves an obligation |
| **K2** | **The chain step's link tests run in §5.5's passes.** First the structural pass over every link (type, M3, `NEVER_MATCH`: `403 capability_denied`). Then the address-format pass over every link (`400 unsupported_content_hash_format`). Then the root's trust. Then link by link from the leaf (signature, grantee, validity, delegation). §5.2's clause named only the last | §5.2 *The order* | a peer that ran a leaf's format test before a root's structural test, on an input with both faults | correction |
| **K3** | **A bignum is a CBOR tag, refused at the frame**, `400 non_canonical_ecf`, before a token is read. On the wire, §5.6's *Ingest* rule is reached by a negative integer, or by a value of another type | §5.6 | nothing: the encoding rule already decides | correction |

---

## §1 The defects

**K1.** §5.7 opens: *"an unknown key in it denies the link, **403 `capability_denied`**"*. *The link* can be read two
ways: the link carrying the caveats, or the link the caveat is checked against. The rest of §5.7 reads the second way:

- `check_delegation_caveats(parent, child, depth)` reads `parent.data.delegation_caveats`. The §5.5 walk calls it once
  per delegation step, never for a link's own caveats.
- *"Delegation caveats constrain how a capability may be further delegated. They are distinct from resource-level
  constraints."*
- *"each parent's caveats are checked against its direct child at every step. A child MAY set its own delegation
  caveats (which constrain its delegates)."*

The reference oracle's `restriction_unknown_caveat_denied` drives a leaf carrying an unknown caveat, with nothing
delegated beneath it, and expects a refusal. That is the first reading. The implementations it measures pass it, so
they refuse a link for its own caveat, which no step of §5.5 does. One input, two answers by the text, and the
implementations and the oracle that measures them on the reading the algorithm does not compute.

**K2.** §5.2's clause for the chain step ends: *"then every other link test, link by link from the leaf, each link's
tests in §5.5's order (signature, grantee, validity, delegation): the first failing test decides."* §5.5's
`verify_capability_chain` runs three passes over **every** link before the per-link loop:
1. the structural pass: the entity is a `system/capability/token`, M3, and a path-scope pattern that canonicalizes to
   `NEVER_MATCH` → `403 capability_denied`;
2. the address-format pass: every single-sig granter, every listed signer, every grantee →
   `400 unsupported_content_hash_format`;
3. the root's trust.

A chain whose leaf has a granter under a format the peer does not run, and whose root is a multi-granter that breaks
M3, gets `403` from §5.5 and, read link by link, `400` from §5.2's clause. That is the input of conformance finding
CSF-111.

**K3.** §5.6's *Ingest* paragraph lists *"a bignum, a negative integer, or any value outside the range"* as
unrepresentable, refused *"as the `capability_denied` disposition of §5.2"*. A bignum is CBOR tag 2 or 3, and
`ENTITY-CBOR-ENCODING.md` §6 refuses any received frame carrying a tag on a data field, `400 non_canonical_ecf`. The
receive boundary runs before admission (§4.11), so no bignum reaches a token on the wire. A check set that expects
`403` for a bignum is reading an example the wire cannot deliver.

---

## §2 From first principles

1. **A restriction fails closed over what it restricts.** §2.10 makes a restriction-bearing container fail closed
   when not understood, because *"a verifier cannot tell whether an unknown key narrows"*. What a delegation caveat can
   narrow is fixed by its container: delegation from the link that carries it (§5.7's definition). So a caveat the
   verifier cannot read refuses every delegation from its carrier. Using the carrier directly is not something any
   delegation caveat restricts, so refusing that use is not failing closed. It refuses an access outside the
   restriction's reach.
2. **It is also what lets a caveat be introduced.** Under K1, a minter can add a caveat that older verifiers do not
   know. The grantee still uses the link at those verifiers, and any delegation from it is refused there, which is safe.
   Under the other reading the link is unusable at every verifier that has not learnt the caveat. A restriction on
   delegation then breaks use, so no new caveat can be deployed until every verifier knows it.
3. **Nothing is admitted that the link's grants do not give.** K1 admits a link that already passes every other test,
   for exactly its grants. A caveat never widens (§5.7), so reading it or not cannot grant more.
4. **One order, stated once, in full.** §5.2's rule is *"MUST emit the first failing step's code"*. A step list that
   omits two passes leaves the first failing step undecided for inputs that fault in both. The pseudocode is the
   complete statement; the clause names its passes.
5. **An example must be reachable.** An example a rule cannot be reached by teaches a check set to expect an answer
   the wire never gives (the receive boundary answers first).

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| **K1-a** | the caveat binds delegation from its carrier (the algorithm) | **adopted** |
| K1-b | the caveat also denies its carrier (the oracle, the measured peers) | rejected (§2 items 1–2): it refuses an access no delegation caveat restricts, and it makes every new caveat break use at older verifiers. The pseudocode would have to read a link's own caveats, which §5.7's definition gives no reason to |
| **K2-a** | §5.5's passes decide | **adopted**: the algorithm is the complete statement, and the measured oracle and peers run it |
| K2-b | link by link from the leaf, every test of a link before the next link | rejected: it changes the algorithm, and the structural pass precedes every signature for a reason §5.5 states (M3's *Precedence*) |
| **K3-a** | name the reachable inputs | **adopted** |
| K3-b | strike *"a bignum"* | rejected: a token can reach a verifier off the wire, for example from a handler's stored authority, where no frame was read. The rule stands there |

---

## §4 Proposed text

**K1 — §5.7**, *"**`delegation_caveats` is restriction-bearing `[MUST]` (§2.10):** an unknown key in it denies the
link, **403 `capability_denied`**; a verifier cannot tell whether an unknown key narrows."* becomes:

> **`delegation_caveats` is restriction-bearing `[MUST]` (§2.10):** an unknown key in a link's caveats denies every
> link delegated from it, **403 `capability_denied`**. A verifier cannot tell whether an unknown key narrows
> delegation, and delegation is all a caveat restricts. The carrier itself is not denied for its own caveats. They
> are read when a link is delegated from it (`check_delegation_caveats`).

The sentence after it, *"So does a `delegation_caveats` that is present, not null and not a map …"*, is unchanged and
now reads against the corrected sentence.

**K2 — §5.2 *The order***, the clause *"then every other link test, link by link from the leaf, each link's tests in
§5.5's order (signature, grantee, validity, delegation): the first failing test decides."* becomes:

> then every other link test, in §5.5's passes:
> 1. over every link, the structural tests: the type, M3, and a path-scope pattern that canonicalizes to
>    `NEVER_MATCH` (`403 capability_denied`);
> 2. over every link, the format of every address it carries (`400 unsupported_content_hash_format`);
> 3. the root's trust;
> 4. link by link from the leaf, each link's signature, grantee, validity and delegation.
>
> The first failing test decides.

**K3 — §5.6 *Ingest***, after *"— a bignum, a negative integer, or any value outside the range — is **malformed**"*,
add:

> On the wire a bignum never reaches a token: it is a CBOR tag, and the frame carrying it is refused at the receive
> boundary, `400 non_canonical_ecf` (`ENTITY-CBOR-ENCODING.md` §6, §4.11). There this rule is reached by a negative
> integer or a value of another type. Off the wire (a token read from stored authority) it is reached by any of them.

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §5.7 `check_delegation_caveats` | reads the parent's caveats against the child | unchanged; K1 is its prose |
| §5.7, the non-map and mistyped caveats | deny *"as an unknown key does"* | unchanged; they follow K1 |
| §5.5 M3 *Precedence* | M3 before any signature | unchanged; K2 names it in §5.2 |
| §5.2, the grantee tests and the collection | run before *"every other link test"* | unchanged |
| `ENTITY-CBOR-ENCODING.md` §6 | tags refused, `400 non_canonical_ecf` | unchanged |

---

## §6 Conformance — requirements a check set must meet

| row | input | expected | control |
|---|---|---|---|
| **CAV-CARRIER-1** | a presented leaf whose own `delegation_caveats` holds an unknown key, nothing delegated beneath it, grants covering the request | **admitted** | the same leaf with a child delegated beneath it and presented → `403 capability_denied` |
| **CAV-CARRIER-2** | as CAV-CARRIER-1, the caveats a non-map, then `no_delegation: 1` | admitted | each, with a child → `403 capability_denied` |
| **CHAIN-PASS-1** | a chain whose leaf's single-sig granter is under a format the peer does not run, and whose root is a multi-granter with `threshold: 1` | `403 capability_denied` (the structural pass) | the root made valid → `400 unsupported_content_hash_format` |
| **INGEST-1** | a token whose `expires_at` is CBOR tag 2 | `400 non_canonical_ecf`, at the frame | `expires_at: -1` → `403 capability_denied` |

**Satisfaction mode:** on the wire, at the request path.

---

## §7 What moves, per peer

- **K1, every implementation measured, and the reference oracle.** A presented link is no longer refused for its own
  caveats. The oracle's `restriction_unknown_caveat_denied` restates its input as CAV-CARRIER-1's control: the
  carrier, with a child beneath it.
- **K2.** Nothing at an implementation that runs §5.5's pseudocode. A check set adds CHAIN-PASS-1.
- **K3.** Nothing at an implementation. A check set expects `400 non_canonical_ecf` for a tagged temporal field.

---

## §8 Review — the seven questions

1. **Rules added and removed.** None added. K1 corrects which link one rule denies; K2 completes one enumeration; K3
   adds a reachability note.
2. **Remove-one.**
   - Without K1, a caveat that is new to one verifier makes its carrier unusable there.
   - Without K2, one input has two codes.
   - Without K3, a check set expects an answer the wire does not give.
3. **Derivation.** §2.10 applied to the container's stated reach; §5.2's own first-failing-step rule.
4. **Defect first.** §1: three statements of §5.7 disagree with its opening sentence; §5.2's clause omits two of
   §5.5's passes.
5. **The ledger.** `[MUST]`: ±0. Normative sentences: one rewritten, one clause rewritten, one note.
6. **Reduction verdict.** Already covered by §5.7's algorithm and §5.5's passes; this aligns the prose with them.
7. **Band and regime.** Band A: what a verifier refuses, and with which code.

---

## §9 Amendment 1 — 2026-12-09: K2 moved every kernel measured

Built at three kernels before this amendment (go oracle `a72593ae`, rust `989f8b93`, py `37c7d0d`), each with §6's rows
passing at both hash formats. Their build reports corrected one sentence of this proposal and asked two questions. No
proposed text of §4 changes.

### §9.1 §7's K2 line is withdrawn

§7 said of K2: *"Nothing at an implementation that runs §5.5's pseudocode."* That was true of none of the three
implementations measured, because none of them ran it:

| shape | go | rust | py |
|---|---|---|---|
| M3 and `NEVER_MATCH` inside the per-link loop, after the format pass | yes | yes; a link that failed decode skipped the `NEVER_MATCH` loop, and a multi-granter with an unrun signer was read as single-sig | — |
| the root's trust as the root's own step, after every other link's tests | yes | yes | yes |
| a grantee-resolution pass over every link before any granter lookup | — | yes | yes, ahead of M3 |

CHAIN-PASS-1 answered `400` at all three before the fix, and rust's and py's grantee passes answered `401` where §5.5 gives `403`. **§7's K2 bullet becomes:** *"K2. Every implementation
measured moved: each ran a structural test after the format pass, the root's trust at the root's own step, or a
grantee pass ahead of the structural pass. A check set adds CHAIN-PASS-1 and CHAIN-PASS-2."* **A kernel's report
that it has built this proposal covers K2's rows as well as K1's.** "Runs the pseudocode" is a claim to be measured,
never assumed.

### §9.2 Two more rows

| row | input | expected | control |
|---|---|---|---|
| **CHAIN-PASS-2** | a chain under a root whose single-sig granter is not this peer, a non-leaf link's `grantee` absent from `included` | `403 capability_denied`. A `401 unresolvable_grantee` says grantees were resolved ahead of the passes | every address present and the root this peer's → admitted |
| **CHAIN-PASS-3** | a chain one link of which carries a malformed `granter` (does not decode) and another a `grantee` under a format the peer does not run | `400 unsupported_content_hash_format` (pass 2) | the unrun-format grantee made one the peer runs → `403 capability_denied` |

CHAIN-PASS-2's two orders both answer `403` once the passes run as §5.5 has them: a non-leaf link's `grantee` is its
child's `granter`, and the child's signature step looks it up first. It catches the third shape in §9.1's table, which
answered `401`. CHAIN-PASS-3 states a reading the text already decides: pass 2 tests `unsupported_format(h)`, which is false for a
hash that does not decode (§5.2's helper), so a malformed address is refused at the step that looks it up. py reads it so.

### §9.3 Where `minted_under` and the format-code freeze sit (py `SA-PY-153`)

- **`minted_under`** is placed. §5.2's chain step reads *"Then the `minted_under` test, over that collection; then
  every other link test"*, and §5.2's pseudocode runs it between collection and `verify_capability_chain`. K2 replaces
  only the clause after it. Unchanged.
- **The cap-chain format-code freeze** (§5.5's opening paragraph) names no step in §5.2's order and no code. It is
  not part of this proposal. It is filed as its own item: one input, a chain whose links' own `content_hash`es are
  under two formats, has no single first failing step today.

---

## §10 Folded — 2026-12-09

**K1, K2 and K3 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.13**, as §4 proposes. Amendment 1 changes no proposed text.

| item | site |
|---|---|
| K1 | §5.7, the `delegation_caveats` sentence |
| K2 | §5.2 *The order*, the chain step's last clause, now a list of §5.5's four passes |
| K3 | §5.6 *Ingest*, after *"is **malformed**"* |

**The fold condition, as met: built at three kernels**, each an ancestor of its `dev`: go (oracle `a72593ae`), rust
`989f8b93`, py `37c7d0d`. CAV-CARRIER-1, CAV-CARRIER-2, CHAIN-PASS-1 and INGEST-1 pass at each, at SHA-256 and
SHA-384, on the reference oracle at `a72593ae` (`security.restriction_caveat_carrier_admitted`,
`security.chain_structural_pass_precedes_format_pass`, `capability.ingest_rejects_unrepresentable_expiry`). Every
kernel moved for K1 and for K2 (§9.1).

**What the fold carries that no row drives on the wire:** CHAIN-PASS-2 and CHAIN-PASS-3 (§9.2). Rust drives both shapes
in process; go and py drive CHAIN-PASS-2's shape in process. Authored; not yet exercised on the wire.

**Generated implementations:** none has built K1 or K2. They refuse a carrier for its own caveats, as every measured
implementation did, and the oracle's carrier row is red there until they build it.

## Cell disclosure

**Read from:** `entity-core-keystone` `a4bae8cd` `2026-12-09` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's 138 cells are relations of `check_permission` (42), `check_path_permission` (32) and
`scope_subset` (64). K1 and K2 move refusals inside §5.5's chain walker and §5.7's caveat check. K2's `NEVER_MATCH` test
is the walker's structural pass over a link's patterns, not `check_permission`'s cell over a request. K3 is a
reachability note. None calls the three, and no code a cell names moves.

