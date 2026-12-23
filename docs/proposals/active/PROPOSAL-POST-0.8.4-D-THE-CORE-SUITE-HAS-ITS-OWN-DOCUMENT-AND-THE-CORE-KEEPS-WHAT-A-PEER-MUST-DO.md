# PROPOSAL — post-0.8.4 -D: the core's suite has its own document, and the core keeps what a peer must do

**Status:** ⚠ **PARTIALLY FOLDED** — DRAFT 1 at `0.8.4.5` (suite 1.0), Amendment 1 at `0.8.4.8` (1.1), Amendment 2 at `0.8.4.9` (1.2); §5's two questions and Amendment 3 are open. DRAFT 1 — 2026-12-06. **A move: no obligation changes, and nothing is tested differently.** **Amendment 1 — 2026-12-06** (§6): §9.1's rows become index entries; their drive notes move to the suite. **Amendment 2 — 2026-12-06** (§7): §9.1 is one paragraph; the list goes. **Amendment 3 — 2026-12-08** (§8): the test handlers' contracts are requirements on a peer's test surface, and move into the suite, where they have a version. **Amendment 4 — 2026-12-09** (§9) — ⛔ **WITHDRAWN 2026-12-09 by `PROPOSAL-POST-0.8.4-O-WHEN-A-HOST-DIALS-IS-THE-HOST-S-AND-OPEN-CONNECTION-ONLY-LEAVES-THE-CORE`: the mark it measured leaves the core, so nothing here is built or folded.** Was, for build: `dispatch-outbound` carries the `open_connection_only` mark, reaches a peer other than the caller at an address its params carry, and reaches `maintain-peer` at a peer that installs `EXTENSION-NETWORK`, so the mark is measurable at a core-only peer. Amendments 3 and 4 fold together. **Amendment 5 — 2026-12-10** (§10): the not-applicable class is stated generally, and its condition is established by an answer the peer gives, never by an effect that fails to appear within a time (B-510); a third test handler, `record`, returns the `bounds` it received as received. For build; it changes the test surface.
**Proposes:** a new document beside the core specification, `ENTITY-CORE-CONFORMANCE-SUITE`, holding how a conformance
oracle judges a peer against `ENTITY-CORE-PROTOCOL` §9: the categories it runs under each profile, how it scores them,
how it learns a peer's claimed profile, and the core vector set. The core keeps what a peer must do.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Model:** none needed. The move is checked line by line (§3).
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.4` → `0.8.4.5`; `ENTITY-CORE-CONFORMANCE-SUITE` 1.0 (new).
**Requirement:** a reader of the core finds every rule a peer must follow there, and a reader of the suite finds how a
run judges it, with one home for each.
**Depends:** `PROPOSAL-POST-0.8.4-B-THE-CORE-TEXT-STATES-EACH-RULE-ONCE-AND-ITS-HISTORY-LIVES-BESIDE-IT`, which asked
where the suite mechanics go (its §6 Q1) and left the split to its own proposal (its §5).
**Counterparty:** n/a — it moves conformance text and the test-handler contracts into the suite's own document; no peer obligation changes.
**Contract:** every principle holds; DC-13 is helped (conformance text leaves the core).

## §0 Why

An independent reading of §9 found about 28% of it to be suite mechanics: categories, scoring, harness setup and vector
arms. Its subject is the oracle, not the peer, and it changes on the suite's schedule. The core's other sections are
written to a peer, and §9 mixed the two, so a reader could not tell an obligation from a scoring rule without reading
both.

## §1 Where the suite goes

**A document beside the core specification, in this repository**, not `GUIDE-CONFORMANCE`.
The suite changes together with the core text it drives, and a document in another repository moves on another
schedule and drifts from it. It is the suite's home while the wider conformance process is settled, and its scope
may change with that.

It has its own `Version:` header and its own entries in this repository's changelog, and is published beside the
core. It is the core's suite. A check set written against an extension stays that extension's, and the tester's
how-to stays in `GUIDE-CONFORMANCE`.

## §2 The cut

**A block moves when its subject is the suite** — the oracle, a category, a score, the profile claim's signal, a
vector set. **A statement whose subject is a peer stays.** Each moved block is moved verbatim, and its old place keeps
a one-line pointer. §9.5a keeps its heading, so its address still answers.

| from the core | to the suite |
|---|---|
| §9.0 *Oracle-side contract* | §2 |
| §9.0 *Profile-claim signaling* | §3 |
| §9.0 *Non-functional floor*, all but its first sentence (which states the floor and stays) | §4 |
| §9.5 *Oracle scoring* | §5 |
| §6.13 *Conformance gate* | §6 |
| §9.5a, the vector table and its two paragraphs | §7 |

§9 opens by naming the suite document, and says the core governs on any disagreement.

**Not moved in this step: §9.1's drive notes** (*"a check set drives …"*). They sit inside the floor rows, sentence by
sentence with the rule each row restates, and §9.1's units have not yet been re-read against their homes. Some carry
peer behaviour in the drive's expected outcome. Each is moved only after every assertion in it is checked against its
home, row by row, so that nothing a peer must do leaves the core with it. No obligation moves either way.

## §3 How the move is checked

- **Every line removed from the core appears verbatim in the suite document.** One line is split: its first sentence
  stays in §9.0 and the rest moves.
- The core's gates on both corpora (`check`, `pointers`, `provenance`).
- No heading is removed or renumbered.

## §4 The four rules only §9 was said to state

The independent reading named four rules stated only in §9. At `0.8.4.4`:

- **`ecs` publication and no downgrade:** §4.0a states both at `[MUST · reach]` (*The floor is per peer*): a peer that
  publishes any address publishes one whose binding is `ecs`, and a dialer never redials over a binding that is not
  secure. Nothing to move.
- **Hook presence:** §6.13 states it. Only its *Conformance gate* paragraph, which is suite mechanics, moves.
- **`CORE-TREE-DELETE-1`** is the only statement that a deletion marker is bound in the live tree, which
  `ENTITY-NATIVE-TYPE-SYSTEM` §4.9 forbids. It moves with the vector set unchanged. Resolving it changes the tree
  layer's delete semantics, which is its own proposal (`-B` §5).

## §5 Open

1. §9.1's drive notes: the row format that leaves the rule in the core and its drive in the suite (§2).
2. Whether §9.0's profile definitions, which say what a peer publishes under each claim, are better stated in the core
   body beside §6.9's bootstrap handlers.

## §6 Amendment 1 — §9.1's rows are index entries, and their drive notes are the suite's

**§9.1 restated the rules it listed.** 56 of its 95 rows said so of themselves (*"§X is the normative home and this
row is a restatement"*), and the rest carried shorter restatements. A restatement is a second statement of a rule,
which the core's cleanup removes everywhere else. A list of the core's requirements is better produced from the text
than kept beside it by hand.

**The row format (answers §5 Q1):** a row names a requirement and the section that states it, and states no rule. §9.1
opens by saying so. Where a row carried what a check set drives, that text moves verbatim to the suite's §8, under
the row's name. Where a row cited the wrong section, the entry cites the right one (the type index: §2.1 and §6.9,
not §7.5's lookup example).

**What stays as it was:** the rows that were already index entries, and the italic note that install authorization at
`system/*` is deployment policy, which no other section states.

**How it is checked:**

- An independent reading at `0.8.4` classed every §9.1 restatement against its home: 17 faithful, 14 narrower (the
  home says more), 7 citing the wrong section, 3 broader or contradicting (the home governs, and the contradiction
  was corrected at `0.8.4.3`). Removing a restatement whose home says the same or more removes no rule.
- Every error code and named function in the removed text still appears in the core outside §9, with the same status.
  The five that do not are suite matter, and they are in the suite's §8: a check identifier, four non-conformant
  spellings of `501 unsupported_operation`, and an extension's own code that is not one of them.
- The rows whose drive notes describe outcomes were read against their homes: a resend (§4.2a, with §3.3's discard
  rule), the request order (§5.2's order), the 501 row (§3.3).
- Two sentences elsewhere that said §9.1 restates a rule now name the section that states it.

**No obligation moves and nothing is tested differently.** `ENTITY-CORE-PROTOCOL` `0.8.4.8`;
`ENTITY-CORE-CONFORMANCE-SUITE` 1.1.

## §7 Amendment 2 — §9.1 states what the floor is, and lists nothing

**An index of the requirements is still a copy of the text, and it has to be kept in step with it.** The list Amendment
1 left can be produced from the text whenever it is wanted, since every requirement is marked where it is stated. So
§9.1 says what the floor is, in one paragraph: every requirement stated at MUST or MUST NOT, under both profiles, in
this document and in the three core documents it requires. It names the suite for how each is driven, and keeps its
heading, so every citation of §9.1 still resolves.

- **The one row that was not a pointer** said that a peer refusing `system/*` registrations applies deployment policy
  and stays conformant. It moves to its home, §6.2's paragraph on installation at a `system/*` path.
- **§9.2 and §9.3:** their three restating rows become pointers. The `resource_bounds` gate's scoring note moves to
  the suite's §8. The other rows of §9.2–§9.4 are the only statement of their SHOULD, MAY or implementation-defined
  item, so they stay.
- **One citation** of a §9.1 row (§1.11's `non_canonical_ecf` refusal) now names §4.11.

No obligation moves. `ENTITY-CORE-PROTOCOL` `0.8.4.9`; `ENTITY-CORE-CONFORMANCE-SUITE` 1.2.

## §8 Amendment 3 — the test handlers' contracts move into the suite

**The defect.** The suite's §1 sends a reader to `GUIDE-CONFORMANCE` for *"how a tester drives a peer"*, and its §8
cites that guide's §7a (`dispatch-outbound`) as a satisfaction mode. `GUIDE-CONFORMANCE` §7a.1–§7a.1b are not
mechanics, though. They are the contracts a peer's `system/validate/*` test handlers must meet for a drive to mean
anything: params, results, how a refused reentry sub-dispatch surfaces, the per-call deadline. They carry `[MUST]`s, and
a check set's expected values depend on them. **The guide has no version**, so a check set cannot pin what its
expectations rest on, and a change to it reaches no one.

**The rule this applies.** Anything a check set's expected value depends on is stated in a document with a version: the
core, or this suite. A guide teaches. It does not hold an obligation that a tested peer must meet.

**The move, by subject:**

| `GUIDE-CONFORMANCE` | goes to | why |
|---|---|---|
| §7a.1 the two test handlers' contracts (`echo`, `dispatch-outbound`): params, results, behaviour | the suite, a new §9 *The test handlers* | a peer implements it, and a check set's expectation reads it |
| §7a.1a how a refused reentry sub-dispatch surfaces `[MUST]` | the suite §9 | as above |
| §7a.1b the per-call deadline `[MUST]` | the suite §9 | as above |
| §7a.2–§7a.6 load mechanism, reentry surface, what stays a wire test, attestation tiers, ownership, coverage model | stay in the guide | process, authorship and history: who builds what, not what a peer answers |

The guide keeps one line per moved subsection pointing at the suite's §9. Like Amendments 1 and 2, the move changes no
obligation. Its check is the same: every `[MUST]` that leaves the guide is found verbatim in the suite's §9.

**Until it folds**, a check set that depends on §7a pins `GUIDE-CONFORMANCE` by the sha256 of the file it read, beside
its core pin. A content digest names exactly the text read, whether or not the document has a version.

`ENTITY-CORE-CONFORMANCE-SUITE` 1.4 → 1.5 at the fold (written as 1.3 → 1.4 before `-J` and `-K` moved the suite to 1.4). `entity-system-architecture` edits the guide in the same fold
and routes it, since a guide change is a delivery to every seat that reads it.

## §9 Amendment 4 — 2026-12-09: `dispatch-outbound` carries the mark, reaches a third peer, and reaches `maintain-peer`

> ⛔ **WITHDRAWN 2026-12-09** by `-O`, which removes `open_connection_only` from the core: when a host dials is the
> host's. `dispatch-outbound` keeps its form before this amendment; rows `DO-MARK-1` and `DO-THIRD-1`…`3`
> are retired. The text below is kept as the record.

**Status:** for build. **It changes what a peer's test surface accepts**, so unlike Amendments 1–3 it is not a move.
It folds with Amendment 3 (the contract's new home), when two implementations that share no harness code have built it
and the rows in §9.5 agree at them.

**Origin:** an independent implementer's report that `-I`'s rows cannot be driven at a core-only peer through the written contract (F361), and two reference implementations' build reports: NET-OPEN-ONLY-7 has no wire row, and the row must send `address`, because one implementation wrote it as a transport profile before it consulted the mark.

### §9.1 The defect

`ENTITY-CORE-PROTOCOL` §6.8's mark (`open_connection_only`, folded by `-I` at `0.8.4.12`) is local: no conformance
client can set it on a request it sends, and `-I` §6 drives its rows *"at the marking peer A by a local entry point the
harness controls"*. **No authored contract names that entry point.** The reference oracle drives the rows through
`system/validate/dispatch-outbound` with two inputs no contract states:

1. `open_connection_only: true` in the handler's params;
2. a `target` at a third peer B, reached because the harness wrote B's transport profile into the peer's tree at
   `system/peer/transport/{peer_id_hex}/…`. That profile is `EXTENSION-NETWORK`'s (§6.5.1a), so a core-only peer has no
   reason to read it.

`GUIDE-CONFORMANCE` §7a.1 says the handler originates *"back to the caller over the same inbound connection"*. A
core-only peer that builds §6.8 exactly and conforms to that contract fails every `-I` row at its control. And at a
peer that installs `EXTENSION-NETWORK`, NET-OPEN-ONLY-7 (*a marked `maintain-peer`*) has no wire row: the handler's
declared operation set holds only `echo`.

### §9.2 From first principles

- **The rule is the core's, so its check must be satisfiable with the core's inputs.** A row for a core rule may not
  require a peer to read an extension's types. The dial address therefore travels in the handler's params, in the
  fields core §3.13's `system/transport` already names, not in a NETWORK profile.
- **The address is an input to one invocation, not state.** A handler that stored it (as a transport profile, a peer
  record or anything else) before consulting the mark makes a write the refusal row cannot see, which is py's finding.
  The contract forbids the write, and the row looks for one.
- **The mark is one boolean in one direction.** §6.8: a handler adds the mark to a sub-request; no handler removes it.
  An inbound EXECUTE starts a context without it, so `false` and absent are the same input. Anything else is malformed.
- **Widening the declared operation set keeps the narrow-grant discriminator.** §7a.1's ⛔ block needs an operation
  *outside* the set; adding `maintain-peer` on `system/network`, only where that handler is installed, leaves every
  other operation outside it.

### §9.3 The contract text (into the suite's §9 *The test handlers*, with Amendment 3's move)

**`system/validate/dispatch-outbound`, params**, after `deadline_ms?: uint`, add:

> `open_connection_only?: bool, dial_address?: { protocol: text, address: text, channel?: text }`

**Behaviour**, replacing *"originate exactly one outbound EXECUTE via the §6.11 reentry sender → `operation` on
`target`, back to the caller over the same inbound connection → await the response"*:

> Originate exactly one sub-dispatch of `operation` on `target`, with `value` as its params data, and await its
> response. **Where `target` names:**
>
> - **the caller:** the §6.11 reentry sender, over the same inbound connection (§7a.2a), as before;
> - **another peer:** an outbound EXECUTE (§6.13(b)), carried by a session already established with that peer, in either
>   direction. With none, an unmarked dispatch begins one at `dial_address`: `protocol` and `channel` mean what
>   `ENTITY-CORE-PROTOCOL` §3.13's `system/transport` fields of those names mean, and `address` is one entry of its
>   `addresses`. With none and no `dial_address`, how the peer locates the target is its own;
> - **this peer:** a local sub-dispatch (§6.8).
>
> **`open_connection_only: true`:** the handler adds §6.8's mark to the sub-dispatch it originates `[MUST]`. `false`
> and absent are the same input: the dispatch is unmarked. A value that is not a boolean is `400 invalid_params`.
>
> **`dial_address` is used to reach the target for this invocation only. The handler, and anything it calls, writes
> nothing from it `[MUST]`**: no transport profile, peer record or status. Under the mark it is never dialed. A
> `dial_address` that is not the shape above is `400 invalid_params`.
>
> **The reentry triple is the target's credential for this peer.** For the caller, as before; for another peer, minted
> by that peer.

**The declared operation set** (§7a.1's ⛔ block), after *"the obvious minimum is the `echo` operation on
`system/validate/echo`"*, add:

> At a peer that installs `EXTENSION-NETWORK`, the set also holds `maintain-peer` on `system/network`, so a marked
> `maintain-peer` is reachable from the wire. No other operation joins it.

**What a refused or unreachable sub-dispatch surfaces** (§7a.1a's rule, applied again): a marked sub-dispatch that finds
no session surfaces **`no_open_connection`** (`ENTITY-CORE-PROTOCOL` §6.12, `503`), relayed or wrapped. A generic or
transport catch-all code is non-conformant.

### §9.4 What moves, per seat

| implementation | today | moves |
|---|---|---|
| the reference oracle and its implementation | `open_connection_only` built in its handler; the third peer reached through an `EXTENSION-NETWORK` profile the oracle writes into the peer's tree | the oracle sends `dial_address` and no longer depends on the profile for the core rows; the handler takes `dial_address` and a local `target`; `maintain-peer` joins the declared set |
| the other reference implementations | run the reference oracle; their handlers not read for this amendment | as the reference implementation's handler |
| the generated implementations | the handler reaches the caller only (F361) | all of §9.3 |

### §9.5 Rows

| row | input | expected | control |
|---|---|---|---|
| **DO-MARK-1** | `dispatch-outbound` with `open_connection_only: "yes"` | `400 invalid_params` | `true` → the row's answer below |
| **DO-THIRD-1** (drives `-I` I-1) | target `echo` at B; no session with B; `dial_address` B's listener; marked | `no_open_connection`, relayed or wrapped; **zero** handshakes at B; **no** `system/peer/transport/{B}/*` entry and no `system/peer/status/{B}` write at the peer | unmarked: B counts a handshake from the peer, and still no entry is written |
| **DO-THIRD-2** (drives I-2) | as DO-THIRD-1, after the control's session is established | answered by B; no new handshake | — |
| **DO-THIRD-3** (drives I-3) | a session with B open; marked, target `dispatch-outbound` at B, its `value` the params of B's own unmarked sub-dispatch: `echo` at C with C's `dial_address`; no session B–C | C counts a handshake from B | — (a B that refuses has received the mark) |
| **NET-OPEN-ONLY-7** (at a peer that installs `EXTENSION-NETWORK`) | target `maintain-peer` at this peer, `value` naming B **with `address`**; no session with B; marked | `no_open_connection`; zero handshakes at B; no relationship, subscription or continuation installed; **no transport profile and no status written for B** | unmarked: B counts a handshake |

The `-I` rows' satisfaction mode becomes **on the wire, at every peer**: the *local entry point* `-I` §6 names is this
contract.

### §9.6 The fold

Amendments 3 and 4 fold together: `ENTITY-CORE-CONFORMANCE-SUITE` 1.4 → 1.5 (Amendment 3's *"1.3 → 1.4"* was written
before `-J`/`-K` moved the suite to 1.4). `entity-system-architecture` edits `GUIDE-CONFORMANCE` §7a.1–§7a.1b to pointers
in the same fold and routes it.

## §10 Amendment 5 — 2026-12-10: not-applicable is established by an answer, and a test handler records what it received

Origin: arch B-510 (`ENTITY-CORE-CONFORMANCE-SUITE` §5 states the class for one condition only), and go `-10-b` §3
items 4 and 7 (arch B-513 ④, ⑦). **For build.** Like Amendment 4 and unlike Amendments 1–3, it changes the test
surface. It folds with Amendment 3, when two implementations that share no harness code have built it.

### §10.1 The class, generally (B-510)

The suite's §5 says *"A row that drives a conditional handler's operation, at a peer that does not register that
handler, is not-applicable, with the handler named `[MUST]`. The check establishes it by the probe's answer, `404
handler_not_found`"*. Rows from three drafts have since been ruled into the same class: `-M`'s RENEW-EMPTY-1, the
catch-all 404 row and the `keep` rows of `PROPOSAL-POST-0.8.3.38-B-A-ROW-WHOSE-INPUT-A-PEER-CANNOT-HAVE-IS-NOT-APPLICABLE-THERE-NOT-A-SKIP`,
and the CONTINUATION resume draft's RESUME-AUTHOR-1. Each was cited as *"§5's class"*, which §5 does not state.

**Suite §5, after the sentence above, add:**

> **The general form.** A row whose input the peer cannot be put into is **not-applicable, with the condition named
> `[MUST]`**: not a pass, not a skip, and not counted in the figure. **The check establishes the condition by an answer
> the peer gives `[MUST]`**: a probe's code, or a member an answer carries or omits where the text makes that member
> say whether the condition holds. **An effect that does not appear within a time establishes nothing**: a peer
> without the condition and a peer whose handler fails to act look the same. Where no answer establishes the
> condition, the row runs, and if it cannot run it is a SKIP.

### §10.2 RESUME-AUTHOR-1 (B-513 ④)

Go stamps RESUME-AUTHOR-1 not-applicable at a peer with no suspension handler, established by no suspended entry
appearing within 5 s of the kick. **The class is right and the method is not.** Under §10.1 the absence establishes
nothing: a peer whose suspension handler writes nothing looks the same as one with none.

**The answer that establishes it exists.** `EXTENSION-CONTINUATION` §3.9: with a suspension handler registered, the
brake answers `429 bounds_exceeded` **carrying `suspended_at`**; *"If no suspension handler is registered, the dispatch
layer returns the error response without creating a suspended entity"*, so no `suspended_at`. A check can drive that
answer itself. It sends a request whose `bounds.chain_depth` already exceeds the ceiling. The receiver initializes
from the incoming value (core §3.11, `bounds`), so the request crosses the brake. A `429 bounds_exceeded` without
`suspended_at` establishes the condition. One **with** `suspended_at`, where no entry is bound at that path, is a
**FAIL**: the peer has a suspension handler that wrote nothing.

**Go is asked to confirm** that its dispatch layer brakes an inbound request carrying such a `chain_depth`. §3.9 says
the dispatch layer judges the value it receives, so it should. If a kernel brakes only at a causal advance, that is a
finding about §3.9, and the row is a SKIP there until it is ruled.

### §10.3 A third test handler: `record` (B-513 ⑦)

RESUME-BOUNDS-2 needs a target that reports the `bounds` it received as it received them (the CONTINUATION resume
draft, Amendment 1, R-N1). `echo` returns its params. `dispatch-outbound` relays, so a peer whose relay fills an absent
`ttl` hides the absence. A check cannot register a handler at a core-only peer. **So the suite's test surface (§9,
from Amendment 3) gains:**

> **`system/validate/record` — operation `record`.** Answers `200` with `result` `{bounds: <the received EXECUTE's
> `bounds` member>}`, exactly as received: each member present only if it was present on arrival, and no member
> filled, defaulted or decremented by the peer before the handler reads it. A peer whose dispatch decrements `ttl`
> at ingress (core §5.9) reports the value **before** that decrement. Off by default, as the other test handlers are.

**Row.** RESUME-BOUNDS-2's target is `record` where the peer provides it. Its `ttl` arm then reads the value the
resume itself sent (the peer's default, which the resume seeds). A relay could have filled that value, so the relay
read is retired.

### §10.4 Review — the seven questions, for the delta

1. **Rules added and removed.** Added: not-applicable stated generally; its condition is established by an answer;
   the `record` test handler. Removed: nothing.
2. **Remove-one.** Without §10.1, four rows cite a class the suite states for one condition, and an absence within a
   timeout passes for an established condition. Without `record`, RESUME-BOUNDS-2 cannot see an absent `ttl`.
3. **Derivation.** `-38-B`'s *"the check MUST establish the condition"*, stated once; §3.9's `suspended_at`.
4. **Defect first.** B-510; go's two readings.
5. **The ledger.** `[MUST]`: two in the suite (§10.1); one handler contract.
6. **Reduction verdict.** Merge: four instances become one statement.
7. **Band and regime.** Conformance mechanics; the test surface.

## Cell disclosure

**Read from:** `entity-core-keystone` `156df1a6` `2026-12-21` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are the relations of `check_permission`, `check_path_permission` and `scope_subset` over
the four scope dimensions. What has landed, DRAFT 1 at `0.8.4.5`, Amendment 1 at `0.8.4.8` and Amendment 2 at `0.8.4.9`,
moves text: the suite's mechanics into `ENTITY-CORE-CONFORMANCE-SUITE`, and §9.1's rows that restated §1.4, §6.3, §6.5
and §6.8 out of §9.1. Each relation is stated where it was before, unchanged. This disclosure was written after those
landings, not at them; the table it reads has not changed since before the first of them. Amendments 3 to 5 disclose
again when they fold.
