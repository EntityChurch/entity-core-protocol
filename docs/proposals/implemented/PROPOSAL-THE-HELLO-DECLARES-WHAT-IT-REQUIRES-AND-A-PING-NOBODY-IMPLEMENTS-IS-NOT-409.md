# PROPOSAL — the `hello` declares what it requires, and a `ping` nobody implements is not 409

**Proposes:** two corrections in §4.6–§4.7. ① **`hello.timestamp` is required and its value is
informational**: §3.8 declares it without `optional`, so its absence is §4.7 step 4 `400
invalid_request`, and a responder MUST NOT refuse a `hello` for the value, including for clock skew.
Step 4 says that the §3.8 declarations define its membership and that its list is illustrative, and that
the connect handler owes the step at every type-conformance level. ② **The half-open paragraph is
conditioned on implementing `ping`**: a responder that implements it answers `409` at step 3; one that
does not answers `501` at step 2, which comes first. The build-state sentence in that paragraph is
removed.

**Status:** **FOLDED 2026-10-02 as `ENTITY-CORE-PROTOCOL` `0.8.3.22`** · revision 1.
**Depends:** `ENTITY-CORE-PROTOCOL.md` §2.2, §2.11, §3.8, §4.2, §4.6, §4.7 · `EXTENSION-NETWORK` §5.0 (1.15).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements the connection handler.

**Answers:** two items from a conformance-anchor review of `0.8.3.20`: whether a `hello` with no
`timestamp` is refused, and whether step 4's member list is exhaustive; and a porter reading the
half-open paragraph as contradicting step 2's `501`.

---

## §1 First principles

**`timestamp`.** §3.8 declares `timestamp: {type_ref: "primitive/uint"}` with no `optional`, and §2.2
makes `optional` default to false — so it is required, exactly as `peer_id`, `nonce` and `protocols`
are. The only text pointing the other way is §4.6's *"`hello.timestamp` is informational"*, which is
about the **value** (it is not an anti-replay input; the nonce is), not about presence. A sender always
has a clock; requiring the field costs nothing and leaves one shape of `hello` on the wire. Refusing on
the value would be wrong: two honest peers with skewed clocks would fail to connect over a field nothing
consumes.

**Step 4's membership.** Its list says *"Members include"*, so it is already illustrative in wording,
but it never names where membership comes from, and it does not list `timestamp`. The declaration is the
authority, so the step names it. Because general type validation is a §2.11 Level-2 property, a reader
can conclude that a Level-0 peer owes no structural check of `hello`; the connect handler validates its
own input at every level, and the step says so.

**The half-open `ping`.** The paragraph was written at `0.8.2.30`, before §4.7's refusal order (`0.8.3.5`)
and before the `501` row read *"in any state"* (`0.8.3.10`). Step 2 (an operation the responder does not
implement → `501`) precedes step 3 (state → `409`), so a core-only responder answers `501`. Which states
an extension's connect operation is legal in is that extension's to declare, and `EXTENSION-NETWORK` 1.15
§5.0 now declares `ping` legal only on an established connection.

## §2 The deltas

1. §4.7 step 4 — membership defined by §3.8's declarations; list illustrative; owed at every §2.11 level;
   `timestamp` absent or not an unsigned integer named as a member.
2. §4.6 Hardening — `hello.timestamp` is required; its value is informational; MUST NOT refuse for the
   value.
3. §4.7 half-open paragraph — conditioned on implementing `ping`; the `501` case stated; the
   implementation sentence removed.

## §3 Conformance — what a check must discriminate

1. `hello` without `timestamp` → `400 invalid_request`.
2. `hello` with `timestamp` a text string → `400 invalid_request`.
3. `hello` with `timestamp` one year in the past → accepted (no refusal for the value).
4. Half-open `ping` → `409 connection_sequence_error` from a responder implementing `ping`; `501
   unsupported_operation` from one that does not.

Requirements on the check set; none has a vector.

## Cell disclosure

**Read from:** `entity-core-keystone` `b7987aa1` `2026-10-02` — `tools/scope-cell-table.py` (146 cells).

**No cell:** the table enumerates capability-scope evaluation; connection admission is not one of its
layers.

## §4 Impact

A seat whose `hello` decoder tolerates a missing `timestamp` refuses it now. No seat refusing on clock
skew was reported. The half-open change alters no conformant outcome: it states what step 2 already
decided.
