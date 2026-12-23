# Three fossils in one encoding spec: the registry predates the varint, the decoder predates Option B, and the RFC citation names the ordering we do not use

**Status:** **FOLDED 2026-09-16** (`89ded4e`) as `ENTITY-CBOR-ENCODING` **1.8** (§4.3, §4.4, §4.5, §4.6, §9.2, §9.3, Appendix E) + `ENTITY-CORE-PROTOCOL` **0.8.2.27** (§1.2 pin, §4.7 row, §4.11 arm).
**Author:** architecture team
**Answers:** `CQ-13`/`F20`, `CQ-14`/`F21`, `CQ-15`/`F22`, filed by `entity-system-conformance`
**Supersedes nothing.** Corrects three restatements that outlived the designs they restate.

---

## 0. The asks, in the filing seat's own words

`entity-system-conformance`,
`ROUTING-2026-09-12-b-entity-system-architecture-connectivity-and-encoding-authored-the-format-moved-and-two-corrections-we-owe`
§2:

> ⭐ **`F20` — Which hash-format registry governs?** Core §1.2/§8.2 give `0x03` = BLAKE3-256 and `0x04`
> = SHA3-256; ENTITY-CBOR-ENCODING §4.3/§4.4 give the reverse, mark `0x01` Reserved, and give
> `0xFE`/`0xFF`/`0x10–0x1F` different meanings. ECF §4.5 says `format-code = OCTET`; core says LEB128
> varint. *Interop-breaking: a peer advertising `"ecfv1-blake3"` hashes under a different code
> depending on which document it read.*
>
> ⭐ **`F21` — At the boundary, is valid-but-non-canonical CBOR refused (core §1.11) or accepted and
> re-encoded (ECF §9.2, §5.2, §10.3)?** Shipped `disputed`. The corpus has no vector either way.
>
> **`F22` — Map-key order: length-first (core §1.3, ECF §4.1 Rule 2) or RFC 8949 §4.2.1 bytewise (the
> citation in ECF §4.1 and Appendix E)?** They coincide for one key type and diverge for mixed types;
> `map_keys.5`, the only mixed vector, cannot discriminate. ⚠ *our RFC characterization is ours —
> check it.*

They are the two the filing seat said it would read first, plus the third in the same batch. All three
gate the `encoding` batch: 6 checks, 16 files.

---

## 1. They are one defect, and naming it is what makes the fold small

**`ENTITY-CBOR-ENCODING` restates rules whose authority lives elsewhere, and three of those
restatements were left standing when the authority moved.** Each contradicts a later, correct home at
`MUST` level. None of the three is a disagreement about design — every one is a superseded design still
in print.

| # | The fossil | What superseded it | Where the contradiction is |
|---|---|---|---|
| **1** | §4.3's registry, §4.4's string grammar, §4.5's `format-code = OCTET` | `ENTITY-CORE-PROTOCOL` §1.2's **varint reframing (v7.66, v7.67)** and its maintained seed table | `0x03`/`0x04` **transposed**; `0x01` marked `Reserved` where core has it **Validated**; `0x05`–`0x09` and `0xF0`–`0xFD` absent; `0xFF` listed as allocatable |
| **2** | §9.2 *"Decoders MUST: 1. Accept any valid CBOR (not just deterministic) 2. Preserve unknown tags"* | §6.3 **Option B — reject on receive**, and `ENTITY-CORE-PROTOCOL` §1.11(b) | §9.2 item 2 is **Option A's text**. §6.3's own heading names the option it replaced. Item 1 contradicts §1.11(b) directly |
| **3** | Appendix E `map_keys` citing **RFC 8949 §4.2.1** | nothing — the corpus never used §4.2.1 | §4.2.1 mandates **bytewise**; every normative home in this corpus says **length-first**, which is RFC 8949 **§4.2.3** |

**The tell for fossil 1 is `0xFF`, and it is decisive.** §4.3 reserves `0xFF` *"for extension mechanism
if >254 formats needed"* — an escape hatch that is only coherent for a **fixed one-byte field**. Under
LEB128 a `0xFF` byte has its continuation bit set and **can never be a complete single-byte varint**,
which is exactly why core §1.2 says `0xFF` *"SHALL NOT be allocated"* and calls the reason *varint
expansion*. §4.3's table and §4.5's `OCTET` grammar are one artifact of one superseded design; the
`0x03`/`0x04` transposition rides along with it.

---

## 2. `CQ-13` — the registry is core §1.2's, and ECF's copy is corrected

### 2.1 The homes, enumerated by subject

| Document | Section | `0x03` | `0x04` | `0x01` status | Code width |
|---|---|---|---|---|---|
| `ENTITY-CORE-PROTOCOL` | **§1.2** (seed table, *reframed v7.67*) | BLAKE3-256 | SHA3-256 | **Validated** | LEB128 varint |
| `ENTITY-CORE-PROTOCOL` | §8.2 | BLAKE3-256 `"ecfv1-blake3"` | — | **Validated** | — |
| `ENTITY-CBOR-ENCODING` | §4.3 table | sha3-256 | blake3 | Reserved | — |
| `ENTITY-CBOR-ENCODING` | §4.4 grammar | `"ecfv1-sha3-256"` | `"ecfv1-blake3"` | reserved | — |
| `ENTITY-CBOR-ENCODING` | §4.6 example | — | *"0x04 for BLAKE3"* | — | — |
| `ENTITY-CBOR-ENCODING` | §4.5 grammar | — | — | — | **`OCTET`** |
| `ENTITY-CBOR-ENCODING` | **Appendix E**, `content_hash` | — | — | — | **LEB128 varint**, *"per §1.5"*, with a mandated `format_code ≥ 0x80` vector |

**Three ECF homes carry the transposition, not two.** §4.6's evolution example — *"New hash algorithm:
Add code (e.g., 0x04 for BLAKE3)"* — shares none of §4.3's table vocabulary and is invisible to a grep
for the registry; it was found by enumerating the rule's homes **by subject** (`L23`).

### 2.2 Three grounds, and the third is why it is not a coin flip

1. **Core §1.2 is the maintained registry and ECF's is frozen.** §1.2 carries per-code validation state
   tied to named cross-impl phases, the experimental range, the address-space semantics
   (`(format_code, digest)`), the refusal code, and two dated reframings. §4.3 has none of that and
   stops at `0x04`.
2. **ECF already defers on this axis.** §4.6's own preservation line names `§5.4` as *"the canonical
   home of this contract"*, and §9.3 does the same. The document's house habit is to name its
   authority; §4.3 is the place that never did.
3. ⭐ **ECF's own executable half already implements core's reading.** Appendix E is declared *"the
   normative conformance contract for this specification"*, and its `content_hash` category says
   the code *"is the multicodec-style LEB128 (per §1.5)"* and **requires a vector with
   `format_code ≥ 0x80`** — a value §4.5's `OCTET` grammar cannot express. The live agility vector
   `VARINT-MULTIBYTE-1` exercises format `0x80 01`. **ECF contradicts itself, and the half that is
   executable sides with core.**

Ground 3 is the same shape as `0.8.2.26`'s signature ruling with the sign reversed: there, five homes
disagreed and the executable one was the outlier; here it is the witness. **Executable or not, a home is
not evidence by being executable — it is evidence when it is the one a peer's bytes must satisfy.**

### 2.3 The ruling

> **`ENTITY-CORE-PROTOCOL` §1.2 is the single normative home of the `content_hash_format` registry.**
> `0x03` is **ECFv1-BLAKE3-256** (`"ecfv1-blake3"`); `0x04` is **ECFv1-SHA3-256**
> (`"ecfv1-sha3-256"`). The format code is a **multicodec-style LEB128 varint**, never a fixed octet.
> `0xFF` is never allocatable on this axis.
>
> `ENTITY-CBOR-ENCODING` §4.3, §4.4, §4.5 and §4.6 are **restatements**, are corrected to match, and
> each names §1.2 as its authority so the next sweep is a grep.

**Nothing deployed changes.** `0x00` is the only production code; `0x01` is validated; `0x03` and
`0x04` are both pre-production, so the transposition is **latent, not live** — which is why it survived.
It had to be fixed before either code is allocated to a running network, not after.

---

## 3. `CQ-14` — refused at the boundary, and the framing names one section too many

### 3.1 The framing correction: only §9.2 conflicts

The ask names **§9.2, §5.2 and §10.3** as the accept-and-re-encode side. **Two of the three are not in
conflict, and reading them as conflicting is what makes the question look like a design fork.**

- **§5.2** — *"Receivers MUST validate content hashes by re-encoding to ECF and computing the hash"* —
  is about **hash verification**, not about admitting non-canonical bytes. It says what to hash, not
  what to accept.
- **§10.3** — *"Always re-encode to ECF before hashing. Never hash received wire bytes directly, as
  they may be valid but non-canonical"* — is the **detection mechanism for the refusal**, not an
  alternative to it. It is §5.4's blessed *(a)* precondition: *"receipt validation is a strict ECF
  re-encode-and-compare — so an accepted entity's canonical encoding provably equals its received
  bytes."* Re-encode, **compare**, and a difference is the non-canonical frame you refuse.

⇒ **The conflict is one section, §9.2, and it is Option A's text.** §6.3's heading is literally
*"Tag Handling Rules (Option B — reject on receive)"*; §9.2 item 2 *"Preserve unknown tags"* is the
option §6.3 replaced, and item 1 *"Accept any valid CBOR (not just deterministic)"* contradicts
`ENTITY-CORE-PROTOCOL` §1.11(b) — *"accepts only canonical conformant bytes at the boundary"* — and
§1.11's `MUST NOT` *"accept any byte sequence at the boundary that is not canonical ECF."*

### 3.2 The ruling on behaviour

> **Refused.** `ENTITY-CORE-PROTOCOL` §1.11 governs the boundary, and it is unambiguous in both moods:
> a peer MUST accept only canonical ECF at the boundary and MUST NOT accept anything else. §9.2's
> decoder-liberality and tag-preservation items are struck.
>
> §9.2's surviving latitude is **internal**, and §1.11 already grants it: a peer MAY parse liberally
> *inside* its own bridge. What it MUST NOT do is **admit** the frame.

### 3.3 ⛔ The code is a gap, and it is ours — `non_canonical_ecf` was narrowed by one word

The question *"refuse with what?"* has no answer in the corpus today, and the reason is a defect this
team introduced.

`0.8.2.24` and `0.8.2.26` both ruled — correctly — that `400 non_canonical_ecf` is **not** the code for
the framing arm (bytes that do not decode) and **not** the code for a mis-keyed `included` entry. The
argument in both was *the code selects the caller's remedy*. But the scope those rulings **wrote** was
narrower than the scope the argument **supports**: §4.11's note says §6.3 *"defines that code for CBOR
**tag-policy** violations specifically."*

**The remedy test, applied honestly, partitions the input three ways and the middle cell is a class, not
a member:**

| The input | The remedy the caller needs | Code |
|---|---|---|
| bytes that do not decode as CBOR at all | *your frame is malformed; resend* | `400 invalid_request` |
| bytes that decode but are **not canonical ECF** — a tag in a data-field position, an indefinite length, a non-minimal integer, keys out of order | ***re-encode canonically*** | **`400 non_canonical_ecf`** |
| bytes that decode, are canonical, and whose claimed hash or `included` key is false | *your claim about the content is false* | `400 hash_mismatch` |

Every member of the middle row takes the same remedy, and the code is **named for the class**. A code
called `non_canonical_ecf` that covers one member of non-canonical ECF is a trap: every implementer
reaches for it for the others, and §4.7's own rule — *"Extension specifications use this code for the
same class and MUST NOT mint a synonym"* — forbids the alternative.

⛔ **And the code has no row in §4.7 at all.** That table declares itself *"a normative MUST-emit
contract"* and *"the table an implementer is reading when the input arrives."* `non_canonical_ecf` is
absent from it, living only in ECF §6.3 and in §4.11's cause table. `L17`: a `MUST` naming a value does
not land without a declared site a peer can carry.

### 3.4 The ruling on the code

> **`400 non_canonical_ecf` is the boundary refusal for any frame that decodes as CBOR and is not
> canonical ECF.** Tag-policy (§6.3) is one member of that class, not its definition.
>
> `0.8.2.24`'s and `0.8.2.26`'s rulings stand **unchanged**: this code is not conformant on the framing
> arm, and not conformant for a mis-keyed `included` entry. Those exclusions were the point; the word
> *"specifically"* was the instrument, and it excluded more than the argument did.
>
> Lands as: a **row in §4.7**, a **widened arm (5a)** in §4.11, and §6.3 restated as *one member of a
> class defined in §4.7*.

⭐ **Verified against the cohort before proposing: the widening is strictly additive and falsifies zero
existing assertion.** Read in their trees this session — `entity-core-rust`
`core/peer/tests/preadmission_refusal_vector.rs` (tag → `non_canonical_ecf`, **not** the framing arm),
`entity-core-py` `peer/peer.py` (`non_canonical_ecf` non-conformant for the mis-keyed `included` arm),
`entity-core-go` `conformance_decodecode_test.go`, `entity-core-keystone`'s Ada generator comments
(which ripple into 46 peers). **Every one of those assertions remains true** under the widening; it adds
members to the class and removes none. No seat has to change a line to stay conformant — they gain arms
they cannot currently drive.

---

## 4. `CQ-15` — length-first, and the defect is the citation, not the rule

### 4.1 The corpus is not ambiguous; it is mis-cited

Every normative home says **length-first**, in the same words:

| Home | Text |
|---|---|
| `ENTITY-CORE-PROTOCOL` **§1.3** | *"Map keys sorted by encoded byte length, then lexicographically"* |
| `ENTITY-CBOR-ENCODING` **§4.1 Rule 2** | *"Map keys sorted by encoded length, then lexicographically"* — with a worked three-key example |
| `ENTITY-CBOR-ENCODING` **§9.1** item 2 | *"Sort map keys by encoded byte length, then lexicographically"* |
| `ENTITY-CBOR-ENCODING` §8, Appendix A.2, Appendix D.2/D.4 | length-first, four more times |

The **only** thing pointing elsewhere is Appendix E's `map_keys` category description, which says
*"RFC 8949 §4.2.1 deterministic key ordering"*.

**The filing seat asked us to check their RFC characterization. It is correct.** RFC 8949 **§4.2.1**
(*Core Deterministic Encoding Requirements*) mandates that map keys be *"sorted in the bytewise
lexicographic order of their deterministic encodings."* The length-first ordering this corpus uses is
RFC 8949 **§4.2.3** (*Length-First Map Key Ordering*), the RFC 7049 rule the newer RFC retains as an
alternative. **So the corpus uses §4.2.3 and cites §4.2.1 in the one place a vector author reads.**

### 4.2 The ruling

> **Length-first, then bytewise lexicographic, per RFC 8949 §4.2.3.** `ENTITY-CORE-PROTOCOL` §1.3 is
> the normative home; ECF §4.1 Rule 2 is its encoding-side restatement and names it.
>
> Appendix E's `map_keys` citation is corrected from §4.2.1 to §4.2.3, with the divergence stated
> rather than implied.

### 4.3 ⭐ Why this is worth more than a citation fix — and the correction the measurement forced

The first draft of this proposal asserted: *"a stock CBOR library's canonical mode implements §4.2.1,
so an implementation that leans on it is silently non-conformant."* **It was written from plausibility
and it is wrong for the one library in the cohort that could be tested.**

**Measured 2026-09-16**, encoding `{h'0000000000': 1, "a": 2}` — the discriminating pair from §4.4 —
through Python `cbor2` with `canonical=True`:

```
a2 6161 02 45 0000000000 01     # "a" first  ⇒ LENGTH-FIRST (§4.2.3)
```

⇒ **`cbor2` conforms, and `entity-core-py` — which calls `_PyCBOREncoder(buf, canonical=True)` in
`utils/ecf.py` — is correct on this axis.** The historical reason is that "canonical CBOR" predates
RFC 8949: **RFC 7049 §3.9 canonical form is length-first**, and libraries that implement *that* agree
with us, while libraries implementing RFC 8949 §4.2.1's core deterministic requirement do not.

**So the hazard is real but its shape is different, and the correct advice is different too.** It is
not *"libraries are wrong"* — it is ***"the two families are both in the wild under the same word
`canonical`, and which one you inherited is invisible until a mixed-type key appears."*** That is what
the spec text now says, and it is why the discriminating vector is the part that actually protects
anyone: **no amount of prose distinguishes the two families at the point where it matters; one vector
does.**

⚠ **Recorded because the failure mode is this session's, not a peer's:** a warning that sounds right,
aimed at a real hazard, with a false generalization inside it — and it was one command from being
checked. It had already been written into two normative specs before it was measured.

### 4.4 The discriminating vector — the requirement, not the vector

Arch does not author test vectors (`GUIDE-EXTENSION-DEVELOPMENT` §7); we own the requirement a check
set must satisfy. **Here is why the existing corpus cannot discriminate, and what a vector must do.**

For **pure text keys**, the two orderings **provably coincide**, which is why no pure-text vector can
ever discriminate: a CBOR text string of length *n* < 24 encodes with head byte `0x60 + n`, so the head
byte is monotonic in the length, and bytewise comparison sorts by length before it ever reaches a
content byte. The same holds across the 24-byte head-length boundary (`0x77` < `0x78`). **Length-first
is a refinement of bytewise on that domain, not a different order.**

⇒ **A discriminating vector requires two keys of different CBOR major types whose length order and
head-byte order disagree.** The minimal witness:

| Key | Encoded | Length | Head byte |
|---|---|---|---|
| `h'0000000000'` (byte string, 5 bytes) | `45 00 00 00 00 00` | **6** | `0x45` |
| `"a"` (text string, 1 char) | `61 61` | **2** | `0x61` |

- **Length-first (ours, §4.2.3):** 2 < 6 ⇒ **`"a"` first.**
- **Bytewise (§4.2.1):** `0x45` < `0x61` ⇒ **`h'0000000000'` first.**

**Requirement:** the `map_keys` category MUST include at least one vector whose key set orders
differently under §4.2.3 than under §4.2.1 — a short text key against a longer byte-string key is the
minimal shape. `map_keys.5`, the existing mixed vector, cannot discriminate if its byte-string key is no
longer than its text key; that is the property to check, not the presence of mixed types. Without such
a vector **the corpus cannot fail a §4.2.1 implementation**, which is precisely the implementation a
stock library produces.

---

## 5. What folds

### `ENTITY-CBOR-ENCODING` → **1.8**

| § | Change |
|---|---|
| **§4.3** | Registry replaced by a pointer to `ENTITY-CORE-PROTOCOL` §1.2 + the corrected allocation set. `0x03` BLAKE3-256, `0x04` SHA3-256, `0x01` Validated, `0x05`–`0x09` and `0xF0`–`0xFD` added, `0xFF` never allocatable. Names §1.2 as authority |
| **§4.4** | String grammar corrected to match; `0x01` no longer *"reserved"* |
| **§4.5** | `format-code = OCTET` → LEB128 varint; the `1 byte code` restatements at §4.5, §8 and Appendix B corrected to *"format code (varint)"* |
| **§4.6** | Evolution example `0x04 for BLAKE3` → `0x03`; allocation deferred to §1.2 |
| **§9.2** | Items 1 and 2 struck and replaced by the boundary rule + the internal-divergence pointer to §1.11 |
| **§9.3** | Item 5's `0x00` + 32-byte width freeze made format-relative (§8.4.5) |
| **§9.5** | *"see Appendix A"* → Appendix E (`F25`, already reported) |
| **Appendix E** | `map_keys` citation §4.2.1 → §4.2.3 + the discriminating-vector requirement; `decode_reject` gains the non-canonical class |

### `ENTITY-CORE-PROTOCOL` → **0.8.2.27**

| § | Change |
|---|---|
| **§1.2** | *"This section is the single normative home of the `content_hash_format` registry"*, on the §7.3 precedent — the pin that makes the next drift a grep |
| **§1.3** | Names RFC 8949 §4.2.3 explicitly and states that §4.2.1 is **not** this corpus's rule |
| **§4.7** | New row: `non_canonical_ecf` / 400, scoped to the class, with §6.3 named as one member |
| **§4.11** | Arm (5a) widened from tag-policy to the class; the `0.8.2.24`/`0.8.2.26` exclusions restated verbatim so nothing is read as reopened |

---

## 6. Alternatives considered

| | Rejected because |
|---|---|
| **Make ECF §4.3 the registry and correct core** | Core carries the validation state, the address-space semantics and the refusal code; ECF's copy carries an allocation set frozen before two reframings. Correcting core would also falsify `0x01`'s validated status, which is a measured cross-impl result |
| **Mint a new code for non-canonical-but-decodable** | §4.7 forbids synonyms for a class, and the remedy is identical to the one `non_canonical_ecf` already names. Minting would leave the existing code named for a class it does not cover |
| **Leave `non_canonical_ecf` narrow and answer `invalid_request`** | Fails the remedy test the narrowing itself was argued on: *"re-encode canonically"* is not *"your request was malformed"*, and it collapses the middle cell into the first |
| **Adopt RFC 8949 §4.2.1 bytewise and change the rule** | Would change every content hash in every deployed store. Length-first is load-bearing and correct; only the citation is wrong |
| **Author the discriminating vector here** | `GUIDE-EXTENSION-DEVELOPMENT` §7 — arch owns the requirement, the cohort owns the vector |

---

## 7. Impact on implementations

| Seat | Impact |
|---|---|
| **all core peers** | **None required today.** `0x03`/`0x04` are pre-production; the widened code adds drivable arms and invalidates no existing assertion (§3.4, verified in-tree) |
| **any peer using a stock canonical-CBOR encoder** | ⚠ **Check your map-key comparator** — §4.2.1 is the library default and it is not our rule (§4.3) |
| **`entity-system-conformance`** | `F20`, `F21`, `F22` ruled; the `encoding` batch unblocks. `map_keys` gains a stated requirement; `decode_reject` gains a class |
| **`entity-core-py`** | Two source citations name `ENTITY-CBOR-ENCODING §5.4` for the tag code; the home is **§6.3** (corrected in the corpus 2026-09-16) |
