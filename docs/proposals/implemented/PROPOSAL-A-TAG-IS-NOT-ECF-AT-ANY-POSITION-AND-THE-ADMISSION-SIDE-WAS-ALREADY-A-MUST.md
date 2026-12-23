# PROPOSAL — a tag is not ECF at any position, and the admission side was already a MUST

**Proposes:** a CBOR tag anywhere in a protocol frame — in a `data` field, in the envelope, in an entity
wrapper, or wrapping the whole frame — is refused `400 non_canonical_ecf`. `ENTITY-CBOR-ENCODING` §6.3
said only that a tag outside `data` is *"rejected by ordinary decoder validation"*, with no code. Two stale
restatements in core that contradict the landed partition (*does not decode → `invalid_request`;
decodes but not canonical → `non_canonical_ecf`*) are corrected. **No new admission rule:** this
proposal records that `0.8.2.27` already requires refusing every non-canonical encoding at the boundary,
which answers an implementer's question about byte fidelity and corrects a conformance check that
asserts the opposite.

**Status:** **FOLDED 2026-10-02 as `ENTITY-CORE-PROTOCOL` `0.8.3.23` and `ENTITY-CBOR-ENCODING` 1.10** ·
revision 1.
**Depends:** `ENTITY-CBOR-ENCODING.md` §6.3, §9.2 · `ENTITY-CORE-PROTOCOL.md` §1.8, §1.11, §4.7, §4.11, §5.2a,
§9 (`CORE-PREADMISSION-REFUSAL-1`).
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: every seat that implements the decode boundary, and every conformance seat scoring it.

**Answers:** two questions. ① From the conformance seat (`CQ-50`): *does a CBOR tag at an envelope or
entity-wrapper position have a pinned refusal code, and which?* Their requirement drives seven tag
placements; the seventh wraps the whole frame and asserts `non_canonical_ecf`, which the text did not
authorize there; one peer answered it `200`. ② From a ground-up implementation in a dynamic language:
*may a peer that cannot preserve a received entity's original bytes refuse it, and with what code?* —
raised after a check sent a `data` value with a non-minimally encoded integer and expected `200`.

---

## §1 First principles

**One cause, one code.** A tag is a well-formed CBOR major-type-6 item where ECF admits none. The bytes
decode; they are not canonical; the caller's fix is to re-encode without the tag. That is the
`non_canonical_ecf` class by §4.7's own partition — *"malformed frame → `invalid_request`; decodes but
not canonical → `non_canonical_ecf`; canonical but its claim about the content is false →
`hash_mismatch`"* — and §1.11 already says a peer MUST NOT accept any byte sequence at the boundary that
is not canonical ECF, `400 non_canonical_ecf`. The position of the tag changes nothing: `invalid_request`
would tell the caller their bytes are broken when the remedy is to re-encode, which §4.11 forbids
(*"a code that is merely in the right family is still wrong"*).

**A frame that accepts a tag is non-conformant whatever the code.** §6.3 (*rejected*; tag 55799
*MUST NOT appear in wire protocol messages*), §1.11 and §4.11 all forbid admitting it. Only the code was
open.

**Non-canonical bytes are refused, not preserved.** The question about byte fidelity assumed that a
receiver must admit a `data` value encoded non-canonically and keep its bytes. It must not admit it.
§1.11 and `ENTITY-CBOR-ENCODING` §9.2 item 1 refuse any frame that is not canonical ECF, and both §4.7
and §4.11 name *a non-minimal integer* as a member. The reason is the content-store invariant: one
logical value has one encoding and therefore one hash. Admitting non-canonical encodings gives one value
unboundedly many addresses, which defeats deduplication, produces false merge conflicts, and makes peers
disagree on validity depending on whether they hash received bytes or re-encode. **A conformant author
cannot produce non-canonical `data`**, so refusing it never makes legitimately authored content
unrelayable. And under strict admission, byte fidelity is free: an admitted entity's lossless decode and
re-encode reproduces its bytes, so no implementation needs a raw-bytes slot. The pre-split record made
the same choice for tags (*"non-conformant senders are protocol violations and shouldn't be preserved
through the network"*), and `0.8.2.27` extended it to the class.

**Why the question arose.** A conformance check was written after `0.8.2.27` to detect a peer that
rebuilds entity data from decoded values; its fixture was a non-canonical integer, because that is the
easiest input on which a re-encoding peer and a byte-preserving peer differ. It therefore asserts `200`
on an input the specification refuses. The detector is sound; the fixture is not.

## §2 The deltas

1. `ENTITY-CBOR-ENCODING` §6.3 — a tag anywhere else in a frame is refused likewise, `400
   non_canonical_ecf`; §9.2 item 2 widened to match.
2. Core §4.7 tag-member paragraph and §4.11 cause-table row — scope is the whole frame, not only `data`.
3. Core §5.2a corollary — `non_canonical_ecf` is described as the class, not as *"tag-policy
   violations"*, the narrowing `0.8.2.27` removed everywhere else.
4. Core §9 `CORE-PREADMISSION-REFUSAL-1` (a1) — *"un-parseable or non-canonical → `invalid_request`"* is
   corrected to *un-parseable*; non-canonical contents are §4.11's own row.

## §3 Conformance — what a check must discriminate

1. A tag wrapping the whole frame, and a tag inside the envelope map → `400 non_canonical_ecf`, coded
   frame. Not `200`, not `invalid_request`.
2. **Non-canonical `data` is refused:** a `data` value with a non-minimal integer, an indefinite length,
   keys out of order, a non-shortest float, or a duplicate key → `400 non_canonical_ecf`. **A check
   asserting `200` with byte preservation on any of these asserts a non-conformance and is withdrawn.**
   The byte-fidelity property it targeted is driven with a **canonical** fixture a lossy decoder breaks —
   an unknown field, `null` versus absent, a float16 value, an integer versus a float of equal value, a
   large integer.
3. **`ENTITY-CBOR-ENCODING` Appendix E carries no non-tag `decode_reject` vector.** Its conformance clause
   requires rejecting non-canonical bytes and the corpus drives only tags. One vector per member above is
   owed by the seat that regenerates the corpus.

None of these has a vector here; they are requirements on the check set.

## Cell disclosure

**Read from:** `entity-core-keystone` `b7987aa1` `2026-10-02` — `tools/scope-cell-table.py` (146 cells).

**No cell:** the table enumerates capability-scope evaluation; the decode boundary is not one of its
layers.

## §4 Impact

- **Seats whose decoder runs only a tag check** admit non-minimal integers, indefinite lengths and
  mis-ordered keys today. That was non-conformant from `0.8.2.27`; a relay that told seats their existing
  behaviour was unchanged and the non-tag members optional was wrong, and is corrected by routing. Each
  such seat adds the remaining canonical-form checks to its decode walk, or re-encodes and compares.
- **A seat that answered `hash_mismatch`** to a non-canonical entity answers `non_canonical_ecf`.
- **A seat that built raw-byte preservation** to pass the check may keep it as an optimisation; it is not
  required.
