# PROPOSAL — post-`0.8.3.29`: a signature check accepts any candidate that verifies, and a scheme is not a segment

**Proposes:** the amendment of `0.8.3.29` named in
`PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF` (*"further findings go to a later
amendment"*). **It changes no design.** Two kinds of change, kept apart:

- **Part C — wording.** Places where the text already decides the answer and one sentence states it as a list, with
  a definite article, or not at all. A peer that followed the design changes nothing.
- **Part D — two choices, ruled.** Places where two careful peers answer one input with two codes today. Each is ruled
  from the fundamentals below.

**Status:** **FOLDED 2026-10-21 as `ENTITY-CORE-PROTOCOL` `0.8.3.30`** (with `ENTITY-NATIVE-TYPE-SYSTEM` 4.10), at DRAFT 3. Built at the reference implementation (gate exit 0 on every pass at its cut), at both other reference builds (exit 0 under that gate), and at the second build (`912 · 0F` at all five of its peers). **Was:** **DRAFT 3, 2026-10-20.** DRAFT 2 is built at the reference implementation and measured at the second
build (`911 · 0F` at all five of its peers). DRAFT 3 answers what building it found (F167–F172): **wording only, no
new code, and no ruling reversed.** **Next:** the reference implementation builds DRAFT 3's rows and the cohort
converges; it folds when it is measured `0F` at both.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, the extension authors.

**Requirement:** one input, one answer, at every peer; and no check by a named signer that a third party can turn.
**Origin:** the three reference builds of `0.8.3.29` and their reports (F160–F165 below).

**Removes:** `find_signature_by_signer` from §5.2 — it has no caller in this document, and a helper that returns one
candidate is the shape of the defect F160 closes. **Adds:** no mechanism. One named predicate for §1.4's path rules,
so the rules have a site (D-16).

**Read at:** `ENTITY-CORE-PROTOCOL` `0.8.3.29` (`specs/ENTITY-CORE-PROTOCOL.md` sha256
`1804033a61698f62bf3286ecd24a1e77c7f315c6606ac09b2dec7a1f41dda4ab`). Section and quoted words are the citation.
**Term:** reference implementation · second build — as in the amendment above; not terms of the spec.
**Term:** second build — the build that measures the reference implementation's; as above, not a term of the spec.
**Term:** decoy — a planted candidate that a selecting check could pick in place of the honest one; not a term of the spec.
**Term:** reference build — any of the three implementations written from the text, the reference implementation among them; not a term of the spec.

---

## §0 The verdict first

**The design holds.**

| kind | findings |
|---|---|
| wording — the text decides it | F160 (the signature check is a rule over a class; **DRAFT 2:** item 3 covers the identity, and item 6 the readers downstream of the check), F163 (§1.4's path rules have no site in the pseudocode), F164 (admission does not test the first segment) |
| a choice, ruled | D-15 (F161, the `entity://` form at admission), D-16 (F162, control characters), **D-17 (F166, a write at a signature slot that cannot bind there)** |
| a check-set requirement, not core text | F165 — the architecture repository's `GUIDE-CONFORMANCE` §2.4a |
| decided by the text; no change | `tls13` absent at a peer; `verification_failed`; §4.0 `Close`; **a frame spanning transport messages; a negotiated `tls13` group; where a sub-dispatch's presented credential comes from** (§5); **an unreachable relay hop** *(DRAFT 3)* |
| **DRAFT 3 — wording on DRAFT 2** | **F167** (ingestion refuses nothing; §6.5 scoped) · **F168** (why `400`) · **F170** (§4.7's candidate is the derived identity entity) · **F171** (`403 capability_denied`) · **F172** (an undefined caller removed) |

## Part C — wording

### F160. The signature check is a rule over a class, not a list of sites

`0.8.3.29` carried D-5's reason — *"a first-match lookup by target alone lets anyone who can add to `included` deny an
honest request"* — into `signature_verifies`, and the predicate's comment then **listed** where it applies: the
request's own signature, a single-sig chain link, each multi-sig constituent. The pseudocode also calls it at the
writer check. **Every reference build then counted its own tree against that list, and each found more sites than
the list named** — the session proof, a response's signature, a delivered grant's acceptance, a carried request's
bundle, a constituent counter, the implementation's own validator. A list that three independent readers each
extend is not sweeping its class.

**Severity, stated once.** Where `included` is iterated in a fixed order — ECF map order is a fixed order — the
attacker chooses the order: a decoy whose content hash sorts first is a few hundred hashes of grinding, and one
packet then denies the honest request **every time**. A seat whose map iterates randomly sees it half the time and
under-reports it. Over the session proof the denial ends the handshake at both ends, and over a binding that is not
secure (§4.0a) anyone on the path can plant it.

**The text, amended:**

1. **§5.2, `signature_verifies`, the comment becomes the rule `[MUST]`:** *"Every check that a named signer signed a
   target, where the candidate signatures are drawn from an envelope's `included`, IS this predicate: it holds when
   ANY candidate with that target and that signer verifies. A check that selects one candidate — by target, by
   signer, by position, by any key — and then judges it is non-conformant, because `included` is outside the signed
   root and anyone who can add to it chooses what is selected. The sites in this document are examples, not the
   boundary: the request's own signature (step 2); each chain link and each multi-sig constituent (§5.5); the
   writer check (§5.5); the session proof, in both directions (§4.6 step 2, §4.7); a response's signature (§6.5);
   and any count of verifying constituents."*
2. **§4.6 step 2** gains: *"— `signature_verifies` (§5.2): any such signature that verifies satisfies the step."*
3. **§4.7, the initiator's check of the responder's first frame** *(DRAFT 2: both clauses, not one)*. The two
   clauses *"`peer_id_of` the included `system/peer` (§7.4) equals it; its `key_type` is one the initiator can
   verify"* and *"the signature's `signer` is that `system/peer`'s content hash and the signature verifies against
   its key"* become one condition, in the identity clause's place: *"some `system/peer` in `included` has
   `peer_id_of` (§7.4) equal to it and a `key_type` the initiator can verify, and a signature in `included` over the
   proof, whose `signer` is that entity's content hash, verifies against that entity's key (`signature_verifies`,
   §5.2). **The three hold of one candidate; the frame passes if any candidate satisfies all three.**"*
   **DRAFT 3 (F170), the candidate is the identity entity:** the clause reads *"some `system/peer` in `included`
   **whose content hash is the floor hash of its own `{public_key, key_type}` (§4.5a item 1a)**, with `peer_id_of`
   …"*. §4.5a item 1a already makes this entity `[derive-to-meet]` — its data is exactly `{public_key, key_type}`,
   authored under the floor format, its hash the same bytes on every connection — and §3.5 says it carries two
   fields and not three. A `system/peer` with a further data member derives the same `peer_id` under another hash,
   and it is not the identity entity. **So at most one candidate per key can satisfy the clause, and item 6's reader
   has one entity to take.** The ambiguity F170 found was real: five builds kept three different entities, and a
   session that kept the decoy discarded every later response, because those are signed under the honest hash. This
   closes it from the definition rather than by naming a tie-break. It constrains which entity counts, never the
   route by which it is obtained (§4.5a item 1a, *"a property, NOT a prohibition on fetching"*). §5.5's chain
   resolution, which must still verify pre-v7.65 chains, is unaffected. **The
   definite article is the defect, and DRAFT 1 removed it from the signature only.** *"The included `system/peer`"*
   is the same selection one step earlier: two `system/peer` entities with one `public_key` and `key_type` and a
   data member the decoder ignores derive one `peer_id` under two content hashes, so one planted to be examined
   first ends the handshake — every time, where `included` is iterated in a fixed order. Making each clause
   existential on its own is not enough: an identity that derives and a signature that verifies by a *different*
   entity satisfy both separately. The position in the list is unobservable — any failure here ends the session
   with no frame. §4.6 is unaffected: the responder builds the initiator's identity from `authenticate`'s own
   `{public_key, key_type}`, one value, and selects nothing from `included`.
4. **§6.5, the `EXECUTE_RESPONSE` arm:** *"accept only if signed by the peer asked (a signature whose target is the
   root)"* → *"accept only if `signature_verifies` holds over the root for the peer asked (§5.2)"*.
5. **§5.2, `find_signature_by_signer` is removed.** No call site in this document uses it; every verification uses
   `signature_verifies`. The extension-layer function of the same name (`EXTENSION-ATTESTATION` §4.0) reads an
   invariant-pointer slot, which §3.5's *"bound only after it verifies"* already protects, and is unaffected.
6. **§5.2, after item 1's rule `[MUST]`** *(DRAFT 2)*: *"What a check verified is what its caller uses. A reader
   downstream of the check — the identity a session records for its peer, the key a later step verifies against, the
   entity a handler persists — takes the candidate that satisfied the check, and does not select again from
   `included`."* **Making a selection a quantifier is not a local fix:** a second reader that re-derives *"the"*
   entity by the old first-match was correct only while both used the same rule. Once the check accepts any
   candidate, the re-derivation can land on a different one — **the planted entity, now on the trusted side.**
   Two of the reference builds that rewrote the session check had such a reader.

### F163. §1.4's path rules have no site in the pseudocode

§1.4: *"Paths MUST NOT contain null bytes. Paths MUST NOT contain empty segments."* `validate_absolute_path` (§5.4)
tests that the path is absolute and that its first segment is a peer-id, **and nothing else**; `dispatch_path` calls
only it. So the two MUSTs are stated and called nowhere a reader of the pseudocode looks, and every implementation
supplied its own site. D-16 gives them one, and it is part of this finding's fix.

### F164. Admission does not test the first segment

§6.5 admits each `resource` entry on exactly three causes. **All three reference builds independently ran their whole
`validate_absolute_path` at admission**, and so refused `exclude: ["/*/secret"]` and `/not-a-peer-id/data`. A reader
who holds that function reaches for it, and the text does not say not to. §6.5's admission step gains: *"Admission
does not call `validate_absolute_path` and does not test the first segment: an entry may be a pattern (§3.2, §5.4),
and `validate_absolute_path` is not called on patterns. A concrete entry whose first segment is not a peer-id is
admitted and is answered by scope."* **DRAFT 3 (F171):** the sentence continues *"— `check_resource_scope` validates
every concrete target (§5.2), so it is `403 capability_denied` wherever it is not refused earlier."* *"Answered by
scope"* read as the handler's answer at two builds (`404` from an empty store, `400` from the handler's own path
test). Only §5.2's pseudocode reaches `403`, and the text now says so where the reader is.

## Part D — the choices, ruled

### D-15 (F161). `entity://{peer}/x` in a `resource`: the scheme is not a segment

**The split.** F157 refuses an entry with an empty segment *"as written"*. `entity://{peer}/x` contains `//`. One
reference build tests the raw string and refuses it `400 invalid_path`; another strips the scheme first and admits it.

**The fundamentals.**

- **The forms are one address.** §1.4's *"three addressing forms"* are three spellings, and §5.5a requires a
  cross-peer capability to write its resources as *"a fully-qualified URI (`entity://{target_peer_id}/...`), an
  absolute path, or a cross-peer wildcard"*. A rule that refuses one spelling makes that address inexpressible in a
  `resource`, which is a capability's own vocabulary turned away at the request.
- **§1.4's rules are about paths, and `entity://` is URI syntax.** `normalize` is what produces the path. The `//`
  of a scheme is not two separators.
- **The pseudocode is the gap.** §1.4's `dispatch_path` normalizes before it canonicalizes, but §5.4's `canonicalize`
  does not normalize at all: given `entity://{p}/x` it falls to the peer-relative arm and returns
  `/{local}/entity://{p}/x`, which is unmatchable and carries an empty segment. Every reference build's `canonicalize`
  normalizes first; the text does not say so, and §5.5a's MUST depends on it.
- **No address widens.** After normalization, `entity://{p}/x` is `/{p}/x`, which is already admitted. The admitted
  set grows only by the second spelling of addresses it already admits. `entity://{p}//x` normalizes to `/{p}//x`
  and is still refused; `entity:///x` normalizes to `//x` and is still refused.

**Ruled:**

1. **§5.4, `canonicalize`'s first step is `path = normalize(path)` (§1.4).** It stays total. `normalize` is the
   identity on every input that does not start with `entity://`, so `dispatch_path`'s own call is unchanged.
2. **§6.5 admission tests §1.4's path rules on the normalized entry:** *"each entry of `targets` and `exclude`,
   normalized (§1.4) and otherwise as written, breaking §1.4's path rules, or canonicalizing to `NEVER_MATCH`
   → `400 invalid_path`"*.
3. **Inputs, for the check set:** `entity://{p}/x` admitted (answered by scope); `entity://{p}//x` and `entity:///x`
   → `400 invalid_path`; `/{p}/x` and `entity://{p}/x` give the same answer under the same grant.

### D-16 (F162). Control characters: refused, in one predicate, at every site

**The split.** §1.4 says *"All other UTF-8 characters are valid in path segments"* and excludes only the null byte.
Every reference build refuses all of U+0000–U+001F and U+007F at storage, and each cites a §1.4 sentence that does
not exist. One refuses them at admission too; one admits them there. `targets: ["a\x01b"]` is `400` at one peer and
answered by scope at another.

**The fundamentals.**

- **The path set must be one set, because paths cross peers.** A peer caches another's subtree under the other's
  id (§1.4, *local view*). If one peer stores a path another refuses, the subtree does not replicate, and the break
  appears only at the seam. The present text and the present implementations already disagree in exactly this way:
  an implementation built to the text stores `a\x01b`, and no reference build accepts it.
- **The direction is set by the mechanism that already excludes NUL.** NUL is excluded because a consumer that
  terminates strings on it mis-reads the path. The single-byte controls are the same class: CR and LF frame lines
  (logs, line-oriented protocols, an HTTP mapping of a path), ESC drives terminals, TAB separates fields, DEL
  likewise. A path is displayed, logged, served and stored at every peer's edge, and permitting these characters
  places an escaping obligation the spec never states on every consumer at every peer. No name needs them.
- **C1 (U+0080–U+009F) is not in the set.** In UTF-8 it is two bytes, both ≥ 0x80, and is never a single byte a
  byte-oriented consumer acts on. SPACE (U+0020) is not in the set: it is a naming character.
- **The extension layer already assumes this rule.** `EXTENSION-TREE`'s malformed-path rows name *"a control
  character"* as malformed; the core is the document that does not say it.

**Ruled:**

1. **§1.4:** *"All other UTF-8 characters are valid in path segments. Paths MUST NOT contain null bytes"* →
   *"Paths MUST NOT contain a control character — U+0000 to U+001F, or U+007F — and MUST NOT contain empty segments
   (consecutive `/` separators). Every other UTF-8 character is valid in a path segment."*
2. **§5.4 gains the predicate, and `validate_absolute_path` calls it first:**

   ```
   path_rules_hold(path):
     ; §1.4's path rules, the one site (post-0.8.3.29 D-16). Called by
     ; validate_absolute_path (dispatch, storage) and by §6.5 admission on
     ; each normalized resource entry.
     for ch in path:
       if code_point(ch) <= 0x1F or code_point(ch) == 0x7F: return false
     if path contains "//": return false
     return true
   ```

   *DRAFT 3 (F172): the comment named "entity-data path fields" as a caller. No section defines which fields those
   are or where they are checked, and no build has such a site, so the words are removed. A rule naming a site must
   have one.*

   `validate_absolute_path` gains, before its absolute-path test: `if not path_rules_hold(path): return error("path
   rules (§1.4)")`. Its callers answer `400 invalid_path`, as today.
3. **§6.5 admission's first cause** becomes *"breaking §1.4's path rules (`path_rules_hold`)"*.
4. **`CORE-TREE-PATH-FLEX-1`** gains: refuse `a\x01b` and `a\x7fb` (`400 invalid_path`) at admission and at a tree
   write; accept `a\u0085b` and `a b`.

### D-17 (F166). A write at a signature slot that cannot bind there: refused, and with which code

**The split.** A `tree:put` names `/{p}/system/signature/{hex(t)}` and carries a `system/signature` whose `signer` or
`target` derives a different slot. §3.5 binds a signature only at its own invariant pointer, and every reference
build refuses to bind it at the path the request names. They differ on the answer. One bound it at the slot its signer derives and
answered `200` with that path in the result; it now refuses. Two refuse it `403 permission_denied`; the third
build's code is not established. The landed text names no outcome.
§3.3's 400 row lists `signature_path_conflict`, but no section defines it or says when it is returned.

**The fundamentals.**

- **A `put` makes the path it names hold the entity it carries, or it fails.** `tree = path → hash`. A `200` for a write
  that left the path it names empty is a false statement about the tree, and the caller's next `get` of that path
  contradicts it.
- **Relocating the write breaks authorization.** The caller's capability was checked against the path the request
  names. A write that lands at another path — another peer's signature namespace — has an effect no check ran on.
  This is not a choice of answer. It is an escalation.
- **`403 permission_denied` is a different fact.** §3.3 gives it one meaning: the executing handler's own grant is
  missing or fails §6.8. Here nothing about the handler's grant failed. The caller's bytes and the slot disagree.
  That depends only on the request and on what the slot already holds, so it is a `400`.
- **The code already exists and has the right name.** §3.3's 400 row lists `signature_path_conflict`, and it needs
  only a defining home. ~~Ingestion of `included` (§6.5) meets the same fact … and every reference build answers it
  with `signature_path_conflict`.~~ **Struck in DRAFT 3 (F167):** ingestion refuses nothing (below), and the claim
  about every build was not checked against each tree when it was written.

**Ruled:**

1. **§3.5, after *"A signature is bound only after it verifies"* `[MUST]`:** *"An operation that binds an entity at a
   path the caller names binds a `system/signature` at a signature slot `/{p}/system/signature/{hex(t)}` only when
   the signature's `target` is `t`, its `signer` derives `p` (§7.4), and it verifies. Otherwise — a different
   signer or target, a signature that does not verify, an entity that is not a `system/signature`, or a slot already
   holding a different signature that verifies — the operation binds nothing, at that path or any other, and answers
   **`400 signature_path_conflict`**."* **DRAFT 3 (F167):** DRAFT 2's last sentence (*"That is also the code for
   §6.5's ingestion of a carried signature whose slot holds a different one that verifies"*) is deleted. Ingestion
   gives a carried signature no answer of its own: §3.5, *"a verified binding is never displaced"*, so the carried
   one is not bound, and the operation is not refused for it. Refusing would give anyone who can replay an older
   verifying signature, by the same signer over the same target, a way to deny the operation that carries it, which
   is the denial S-10 removed. **DRAFT 3 (F168), why a held slot is `400` and not `409 path_exists`:** §3.3's `409`
   is for a binding that stands in the way of a write that a change of state could let through. A signature slot
   holding a verified signature is never displaced (§3.5), so no change of state lets this write succeed. The arm
   is a property of the request against an immovable occupant, and it is `400` with the other three.
2. **§3.3's 400 row:** `signature_path_conflict` gains its home, *"(§3.5)"*.
2a. **§6.5, *Signature binding*, is scoped to ingestion** *(DRAFT 3, F167)*. It gains: *"This is how an operation
   binds the signatures an envelope carries in `included`. A carried signature that the §3.5 invariant pointer
   cannot take — its slot holds a different signature that verifies — is not bound, and the operation is not refused
   for it. It never governs the path a write names: a write at a signature slot is §3.5's rule (`400
   signature_path_conflict`), and its signature is never relocated to the slot its signer derives."* One reference
   build read this paragraph as licence to move a write to the derived slot.
3. **Inputs, for the check set**, each refused input paired with an admitted one (F165): a stranger's verifying
   signature over `t` put at the destination's slot → `400 signature_path_conflict`, and the same signature put at
   the stranger's own slot → `200`; a signature over `t′` put at the slot for `t` → `400 signature_path_conflict`;
   after either refusal, a `get` of the path the request named finds nothing bound by it. The check asserts `(status, code)`,
   not status alone.

## §5 Decided by the text; no change

- **`tls13` absent at a peer is conformant.** §4.0a's binding table: `tls13` *"Optional"*; *"`ecs` is the one mandatory
  binding"*. `ENTITY-CHANNEL-TLS13` §4 already forbids a second derivation under the name. A peer whose TLS stack
  cannot read the RFC 9266 exporter and the negotiated group does not register `tls13`. Whether a third-party stack
  is worth its trust surface is that implementation's decision, not the protocol's.
- **`verification_failed` is not a defined code.** §3.3 names it only as an example of a catch-all that *"MUST NOT"*
  be surfaced on an authorization path. A 400 with no more specific code is §3.3's default, `invalid_request`.
- **§4.0 `Close` and `503 session_closing`** are unambiguous text; a build that lacks them owes the build.
- **A frame MAY span transport messages** *(DRAFT 2)*. §4.0 C-5: *"A frame MAY span transport messages: a sender
  splits the frame stream to its binding's largest `DATA` body, and the split is not observable above the channel."*
  Writing one frame as one message is an implementation's choice, and a good one — it halves the message count. It is
  not an obligation, and it cannot be: a frame larger than the largest `DATA` body has to span. A check that the
  responder's `hello` is the first frame in the clear reassembles the frame stream from the `DATA` bodies and asserts
  the first **frame**, not the first **message**.
- **Where a sub-dispatch's presented credential comes from** *(DRAFT 2)*. From the target, by the ordinary
  route: §6.9a.2, the `authenticate` response's grant *"is the path by which a remote peer receives authority over
  the local peer's namespace"*, and `system/capability:request` asks for more. That grant is minted by the target and
  names the connecting peer, which is §1.4 PD-2's presented credential word for word. **What the target grants is its
  operator's choice; the core sets a floor and nothing else.** Connecting spends no handler's grant — `authenticate`
  carries no capability — so it is outside PD-2's scope test (*"the peer originating as itself"*). An implementation
  that refuses before it has connected to receive the credential, or that sends a handler's dispatch by a path that
  never reaches the gate, departs from PD-2 as written. No core change.
- **A `tls13` peer verifies the negotiated group** *(DRAFT 2)*. `ENTITY-CHANNEL-TLS13` §2: *"After the handshake
  each end reads the negotiated group and ends the connection if it is not the hybrid group: a configured preference
  is not a verified outcome."* Configuring the preference is necessary and not sufficient. A peer whose stack cannot
  report the group does not register `tls13`.

- **A relay hop that cannot be connected to** *(DRAFT 3; a reference build's question)*. It is unreachable, and the
  PD-2 gate is not consulted for it. The previous bullet already says so: PD-2 runs after the connect that
  delivers the credential, so a connect that fails ends before the gate, and answering it with the gate's `403`
  departs from PD-2 as written. An unreachable intermediate hop is `EXTENSION-RELAY` §3.1.1 routing; §6.2.1's
  fallback is the terminal hop's and runs under the forwarder's own authority. A clarifying sentence in
  `EXTENSION-RELAY` is parked with the relay review; the answer does not wait on it.

## §6 The test this draft rests on

Not yet built. Each reference build reported its F160 sites fixed with a unit test that fails when the fix is
reverted; the reference implementation enforces the class with a scan for a signature loop that commits to its
first candidate. D-15 is built at one reference build and D-16 at one; each is the other's open item. **What DRAFT 1
asks:** the reference implementation builds D-15 and D-16 and a row for each, with the admitted input beside every
refused one (F165), and a wire row for F160 at the session proof; the second build measures.

**DRAFT 2 adds:** a wire row for item 3 at §4.7 — a responder `hello` whose `included` carries a decoy `system/peer`
that derives the same `peer_id` under a different content hash, placed to be examined first, beside the honest
entity; the initiator completes, and records the honest identity — and D-17's three paired inputs.

**DRAFT 3 adds:** item 3's decoy row asserts the kept entity is the one whose hash is derived from the key (F170),
whichever order the two are planted in; F164's row asserts `(403, capability_denied)` for a concrete target whose
first segment is not a peer-id, not status alone (F171); and an ingestion row: an envelope whose `included` carries
an older verifying signature by the same signer over a target whose slot already holds a different verifying one →
the operation succeeds and the slot is unchanged (F167). The `plain`
first-frame check reassembles the frame stream (§5).

## Cell disclosure

**Read from:** `entity-core-keystone` `7799b403` `2026-10-18` — `tools/scope-cell-table.py` (134 cells; 12 collapsed).

**No cell:** D-15 changes `canonicalize`'s input domain, not any cell's operand: every operand in `L1-RES-*` and `L2-RES-*` is tabled after canonicalization, and the table has no URI-form axis, so the `entity://` spelling of an operand is not a cell. *(DRAFT 1–3 tabled this as a row in state "as tabled", which is not a drive state; restated at the fold.)*

**D-16, D-17, F160, F163, F164:** path rules, admission, signature checks and signature-slot writes are not scope cells.

## Amendment log

- **DRAFT 1, 2026-10-18.** From the three reference builds of `0.8.3.29`. **Wording:** F160 (the signature check over
  its class; `find_signature_by_signer` removed), F163, F164. **Ruled:** D-15 (F161), D-16 (F162). F165 to the
  architecture repository's `GUIDE-CONFORMANCE` §2.4a. §5 records three questions the text decides.
- **DRAFT 2, 2026-10-19.** From the reference builds of DRAFT 1. **Wording:** F160 item 3 covers the identity clause
  as well as the signature, as one condition on one candidate; item 6 makes a downstream reader take the verified
  candidate. **Ruled:** D-17 (F166) — a write at a signature slot that cannot bind there is `400
  signature_path_conflict`, which gains its home in §3.5. **§5 gains three answers the text already gives:** a frame
  spanning transport messages (C-5), the negotiated `tls13` group, and where a sub-dispatch's presented credential
  comes from (§6.9a.2, PD-2). A D-18 ruled in core for the last of these is withdrawn: the core already decides it,
  and the relay-specific half is `EXTENSION-RELAY`'s.
- **DRAFT 3, 2026-10-20.** From the second build's measurement of DRAFT 2 and the reference implementation's audit.
  **Wording, no ruling reversed:** F167 (D-17's ingestion sentence deleted; §6.5 *Signature binding* scoped to
  ingestion), F168 (why the held-slot arm is `400`), F170 (§4.7's candidate is the derive-to-meet identity entity,
  so at most one satisfies), F171 (F164's *"answered by scope"* is `403 capability_denied`), F172 (an undefined
  caller removed from D-16's comment). **§5 gains** the unreachable relay hop. F169 is not here: it moved to
  `PROPOSAL-POST-0.8.3.29-B-THE-CHANNEL-IS-A-KNOB-PRICED-NOT-FORBIDDEN-AND-A-REQUEST-CARRIED-ALONE-IS-NOT-A-CONNECTION`
  CS-5, which is parked.
- **Folded 2026-10-21 as `0.8.3.30`.** **Added at the fold, wording:** §3.5's held-slot arm says what *verifies* means for
  the occupant — the same three conditions, judged at the slot it occupies, never by the signature that arrives. Every
  reference build and the second build built it that way, and one build had judged it by the arriving signature's
  signer. §6.5's ingestion sentence says the same. **Not in this fold:** a relabelled signature that verifies at a
  slot first keeps the signer's own out (F173). It predates this draft and is the next amendment's.
