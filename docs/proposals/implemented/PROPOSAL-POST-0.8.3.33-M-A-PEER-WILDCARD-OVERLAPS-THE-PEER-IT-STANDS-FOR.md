# PROPOSAL — post-0.8.3.33 -M: a peer wildcard overlaps the peer it stands for

**Status:** IMPLEMENTED — folded at `ENTITY-CORE-PROTOCOL` 0.8.3.36 (2026-11-25; §9), as DRAFT 2 with Amendment 1. Was: DRAFT 2 — 2026-11-20 (§7), for build; it folded when two seats had built it and the §5 rows agreed.
**Tier:** core.
**Requirement:** a pattern target is admitted only if no grant exclude it overlaps is left uncovered. **Overlap is
decided by the same reading of `/*/` that matching uses.**
**Origin:** `entity-system-architecture`'s architecture survey (2026-11-19), reading the reference implementations'
transcriptions of §5.2 against the text. All three transcribe `patterns_overlap` exactly, so the defect is the text's.
**Layer:** §5.2 (`patterns_overlap`, and a helper beside it). §6.3's *pattern subject* rule is an instance and its text
does not change.
**State:** one function corrected. **No new type, no new wire field, no new status code.**
**Term:** none new.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **M1** | **`patterns_overlap` reads the peer wildcard as `matches_pattern` does `[MUST]`.** When either operand begins `/*/`, overlap is decided on what follows the first segment of both | §5.2 |
| **M2** | **The function's error direction is stated.** A wrong `true` refuses more than it must; a wrong `false` admits what a grant excludes. An implementation MAY answer `true` more often than this function does, and MUST NOT answer `false` more often | §5.2, the function's comment |
| **M3** | **A concrete operand is answered by `matches_pattern` `[MUST]`** (DRAFT 2). A concrete path overlaps a pattern exactly when the pattern matches it, so this arm is exact. It keeps an exact path and its own subtree (`/{P}/a` and `/{P}/a/*`) disjoint, as §5.4 already makes them | §5.2 |

## §1 The defect

§5.4's matcher gives `/*/` a meaning: *"Peer wildcard: /*/rest — match any peer's subtree"*. It strips the first segment
of the path and matches the rest. §5.2's `patterns_overlap` gives it none. It strips a trailing `/*` from each operand
and compares the remainders as character prefixes, so `*` in the peer position is compared as the character `*`.

`check_resource_scope`'s pattern arm uses that function to find the grant excludes a pattern target carves into. For
each grant exclude that does **not** overlap, it `continue`s. **An exclude it wrongly finds disjoint is skipped, and
the target is admitted over the paths the exclude names.**

**Trace 1, a cross-peer exclude.** The grant's `resources` has include `/*/*` and exclude `/*/secret/*`. The target is
the pattern `/{P}/secret/*`, with no caller exclude.
- `is_covered_by("/{P}/secret/*", ["/*/*"])` gives `matches_pattern("/{P}/secret/*", "/*/*")`. That recurses to
  `matches_pattern("secret/*", "*")`, which is **true**. The target is covered.
- `patterns_overlap("/{P}/secret/*", "/*/secret/*")` compares `/{P}/secret` with `/*/secret`. Neither is a prefix of
  the other, so it returns **false** and the arm `continue`s.
- `check_resource_scope` returns **true**.

**Trace 2, the same hole the other way round.** The grant has include `/*/*` and exclude `/{P}/secret/*`. The target is
`/*/secret/*`. The target is covered. `patterns_overlap` compares `/*/secret` with `/{P}/secret`, returns **false**,
and the target is admitted.

**What it reaches.** Every caller-facing rule that authorizes a pattern. The worked case is `EXTENSION-SUBSCRIPTION`
§2.3's `include_payload` read check, which routes the subscribed pattern into `check_path_permission` as a *pattern
subject* (§6.3), authorized exactly as §5.2 authorizes a pattern target. Under Trace 1's grant, a subscription to
`/{P}/secret/*` with `include_payload` is admitted. SUBSCRIPTION's delivery does not check again: its §4 bundling reads
*"a subscription carries include_payload only if the subscriber passed the read-authorization check at subscribe time
… so attaching content here does not bypass read access."* **Every entity later bound under the excluded subtree is
delivered to the subscriber, bytes included.**

**What it does not reach.** Delegation. `scope_subset` requires a child to carry every parent exclude, compared with
`pattern_covers`, which is `matches_pattern`. A child cannot shed `/*/secret/*`, so attenuation has no hole of this
shape. Concrete targets are not reached either: their arm uses `matches_pattern` directly.

**Why it was not seen.** The function's comment says *"Works for concrete paths too"* and is true. Earlier work on this
arm (`0.8.2.21`, `0.8.2.22`) concerned the `NEVER_MATCH` sentinel and its ordering. No row of the conformance floor
drives a pattern target against a peer-wildcard exclude.

## §2 The design

Overlap is decided in the reading that matching uses. When either operand begins with the peer wildcard, both drop
their first segment, the peer, and the remainders are compared. That is exactly `matches_pattern`'s own step, so the
two functions cannot disagree on what `/*/` means.

The character-prefix comparison is kept for the remainders. It already answers `true` too often in one case (`/{P}/sec/*`
against `/{P}/secret/*` is not a real overlap). That refuses a target the grant would allow, which costs availability
and admits nothing. Narrowing it is not part of this fix (§6).

## §3 Premise attack

- **"Delivery should re-check each path instead."** That would close SUBSCRIPTION's instance and leave the rule wrong at
  every other site that authorizes a pattern once and acts on it later. The function is wrong, so the function is fixed.
  Whether SUBSCRIPTION should *also* re-check at delivery is its own question (§6).
- **"Forbid `/*/` in excludes."** `/*/secret/*` is the natural way to write *"no peer's secret subtree"*. Forbidding it
  would push granters to enumerate peers they do not know about, which is wider, not narrower.
- **"Compare segment by segment throughout."** That is correct, and it would also remove §2's over-answer. It changes
  more of the function than the hole needs, and a security fix that the cohort can check by inspection is worth more
  than the extra precision. It is listed in §6.

## §4 Proposed text

**§5.2, replace `patterns_overlap` and add `after_peer` beside it:**

```
patterns_overlap(a, b):
  ; True if some concrete path could match both. The ERROR DIRECTION is part
  ; of the contract (0.8.3.x, -M): a wrong TRUE refuses more than it must; a
  ; wrong FALSE is an authorization hole, because check_resource_scope's
  ; pattern arm CONTINUES past a grant exclude this function calls disjoint.
  ; An implementation MAY answer true more often than this, never false.
  ;
  ; A CONCRETE OPERAND FIRST (-M M3). A concrete path overlaps a pattern
  ; exactly when the pattern matches it (§5.4), so the answer is exact. As
  ; prefixes, "/{P}/a" and "/{P}/a/*" overlap, yet "/*" gives a subtree no
  ; bare-prefix self-match and the two share no path.
  if not is_pattern(a): return matches_pattern(a, b)
  if not is_pattern(b): return matches_pattern(b, a)
  ;
  ; THE PEER WILDCARD NEXT. "/*/rest" matches any peer's subtree (§5.4), so
  ; when either operand carries it, compare what follows the first segment of
  ; both -- the step matches_pattern takes. Compared as characters,
  ; "/*/secret" and "/{P}/secret" share no prefix, and the exclude was skipped.
  if a starts with "/*/" or b starts with "/*/":
    return patterns_overlap(after_peer(a), after_peer(b))
  prefix_a = strip_wildcard(a)
  prefix_b = strip_wildcard(b)
  return starts_with(prefix_a, prefix_b) or starts_with(prefix_b, prefix_a)

after_peer(p):
  ; p without its first segment: "/{seg}/rest" -> "rest". A path of one
  ; segment has nothing after it: "". Bare "*" matches everything, unchanged.
  if p == "*": return "*"
  second_slash = index_of(p[1:], "/")
  if second_slash < 0: return ""
  return p[second_slash + 2:]
```

**§6.3, *A pattern subject*.** No change. It authorizes a pattern subject *"exactly as §5.2 authorizes a pattern
target"*, so it inherits the fix.

## §5 The checks this moves

| row | setup | before | after |
|---|---|---|---|
| **M-a** | grant `resources` include `/*/*`, exclude `/*/secret/*`; a pattern target `/{P}/secret/*`, no caller exclude | admitted | **`403 capability_denied`** |
| **M-b** | grant include `/*/*`, exclude `/{P}/secret/*`; a pattern target `/*/secret/*`, no caller exclude | admitted | **`403 capability_denied`** |
| **M-c** (control) | M-b's grant; target `/*/secret/*` with caller exclude `/{P}/secret/*` | admitted | admitted |
| **M-d** (control) | M-a's grant; target `/{P}/public/*` | admitted | admitted |
| **M-e** (the reach) | M-a's grant on `system/subscription` `subscribe` and `system/tree` `get`; subscribe to `/{P}/secret/*` with `include_payload`, then bind under it | admitted, and the bound entity is delivered with its bytes | **refused at subscribe**; nothing delivered |

| **M-f** (wider across the peer position) | grant include `/*/*`, exclude `/*/secret/*`; target `/{P}/*`. Then exclude `/{P}/secret/*`, target `/*/*` | admitted | **`403 capability_denied`**, both. A fix that compares only equal-depth remainders passes M-a and M-b and misses these |
| **M-g** (control, both wildcards, disjoint) | grant include `/*/*`, exclude `/*/secret/*`; target `/*/public/*` | admitted | admitted. Without it, *deny whenever both begin `/*/`* passes |
| **M-h** (peer-relative target) | M-a's grant; target `secret/*`, canonicalized to the local peer | admitted | **`403 capability_denied`** |
| **M-i** (control, a foreign peer) | grant include `/*/*`, exclude `/{Q}/secret/*` for a peer Q other than P; target `/{P}/secret/*` | admitted | admitted |
| **M-j** (control, a node and its own subtree) | grant include `/{P}/*`, exclude `/{P}/data`; target `/{P}/data/*` | admitted | admitted (M3). A literal transcription of DRAFT 1 refuses it |

**M-e reversed (Trace 2's grant) shows nothing at a seat whose subscription matcher does not read `/*/`.** Such a seat
delivers nothing on `/*/secret/*` for a reason unrelated to this fix, so a green there is not evidence the target was
refused. The row is read only at a seat whose subscription matcher reads `/*/` (§7).

M-a, M-b and M-e can be driven at a peer the validator does not run: the grant is a delegation the validator mints from
a root it holds. M-e is the row that shows the consequence. M-a and M-b show the function.

## §6 Open, for the attack

1. **Segment-exact overlap** (§3). It removes the `/sec` against `/secret` over-answer. Adopt it here, or later?
2. **Does SUBSCRIPTION re-check at delivery?** Today it does not: the subscribe-time read check is the only gate on
   `include_payload`. Whether a subscriber's read authority must hold at each delivery, not only at admission, is
   `EXTENSION-SUBSCRIPTION`'s question. This proposal does not depend on the answer.
3. **Other extensions that authorize a pattern once and act later.** Every one inherits the fix. A list belongs in the
   fold's companion edits once a seat has built it.

## §7 DRAFT 2 (2026-11-20): what the review found

From `entity-core-go` `ROUTING-2026-11-20-a-entity-system-architecture-m-l-and-k-reviewed-every-hole-has-a-red-test-and-the-wire-rows-are-open-at-all-three` §2.

**The hole is real at all three reference seats, on the wire.** Both traces are admitted at each, and at one seat Trace 1
delivers the excluded entity's bytes. That seat's `patterns_overlap` is not the text byte for byte (it adds a bare-`*` arm,
concrete equality, and a concrete-against-pattern arm), and only its both-patterns arm is the text.

**§4's fix holds.** The review judged every pair of 34 patterns against *"some concrete path matches both"*, in a universe
of 3 peers, 6 segments and depth 4, and again with literal `*` and empty segments. Fail-open pairs: today's text 80, the
reviewing seat 70, DRAFT 1 **0**, in both universes. DRAFT 1 over-refuses 77 pairs, all of them safe denials: character-
prefix siblings (§2), degenerate shapes, and **one that matters**: an exact path against its own subtree. A grant
excluding the node `/{P}/data` would refuse a target `/{P}/data/*`, though the two share no path. **M3 is the answer:**
a concrete operand goes to `matches_pattern`, which is exact. It is one line, checkable by inspection.

**Segment-exact overlap (§6 item 1) stays open.** The review found it also closes every hole. It would remove the
character-prefix over-answer, which costs availability and admits nothing, so it does not ride a security fix.

**Rows M-f to M-j** are the review's: a target wider than the exclude across the peer position (which an equal-depth
fix misses), a disjoint both-wildcard control, the peer-relative spelling, a foreign-peer exclude, and M3's own control.
M-e reversed is now said to show nothing at a seat whose subscription matcher cannot read `/*/`.

**Order of build, for a seat whose subscription matcher cannot read `/*/`: this fix with or before that matcher's,
never the matcher's alone.** At the reviewing seat Trace 2 delivered nothing only because the matcher could not read
`/*/`. Fixing the matcher alone delivered the excluded bytes.

**Other matchers that cannot read `/*/` are functional misses, not holes, and this fix does not reach them:** a
subscription matcher, a delivery-token scope check, a history configuration matcher (HISTORY's own table spells
`/*/project/*`), a validator's coverage check. Each refuses or records less than it should. They are each seat's.

## §8 Amendment 1 (2026-11-22): `after_peer("/*")` is `*`

From one reference kernel's build (`A-M-1`). **A defect in §4's own pseudocode**, found by reading it against a
pattern pair it did not span.

`after_peer` returns `""` for a path of one segment. **`/*` is one segment, and it is a pattern**: every path of every
peer. Its remainder after the peer is therefore every path, which is `*`. Returned as `""`, it reaches
`patterns_overlap("", "secret/*")`, where `""` is not a pattern, so the comparison becomes `matches_pattern("",
"secret/*")`, which is false. **Include `/*` with exclude `/*/secret/*` then admits `/*` over the excluded subtree.**
That is the over-grant this proposal exists to close, reached through its own helper.

**§4's `after_peer` gains one line, before the segment split:**

```
  if p == "/*": return "*"       ; every path of every peer: what follows is every path
```

*Check* `CORE-OVERLAP-ROOT-WILDCARD`: a grant including `/*` and excluding `/*/secret/*`; a pattern target `/*` with
no caller exclude is refused, and with caller exclude `/*/secret/*` it is admitted.

## §9 Folded — 2026-11-25

**Validated.** All three reference implementations build §4 with Amendment 1, read in source at go `58f25044`, rust
`4f091e3`, py `5c1f580` (2026-11-25): the concrete-operand arm, the peer-wildcard arm, and `after_peer("/*")` as `*`.
One seat adds two arms ahead of M3 (a bare `*` operand overlaps everything; two concrete operands overlap when equal),
both in the direction M2 permits.

| row | driven how | where |
|---|---|---|
| M-a … M-d, M-f … M-j | unit, at `check_resource_scope` and at `check_path_permission`'s pattern subject | at all three |
| M-e | the subscription handler in process; the delivery itself asserted at two, the subscribe refusal alone at the third; Trace 2's reverse at two | at all three |
| Amendment 1 (`CORE-OVERLAP-ROOT-WILDCARD`) | **one cross-implementation row**, `subscriptions.peer_wildcard_exclude_subscribe`, in one implementation's gate on its frozen check set `85f9aaee`: refused without the caller exclude, admitted with it, and a control | **green at all three** in the measured run (`check_set_digest` `sha256:ad96fe71ff531404484bead63fe4d988d00c1b6b5830a031a863932274e02ce8`) |

**What is and is not driven across implementations.** The function rows M-a … M-j are unit rows at every seat, each
seat testing its own function. That is three independent transcriptions agreeing on one table, **not one instrument
driving three peers.** Only Amendment 1's row is driven by one instrument across all three, and that is cohort-consistent,
not independent convergence. An earlier run of a wire register that drives M-a and M-b against a running peer held at
all three before Amendment 1 and has not been re-run since. The fold is taken on that record, and the record says so.

**Points the draft did not spell out, found while folding:**

| point | what the text now says | why |
|---|---|---|
| §4's comment cites *"(0.8.3.x, -M)"* and *"(-M M3)"* | the version, `0.8.3.36`, and no proposal letter | a spec names no proposal; the version is how the core stamps a rule |
| §4's `after_peer` and Amendment 1's added line | one function, with `/*` stated beside bare `*` | Amendment 1 is a line of §4's function |
| §4 keeps the character-prefix comparison | stated in the function as a `true` in the permitted direction | so a reader does not "fix" it into a false `false` |
| M2 lived only in the comment | also in the §9.1 row | the floor is what an implementer builds from |
| §6.3 *A pattern subject* | unchanged, as §4 said | it authorizes *"exactly as §5.2 authorizes a pattern target"* |

**Second homes read, and unchanged.** §3.6 `exclude`'s field note and `ENTITY-NATIVE-TYPE-SYSTEM`'s `exclude` row say
*"overlap"* and defer to §5.2. §5.6 `pattern_covers` (delegation) is `matches_pattern` and does not call this function.
`check_resource_scope`'s ordering note (§5.2a) and §9.1's unmatchable-exclude row are about the sentinel arm, which still
runs first. Searched by subject (*overlap*, *pattern*, *exclude*) across this corpus's `specs/` and
`entity-system-architecture`'s `specs/` and `guides/`.

**§6, for after.** Item 1 (segment-exact overlap) and item 2 (whether SUBSCRIPTION re-checks at delivery) stay open.
Item 3: every extension that authorizes a pattern once inherits the fix through §5.2, and no extension restates the
function. §7's matchers that cannot read `/*/` are each seat's functional misses, not this fold's.

## Cell disclosure

**Read from:** `entity-core-keystone` `95a7f7da` `2026-11-23` — `tools/scope-cell-table.py`. The vector column is the
table's own source read of check names, not an execution.

| cell | state | note |
|---|---|---|
| `L1-RES-GXP-concrete` | `no vector` | a node exclude against a pattern target: M3 answers it by `matches_pattern` (M-j) |
| `L1-RES-GXP-trailingS` | `no vector` | an exclude `/{P}/x/*` against a `/*/` target is now read past the peer (M-b, M-f/2) |
| `L1-RES-GXP-Sinterior` | `no vector` | **the fail-open class** (M-a, M-f/1, M-h, Amendment 1) |
| `L1-RES-GXP-bareS` | `no vector` | unchanged outcome; recorded because the function it passes through moved |
| `L2-RES-GX-concrete` | `no vector` | §6.3's pattern subject, as `L1-RES-GXP-concrete` |
| `L2-RES-GX-trailingS` | `no vector` | as `L1-RES-GXP-trailingS` |
| `L2-RES-GX-Sinterior` | `no vector` | as `L1-RES-GXP-Sinterior`. One cross-implementation row drives this cell at a subscription (`subscriptions.peer_wildcard_exclude_subscribe`, green at all three), and the table does not attribute it to the cell |
| `L2-RES-GX-bareS` | `no vector` | as `L1-RES-GXP-bareS` |

**No cell:** the `NEVER_MATCH` operand at L1 and L2. The sentinel arm runs before `patterns_overlap` and is unchanged.
The table marks `L1-RES-GXP-NEVER_MATCH` *DEFECT*, citing `0.8.2.21`; the ordering that closed it landed at `0.8.2.22`,
so that mark is the table's to re-read. **No cell:** L3/L4 `scope_subset`, which does not call this function.

**A requirement on the check set, created by this fold:** the table's operand axis is the exclude's form. The defect is
in the **pair**: a target naming one peer against an exclude naming any peer, and the reverse. A cell for the target's
form is what would let the table see it.
