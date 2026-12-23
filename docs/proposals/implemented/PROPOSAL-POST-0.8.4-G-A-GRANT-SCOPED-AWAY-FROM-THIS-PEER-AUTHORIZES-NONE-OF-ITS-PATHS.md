# PROPOSAL — post-0.8.4 -G: a grant scoped away from this peer authorizes none of its paths

**Status:** **IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.4.10 (2026-12-08; §13), as DRAFT 1 with Amendments 1–3.** Was: DRAFT 1 — 2026-12-07. **For build.** Behaviour, security. It folds when two implementations have built it
and the rows of §6 are driven at them. **Amendment 1 — 2026-12-07 (§10): G-2 and G-3 restated as `extract` and
`merge`, and a handler decides from the grant entry dispatch matched (G4).** **Amendment 2 — 2026-12-07 (§11): an access applies the terms of the entry that authorized
it, so a path the request did not name applies its own entry's terms; G4 restated, G-6.** **Amendment 3 — 2026-12-07 (§12): a reactive re-evaluation applies the terms of the entry its installation matched; G-7.**
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** edits to `ENTITY-CORE-PROTOCOL` §6.3 `check_path_permission`, §5.4 *Path scope*, §3.6 the `peers` row,
and §1.4 *Where the `peers` dimension is evaluated*: `check_path_permission` matches a grant's `peers` against the local
peer, in the same grant as its other dimensions.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.9`. **With it:** `EXTENSION-TREE` §8.5's list of what a precompiled view
keeps gains `peers` (§8); it folds with this one.
**Requirement:** a grant whose `peers` scope does not include this peer authorizes nothing at this peer, at every
check that decides from a grant — **including the check that is the sole enforcement when `resource` is omitted**.
**Rests on:** §3.6 (the `peers` dimension; *absent is a default, not a skip*; the peer under test) · §1.4 *Where the
`peers` dimension is evaluated* (*MUST NOT skip the check*) · §5.2 `check_permission` (all four dimensions on one
grant) · §5.4 the two-level authorization · §6.3 `check_path_permission`, `check_caller_path`, *Peers vs resources*,
the tree handler's item 2 (*the sole enforcement for requests that omit `resource`*) · §6.8 *the executing handler's
grant is the gate, on all four dimensions*.
**State:** no new type, field, status code or wire shape. No `[MUST]` added: §1.4's *MUST NOT skip the check* and
§3.6's *is still checked* reach a function that skipped them.
**Model:** `entity-core-formalization`'s `PathPeers` over every ordered two-grant token: G1 and G4 hold for their
purpose; G4 as first written applied dispatch's terms to a path it did not match (§11), and the per-access reading holds.
**Term:** none new. *Peer under test* is §3.6's.

---

## §0 The verdict

| id | change | home | what moves at a peer | kind |
|---|---|---|---|---|
| **G1** | **`check_path_permission` reads `peers`.** Each grant must also match `peers` (absent: `{include: [local_peer_id]}`) against `local_peer_id`, in the same grant as `handlers`, `operations` and `resources` | §6.3 pseudocode | one condition in the grant loop | **behaviour, security** |
| **G2** | §5.4's *Path scope* names the four dimensions and the single grant, as *Dispatch scope* does | §5.4 item 2 | nothing beyond G1 | correction |
| **G3** | §1.4 and §3.6 name the path check as a site where the dimension is evaluated, with the local peer as the peer under test | §1.4, §3.6 | nothing beyond G1 | correction |

---

## §1 The defect

§6.3's grant loop matches `handlers`, `operations` and `resources`, and never `peers`. `check_permission` (§5.2) matches
all four on one grant. So the two checks disagree on any token whose grants split the dimensions between them.

**The token.** One capability, presented at peer P, holding two readable grants:

- **A** — `handlers` `system/tree`, `operations` `get` (and `put`), `resources` covering the prefix `app` and every path
  under it **except** `app/secret`, `peers` absent (P only).
- **B** — the same `handlers` and `operations`, `resources` covering `app/secret` only, `peers: {include: [Q]}`, with Q
  a canonical peer-id other than P.

The granter wrote: *`app/secret` may be read at Q, and not at P.*

| request at P | `check_permission` (§5.2) | `check_caller_path` (§6.3) | answer at `0.8.4.9` |
|---|---|---|---|
| `get`, `resource` `app/secret` | A fails `resources`; B fails `peers` → DENY | — | **403 `capability_denied`** |
| listing of `app`, `resource` the prefix | A passes | entry `secret`: A excludes it; **B passes, `peers` unread** | `secret` **listed**, name and hash |
| `get` of `app/secret`, `resource` omitted | A passes (no resource dimension to fail) | **B passes, `peers` unread** | **served**: the content |
| `put` of `app/secret`, `resource` omitted | A passes | **B passes** | **written** |

The last two rows break §6.3's own sentence for the tree handler: *"omitting `resource` is never answered more widely,
or less visibly, than naming the prefix would be."* Naming the path is refused; omitting it reads and writes it.

**Measured** in process at one implementation on this token: `check_permission(get, app/secret)` false,
`check_path_permission(get, app/secret)` true. That implementation follows §6.3's pseudocode exactly; so do the
others read (§7). **The text is the defect, not an implementation.**

---

## §2 From first principles

1. **Every dimension of a grant restricts.** `peers` answers *which peers are in scope* (§5.4), and absent is a
   default, not a skip (§3.6). A check that decides from a grant and leaves a restricting dimension unread widens every
   grant that dimension restricts.
2. **A grant is one conjunction.** §5.4 states it for the dispatch check: *"All matched dimensions must come from a
   single grant entry."* Splitting dimensions across grants assembles an authority no granter signed: here, A's
   `peers` with B's `resources`.
3. **A path check touches this peer's tree, so the peer under test is this peer.** `check_path_permission` authorizes
   the path a handler is *about to touch*, and every handler is peer-local (§1.4). A path under a foreign peer-id prefix
   is still local namespace — a cached copy (§6.3 *Peers vs resources*). So the comparand is `local_peer_id` on every
   dispatch class, and nothing needs to be extracted.
4. **The relaxation §6.8 grants Dimension 4 is outbound-only.** A credential the target minted relaxes `peers` *to the
   target*, on a sub-dispatch at that target. A path check is never an outbound dispatch, so the relaxation never
   reaches one.

---

## §3 The alternatives

| | reading | verdict |
|---|---|---|
| **a** | `check_path_permission` matches `peers` against `local_peer_id`, in the same grant | **adopted** |
| **b** | the listing filter runs `check_permission` per entry, `resource` = the entry | **rejected.** It repairs listings only: the omitted-`resource` `get` and `put`, and every extension that calls `check_path_permission` (`EXTENSION-SUBSCRIPTION` §2.3, `EXTENSION-HISTORY` §4.2, `EXTENSION-COMPUTE` §7.2) stay open. `check_permission` carries no serve-bound ceiling and frames `handlers` at the dispatched handler, both of which §6.3 forbids for a path check |
| **c** | leave the function at three dimensions; require `peers` to include the verifier at mint | **rejected.** A mint cannot know every peer a grant will be presented at, and a grant scoped to Q is exactly what §1.4 says the dimension exists for |

Reading (a) also binds row 2 (`ctx.handler_grant`): a handler whose grant does not name this peer touches none of this
peer's paths on its own behalf. §6.8 already says so: *the executing handler's grant is the gate, on all four
dimensions*.

---

## §4 Proposed text

**G1 — §6.3, `check_path_permission`.** After the `operations` match and before the `resources` match, insert:

```
    ; `peers`: a path check touches THIS peer's tree, so the peer under test
    ; is local_peer_id on every dispatch class (a path under a foreign
    ; peer-id prefix is local namespace -- "Peers vs resources" below).
    ; Absent is the default, not a skip (§3.6). §6.8's relaxation of
    ; Dimension 4 is for an outbound sub-dispatch and never reaches here.
    peers_scope = grant.peers or {include: [local_peer_id]}
    if not matches_scope(local_peer_id, peers_scope, "system/capability/id-scope", local_peer_id, local_peer_id):
      continue
```

**G2 — §5.4, the two-level authorization, item 2.** Replace *"which uses `matches_scope` against `handlers`,
`operations`, and `resources` scopes."* with:

> which matches `handlers`, `operations`, `peers` and `resources` by `matches_scope`, all from a single grant entry, as
> the dispatch scope does. The peer under test is the local peer: a path check touches this peer's tree.

**G3 — §1.4, *Where the `peers` dimension is evaluated*.** After the *internal dispatch* bullet, add:

> - On a **path check** (`check_path_permission`, §6.3), on every class, the peer under test is the local peer: the
>   check authorizes a path in this peer's tree. A grant whose `peers` scope does not include the local peer
>   authorizes none of its paths, which is what keeps a grant scoped to another peer from authorizing this peer's
>   paths when `resource` is omitted.

**G3 — §3.6, the `peers` row, *Reachability*.** After *"…and never reach this check."* add:

> At `check_path_permission` (§6.3) the peer under test is `local_peer_id`.

---

## §5 Read, and unchanged

| home | what it says | here |
|---|---|---|
| §5.2 `check_permission`, `check_grant_covers` | match `peers` against the target | unchanged; G1 brings the path check level with them |
| §3.6 *A grant the verifier cannot read grants nothing* | an unreadable `peers` voids its grant at every check, `check_path_permission` and every listing included | unchanged; it is readability, and G1 is the match |
| §6.8 the presented credential | relaxes Dimension 4 to the target, outbound | unchanged, and outbound only (§2 item 4) |
| §6.3 *Listing filter*, `check_caller_path`, row 2 | each entry through `check_caller_path`; row 2 is one `check_path_permission` call | unchanged; both inherit G1 through the call |
| `EXTENSION-SUBSCRIPTION` §2.3, `EXTENSION-HISTORY` §4.2, `EXTENSION-COMPUTE` §7.2 | authorize tree access through `check_path_permission` | unchanged; they inherit G1 |
| `APP-CONVENTION-SHARE` §1.1 | a share of one's own content MUST omit `peers`; populated with the grantee's id it is refused | unchanged, and now true on every route: at `0.8.4.9` such a share, beside a second grant that passes dispatch, was served with `resource` omitted |

**Regions searched** for an earlier ruling on `peers` at the path check: this repository's `specs/` and
`docs/proposals/` (`POST-0.8.3.23` P-1 made the loop skip an *unreadable* `peers`; nothing rules on a readable one);
`entity-system-architecture`'s `specs/`, `guides/` and design register; the pre-split archive's v6.0 handler authority
model, where `peers` was introduced as *where* a grant is exercised and its default *"can read from the local tree"*;
and the conformance anchor's scope-algebra cell census, which recorded the path check as consulting three dimensions,
not four, as a fact read off the pseudocode. The paper corpus was not searched.

---

## §6 Conformance — requirements a check set must meet

Rows G-1 to G-3 are driven on the wire, on any binding. **The harness builds the token by delegation** from a root it
holds whose `peers` covers Q (`*` does): A and B are both readable and each is covered by the root's grant, so the
chain verifies and dispatch passes on A. The discrimination is at the path check alone. **Each row has a control that
proves its input reaches that check:** the same token with B's `peers` absent.

| row | input | expected | control |
|---|---|---|---|
| **G-1** a listing omits an entry only a grant scoped away covers | §1's token; a listing of `app` | `secret` **absent**, and `count` excludes it | B's `peers` absent → `secret` listed; B's `peers` `{include: ["*"]}` → listed |
| **G-2** a `get` that omits `resource` | §1's token; `get` of `app/secret`, `resource` omitted | **`403 capability_denied`** | B's `peers` absent → served |
| **G-3** a `put` that omits `resource` | §1's token with `put` in both grants; `put` to `app/secret`, `resource` omitted | **`403 capability_denied`**; the binding is unchanged | B's `peers` absent → written |
| **G-4** row 2, in process | `check_path_permission` with a handler grant whose only grant covering the path has `peers: {include: [Q]}` | **DENY** | `peers` absent → ALLOW |

---

## §7 What moves, per peer

Read on disk 2026-12-07: the three reference kernels' `check_path_permission` match `handlers`, `operations` and
`resources` and no `peers`; one states the reading in a comment (*the peer match stays the dispatch boundary's*). The
anchor's five generated peers show no `peers` match in theirs.

| | G1 | G2, G3 |
|---|---|---|
| `check_path_permission`, and any listing filter or precompiled view that does not call it | match `peers` against the local peer, same grant | — |
| a check set | G-1 to G-4 | — |

---

## §8 What it touches elsewhere

- **`EXTENSION-TREE` §8.5** keeps three properties for a precompiled view; its item 3 lists `handlers`, `operations`
  and `resources`. A form built from that list alone omits `peers`, though its verdict must already equal
  `check_caller_path`'s. Item 3 gains *"and `peers` is matched as id-scope against the local peer"*, through
  `entity-system-architecture`'s own proposal, folding with this one.
- **The suite** carries no row for `check_path_permission`'s dimensions; G-1 to G-4 are the check set's.

---

## §9 Review — the seven questions

1. **Rules added and removed.** None added or removed. §1.4's *MUST NOT skip the check* and §3.6's *is still checked*
   now reach `check_path_permission`, which skipped them.
2. **Remove-one.** Without G1, a grant scoped to another peer authorizes this peer's paths whenever a sibling grant
   passes dispatch: listed, read and written with `resource` omitted (§1).
3. **Derivation.** No new mechanism: `matches_scope` on the id-scope dimension, as `check_permission` calls it.
4. **Defect first.** §1's table, each row under the landed text.
5. **The ledger.** `[MUST]`s: ±0. One condition in one function; three sentences that describe it.
6. **Reduction verdict.** §5 names the regions searched and what each home says.
7. **Band and regime.** Band A, authority invariants: what a grant authorizes at the peer evaluating it.

---

## §10 Amendment 1 — 2026-12-07: G-2 and G-3 restated, and a handler decides from the grant dispatch matched

**Found building DRAFT 1 at three kernels and five generated peers.** One correction to §1 and §6, and one more site of
the defect G1 closes, which this amendment closes as a class.

### §10.1 G-2 and G-3 are `extract` and `merge`

§1's table, rows 3 and 4, and §6's G-2 and G-3 describe a `get` of `app/secret` and a `put` to it with `resource`
omitted. Neither request exists. `EXTENSION-TREE`'s `get` with `resource` absent is the root listing, and `get` carries
no path in `params`; `put` requires a resource and answers `path_required` (§6.3, the tree handler's item 2). **The
defect does reach reads and writes, through the operations that take a path from `params`**, where the path check is
the sole enforcement. Measured with G1 removed, each control passing: `extract` carried `secret`'s entity, and `merge`
wrote it (`200`).

**§1's table, rows 3 and 4,** become:

| request at P | `check_permission` (§5.2) | `check_caller_path` (§6.3) | answer at `0.8.4.9` |
|---|---|---|---|
| `extract`, `params.prefix` `app`, `params.paths` `[secret, public]`, `resource` omitted | A passes | **B passes, `peers` unread** | `secret`'s entity **carried** |
| `merge` of an envelope binding `secret`, `target_prefix` `app`, `resource` omitted | A passes | **B passes** | **written** |

and the sentence after it: *"Naming the path is refused; omitting it reads and writes it through the operations that
take a path from `params`."*

**§6, rows G-2 and G-3,** become:

| row | input | expected | control |
|---|---|---|---|
| **G-2** an `extract` omits a path only a grant scoped away covers | §1's token; `extract` as row 3 above | `secret` is **omitted** from the envelope (`EXTENSION-TREE` §8.2: an out-of-scope read is indistinguishable from an absent path; §6.1 omits a `paths[]` entry that binds nothing) | B's `peers` absent → carried |
| **G-3** a `merge` refuses a path only a grant scoped away covers | §1's token with `put` in both grants; `merge` as row 4 above | **`403 capability_denied`**; the binding is unchanged | B's `peers` absent → written |

**Coverage, stated so a figure is read at its width.** `extract` and `merge` are `EXTENSION-TREE` §9 operations, so
under the core profile G-2 and G-3 are skipped by profile, and G1's only wire row there is G-1. G-4 is in process.

### §10.2 G4 — a handler decides from the grant entry dispatch matched

**The site.** One implementation's `query` and `substitute` handlers each chose a grant entry of the caller's
capability by `operations` and `handlers` alone. With §1's split, dispatch passed on A, and `query` was handed B's
`allowances` (`scope: content_store`): content-store results with no path filter, from a grant scoped to Q.
`EXTENSION-QUERY` permits the re-selection (*"MAY re-evaluate grant matching internally — the result is the same since
the same grant must match"*), and the sentence states the outcome without the selection.

**It is G1's defect, at a third check.** Two checks over one token, each free to be satisfied by a different grant,
assemble an authority no granter signed (§2 item 2). G1 closed it at the path check. Closing it again for each handler
that reads a grant is how the same implementation met it three times, in three dimensions. **One rule at the core
boundary closes the class**, including the next extension that reads a grant.

**And it needs one fact the text does not state:** *which* entry dispatch matched when several do. `check_permission`
returns at the first entry, in `grants` order, that passes. `grants` is an array inside the signed token, so that
order is the same at every peer. Every candidate is authority the caller holds, so the choice widens nothing. But a
choice two peers can make differently is visible across a peer boundary, so the text names it.

**§5.2, after `check_permission`'s pseudocode.** Add:

> **A handler decides from the grant entry dispatch matched `[MUST]`.** When `check_permission` allows a request, the
> entry it matched is the first entry of the presented capability's `grants`, in order, that passes every test of its
> loop. A handler that applies a grant's `allowances` or `constraints` to the request applies that entry's. Any further
> decision a handler makes from the caller's grants — a path the request did not name, a secondary operation such as a
> consult — is made by `check_permission`, `check_grant_covers` or `check_path_permission`, never by matching grant
> fields itself.

**This adds a `[MUST]`** (the ledger, §10.4). It is the rule `EXTENSION-QUERY` assumed and `-G` §2 item 2 states.
`EXTENSION-QUERY` §656's sentence and `EXTENSION-SUBSTITUTE` §382's consult then point at it, through
`entity-system-architecture`'s own proposal, folding with this one.

### §10.3 The rows

| row | input | expected | control |
|---|---|---|---|
| **G-5** a handler applies the entry dispatch matched, in process | §1's split with the handler `system/query`: A passes dispatch with no `allowances`; B, `peers: {include: [Q]}`, carries `allowances.scope: content_store` | the handler applies **A's** `allowances` (its most restricted mode, §3.6) | B's `peers` absent and B first in `grants` → B's `allowances` apply |

G-5 is in process: what a handler applies is visible on the wire only through an extension's result shape. An
implementation that hosts `EXTENSION-QUERY` may drive it on the wire as well.

### §10.4 What moves, per peer, and the ledger

| | §10.1 | G4 |
|---|---|---|
| a handler that reads a grant | — | select nothing; take the entry dispatch matched, and ask `check_*` for anything further |
| a check set | G-2, G-3 restated | G-5 |

`[MUST]`s: +1 (G4). Seven questions: remove §10.1 and G-2 and G-3 describe requests that do not exist; remove G4 and
each handler that reads a grant is a site G1 must be repeated at. Band A, as §9.

## §11 Amendment 2 — 2026-12-07: an access applies the terms of the entry that authorized it

**Found modelling Amendment 1.** G4 binds a handler to the entry dispatch matched and forbids it to match grant fields
for anything further. With `resource` absent, dispatch does not test `resources` (§5.2: *"When resource is absent,
resource dimension is unchecked at dispatch"*), so that entry need not cover the path the handler then touches.
`check_path_permission` authorizes that path at another entry and returns only a verdict. G4 then applies the first
entry's terms to an access only the second authorized:

| # | `resources` | `peers` | `constraints` | `allowances` |
|---|---|---|---|---|
| 1 | none | absent | k | **wide** |
| 2 | `app/pub` | absent | k | none |

- `resource` omitted, the handler touches `app/pub`: dispatch matches entry 1, which covers no path; the path check
  passes at entry 2; G4 applies entry 1's terms, **allowance wide**.
- `resource` `app/pub`: dispatch matches entry 2, and its terms apply, **no allowance**.

Omitting the path is answered under wider terms than naming it, the shape §6.3 item 2 forbids (*"omitting `resource`
is never answered more widely … than naming the prefix would be"*). A constraint entry 2 carries is read through the
same way when an unconstrained entry comes first. **It is §2 item 2's defect at the terms:** two checks over one token,
each satisfied by a different entry. Nor is it only an omitted `resource`: where `resource` is present, a handler can
still touch a path dispatch never saw (§6.3 item 2, *"merge resolving snapshot content into individual writes"*).

**From first principles.** A grant is one conjunction (§2 item 2), so an entry's terms are part of what that entry
authorizes, and they bind the access it authorized and no other. Each access has exactly one authorizing entry, and
it is the one whose terms apply.

**§5.2, G4's paragraph (§10.2) is restated.** It reads:

> **A handler applies the terms of the grant entry that authorized the access `[MUST]`.** Each access has one
> authorizing entry: the first entry of the presented capability's `grants`, in order, that passes every test of the
> check that authorizes it. For the request dispatch admitted, that is `check_permission`'s loop. For a path the
> handler is about to touch, it is `check_path_permission`'s loop for that path, in that check's frame (§6.3 *The
> handler frame*), at the principal's capability (`check_caller_path`'s first check). A handler that applies a grant's
> `allowances` or `constraints` to an access applies that entry's, and to that access only. Any further decision a
> handler makes from the caller's grants, such as a secondary operation like a consult, is made by `check_permission`,
> `check_grant_covers` or `check_path_permission`, never by matching grant fields itself.

The text fixes which entry, not how an implementation obtains it. One that needs the entry for a path takes it from the
same loop that returned ALLOW.

**Where the frames differ, the rule decides by itself.** A query's per-result read is a `system/tree` read (§6.3 *The
handler frame*; `EXTENSION-QUERY` step 6b), so the query and each read are separate accesses with separate entries. The
query applies its dispatch entry's terms (`scope`, `type_scope`, `max_results`) to the query. Each read applies the
tree entry's terms to that read. `scope: content_store` widens which candidates the query ranges over. It does not
widen a read, since a result that has a path still passes the tree check. So a query result is narrowed by both
entries' constraints and widened only by the query entry's allowances. That reading was proposed for this case, and the
rule produces it without a clause of its own. **Today a read has no tree terms to apply:** `EXTENSION-TREE` declares no
`constraint_keys`, so a tree entry that carries `constraints` is skipped (§5.6) and never authorizes a read. Once the
tree handler declares a key, a handler that reaches a tree read cross-frame needs that read's entry, not only its
verdict, and the rule already says so.

### §11.1 The rows

| row | input | expected | control |
|---|---|---|---|
| **G-6** a path the request did not name applies its own entry's terms, in process | the token above; a handler that applies a grant's terms to a path in its own frame; `resource` omitted; the handler touches `app/pub` | **entry 2's terms** | `resource` `app/pub` → entry 2's terms, the same answer |

G-5 is unchanged: it is the cross-frame case, and the query's terms are its dispatch entry's. **Where a peer has no
handler that applies a grant's terms to a path in its own frame, G-6's input cannot occur there**: not applicable, not
a skip.

### §11.2 What moves, per peer, and the ledger

Read on disk 2026-12-07 at the three reference kernels: the handlers that read the dispatch entry are query and
compute. Each applies operation-level terms (query's `scope`, `type_scope`, `max_results`; compute's budget) to the
dispatched operation, and each reaches a path through `check_caller_path` in the `system/tree` frame. **Nothing
moves.** A handler that applies a grant's terms per path in its own frame takes that path's entry from
`check_path_permission`'s loop.

`[MUST]`s: none added or removed; G4 is restated. Seven questions: remove §11 and omitting `resource` is answered under
another entry's terms, wider or less constrained than naming the path. Band A, as §9. `entity-core-formalization`'s
`PathPeersPerAccess` is the model of this text, and `PathPeersG4Covers` and `PathPeersG4OmitTerms` the controls it
closes.

---

## §12 Amendment 3 — 2026-12-07: a reactive re-evaluation applies the terms of the entry its installation matched

**Found building Amendment 1 at three kernels.** §11.2 read the handlers that apply a grant's terms on the explicit
road and recorded *"nothing moves"*. It did not read compute's **reactive** road. There the kernels take a budget from
the installation token three ways. Two take the tightest `system/compute` limit **across every entry** of the token.
One takes the limit of **the entry install matched**. They part when the matched entry is looser than another entry's
constraint. `EXTENSION-COMPUTE`'s `reactive_budget` and `init_budget` read a top-level `constraints` member, which a
`system/capability/token` does not have (§3.6), so the text gave no answer, and each kernel supplied one.

**G4 decides it.** A reactive re-evaluation is a continuation of the access the installation made: the installer's
token authorized `install`, and the re-evaluations run under that authority, not under an access of their own. That
access had one authorizing entry, `check_permission`'s first passing entry at `install`, in `grants` order. Its terms
apply, and no other entry's do (§11: *"applies that entry's, and to that access only"*). Taking the tightest across
every entry only narrows, but it applies terms no entry that authorized the access carries. It answers one token two
ways at two peers, and it is §2 item 2's assembly in the narrowing direction.

**No core text moves.** G4 as §11 restates it already covers the case. `EXTENSION-COMPUTE`'s `init_budget` and
`reactive_budget` are corrected to read the authorizing entry, in `entity-system-architecture`'s proposal folding with
this one. An implementation may record that entry at install or re-derive it with the same check over the same
request, since the token is signed and its order is fixed.

### §12.1 The row

| row | input | expected | control |
|---|---|---|---|
| **G-7** a reactive re-evaluation's budget, in process | an installation token whose first entry authorizes `system/compute` `install` with `max_compute_operations` 1000, and whose second entry, for another resource, carries `max_compute_operations` 10; an expression that costs 50 operations is installed, and a dependency changes | the re-evaluation **completes** (the matched entry's 1000) | the two limits exchanged, so the authorizing entry carries 10 and the other 1000 → `budget_exhausted` at the result path |

### §12.2 What moves, per peer, and the ledger

The reactive budget at the two kernels that take the tightest limit across entries moves to the authorizing entry's
limit. `[MUST]`s: none added. Seven questions: remove §12 and a reactive budget is drawn from entries that authorized
nothing it does. Band A, as §9.

---

## §13 Folded — 2026-12-08

**G1–G4 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.10**, as DRAFT 1 with Amendments 1–3, in one revision with
`PROPOSAL-POST-0.8.4-F-A-MINT-REVOKES-NOTHING-AND-A-WITHDRAWAL-REVOKES-EVERY-ROOT-ISSUED-TO-THE-IDENTITY` and
`PROPOSAL-POST-0.8.4-H-A-CAPABILITY-IS-A-CAPABILITY-TOKEN-AT-EVERY-LINK-OR-THE-TYPE-SEPARATES-NOTHING`. §8's
`EXTENSION-TREE` §8.5 item and the `EXTENSION-QUERY` and `EXTENSION-SUBSTITUTE` pointers (§10.2) fold in
`entity-system-architecture`'s four-sites companion; §12's budget folds in that repository's `EXTENSION-COMPUTE`
proposal.

**The fold condition, as met:**

- **Three ground-up kernels built G1 and G4.** G-1 passes on the wire at all three; G-4 runs in process at all three
  (go `ROUTING-2026-12-07-h-entity-system-architecture-THE-ROUND-CLOSES-G-AND-F-AMENDMENTS-1-AND-2-HOLD-AT-THREE-KERNELS-EXIT-0-AND-FOUR-ITEMS-FOR-THE-FOLD`,
  and every pass since). G-5 to G-7 run in process where their input can occur; G-6 is not applicable at a peer with
  no handler that applies a grant's terms per path in its own frame, which is every kernel read. G-2 and G-3 are
  `EXTENSION-TREE` operations and are skipped under the core profile, so under it G1's only wire row is G-1.
- **Generated implementations:** five peers from one generator built G1 and measure 0 F; none has a handler that applies a grant's terms, so G4 has no site there. One lineage.
- **The model:** `entity-core-formalization`'s `PathPeers` and `PathPeersPerAccess` hold; `PathPeersG4Covers` and
  `PathPeersG4OmitTerms` are the readings Amendment 2 closed.
- **No independent check set has driven these rows.**

**What each item changed:**

| item | sites |
|---|---|
| G1 | §6.3 `check_path_permission`: the `peers` match against `local_peer_id`, in the grant loop between `operations` and `resources` |
| G2 | §5.4, the two-level authorization, item 2 |
| G3 | §1.4 *Where the `peers` dimension is evaluated*, a bullet for the path check; §3.6, the `peers` row's *Reachability* |
| G4 (Am. 2) | §5.2, after the function block: *A handler applies the terms of the grant entry that authorized the access* `[MUST]` |

**Read, and unchanged, folding:** §5.2 `check_permission`'s comment *"When resource is present, the same grant must
match all four dimensions"* (true, and G4 is the statement for the terms); `EXTENSION-SUBSCRIPTION` §2.3,
`EXTENSION-HISTORY` §4.2 and `EXTENSION-COMPUTE` §4.1 inherit G1 through the call.

## Cell disclosure

**Read from:** `entity-core-keystone` `8d0d0631` `2026-12-08` — `tools/scope-cell-table.py` (last changed `b4ef8f68`).

**G1 adds a dimension to `check_path_permission`, so it crosses cells the table does not yet carry.** The table's
layer L2 is `check_path_permission`, with `handlers`, `operations` and `resources` rows and no `peers` row, because the
function had no `peers` test. In the table's own naming, by its L1 `peers` rows:

| cell | state | by |
|---|---|---|
| `L2-PEE-IN-literal` | `driven` | G-1, a grant whose `peers` includes only a literal other than the local peer, on the wire at three kernels and five generated peers; G-4 in process |
| `L2-PEE-IN-bareS` | `driven` | G-1's control: the same grant with `peers` including the bare wildcard is listed |
| `L2-PEE-GX-literal` | `no vector` | — |
| `L2-PEE-GX-bareS` | `no vector` | — |

The four rows belong in the table, which is the anchor's to extend. L1's `peers` cells are unchanged. **G4 crosses no
cell:** it fixes which entry's terms a handler applies, after a relation has answered.
