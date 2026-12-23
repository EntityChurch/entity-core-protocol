# The signature message has five normative homes and the one that disagrees declares itself downstream of the others

**Status:** **FOLDED 2026-09-16 as `ENTITY-CORE-PROTOCOL` `0.8.2.26`** (`232a9ed`) — §7.3 pin + `ENTITY-NATIVE-TYPE-SYSTEM` §10.2 + `ENTITY-CBOR-ENCODING` Appendix E.
**Author:** architecture team
**Answers:** `CQ-22` / `F30`, filed by `entity-system-conformance`
**Supersedes nothing.** Corrects one restatement and one conformance-artifact category.

---

## 0. The ask, in the filing seat's own words

`entity-system-conformance`,
`ROUTING-2026-09-12-e-entity-system-architecture-peer-canonicalization-authored-three-documents-sign-three-messages`
§1, `F30`:

> **What does a signature sign?** Core §7.3 (floor row `ECP-R11`): the 33-byte `content_hash`.
> ENTITY-NATIVE-TYPE-SYSTEM §10.2: *"the target entity's content hash digest bytes"* (32).
> ENTITY-CBOR-ENCODING Appendix E's normative corpus, `signature.*`: *"over the canonical-ECF-encoded
> entity"* — **and we executed `signature.1`: it reproduces as Ed25519 over the ECF bytes, not over the
> hash or the digest.**

It gates **all twelve `multisig` requirements** — every one of them verifies a signature — and
`multisig` is one of two remaining unblocked core categories, so it is roughly a third of that seat's
remaining core authoring.

**This is the fourth round in which it has been named and the first in which it is answered.**

---

## 1. The framing is wrong by one count, and the correction decides the ruling

The ask says **three documents**. There are **five normative homes**, and the two the packet does not
name both state the hash reading — one of them in pseudocode, which is where this corpus's
`L23` sweep keeps finding the homes a token grep misses.

| # | Home | What it says | Reading |
|---|---|---|---|
| 1 | `ENTITY-CORE-PROTOCOL` **§7.3** — `sign_entity` / `verify_entity_signature`, status **NORMATIVE** | `message = entity.content_hash` · *"Sign full hash bytes (format code + digest)"* · *"Signatures are computed over the full `system/hash` bytes (format code + digest)"* | **full hash, 33 bytes** |
| 2 | `ENTITY-CORE-PROTOCOL` **§4.6** — the authenticate-signature pseudocode | `message = authenticate_hash ; Sign full hash bytes (format code + digest)` | **full hash, 33 bytes** |
| 3 | `ENTITY-CORE-PROTOCOL` **§3.5** — the invariant-pointer path | `{peer_id}/system/signature/{content_hash_hex}`, *"the hex-encoded content hash of the entity that was signed (**including the format code byte**). For ECFv1-SHA-256, this is 66 hex characters starting with `00`"* | **full hash, 33 bytes** |
| 4 | `ENTITY-NATIVE-TYPE-SYSTEM` **§10.2** | *"computed over the target entity's content hash **digest bytes**. See ENTITY-CORE-PROTOCOL.md §7.3."* | **digest, 32 bytes** — while naming home 1 as its authority |
| 5 | `ENTITY-CBOR-ENCODING` **Appendix E**, `signature` category | *"Each vector encodes the signed entity, **signs the canonical bytes**, and verifies"* | **ECF bytes** |

Homes 2 and 3 are new to the question. Home 2 is the one the live measurement actually exercises —
see §3.

### 1a. Home 4 is not a third position. It is a broken restatement of home 1.

§10.2 **cites §7.3 as its authority in the same sentence that contradicts it**, and it contradicts it
by exactly one field: the format-code byte §7.3 puts in and §10.2 leaves out. An unmarked restatement
that drifts from the authority it names is not a competing rule; it is the defect `L23` describes, and
the corpus has now produced it twice in two weeks — `EXTENSION-TREE` §2.2a was the other, folded as
`0.8.2.25`/`4.12` with the same remedy.

⇒ **The three-way disagreement is a two-way one.** Homes 1, 2, 3 and 4-by-citation all say *the full
`content_hash`*. Home 5 is alone.

---

## 2. Home 5 declares itself downstream of home 1, in its own text

Appendix E §E.1 states the construction rule for its own Class B categories:

> **Class B vectors compose Class A.** A Class B vector's `canonical` bytes are derived by (i) encoding
> subordinate values per Class A rules and then (ii) applying the **Class B construction (hash / sign /
> wrap)**.

The Class B *sign* construction is §7.3's. Appendix E does not define what a signature signs and does
not claim to — it declares itself a **composition** of rules stated elsewhere, and then composes a
different one. **The corpus is not a fifth normative position; it is a consumer of §7.3 that implements
something else.**

### 2a. And the artifact contains its own correct input, one category above

| id | input | `canonical` |
|---|---|---|
| `content_hash.1` | `{type: "system/empty", data: {}}` | `h'00 5f3139e3…'` — **33 bytes, `0x00` format prefix** |
| `content_hash.2` | `{type: "test/v1", data: {"value": 42}}` | `h'00 95fecc27…'` — 33 bytes |
| `signature.1` | `{seed: 00…00, entity: {type: "test/v1", data: {"x": 1}}}` | 64-byte Ed25519 signature **over `ecf_encode(entity)`** |

**The `content_hash` category computes, correctly and in the same file, the exact 33-byte value §7.3
names as the signature message — and the `signature` category three rows down does not use it.** That
is the whole defect, visible without leaving the artifact.

---

## 3. The measurement, and why it points the same way

`entity-system-conformance` executed both readings against live peers. Two independent codecs, one of
them Ed25519 written from RFC 8032 rather than from a library
(`RUN-2026-09-13-b-suite-1-in-python-three-instruments-on-eight-peers` §3):

| Reading | Corpus `signature.1–3` | Live handshake, 8 peers |
|---|---|---|
| **full `content_hash`** (§7.3) | does not reproduce | ✅ **completes on all 8** |
| **ECF bytes** (Appendix E) | ✅ reproduces | ❌ `401 authentication_failed` from `entity-core-go` |
| digest only (§10.2 as written) | does not reproduce | ❌ `401 authentication_failed` |

Their conclusion — *"the pinned corpus and the live handshake cannot both be conformant"* — is right.

### 3a. The handshake is the same surface, and this needed checking before the measurement could carry

The measurement is only decisive if the handshake signature and the corpus's entity signature are
**one surface**. They are, and §4.6 says so three ways: it opens *"The authenticate operation uses
**target-matching signatures**"* — §3.5's model; it builds a `system/signature` entity with
`target: authenticate_hash` — §10.2's type, every field; and its `message` line is §7.3's, comment
included. **§4.6 is an instance of the general rule, not a parallel one.** So *eight peers implement
§7.3 for a `system/signature`* is a statement about the same object the corpus vectors are about.

### 3b. What the cohort has converged on

**Eight of eight peers implement the hash reading.** The sole implementation of the ECF-bytes reading
is the fixture itself. `entity-core-go` — the reference peer — actively refuses it.

⚠ **And the corpus's Class-B categories had never been executed before this seat executed one.** Their
own note: *"Batch 3 read the corpus's Class-B categories and executed none; `F30` came from executing
one,"* filed as their `AP-7`. A normative artifact carried a wrong construction because reading it and
running it are different acts — which is `L8` in its plainest form, found by the seat that built the
instrument to run it.

---

## 4. The ruling

> **A signature is computed over the target entity's full `content_hash` — the multihash-prefixed form,
> format code ‖ digest, 33 bytes under ECFv1-SHA-256 `[MUST]`.** `ENTITY-CORE-PROTOCOL` §7.3 is the
> single normative home. Every other statement of it in this corpus is a restatement and names §7.3 as
> its authority.

**Three independent grounds, any one of which is sufficient:**

1. **Authority.** §7.3 is a **NORMATIVE** algorithm — *"All implementations MUST produce identical
   output for identical input."* Appendix E declares itself a composition of it (§2). §10.2 cites it
   (§1a). There is no home that both states the rule and claims authority for it other than §7.3.
2. **Architecture.** §3.5's signature model is **target-matching**: *"Signatures point TO the content
   they sign."* A `system/signature` carries `target` — a `system/hash` — and **not the signed bytes**.
   A verifier reaching a signature through the invariant pointer
   `{signer}/system/signature/{target_hex}` holds the hash and **may not hold the entity at all**.
   Under the ECF-bytes reading that verifier cannot verify, and §3.5's four stated properties —
   discoverable, cacheable, forwardable, multi-party — all fail on the third: *"Carol can verify Bob's
   authority without contacting Bob"* is false if verification needs Bob's bytes.
3. **Crypto-agility.** §7.3's stated design goal: *"This binds the signature to the hash format — a
   signature made under ECFv1-SHA-256 is distinct from one under any other format."* The format code is
   the domain separator. Signing raw ECF bytes drops it, and the same signature then validates for one
   entity under every hash format the §1.2 table allocates. `EXTENSION-ENCRYPTION` §7.4 already depends
   on the 33-byte form by name — *"the multihash-prefixed form (format prefix ‖ digest — 33 bytes under
   SHA-256, 49 under SHA-384)… these are byte-for-byte the value the sender goes on to bind"* — and is
   the extension-tier consumer that a format-agnostic signature would break.

**Ground 3 is why this is not a coin-flip between two self-consistent readings.** The ECF-bytes reading
is not merely the minority one; it is the one that loses a property the corpus is built on.

---

## 5. The deltas

### D1 — `ENTITY-NATIVE-TYPE-SYSTEM` §10.2: cite, do not restate

**Current:**

> The signature is computed over the target entity's content hash digest bytes. See
> ENTITY-CORE-PROTOCOL.md §7.3.

**Replace with:**

> The signature is computed over the target entity's **full `content_hash`** — format code ‖ digest, the
> same bytes the `target` field carries. `ENTITY-CORE-PROTOCOL.md` **§7.3 is the normative home and this
> sentence is a pointer, not a second statement of the rule**; where they differ, §7.3 governs.
> *(0.8.2.26 — this read "the target entity's content hash **digest** bytes", which is the hash without
> its format code, while citing §7.3, which specifies the hash with it. An unmarked restatement drifted
> from the authority named in its own sentence.)*

Also update the `target` field row to name the same bytes explicitly:

| `target` | Content hash of the signed entity — the full `system/hash` value (format code ‖ digest). **This is the signed message** (§7.3). |

### D2 — `ENTITY-CORE-PROTOCOL` §7.3: say that it is the only home

Append to the paragraph beginning *"Signatures are computed over the full `system/hash` bytes"*:

> **This section is the single normative home for the signature message `[MUST]` (0.8.2.26).**
> `ENTITY-NATIVE-TYPE-SYSTEM` §10.2, §4.6's authenticate pseudocode, §3.5's invariant-pointer path
> width, and `ENTITY-CBOR-ENCODING` Appendix E's `signature` category all restate or compose this rule
> and each names this section as its authority; **none of them may state it differently.** The message
> is the target entity's `content_hash` in full — never the bare digest, and never the entity's
> canonical-ECF bytes. *(0.8.2.26 — the corpus carried all three readings simultaneously across five
> homes; the one that disagreed was the executable one, so it was the only one anybody could measure.)*

### D3 — `ENTITY-CBOR-ENCODING` Appendix E, `signature` category: correct the construction

**Current category row:** *"Deterministic Ed25519 sign/verify over a canonical-ECF-encoded entity…
Each vector encodes the signed entity, signs the canonical bytes, and verifies…"*

**Replace the construction clause with:**

> Deterministic Ed25519 sign/verify over an entity's **`content_hash`**, per `ENTITY-CORE-PROTOCOL.md`
> §7.3 — the message is `varint(format_code) ‖ SHA256(ECF({type, data}))`, **the same 33-byte value the
> `content_hash` category above produces**, not the ECF bytes themselves. Vectors use fixed
> deterministic Ed25519 seeds (named in `.diag` as hex literals); RFC 8032 signing is deterministic by
> construction, so produced signatures are reproducible across impls. Each vector encodes the signed
> entity per Class A, derives its `content_hash` per §7.1, signs that value, and verifies; the
> `canonical` output bytes are the produced signature.

And the `.diag` header comment for the category, which states the same thing informally.

### D4 — the fixture: `signature.1`, `signature.2`, `signature.3` are regenerated

Their `input` maps are **unchanged** — `{seed, entity}` in every case. Only the `canonical` signature
bytes move, because only the message moves: from `ecf_encode(entity)` to
`varint(0x00) ‖ SHA256(ecf_encode(entity))`.

**This is the corpus's own stated procedure, not an exception to it.** `CHANGELOG.md`: *"**Vectors are
never removed.** A landed vector stays a conformance criterion. **A vector that is wrong is corrected in
place** and the correction is recorded here."*

### D5 — a fourth vector, because the defect was invisible to the three that exist

Add `signature.4`: the same entity as an existing `content_hash` vector, so the two categories
**cross-check**. Under the current fixture nothing relates them; under the corrected one, `signature.N`'s
message **is** `content_hash.M`'s `canonical`, and a reader can verify the composition by inspection.
⇒ pair `signature.4` with `content_hash.1`'s `{type: "system/empty", data: {}}`.

**This is the delta that stops the defect recurring**, and it is the only one of the five that is not a
correction. The other four restate a rule; this one makes the artifact check itself.

---

## 6. Cost, stated as a surface and not as a number

**Peers: zero.** Eight of eight already implement the ruled reading; the reference peer refuses the
alternative. No peer edit follows from this ruling.

**The artifact: three vectors of 71, and one new one — and a coordinated digest event.** A conformance
citation names `(spec-version, corpus-name, artifact sha256)`, so `conformance-vectors.cbor`'s sha256
moves and **every published conformance report citing the current digest is citing a superseded
artifact.** That is not a peer change; it is a re-pin, and it is the expensive half.

⚠ **The surface the re-pin ranges over, measured 2026-09-16 by file count, build output and vendored
copies excluded:**

| repo | files referencing `conformance-vectors` / `signature.N` |
|---|---|
| `entity-core-keystone` | **229** |
| `entity-system-conformance` | 25 |
| `entity-core-go` | 18 |
| `entity-core-rust` | 5 |
| `entity-core-py` | 3 |
| `entity-system-generator` | 2 |
| `entity-browser-rust` · `entity-workbench-go` | 0 |

**That is a file count, not a work estimate, and it is published as a count of the search that produced
it rather than as a claim about effort** — most of keystone's 229 are per-peer report artifacts that
re-pin by regeneration. What it does establish is that the re-pin is a cohort event with a named
owner, not a repo-local edit.

---

## 7. Who does what — and arch does not regenerate the fixture

`GUIDE-EXTENSION-DEVELOPMENT` §7 Stage 4: *"TVs are NOT architecture-team-authored inputs; they are
byproducts of impls running against each other and the architecture team canonicalizing what
surfaced."* This ruling does not make arch the author of three Ed25519 signatures.

| Step | Owner |
|---|---|
| The ruling and D1–D3 (spec text) | **arch** — this proposal |
| D4/D5 — recompute the three vectors, author the fourth | a seat that runs code; **`entity-core-go`** as core lead, cross-blessed by a second independent codec before the digest is published |
| Cross-bless | ⭐ **`entity-system-conformance`'s s1-py is the natural second** — RFC 8032 from the RFC, an independent decoder, and it is the instrument that found this. **Two independent codecs agreeing is the standard the defect's own discovery met**, and one oracle cannot measure itself |
| Record the correction in `CHANGELOG.md`, publish the new sha256 | whoever lands D4 |
| Re-pin | each seat, against the new digest |

**The fixture is in `entity-core-protocol`, which is this team's repo — and that changes who edits it,
never how.** Arch rules the text; the signatures are produced and cross-blessed by seats that execute.

---

## 8. What this does not do

- **It does not touch `ECP-R11`**, the floor row that already states the §7.3 reading. That row was
  right; it was the artifact that disagreed with it.
- **It does not rule `CQ-24`** (`system/peer` re-sync). That row was correctly marked *depends on how
  `CQ-22` lands; do not work it first*. It is now unblocked — the signed message is the `content_hash`,
  so `signature.signer`'s width is settled — and it stays open on its own terms.
- **It does not answer `F36`** (the corpus's `peer_id` category cites *"(§1.2 / §7.3)"* with no
  document, and §7.3 is not the peer-id home — §7.4 is). Adjacent, separately filed, still open.
- **It does not change how a signature is found**, only what it covers. §3.5's discovery rules and
  §5.2's target-matching are untouched.

---

## 9. Open items

| # | item | owner |
|---|---|---|
| **S-1** | D4/D5 — regenerate three vectors, author `signature.4`, two-codec cross-bless, publish the new sha256 and the `CHANGELOG` entry | `entity-core-go` + `entity-system-conformance` |
| **S-2** | Re-pin every published conformance report against the new digest | each seat |
| **S-3** | `F36` — the `peer_id` category's dangling `(§1.2 / §7.3)` citation | arch, open |

**S-1 is `CQ-22`'s real discharge.** The text ruling unblocks the twelve `multisig` requirements today —
a requirement author now knows which message to assert — and S-1 is what makes the artifact agree with
them.
