# PROPOSAL — `once` leaves the core, and at-most-once is an extension if a use is ever named

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.40 (2026-11-28; §7), as DRAFT 2.** Was: DRAFT 1 —
2026-11-28, taken up from banked (2026-10-22). **DRAFT 2:** at-most-once is not dropped. It moves into
`EXTENSION-ONCE` 0.1 (Draft), which carries the rule, the restart analysis and what was learned about the clock, and
which no profile requires (§4). §1 item 3's argument is corrected: the core gives an extension no handshake slot, and
the extension needs none. Its companion, `PROPOSAL-HELD-AT-MOST-ONCE-AT-THE-AUTHOR-S-REQUEST`, held the requirement
question; none was named.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Requirement:** the core carries only what every peer needs.
**Origin:** review of the core's boundary, 2026-10-22: `once` sits at the line between core and extension.
**Configuration space:** removes one declared offer (`once_max_ms`), three refusal codes' `once` uses, one per-peer
record, and one restart rule from the core. The floor peer is unaffected; it was never required to offer `once`.
**Model:** none needed — it retires P-11 and adds no property; the models that exist for `once` alone model no
text after the fold (§5). ~~Rows whose order includes the `once` step (`RefusalOrder`) re-run against the folded text.~~
*Corrected 2026-11-28, after the fold (formalization wave 4): the row with the `once` step is `RequestReach`, which
passes it, and it needs no re-run; `RefusalOrder`'s §4.7 structure step is one boolean and has no `once` step. No
model row moves.*
**Layer:** §1.4 · §1.12 (P-11, P-12, *Not provided*) · §3.2 · §3.3 · §3.8 · §4.0 · §4.2a · §4.2b · §4.5 · §4.7 ·
§5.2 · §5.2a · §6.5 · §6.11 · §9.1 · §9.4 · `ENTITY-NATIVE-TYPE-SYSTEM` (`hello`, `authenticate`, EXECUTE) ·
`ENTITY-CHANNEL-PLAIN` §5 · `EXTENSION-INBOX` §3.2a · `EXTENSION-ONCE` (new) · `SDK-EXTENSION-OPERATIONS` §14.1 ·
`SYSTEM-ARCHITECTURE` Tier 3 · `GUIDE-MULTISIG` · `GUIDE-PERSISTENCE`.
**State:** a wire field and a handshake member leave the core. After the fold `once` and `once_max_ms` are unknown
members and are ignored (§2.10). No conforming author sends `once`, because no peer declares `once_max_ms`.
**Rests on:** §2.10 (unknown members are ignored) · §4.2a (a carried request is bounded by its signed `expires_at`
and its `audience`) · §4.2b item 7 (an author MUST NOT send `once` to a peer that has not declared it) ·
`EXTENSION-INBOX` §3.2a (its own admission record).

---

## §0 The verdict

`once` comes out of the core. At-most-once is a handler's to provide, by idempotency, or an extension's:
`EXTENSION-INBOX` already gives it for what it carries, and **`EXTENSION-ONCE` gives it for any request, at a peer that
installs it.** Nothing requires that extension, and no reference peer builds it (§4).

## §1 Why it is not core

1. **No peer is required to provide it.** §4.2b item 2 lets a peer refuse `501 once_unsupported`. A core rule that
   every peer may decline is an optional capability, and an optional capability is what an extension is.
2. **It is the core's only per-request state.** Every other core rule verifies bytes. `once` makes a peer remember
   `(author, request_id)` until `expires_at + S`, which brought a store, a declared ceiling, three refusal codes, a
   rule for restarts, a clock dependency and a security property (P-11).
3. **Its own argument for the core is answered by its own item 7.** Item 2 says only a core field can oblige a
   refusal, because an unknown field is ignored (§2.10). Item 7 already forbids sending `once` to a peer that has not
   declared it, and the declaration is covered by the session proof (§4.6), so a peer that would ignore the field is
   never sent it. *DRAFT 1 said an extension could declare its offer the same way. It cannot: `hello` and
   `authenticate` have no member an extension may add.* **It needs none.** An extension that takes the request at
   its own handler, rather than as a flag on the request, is refused `404 handler_not_found` by every peer that does
   not install it (§6.5), before the request runs. That is the refusal item 2 wanted, with no core support at all.
4. **The one use put forward is already met at the extension tier.** The banked text's case for keeping it was
   at-most-once over a carried request, through a relay or an inbox. `EXTENSION-INBOX` §3.2a keeps its own admission
   record and refuses a carried entity delivered twice, by one carrier or two, `409 duplicate_request_id`. That
   mechanism does not use `once`.
5. **It is maintained and not used.** Since it folded at 0.8.3.27: the 0.8.3.34 restart rule,
   `PROPOSAL-POST-0.8.3.39-B-ONE-LIVE-HANDSHAKE-TOKEN-IS-KEYED-ON-THE-RECORD-AND-ONCE-SURVIVES-A-CLOCK-THAT-STEPS-BACK`
   B2 in three drafts, the formal restart models, and one implementation's on-disk ceiling. No operation rests on any
   of it.

**What stays,** and answers every scenario put forward for `once`: idempotency at the handler, the signed
`expires_at`, the `audience`, and reading the outcome from the operation's own result in the remote tree.

## §2 What leaves, site by site

Cited by section and sentence against `ENTITY-CORE-PROTOCOL.md` 0.8.3.39. *Delete* removes the words quoted;
*becomes* gives the whole replacement. Everything else in each sentence stays.

| § | site | change |
|---|---|---|
| 1.4 | *Non-interactive replay window*, the list of what reduces it | delete item (2), *"**`once`** (§4.2b), for an author that needs at-most-once …, or refuses the request;"*, and renumber (3)–(4) as (2)–(3) |
| 1.12 | row **P-11** | delete the row. **P-11 is retired and never reused** |
| 1.12 | row **P-12**, mechanism column | delete *"§4.2b item 5, "* |
| 1.12 | *Not provided* | *"**at-most-once execution of a request that did not ask for it** (§4.2b)"* becomes *"**at-most-once execution of a request** (§4.2a)"*; delete *"**`once` across several instances of one identity that do not share the record**;"*; in *which of two arrivals*, *"(`403 request_expired`, `409 duplicate_request_id`)"* becomes *"(`403 request_expired`)"* |
| 3.2 | EXECUTE schema | delete the `once` member |
| 3.2 | *`expires_at` is the author's deadline* | *"A peer sets no ceiling on an `expires_at` without `once`:"* becomes *"A peer sets no ceiling on an `expires_at`:"*; delete the sentence *"The ceiling on a `once` request is the peer's declared `once_max_ms` (§4.2b item 4)…"*; *"an unprotected request and a `once` request"* becomes *"an unprotected request"* |
| 3.2 | *`once` asks for at-most-once execution* | delete the paragraph |
| 3.2 | *A resend is a new request* bullet | delete *", unless it carries `once`"* |
| 3.3 | status table, 409 | delete the `duplicate_request_id` entry. **The code stays `EXTENSION-INBOX`'s**, declared in its own table (§3 here) |
| 3.3 | status table, 501 and 503 | delete `once_unsupported` and `once_record_full` |
| 3.8 | `hello`, `authenticate` | delete `once_max_ms` from both |
| 4.0 | *Close* (1) | delete *", or unchanged if it carries `once`"* |
| 4.0 | *What a caller learns* | *"an operation whose repetition matters is written to be idempotent, or is sent with `once` (§4.2b): …had not been."* becomes *"an operation whose repetition matters is written to be idempotent, and its author learns the outcome from the operation's result."* |
| 4.2a | *Within its `expires_at` it may be presented again* | *"The core neither detects nor prevents this unless the request carries `once` (§4.2b). An operation whose repetition matters is written to be idempotent, or its author sends `once`."* becomes *"The core neither detects nor prevents this. An operation whose repetition matters is written to be idempotent."* |
| 4.2a | *A resend is a new request* | delete *", **unless the request carries `once`**, which keeps its `request_id` and its `expires_at` (§4.2b)"* and the sentence *"A `once` resend keeps its key on purpose, … if any earlier one was admitted."* |
| 4.2a | *The core keeps no record* | *"The core keeps no record of requests that no author asked for."* becomes *"The core keeps no record of requests."*; delete *"; at-most-once is the author's to ask for (§4.2b)"* |
| 4.2b | the whole section | delete: the heading, items 1–8 and the three paragraphs after them. **The number `4.2b` is not reused** |
| 4.5 | negotiation table | delete the `once_max_ms` row |
| 4.7 | structure row | delete *"`once: true` with no `expires_at` or no `author`; at a peer that offers `once`, an `expires_at` past its declared lifetime (§4.2b)"* |
| 5.2 | *The order* | delete the `once` clauses from the structure step, and *"→ **the `once` step, last** (…)"* |
| 5.2 | *The structure step covers every EXECUTE* | delete *"`once: true` on `renew` or `ping` has no author and is `400 invalid_request`. **`once: false` is the same request as no `once`** and is never refused for it."* |
| 5.2 | *The `once` step comes last* | delete the bullet |
| 5.2 | `verify_request` pseudocode | delete the `if execute.data.once == true:` block and the comment after it; delete *"The `once` step (§4.2b) is last of all, after every refusal §6.5 makes before the handler runs."* |
| 5.2 | `verify_ctx` | delete `offers_once` |
| 5.2a | enumeration | delete the `once` clauses from the *Request-time* row, and the *Before the handler (§4.2b, the `once` step, last)* row |
| 6.5 | dispatch chain | delete *"and the peer's `once` offer — §4.2b"* and the *"The `once` step, LAST before the handler body"* branch with its three leaves |
| 6.11 | (c) | *"a caller learns it by resending a `once` request under the same `request_id` and `expires_at` (§4.2b), and otherwise resends only as a new request."* becomes *"a caller learns it from the operation's result, and resends only as a new request."* |
| 6.11 | *Request-id scope* | delete *", unless it carries `once`"*, the clause *"and for a `once` request `(author, request_id)` is the key …(§4.2b item 8)"*, and *"— a per-connection counter does not meet that for a `once` request"* |
| 9.1 | *What a session carries* | *"a replayed carried request without `once`, within its `expires_at`, executes again"* becomes *"a replayed carried request, within its `expires_at`, executes again"* |
| 9.1 | *The request order* | delete *"a `once` request outside its capability at a peer that does not offer `once` → `403`, never `501`; `renew` with `once: true` → `400 invalid_request`, named; `once: false` → as if absent;"* |
| 9.1 | *At-most-once at the author's request* | delete the row |
| 9.4 | *Duplicate in-flight `request_id` handling* | delete *"for a request without `once` (a `once` request's duplicate is §4.2b's `409 duplicate_request_id`)"* |

A `grep -n -w once` over the file after the fold finds only the English word. That is the check.

**Outside the core file, landing with it:**

| doc | site | change |
|---|---|---|
| `ENTITY-NATIVE-TYPE-SYSTEM` | `hello` and `authenticate` schemas, their field tables, both copies | delete `once_max_ms` |
| `ENTITY-NATIVE-TYPE-SYSTEM` | EXECUTE field table | delete the `once` row; `expires_at`'s *"required on an unprotected request and with `once`"* becomes *"required on an unprotected request"* |
| `ENTITY-CHANNEL-PLAIN` §5 | replay row | delete *"; `once` makes it at most once"* and *", §4.2b"* |
| `EXTENSION-INBOX` §3.2a step 5 | | delete *"and, if it carries `once`, ENTITY-CORE-PROTOCOL.md §4.2b's at-most-once step included"* |
| `GUIDE-MULTISIG` *Idempotency / at-most-once is handler logic* | *What the request can ask for* | delete the paragraph; the section's own title is the rule that stands |
| `GUIDE-PERSISTENCE` | *stored negatives*, and item 3 of the restart list | revocation markers are the only stored negative the core has; delete the `once` records and item 3 |
| `EXTENSION-ONCE` | new, 0.1 Draft | §4 |
| `SDK-EXTENSION-OPERATIONS` §14.1 | the operation catalog | gains `system/once` `execute` |
| `SYSTEM-ARCHITECTURE` Tier 3 | the member table and the dependency tree | gain `EXTENSION-ONCE` |

## §3 The codes

- **`409 duplicate_request_id`** stays, as `EXTENSION-INBOX`'s. Its §7.1 status table already lists it for carried
  admission. The core status table stops listing it, because the core no longer emits it.
- **`501 once_unsupported`** is withdrawn. **`503 once_record_full`** leaves the core and is `EXTENSION-ONCE`'s.

## §4 Where it lives now: `EXTENSION-ONCE`

`EXTENSION-ONCE` 0.1 (Draft) carries the rule this section of the core carried, restated in three ways:

- **A handler, not a flag.** The author hands its signed request to `system/once:execute`. The extension verifies it
  as the core verifies a carried request, records `(author, request_id)`, then dispatches it as its author's, as
  `EXTENSION-INBOX` §3.2a dispatches a carried request. A peer without the extension refuses `404`.
- **The restart rule carries `-39-B` B2's analysis**: the quiet period is `(1 + ρ)(L + 3S)`, `L` the largest ceiling
  ever declared, kept in the peer's own store and never in a file outside it; a clock that can be off by more than
  `S` across a restart keeps the records instead.
- **Its codes are its own:** `409 duplicate_request_id` (the meaning `EXTENSION-INBOX` gives it) and
  `503 once_record_full`. `501 once_unsupported` has no successor: the `404` replaces it.

**Required by nothing.** A peer that does not install it is conformant to every other document. **What would make a
seat build it** is the question the held file asked: a concrete operation that needs at-most-once and that
idempotency, the signed deadline, reading the result and `EXTENSION-INBOX`'s record do not cover.

## §5 What this ends

- `-39-B` **B2** is withdrawn, the §5.5 sentence it added included. B1, B3 and B4 are unaffected.
- `-39-C` **C1**'s P-11 half is withdrawn with P-11. Its P-7 half and *Not provided* entry stand.
- The formal models that exist for `once` alone (`Once`, `OnceApalache`, `OnceCeilingApalache`, the `ConstInit*`
  family) model no text after the fold.
- Every conformance row that drives `once`.

## §6 Review — the seven questions

1. **Rules added and removed.** Removed from the core: §4.2b's eight items, P-11, the `once` arms of §5.2's structure
   step and order, and the connect refusal of `once: true`. Added: none.
2. **Remove-one.** Without §4.2b no core rule changes meaning except those that named it, each edited in §2.
3. **Derivation.** None is needed for a removal. The extension rests on §4.2a's carried verification and §6.5's
   dispatch, as `EXTENSION-INBOX` §3.2a does.
4. **Defect first.** Not a defect: a mechanism with no requirement, which every peer could decline.
5. **The ledger.** MUSTs removed from the core: §4.2b's, and the restatements in §9.1. Nothing added.
6. **Reduction verdict.** Searched the core file for `once`, `once_max_ms`, `offers_once`, `duplicate_request_id`,
   `once_unsupported`, `once_record_full`, `P-11` and `§4.2b`; `ENTITY-NATIVE-TYPE-SYSTEM`, the channel bindings, and
   `entity-system-architecture`'s `specs/` and `guides/` for the same.
7. **Band and regime.** Band C, scope of the core.

## §7 Folded — 2026-11-28

**Nothing to validate before the fold:** it removes a mechanism. Read in source on 2026-11-28, before the fold: two
of three reference implementations refuse `once` and never offer it, and the third offers it only when configured to.

**Homes the table did not list, found folding** (searched by subject: `once`, `once: true`, `§4.2b`, *at-most-once*):

| home | what the text now says |
|---|---|
| §3.2 *Scope* of `request_id` | the `once` sentence is gone |
| §4.0a, *the channel* | replay is bounded by what the author signed (§4.2a) |
| §4.7 step 4 | a connect EXECUTE carries none of `author`, `capability`, `audience`, `expires_at`; `once: true` is no longer named, since it is an unknown member |
| §5.2 pseudocode, structure comment | cites §4.2a only |
| §6.5 dispatch prose and the connect branch of the chain | the `once` step and `once: true` are gone |
| §9.1 *Connect refusal order* | as §4.7 step 4 |
| `EXTENSION-ENCRYPTION` §§13.3 (1.5) | a sealed request runs at most once only where its author sends it through `EXTENSION-ONCE` |
| `GUIDE-PERSISTENCE` §4a, the issuance-record paragraph | the restart shape is `EXTENSION-ONCE`'s, at a peer that installs it |

**Versions:** `ENTITY-CORE-PROTOCOL` 0.8.3.40 · `ENTITY-NATIVE-TYPE-SYSTEM` 4.12 · `ENTITY-CHANNEL-PLAIN` 1.2 ·
`EXTENSION-INBOX` 5.16 · `EXTENSION-ENCRYPTION` 1.5 · `EXTENSION-ONCE` 0.1 · `SDK-EXTENSION-OPERATIONS` 0.15 · `SYSTEM-ARCHITECTURE` 0.13.

**The check:** a search of the core file for `once`-the-field, `once_max_ms`, `offers_once`, `duplicate_request_id`,
`once_unsupported`, `once_record_full`, `P-11` and `§4.2b` finds nothing; the word *once* remains only in English.

## Cell disclosure

**Read from:** `entity-core-keystone` `8260b88f` `2026-11-27` — `tools/scope-cell-table.py`.

**No cell:** the table's functions are `check_permission`, `check_path_permission` and `scope_subset`. The `once` step
ran after every one of them and fed none, so removing it changes no scope relation's input or answer.
