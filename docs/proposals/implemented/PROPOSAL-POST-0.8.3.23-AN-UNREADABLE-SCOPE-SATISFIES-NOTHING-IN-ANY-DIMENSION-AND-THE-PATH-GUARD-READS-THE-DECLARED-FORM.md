# PROPOSAL — post-`0.8.3.23`: an unreadable scope satisfies nothing in any dimension, and the path guard reads the declared form

**Proposes:** the one core proposal after the hold at `0.8.3.23`. It covers every issue the cohort hit building
`.23`, `EXTENSION-NETWORK` 1.15 and `ENTITY-CBOR-ENCODING` 1.10. There are eight changes. Two close fail-opens that
the text allowed (P-1, P-2), one is a resource bound whose absence became a remote crash at `.23` (P-7), and the
rest pin readings that conformant seats already answer differently (P-3 … P-6, P-8). There is also a list of
items answered by landed text, which change nothing (§3).

**Status:** **FOLDED 2026-10-03 as `ENTITY-CORE-PROTOCOL` `0.8.3.24` + `ENTITY-CBOR-ENCODING` 1.11, at revision
2.** Revision 2 took in the build reports from go and keystone (§5); where it changes an item, the item's text in §1
is the revised text. Folded on the operator's direction once go (relaying rust and py) and keystone had built
revision 1 and no report left a text question open. rust and py build against the folded text.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §1.5, §3.6, §4.7, §4.10, §4.11, §5.2, §5.4, §5.6, §6.2, §6.3, §6.5, §9.1 ·
`ENTITY-CBOR-ENCODING.md` §3.5, §9.2, §10.2.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier (`entity-core-{go,rust,py}`), keystone's generated tier, and the check-set owners.

**Intake (read in full, from each filing seat's own document):**
`ROUTING-2026-10-03-a-entity-system-architecture-the-cohort-built-0.8.3.23-three-green-and-the-rulings-owed-plus-go-found-a-dos-in-its-own-.23` (go @ `eb1eeea`) ·
`ROUTING-2026-10-02-c-entity-system-architecture-rust-is-at-0.8.3.23-1675-0F-against-gos-validator-and-five-issues-three-of-them-readings` (rust @ `cdad3ad`) ·
`ROUTING-2026-10-02-a-py-built-0.8.3.23-tranche-a-is-green-and-the-1.15-gate-cites-a-signal-core-defers` (py @ `79883d5`) ·
`ROUTING-2026-10-02-a-entity-system-architecture-m1-is-built-at-0-8-3-23-the-report-you-asked-for-and-every-gap-we-hit-is-fail-closed-now` (keystone @ `08481795`).
Revision 2 — the build reports against revision 1:
`ROUTING-2026-10-03-c-entity-system-architecture-go-built-the-post-23-proposal-gate-green-and-the-three-seat-measurement` (go, `Tip:` `3422235`; read at `ab75f1a`) ·
`ROUTING-2026-10-03-a-entity-system-architecture-m1-built-the-post-23-proposal-every-p-item-built-and-what-building-it-found` (keystone, `Tip:` `8351ba93`; read at `539888e6`).

**Not in this proposal:** the `EXTENSION-NETWORK` 1.15 ① gate (`SA-PY-68`). That is extension text, so its
proposal is in `entity-system-architecture`:
`PROPOSAL-THE-ACCEPTING-END-WAITS-FOR-A-PING-BECAUSE-THE-OTHER-SIGNAL-HAS-NO-SENDER` (folded as `EXTENSION-NETWORK` 1.16).

---

## §0 The items, and who moves

| id | change | from | who changes code |
|---|---|---|---|
| **P-1** | An ill-typed scope makes its grant satisfy nothing, in **every** dimension, at every matcher and at `scope_subset`. A present `null` `constraints`/`allowances` is absent. | keystone S-1, S-2, S-3 | ⛔ **every seat: probe first** (§1 P-1). keystone already done |
| **P-2** | At mint, an ill-typed requested grant in any dimension is `400 invalid_request` | keystone U-4 | keystone (haskell/lean vs the rest); core seats to report |
| **P-3** | §5.4's `.21` guard fires only on a key_type with a **declared** canonical form; "allocated" is pinned | go R1, rust §3.1, py `SA-PY-69`, keystone §1 + U-3 | **keystone's five peers.** go, rust and py already ship this |
| **P-4** | Both `hello` legs carry `timestamp`. The initiator abandons on a response hello that fails §3.8 | rust §3.2 (go R2) | go (initiator check). rust already does it |
| **P-5** | Address before authentication covers an invalid path: pre-establishment → `400 invalid_path`. §6.5 gets its missing arm | keystone S-4, I-8 | keystone (unauthenticated arm) |
| **P-6** | The `invalid_request` / `non_canonical_ecf` line is RFC 8949 **well-formedness**. `undefined` and unassigned simple values are not ECF | keystone U-1, rust §3.4 | rust (`undefined`); keystone (invalid UTF-8); others to report |
| **P-7** | A received-nesting-depth bound is a §4.10 **MUST** | go §3.1, py §4.1 | seats with a recursive receive-path walker. go and py fixed; rust's is iterative |
| **P-8** | The policy path's Base58 form must be canonical. Refusal codes are named, and `invalid_peer_pattern` is not one | keystone U-2, py §2.2 | go and py (code), keystone (refuse at all) |
| editorial | §3.6's id-scope prohibition list is about id-scope, not a description of §5.4 | rust §3.3 (go R3) | none |

---

## §1 The changes

### P-1 — an unreadable scope satisfies nothing, in every dimension `[MUST]` — fail-open

**Input (keystone, driven over the wire on three of their peers):** a signed capability with
`{operations: {include: ["*"], exclude: [7]}}` read a tree entry and got **200**. With `exclude: "delete"` (not an
array), the same peers allowed `delete`. The same shape on `handlers` and `resources` behaved the same way.
Through a delegation chain, a parent with `operations.exclude: "delete"` lost the exclude, so a child with
`{include: ["*"]}` passed `scope_subset`. Driven on lean with the leaf presented: **200**.

**Why the text allowed it.** `0.8.3.21` stated readability for **`peers` only** (`peers_scope_readable`; §3.6 rule
2). For the other three dimensions the pseudocode iterates `scope.exclude` as if it were an array and is silent on
anything else. Filter-and-continue is the natural implementation, and it **narrows an include but widens through
an exclude**. That is the 0.8.2.21 sentinel shape again (*fail-closed in one position, fail-open in the other*),
reached through the type of the value instead of the value. All five of keystone's generated peers did it. **The
core tier has not reported whether it does** (go's earlier "clean" was about `peers` only).

**First principles.** `0.8.3.21` already gives the reason in the `peers` rule, and it is not specific to `peers`:
*a received capability is signed and is not repaired; authority is never computed from a scope the verifier cannot
read.* A granter who wrote `exclude: "delete"` made their intent legible, and a verifier that discards it grants
what the granter refused.

**Proposed text (revision 2).** §5.2, replacing `peers_scope_readable` with two predicates. **Readability is a
precondition on the whole grant**, checked before any dimension is matched, at every algorithm that decides
authority from a grant. Revision 1 called it inside `matches_scope`, which never runs for `resources` when a
request carries no resource (keystone G-1), and it reached only dimensions that were present (G-2, below).

```
scope_readable(scope, is_peers):
  ; 0.8.3.24. A scope is readable when it is a map whose include is an array
  ; of text strings and whose exclude, if present and not null, is too. On
  ; `peers` every value is also "*" or a peer-id (§3.6). An absent scope is
  ; not a map.
  if scope is not a map: return false
  if scope.include is not an array: return false
  if scope.exclude is present and not null and not an array: return false
  for p in scope.include + (scope.exclude or []):
    if p is not a text string: return false
    if is_peers and p != "*" and not is_canonical_peer_id(p): return false
  return true

grant_readable(grant):
  ; 0.8.3.24. A grant a verifier cannot read satisfies nothing, WHICHEVER
  ; dimension and WHICHEVER position carries the defect: an unreadable
  ; exclude must not carve out nothing, an unreadable include must not
  ; grant, and a missing required dimension must not be skipped. A received
  ; capability is signed and is not repaired. A present null on an optional
  ; field is absent (§1); on a required dimension it is unreadable.
  if grant is not a map: return false
  for scope in [grant.handlers, grant.resources, grant.operations]:
    if not scope_readable(scope, false): return false   ; required, no default
  if grant.peers is present and not null:
    if not scope_readable(grant.peers, true): return false
  for m in [grant.constraints, grant.allowances]:
    if m is present and not null and m is not a map: return false
  return true
```

**Call sites.** `check_permission`, `check_grant_covers` (§5.2) and `check_path_permission` (§6.3) open their grant
loop with `if not grant_readable(grant): continue`; the per-dimension `peers_scope_readable` call is removed.
Listings inherit it through `check_caller_path`, which is how haskell's listing leak is closed (keystone I-2).
`grant_subset` (§5.6) opens with `if not grant_readable(child_grant) or not grant_readable(parent_grant): return
false`. **The test is per grant pair** (G-5): an unreadable child grant is covered by nothing, so the link fails;
an unreadable parent grant covers nothing, but a readable sibling parent grant may still cover the child. That is
the dispatch rule, applied unchanged to attenuation: one unreadable grant in a token does not void a readable
sibling. A whole-link reading also fails closed, but it would make attenuation stricter than dispatch for no
security gain.

**A missing required dimension is unreadable** (keystone G-2, fail-open). §3.6 declares `handlers`, `resources`
and `operations` without `optional: true` and gives them no default; only `peers` has one. Four of keystone's five
read a missing dimension as an empty scope. That fails closed where the dimension is consulted and **open where it
is not**: a grant with no `resources` authorized an EXECUTE carrying no resource, 200 on four of five. Revision 1's
*"the defaults are readable by construction"* covered `peers` only.

**`null` (keystone S-3, G-3).** A present CBOR `null` on an optional field (`peers`, `exclude`, `constraints`,
`allowances`) is absent, by §1, so `peers: null` takes its default. On a required dimension it is unreadable.
Taking null as absent never fails open: a parent's `null` imposes nothing a child can drop, and a child's `null`
under a constrained parent is missing the parent's keys and fails.

**`constraints` and `allowances`.** A present, non-null value that is not a map makes the grant unreadable. go
found its query handler dropping a non-map `constraints` narrowing and returning the restricted type (go `-c` §2);
that is this rule reached through the narrowing fields.

**The received `grants` list** (keystone G-4). A received token whose `grants` is absent or not an array holds no
grants. An element that is not a map is an unreadable grant.

§3.6 gains one paragraph stating the rule for every dimension (mint and comparison), and the `peers` rule 2 is kept
as its instance.

**What each seat does.** ⛔ **Before anything else in this proposal, drive keystone's three inputs against your own
peer:** `exclude: [7]` and `exclude: "delete"` on each of `operations`, `handlers` and `resources`, at dispatch and
as a parent link in a delegation chain. A peer that answers 200 has a live fail-open: fix it now, whatever the fold
date. Report each one with its result.

### P-2 — at mint, an ill-typed requested grant is `400 invalid_request`

§3.6 rule 1 names the mint codes for a bad `peers` value only. Keystone's peers answer an ill-typed `operations`
or a non-map `constraints` in a *requested* grant with `403 scope_exceeds_authority`, which only happens because
it fails the subset bound. A `peers` value that is not a map at all mints `400` on two of their peers and fails at
dispatch on three. **Nothing fails open, but the code is not uniform**, and §4.7's remedy rule decides it. The
request is malformed and the caller's fix is to send a well-typed grant, not to obtain more authority.

**Proposed text (revision 2), §3.6:** *"`configure`, `request` and `delegate` MUST refuse a request whose `grants`
is absent or not an array, or carries a grant that is not readable (§5.2 `grant_readable`): `400 invalid_request`.
The test runs before the subset bound, so `403 scope_exceeds_authority` is reserved for real excess. A grant
unreadable **only** because a `peers` value decodes as a peer-id in a form §1.5 does not admit is `400
unsupported_key_type`; with any other defect present, `400 invalid_request`."*

Revision 2 adds the `grants` list itself (keystone G-4: an empty token minted, or an empty policy stored, on four
of their five, and swift answered with a code in no specification) and pins the order for an input carrying both
defects (G-6), which is the order all five of keystone's peers already give. The readability test includes the
missing-dimension case of P-1, so a grant with no `resources` is `400` at mint.

### P-3 — §5.4's `.21` guard reads the declared form, not "decodes" (R1 · `SA-PY-69` · keystone §1, U-3)

**The two readings meet on one input**, the check set's synthetic foreign peer-id
`1HtVqLgPqkScVxjVN8VFGFiH7T2P3aSDwJxQ8DGEoooo2z` (key_type `0x00`, hash_type `0x38`):

- go, rust and py implement the **narrow** guard. rust shipped the literal one first and measured 6 vectors red; py
  measured 8. They pass.
- keystone's five generated peers implement the **literal** guard. They refuse the fixture `400 invalid_path`,
  measure `5F`, and ask for the fixture to be re-keyed.

**First principles: the narrow reading is right, and the fixture stays.**

1. **The harm `.21` closes is a second spelling of a known key.** That is decidable only for a key_type whose
   canonical form is known. For a key_type with no declared form, there is no "form §1.5 does not admit" for the
   segment to be in.
2. **§1.4's universal address space addresses identities this peer cannot verify.** A path is an address, not an
   authentication. Refusing a stranger's namespace because this peer does not recognise its algorithm makes
   *"can this peer address X"* depend on the local key-type table. **And it is an agility regression:** under the
   literal reading, an older peer refuses every path rooted at a future algorithm's peer-ids (rust §3.1, point 2).
3. **What "allocated" must mean is therefore fixed by what the guard can know.** §1.5's canonical-form table
   **declares the form for every code it lists, reserved ones included** (*"fixed in advance for reserved ones so
   that allocation needs no second decision"*). Knowing the form is a fact about the **protocol version the peer
   implements**, not about which algorithms it can sign or verify. A peer that implements only Ed25519 still knows
   Ed448's canonical form and refuses its non-canonical spelling.

**Proposed text, §5.4 `validate_absolute_path`:**

```
  ; 0.8.3.24: a segment whose key_type has a DECLARED canonical form (§1.5's
  ; canonical-form table) and carries any other hash_type names no peer.
  ; A key_type with no declared form is left to is_peer_id above: the
  ; universal address space addresses identities this peer cannot verify
  ; (§1.4), and §1.5's agility path requires it.
  if decode_peer_id(segments[0]) decodes as (kt, ht, _)
     and has_declared_form(kt) and ht != canonical_hash_type(kt):
    return error("non-canonical peer_id segment")
```

`has_declared_form(kt)` is true exactly for the codes in §1.5's canonical-form table of the implemented protocol
version: today `0x01`–`0x0A` and `0xFE`. §1.5's one-form paragraph gets the same qualifier on its path clause
(*"…as the first segment of an absolute path, where the key_type has a declared form, it fails
`validate_absolute_path`"*). That is `L23`: every home of the rule.

**`is_canonical_peer_id`'s "allocated" (keystone U-3), at the other sites** (a `peer_id` field, a `peers` value,
mint). Those sites ask whether the value **is** a peer-id, which is a stricter question than whether a path is
addressable. Pin: *allocated* means listed in §1.5's seed table with a status other than **Reserved**, so
experimental codes, `0xFE` included, are allocated. §1.5's existing sentence still lets a peer refuse a code it does
not implement as `400 unsupported_key_type`. Keystone's reading (`0xFE` excluded) is therefore the refusal arm of a
conformant pair and does not need to move. ⚠ It does make a grant naming an `0xFE` peer satisfy nothing there.
That only matters in agility test deployments, and it is recorded here so nobody reads it as a divergence.

**The declared form fixes the digest length too (revision 2, keystone U-1).** `is_canonical_peer_id` checked the
`hash_type` and not the digest, so `Base58(0x01 0x00 ‖ 4 bytes)` was canonical by the predicate though it names
no Ed25519 key, and it minted inside a grant's `peers` on all five of keystone's peers. §1.5's table already fixes
the length: the public-key size for identity-multihash, 32 bytes for SHA-256-form. Pin it once:

```
in_declared_form(kt, ht, digest):
  ; 0.8.3.24. The one form §1.5's table declares for kt: its canonical
  ; hash_type, and the digest length that hash_type fixes -- the
  ; public-key size for identity-multihash (0x00), 32 bytes for
  ; SHA-256-form (0x01).
  return ht == canonical_hash_type(kt) and len(digest) == declared_digest_length(kt)
```

`is_canonical_peer_id` returns `in_declared_form(...)` for an allocated key type, and the path guard above refuses
a declared-form key type whose segment is not `in_declared_form`. Both arms fail closed, and the change removes a
cross-peer split: a peer that checks the length refuses at mint, one that does not mints a grant naming nobody.

**What moves:** keystone's five peers take the narrow guard, and their `5F` should then return to `0F` at the pin
with no fixture change. **The fixture is not re-keyed.** It is now the witness for clause 3 (§4 C-4). If go wants
the foreign-namespace checks to also exercise a canonical foreign id, that is an *added* check, not a replacement.

### P-4 — both `hello` legs carry `timestamp`, and an initiator abandons a response that fails §3.8 (R2)

§3.8 declares `timestamp` on `system/protocol/connect/hello` without `optional: true`, and **both legs are `hello`
entities**, so the responder's hello is bound to carry it. That much is already the text, and all three core seats
emit it on both legs. What the text does not say is what an initiator does with a response that omits it. §4.7
step 4 is the responder's refusal of a *request*, and an initiator has no request to refuse.

**First principles, from this cohort's own incident.** rust↔rust passed in both directions while rust omitted the
member, **because neither end enforced it**, and the gap was invisible until a different implementation dialled in
(rust §1.1). A rule that only one end of a handshake checks lets two permissive peers agree on a defect. **Make the
initiator check it too.**

**Proposed text, §4.7 step 4, appended:** *"Both legs of `hello` are `hello` entities and §3.8 binds each. An
initiator that receives a `hello` response failing §3.8's declarations MUST treat the handshake as failed and
close. No coded frame is owed: it is answering no request."*

**What moves:** go (its initiator does not check today, by go's own account). rust already refuses. py to report.

### P-5 — address before authentication covers an invalid path, and §6.5 gets its missing arm (keystone S-4, I-8)

§4.7's *address is evaluated before authentication* table has rows for own and foreign namespaces, and no row for a
path that is **neither**, one whose first segment fails `validate_absolute_path`. §6.5's chain says *"Canonicalize
URI path"* and gives that step no failure arm, which is how four of keystone's five reached handler resolution and
answered `404`.

**First principles: §4.7's own argument decides the pre-establishment row.** *"A `401` directs the caller to
authenticate and retry, and for [this] address that retry cannot succeed at any authentication state."* That holds
for an invalid path exactly as for a foreign one. It is a property of the frame, so evaluating authentication first
can only mislead. **This goes against keystone's chosen answer** (unauthenticated invalid path → `401`), and that is
the point of the proposal stage: keystone, if you have a reason the `401` is better, amend this item.

**Proposed text:**
- §4.7's address table gains a row: *pre-establishment EXECUTE whose path fails `validate_absolute_path` →
  `400 invalid_path`*, ordered before the foreign-namespace row.
- §6.5, after *"Canonicalize URI path"*, gains the arm *"`validate_absolute_path` fails → `400 invalid_path`"*,
  before *"Reject if peer_id != local_peer_id"*. On an **established** connection the order stays as it is:
  `verify_request` first (a `401` there is about this frame's signature, which a retry can fix), then the address.
- **Revision 2 — §6.5 draws the connection-state gate it omitted (keystone I-1).** All five of keystone's peers
  served a signed non-connect EXECUTE on a connection that never completed the handshake (200; two minted a
  token). §4.2 and §4.7's 0.8.2.5 note have required `401` since 0.8.1. But §6.5's chain goes from the connect
  branch straight to `verify_request`, so an implementer building from the chain never meets the gate. That is
  not a new obligation, so this adds no rule. §6.5 gains a *"Connection established?"* step after the connect
  branch: if not, §4.7's address table answers (connect → handler; invalid path → `400 invalid_path`; foreign →
  `400 invalid_request`; otherwise `401 authentication_failed`).

### P-6 — the `invalid_request` / `non_canonical_ecf` line is well-formedness, and `undefined` is not ECF (keystone U-1, rust §3.4)

§4.7's partition is *"malformed frame → `invalid_request`; decodes but not canonical → `non_canonical_ecf`"*, and
the text never says what *decodes* means for inputs it does not list. **The seats disagree on at least one input,
and it is the one that matters.** rust admits `{"v": undefined}` (`0xF7`) as canonical (§3.4 of their packet),
while keystone's five refuse it `non_canonical_ecf`. On the remaining inputs (invalid UTF-8, duplicate map keys,
unassigned simple values, `f8` below 32) the core tier has not reported.

**Proposed line: RFC 8949 §3 well-formedness.** Every CBOR library implements that test, and it matches the
remedy split. **Not well-formed** (truncated, including after a tag head; reserved additional-information values
28–30; a two-byte simple value below 32) → `400 invalid_request`. **Well-formed but not ECF** → `400
non_canonical_ecf`: a tag, an indefinite length, a non-minimal head, a non-shortest float, a non-canonical NaN,
keys out of order, **duplicate keys**, **invalid UTF-8 in a text string**, **`undefined`**, and any **unassigned
simple value**.

**`undefined` comes out of ECF.** ECF §3.5 lists it as *"SHOULD NOT use"*, but no ECF type maps to it (the type
table has `primitive/null` and `primitive/bool`), and rust measured that it does not survive a decode-and-rebuild
through their codec. With re-encode-and-compare as the detection mechanism (ECF §9.2), whether it is admitted then
depends on the decoder's in-memory representation, which is a cross-peer divergence by construction. **Proposed
ECF text:** §3.5's row becomes *"`F7` undefined — not an ECF value; encoders MUST NOT emit it; decoders refuse it
(§9.2)"*. §9.2 gains the class list above, cross-referencing core §4.7, which remains the code's home.

⚠ **This item has the most freedom in the proposal.** Invalid UTF-8 and duplicate keys are both RFC 8949 *validity*
failures, keystone split them across the two codes, and putting both in `non_canonical_ecf` means keystone moves
on UTF-8. If a seat's decoder cannot tell invalid UTF-8 apart from a malformed frame, say so in your report. That
would be evidence for the other line. **rust:** `undefined` stops being the teeth-bearing fidelity fixture you
offered (§3.4). It becomes a refusal vector instead, so the `.23`-era fidelity checks need another candidate.

**Revision 2 — the line stands, and the evidence the item asked for came back.** Keystone: all five decoders tell
invalid UTF-8 apart from a malformed frame in one pass, because a text string's length is fixed by its head and a
truncation fails the length check before the UTF-8 test runs. Planting *"the decoder admits `f7`"* changed nothing
on the wire on four of five, because re-encode-and-compare still refused it, and swift cannot represent `undefined`
at all. Whether `f7` is admitted is therefore a property of the in-memory model, as argued above. go measured its
own receive boundary: it admits `undefined`, refuses duplicate keys `non_canonical_ecf`, catches invalid UTF-8 at
decode (a different code class), and refuses `f8 18` as `non_canonical_ecf` where this line says `invalid_request`.
Every go delta is a code class and none is accept-versus-refuse. go and rust move on `undefined`, and go moves on
the two code classes.

### P-7 — a bound on received nesting depth is a §4.10 MUST

`.23` moved the whole-frame canonical check onto the raw receive bytes, **ahead of** the decoder's own depth limit.
go's scanner and py's validator recursed once per nesting level, and the sender chose the depth. go measured a
~16 MiB nested frame crashing the process before authentication. py measured a ~20 KB, 20 000-deep nest killing
the connection with no coded frame. **A crash was already non-conformant** (§4.9; §4.10 *"MUST NOT crash"*), so
the text does not fail open here. What it lacks is the declared bound that makes the obligation checkable. ECF
§10.2 has *"Maximum nesting depth: 64 levels … SHOULD"*, and nothing in core binds it at the boundary where `.23`
put the walk.

**Proposed text, §4.10, new item (d):** *"**Maximum received nesting depth (MUST).** A peer MUST enforce a finite,
declared bound on the nesting depth of a received frame, and MUST enforce it at or before **every** walk of the
received bytes, including the canonical-form check, so that no walk's cost or stack depth is chosen by the sender.
A frame exceeding it is refused `400 invalid_request`: the frame is well-formed, but the responder cannot act on it
as a request (§4.7). It is a pre-admission refusal (§4.11)."* Add `64` to the recommended-defaults table. ECF §10.2
points to core §4.10(d) instead of restating it as a SHOULD.

**Revision 2 — correlation, and what the bound counts (keystone §2 P-7).** ECF key order puts `request_id` after
`params`, so a frame nested past the bound inside `params` cannot reveal its id without walking past the bound.
**A `request_id` reachable only past the bound is not "available" (§4.11)**: the refusal is then a best-effort
uncorrelated frame, and that is conformant. Depth counts each array, map and tag head, outermost item = depth 1,
which is how keystone's five measure it. The bound is declared by the peer and is not pinned. The count convention
matters only to a check that drives *"exactly at the bound"*, and C-1 does not.

### P-8 — the policy path's Base58 form is a peer-id, and its refusal codes are named (keystone U-2, py §2.2)

§6.2 admits a Base58 peer-id at `system/capability/policy/{peer_pattern}` (the pre-contact form). §1.5's `.21`
paragraph says *"refuse one wherever a peer-id is presented"*, but its list of positions omits this one. Today:

- go's check set asserts `400 invalid_peer_pattern` for a SHA-256-form Ed25519 `peer_pattern` at `configure`, and
  go and py emit it. **`invalid_peer_pattern` is defined in no specification.** It is a synonym of
  `invalid_request`, which §4.7 forbids minting.
- keystone's five accept the entry. It can never match, because lookup keys on the canonical remote id. That makes
  it a policy an operator believes is in force when it is not.

**Proposed text:** §1.5's position list gains *"as the Base58 form of a policy `peer_pattern` (§6.2), refused at
`configure` `400 unsupported_key_type`"*. §6.2 gains *"`configure` MUST refuse a `peer_pattern` that is none of the
three forms `400 invalid_request`"*, which covers partial prefixes, slashes and the empty string. **Revision 2
(keystone U-2):** the hex form's length is that of the **active** `content_hash_format` (§4.5a keeps one per
peer), so a 98-character hex entry on a SHA-256 peer is none of the three forms. It could never match, for the same
reason a non-canonical Base58 entry cannot. **What moves:**
go and py change the code. go's check `policy_dual_form.poldf_configure_sha256_form_peer_pattern_rejected` moves
to `400 unsupported_key_type`. keystone refuses at all.

### Editorial — §3.6's id-scope prohibition list (rust §3.3, go R3)

At the id-scope pattern grammar (§3.6) and in `scope_value_matches`' comment, after *"no peer-relative…
qualification"*, add: *"These are prohibitions on id-scope. They do not describe §5.4's path matcher, which does
define an interior peer-wildcard (`/*/…`, `matches_pattern`)."* rust built four Tranche A cells on the inverted
reading. Its cells failed closed, but an implementation that made the same mistake would under-grant silently.

---

## §2 Version and fold

One fold, after the seats report against this draft: `ENTITY-CORE-PROTOCOL` `0.8.3.24` and `ENTITY-CBOR-ENCODING`
1.11. **Each item may be amended here** if building it turns something up. ⛔ **P-1 is the one exception to
"build, then fold":** a seat that finds it fails open fixes its code **now**. The text change waits for the fold,
because building it does not need the text. **Revision 2 adds two inputs to that exception:** a grant **missing**
`resources` or `operations` presented with a resource-less EXECUTE (P-1, G-2), and a signed non-connect EXECUTE on
a connection that has not completed the handshake (P-5, I-1). Both were 200 on keystone's peers, and the core tier
has not reported either.

## §3 Answered by landed text — no change

- **py: *"`/*/interior` on `handlers` is an exclude that cannot fire."*** The text has it firing.
  `scope_value_matches`' path-scope arm canonicalizes **both** the value and the pattern, so `handler_pattern =
  "system/tree"` becomes `/{local}/system/tree` and `/*/system/tree` matches it. py's `check_path_permission` (py
  `dev` @ `79883d5`, `entity_core/capability/checking.py`) passes the raw `handler_pattern` and the raw scope
  patterns to `matches_pattern` without canonicalizing either, so **at py an absolute `handlers` exclude does not
  fire: a fail-open in py's code, not in the text.** The same goes for `exclude: ["/{local}/system/tree"]`. No
  seat's Tranche A cell discriminates it, because every seat drove an absolute-path handler value. See §4 C-5.
- **NETWORK 1.15 ③ (go):** *"An implementation MUST demote within this bound."* It is a ceiling. go's ≈120 s is
  conformant.
- **`SA-PY-53`:** `0.8.2.24` already rules that an id-scope literal is a literal (`*/apply` excludes only an
  operation of that name). `/*/put` is the same case.
- **§4.11 correlation:** *"correlated by `request_id` where the id is available"* is the rule, and a non-canonical
  frame decoded, so its id is available. rust and py fixed their seats, and go was already correlating. The text
  is right; the gap is in the check set (C-2).
- **Tranche A arm counts (49 / 50 / 56):** construction, not disposition. Keystone drops the six structurally
  one-sided arms, rust and py add neighbouring-grant controls, and go reports 49. **No seat asserts a disposition
  another seat contradicts.**
- **keystone §1, *"re-key the fixture"*:** withdrawn by P-3.

## §4 What the check set must drive (requirements — the check-set owner builds them)

| id | requirement | why |
|---|---|---|
| C-1 | A frame nested past the peer's declared bound → `400 invalid_request`, and **a following request on the same peer succeeds**. ⛔ **Drive a nest sized to the peer's frame limit**, not a "large" one (revision 2) | P-7. A status-only row cannot see a crash, so assert the peer survives. Keystone: a 20 000-deep nest was refused cleanly by all five, including the two that crashed at the frame limit |
| C-2 | Non-canonical frame → `400 non_canonical_ecf` **correlated by `request_id`** | two seats emitted it uncorrelated, and a socket-reading prober passes that |
| C-3 | One vector per P-6 member, each on its side of the line | five generated decoders each admitted a different subset (keystone I-5); ECF Appendix E has no non-tag `decode_reject` vector |
| C-4 | A path rooted at a no-declared-form key_type is addressable; a declared-form key_type with a non-canonical hash_type → `400 invalid_path` | P-3, both arms. The second already exists as `peer_canon_2` |
| C-5 | A **relative** `handler_pattern` against an absolute `handlers` include and exclude (`/*/x`, `/{local}/x`), both arms | §3, item 1. No current cell discriminates it |
| C-6 | keystone's ill-typed-scope inputs, per dimension, at dispatch over the wire, as a parent link, **and at a listing** (revision 2) | P-1; keystone I-2 leaked through a listing |
| C-7 | `configure` with a non-canonical Base58 `peer_pattern` → `400 unsupported_key_type` | P-8 |
| C-8 | A `hello` response without `timestamp` → the initiator closes | P-4. It needs a responder-side harness, so mark it *authored, not yet exercised* until one exists |
| C-9 | A signed, covered non-connect EXECUTE **before `hello`**, and **after `hello` without `authenticate`** → `401 authentication_failed` | revision 2, keystone I-1. Every one of keystone's five passed the pinned set while serving it, because the set always handshakes |
| C-10 | A grant **missing** `resources` (and one missing `operations`) against an EXECUTE with no `resource` → denied; the same grants at mint → `400 invalid_request` | revision 2, P-1/P-2 (keystone G-2) |
| C-11 | Per-pair attenuation: a parent with one unreadable and one readable grant covering the child → **verifies**; a parent whose only covering grant is unreadable → fails | revision 2, P-1 (keystone G-5) |
| C-12 | A `peers` value of an allocated key type in its canonical `hash_type` with the wrong digest length → `400 unsupported_key_type` at mint; in a received grant it satisfies nothing | revision 2, P-3 (keystone U-1) |

## Cell disclosure

**Read from:** `entity-core-keystone` `539888e6` `2026-10-03`, `tools/scope-cell-table.py` (146 cells: L1
`check_permission`, L2 `check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector
column is the table's own source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L1-PEE-IN-literal` | `no vector` | P-1 moves the `peers` readability test from `peers_scope_readable` into `grant_readable`, with the same outcome. P-3 (U-1): a literal of an allocated key type with the wrong digest length is now not a peer-id, so the grant satisfies nothing |
| `L1-PEE-IN-trailingS` | `no vector` | predicate moved; outcome unchanged |
| `L1-PEE-IN-bareS` | `no vector` | predicate moved; outcome unchanged |
| `L1-PEE-IN-path-formstring` | `no vector` | predicate moved; outcome unchanged (already unreadable at `0.8.3.21`) |
| `L1-PEE-GX-literal` | `no vector` | as `L1-PEE-IN-literal`, in the exclude position |
| `L1-PEE-GX-trailingS` | `no vector` | predicate moved; outcome unchanged |
| `L1-PEE-GX-bareS` | `no vector` | predicate moved; outcome unchanged |
| `L1-PEE-GX-path-formstring` | `no vector` | predicate moved; outcome unchanged |

**No cell, and a requirement on the check set:** P-1's precondition sits **ahead of** every cell of every layer, on
an axis the table does not have: whether the grant is well-typed and whether each required dimension is
present. For a readable grant no cell's outcome changes. For an unreadable one, every cell answers *satisfies
nothing*. C-6, C-10 and C-11 (§4) are the vectors for that axis, and none exists today. **No cell:** P-2 (mint),
P-3's path guard, P-4 to P-8 and the editorial item. The table enumerates scope evaluation, not admission,
handshake, encoding or policy configuration.

## §5 Revision 2 — what building revision 1 found

go built its share and re-measured rust and py against its gate. Keystone built every item on its five M1 peers.
**No seat amended an item because it could not be built as written, and no two reports contradict each other.**
Results are as the seats report them, not re-taken here: go `1675 · 0F · 0S · 0W`; rust `1675/1657P/15W/3F` and py
`1675/1655P/15W/4F/1S` against go's tightened gate (the three reds at each are P-8's code, still emitted as
`invalid_peer_pattern`); keystone M1 `797 · 347P/336W/0F/114S` ×5 on the pinned 797-check set. That last result is
P-3's prediction: `5F → 0F` with no fixture change. None of the proposal's items is visible to the pinned set, so
the evidence for each item is the seats' own tests with planted defects.

| filed as | finding | disposition in revision 2 |
|---|---|---|
| keystone G-1 | P-1's prose says *every* dimension; its pseudocode ran inside `matches_scope`, which `resources` skips with no resource | **P-1** — readability is a per-grant precondition (`grant_readable`) |
| keystone G-2 | ⛔ **fail-open**: a grant **missing** `resources` authorized a resource-less EXECUTE, 200 on four of five | **P-1/P-2** — a missing required dimension is unreadable. **Every seat probes it now** (§2) |
| keystone G-3 | `peers: null` read two ways | **P-1** — null on an optional field is absent; on a required dimension, unreadable |
| keystone G-4 | `grants` absent, not an array, or holding a non-map | **P-2** — `400 invalid_request` at mint; a received one holds no grants |
| keystone G-5 | unreadable parent grant beside a readable sibling | **P-1** — per grant pair (C-11) |
| keystone G-6 | order for unreadable dimension + non-canonical `peers` | **P-2** — `invalid_request` |
| keystone U-1 | `is_canonical_peer_id` pins no digest length | **P-3** — `in_declared_form` checks it (C-12) |
| keystone U-2 | policy hex form at 98 characters on a SHA-256 peer | **P-8** — the active format's length; any other is none of the three forms |
| keystone I-1 | signed request served before the handshake, all five (impl, fixed) | **P-5** — §6.5 draws the state gate it omitted; no new rule (C-9) |
| keystone I-2 | haskell listing leak past an unreadable `peers` (impl, fixed) | **P-1** — `check_path_permission` takes the precondition too |
| keystone I-3 | go-generated dialer has no deadline | keystone's; no text |
| keystone §2 P-7 | refusal uncorrelated because `request_id` sorts after `params` | **P-7** — an id past the bound is not available; conformant |
| keystone §2 P-7 | 20 000-deep refused everywhere; frame-limit nest crashed two | **C-1** sharpened |
| keystone §2 P-6 | decoders can tell invalid UTF-8 apart; `f7` admission is a representation property | **P-6** stands |
| keystone §5 | correction: go and ocaml minted ill-typed requested grants; `configure` stored them on all five | received; P-2 is the remedy |
| go §2 P-1 | fail-open in go's `constraints` consumption (impl, fixed) | **P-1** — non-map `constraints`/`allowances` makes the grant unreadable |
| go §2 P-2 | go does not refuse a non-map `constraints` at mint | go moves at the fold |
| go §2 P-5 | pre-establishment invalid-path code not re-probed | go owes it; text unchanged |
| go §2 P-6 | measured: `undefined` admitted; UTF-8 and `f8 18` in other code classes | go moves at the fold; text unchanged |
| go §2 R4 | go's accepting end gated on a per-connection registration; now gates on the ping | NETWORK proposal — all three ground-up seats now gate on the ping |
| go §3 | py: a mis-keyed resolved `included` entry answered 200 | py's code (§1.8 is already a MUST); routed by go |
| go §3 | py `concurrency.t2_1_sustained_load` timing flake | not a finding |
