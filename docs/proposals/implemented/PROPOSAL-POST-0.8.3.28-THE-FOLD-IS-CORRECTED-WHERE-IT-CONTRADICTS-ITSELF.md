# PROPOSAL — post-`0.8.3.28`: the fold is corrected where it contradicts itself

**Proposes:** the amendment of the three proposals folded at `0.8.3.27`:
`PROPOSAL-POST-0.8.3.26-A-REQUEST-CARRIED-BY-ANOTHER-IS-VERIFIED-ON-ITS-OWN-AND-THE-CORE-KEEPS-NO-REQUEST-STATE`
(carried), `PROPOSAL-POST-0.8.3.26-THE-SESSION-IS-A-CORE-CONTRACT-AND-THE-SECURE-CHANNEL-UNDER-IT-IS-A-BINDING`
(channel) and `PROPOSAL-POST-0.8.3.25-B-WHAT-THE-SESSION-FOLD-LEFT-OPEN` (B). **It changes no design.** Three kinds
of change, kept apart:

- **Part B — one defect the fold introduced.** §6.8 dispatches a compiled handler with no grant whatever its grant
  scope, wider than B-2 ruled and contradicted by other sentences of the same text (F142 item 2).
- **Part C — wording.** Places where the text already decides the answer and one sentence states it wrong or not
  at all. No behaviour changes for a peer that followed the design.
- **Part D — fourteen choices, ruled.** Places where two careful peers answered one input with two codes. Each is ruled
  from the fundamentals, and each ruling was built and tested at one seat before it was ruled (§6).

**`once` stays as folded** (Part A). Nothing here touches it except where the folded `once` text contradicts itself
(F129 → D-7, F130, F142 item 4) and where DRAFT 1 dropped it (F143).

**Status:** **FOLDED 2026-10-18 as `ENTITY-CORE-PROTOCOL` `0.8.3.29` + `ENTITY-NATIVE-TYPE-SYSTEM` 4.9 + `ENTITY-CBOR-ENCODING` 1.16, with `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13` and `ENTITY-CHANNEL-PLAIN` 1.1. Further findings go to a later amendment, recorded in this log.** **DRAFT 4, 2026-10-18. Parts B–D ruled; F156–F158 ruled into D-10 and D-14.** DRAFT 3 is built at the
reference implementation and at the five second-build peers and measured `0F` there (§6). **Next:** it folds. F157's
one sentence moves four second-build peers, and they build it against the folded text.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, the conformance anchor, the extension authors.

**Requirement:** `0.8.3.28` says one thing per input.
**Origin:**
- the post-merge review of the fold (F128–F142);
- the five slips logged at the fold;
- the two reviews of DRAFT 1, one from the reference implementation's build and one from the second build's
  measurement (F143–F150).

**Removes:** nothing. **Adds:** no mechanism. Each Part D ruling adds at most a sentence of order or disposition.

**Read at:** `entity-core-protocol` `dev` @ `537480f` (`0.8.3.28`); `0.8.3.26` is `e1afffe`. Every claim below, and
every quotation in the two reviews this draft adopts, was re-read against that text. Section and quoted words are the
citation.
**Term:** carried proposal — this document's shorthand for the first proposal named above; not a term of the spec.
**Term:** second build — the conformance anchor's generated implementations, measured beside the reference implementation; not a term of the spec.
**Term:** reference implementation — the implementation that builds each ruling first and carries the reference validator; not a term of the spec.

---

## §0 The verdict first

**The design holds.** No finding requires changing what the design does:

| kind | findings |
|---|---|
| a defect the fold introduced | F142 item 2 (Part B, with F146) |
| wording — the text decides it | F128 (with F143, F144, and §5.4's own statement of the flex), F130, F153, F131's type split, F133, F135, F138, F139, F140 a–j, F148, F158, the five logged slips, F142 items 1, 3–8 (CHANGELOG) |
| a choice, ruled | D-1 (with F147), D-2 (F131's depth, with F145), D-3 (F132), D-4 (F134), D-5 (F136), D-6 (F137), D-7 (F129), D-8 (F150), D-9 (F149), D-10 (F151), D-11 (F152), D-12 (F154), D-13 (F155 a), D-14 (F155 b, with F156 and F157) |
| not this document's | F141 — the extension half, amended in the architecture repository's carried-request proposal §14 |

## Part A — `once` stays as folded

`once` was held on 2026-10-14 and folded at `0.8.3.27` anyway, by riding the carried proposal off hold. **That was
an authoring error: a held part had no file of its own, so it could ride along.** Every seat has built it. **It stays
where it is.** Whether the core needs it, and whether a later proposal removes it, is
`PROPOSAL-HELD-AT-MOST-ONCE-AT-THE-AUTHOR-S-REQUEST` and is not this amendment's.

**DRAFT 1 dropped the `once` step from §5.2's order (F143).** That was an omission, not a change; F128's row below
restores it. Nothing in this document adds to `once`.

## Part B — the defect: a compiled handler with no grant (F142 item 2)

**B-2 ruled:** *"a handler the peer installs ITSELF whose grant scope is empty receives no grant."* The fold wrote it
so in §6.2, §6.8's preamble and §6.8's row-1 note. **§6.8 item 1 and §6.1 *No runnable body* key on *"no
`expression_path`"* alone**, so a compiled handler whose grant scope is **not** empty and whose grant is absent is
`403` under `0.8.3.26`, dispatched under `0.8.3.28` item 1, and `403` under the row-1 note.

**From the fundamentals:** no privilege is gained under the wider reading (the serve bound still applies), but the
refusal that reports a broken install is lost. The narrow test reads only manifest fields the dispatcher already
holds. Fail-closed and B-2's words agree.

**The condition (F146).** §6.2's `grant_scope = requested_scope or internal_scope or []` is truthiness-dependent: with
`requested_scope: []` and a non-empty `internal_scope`, a language whose `[]` is falsy reads `internal_scope`. The
condition is stated without the expression: **the grant scope is empty when `requested_scope` and `internal_scope`
are each absent or empty.** §6.2's line is restated to the same effect.

**Amendment:**
- §6.8 item 1: *"… except for a compiled handler — one with no `expression_path` — whose `requested_scope` and
  `internal_scope` are each absent or empty: its absent grant admits nothing … A compiled handler with any grant scope
  whose grant is absent is refused **403 `permission_denied`**."* The same condition at every site that states the
  exception: §6.8 item 1's own *"a compiled handler written into the tree directly … answers `501`"* · §6.1 *No
  runnable body* · §6.6 invariant 2, including its rationale (*"It reads the stored `expression_path` … the one place
  a handler's shape enters authorization"* → *"It reads the stored `expression_path` and grant scope …"*) · the §6.5
  diagram · §9.1's handler-grant row (*"This applies to every entity-native handler, and to every handler whose grant
  is present and invalid"* gains *"and to every compiled handler with a grant scope"*) · §6.3's `serve_bound` comment.
- §6.8, *"A grant that fails any check is treated identically to a missing grant"* becomes: *"A grant that is present
  and fails any check is refused **403 `permission_denied`** (§3.3), for every handler."*

**Reach.** The test is manifest-only, and that is enough. A compiled handler is dispatchable only when the peer bound
a language-native body to it; one written into the tree, by `register` or directly, has none and answers `501`
whatever its grant (§6.1). So the population dispatched with no grant is exactly B-2's: handlers the peer installed
itself with an empty grant scope. No install-origin field is needed.

**Built:** narrow at go and at all five second-build peers (`403 permission_denied` on a present-but-invalid grant,
measured). The amendment is a no-op for every seat measured.

## Part C — wording (the text decides; one sentence says it wrong)

| id | site | amendment |
|---|---|---|
| **F128** (with F143, F144) | §5.2 order tail; §6.5 prose; §9.5a `CORE-TREE-PATH-FLEX-1`; §6.7 | §5.2, from *"→ scope"*: *"→ **resource admission** (`400 invalid_path`, §5.4) → **handler resolution** (`404 handler_not_found`, §6.6) → scope (`403 capability_denied`) → validity → revocation → the handler's grant (`403 permission_denied`, §6.8 item 1) → operation-existence (`501 unsupported_operation`) → **the `once` step** (`501 once_unsupported`; `409 duplicate_request_id`; `503 once_record_full`; §4.2b) → the handler."* That is §6.5's diagram, which already has this order. **The reason, stated as two:** *"Handler resolution precedes scope because `check_permission` takes the resolved handler as input (§6.5). Resource admission precedes both because an inadmissible target is a fault in the caller's own bytes: its answer depends on nothing the caller is or holds, so it is the same for every caller and reveals nothing about authority or existence."* DRAFT 1's claim that `check_permission` takes the **canonicalized targets** is withdrawn: the pseudocode canonicalizes inside `check_resource_scope` and keeps `NEVER_MATCH` to refuse it (F144). **§9.5a `CORE-TREE-PATH-FLEX-1`**: delete *"so a peer that admits such a request and matches nothing is **also** conformant"*; the target is `400 invalid_path` at §6.5 admission, one answer. **§5.4 states the same flex in its own prose and changes with it:** *"A peer that admits such a request and matches nothing is conformant; the sentinel is what makes that safe"* → *"Such a request is refused `400 invalid_path` at §6.5's resource admission; inside an authorization predicate the sentinel matches nothing, which is what makes a path that reaches one without admission safe."* **§6.5's prose after the diagram** gains *"admit the resource targets"* between *"verify integrity"* and *"resolve the handler"*. **§6.7:** *"a caller without any grants can probe"* → *"a caller whose chain verifies can probe"*. The carried proposal's §3 carries the same slip and is amended with it. |
| **F131** (split) | §3.2 vs NTS §9.4/§9.5 and Appendix B | `params` and `result` are `core/entity` (§3.2's *"MUST be a `primitive/any` entity … Rejection MUST be on the entity type"* decides it). NTS §9.4/§9.5 **and NTS Appendix B's two repetitions** change from `primitive/any`; §9.5 gains `budget_consumed`. The depth of the test is D-2. |
| **F153** | NTS §10.6 and Appendix B vs core §3.11 | `system/bounds` is declared with seven fields in core §3.11 and four in NTS §10.6 and Appendix B; under D-2, `cascade_depth: "x"` is a member-types `400` by one and an ignored unknown field by the other. **Core §3.11 is the declaration**, as for F131: NTS §10.6, its field table and Appendix B gain `parent_chain_id` (`primitive/string`), `cascade_depth` and `chain_depth` (`primitive/uint`), each `optional: true`, with §3.11's meanings. |
| **F133** | TLS13 §6, §4 | the requirement is exporter correctness; replay is one way to show it. A stack whose draws can be fixed reproduces the vector byte-exact; one whose draws cannot shows: the vector's binding value from the vector's exporter secret (RFC 8446 §7.5); its live exporter equal to that computation from its own secret; its session proof for the vector's value, byte-exact; a completed session each way against a stack that reproduces the vector. §4's *"for the same handshake"* → *"for the same exporter secret"*. |
| **F135** | §5.2's grantee clause | **`401`, and the text already says so.** §3.9 says the zero value is *"never a valid content hash"*, so it is not the *well-formed* grantee §5.2's `403` clause names; §3.6's comment, §5.2a's PR-3 row and §5.5's comment name the input as `401`. DRAFT 1 read §3.9 backwards and is withdrawn. One parenthesis: *"a well-formed `grantee` (the zero hash is not one, §3.9) that is not the author is 403 …"*. Measured `401` at every seat. |
| **F138** | §4.6 step 1 | *"its `declarations` is the content hash of the `authenticate` entity carried as the EXECUTE's params (§3.8)"* — what §3.8 and the proof block already say. |
| **F139** | §3.13 `suite` | *"OPTIONAL; when written, spelled as the binding's document names it"*; ECS: its offer's suite name; TLS13: the IANA cipher-suite name; PLAIN: absent. |
| **F130** | §5.2 pseudocode step 1 | the comment claims *"`once: true` with no `author` is refused at this step too"* and no line does it. Inside the `once == true` branch: `if execute.data.author is absent: return INVALID(invalid_request)`. The comment's *"a connect operation reaches it in the connection handler, §6.5"* becomes *"a connect operation is judged at §4.7 step 4 (D-7)"*. |
| F140a | §3.1 | *"requests with no author — the session's own connect operations, `renew` among them — are the common case"* |
| F140b | §3.3 400 row | add `unsupported_content_hash_format`, `unsupported_key_type`, `incompatible_protocol`, `incompatible_hash_format` (§8.3 says §3.3 is authoritative) |
| F140c | §8.3, §4.6 | *"`401` is also every request-time authentication failure (§5.2 step 2, §5.2a), and `unresolvable_grantee` at the chain"* |
| F140d (F148) | §3.13 | the schema cannot state conditional presence, so `optional: true` stays (a record that describes no session has no `parameters.channel`) and the prose carries it as the MUST it already is: *"`parameters`, with `channel`, is **required** on every record of a session; a validator checks it by the record, not by the schema."* *"The entity lives exactly as long as its session"* → *"A record of a session lives exactly as long as its session"*, which removes the contradiction with the no-session record two sentences later. |
| F140e (F148) | §3.13 | *"The number of entries is the number of established sessions, which §4.10 (e) bounds."* DRAFT 1 cited §4.10 (c), which is not a MUST. |
| F140f | §1.6 | delete *"Other transports (QUIC, shared memory, etc.) define their own framing and limits"*; point at §4.10 (a) and the binding's largest `DATA` body |
| F140g | ECS §2 | *"… refused at the first byte that differs from `"ECS" 0x01`"* |
| F140h | PLAIN §1 | *"Fixed: a receiver cannot lower it."* (`plain` has no channel to announce a lower value) |
| F140i | §1.12 P-1 | *"§4.0 (C-0; C-3 on a secure binding), §4.6, §4.7"* |
| F140j | §4.2 | *"§3.3 is the authority"* → *"§3.2"* |
| slip 1 | ECF §4.2, §8.2, A.4 | the retired `nonce` deleted in all three |
| slip 2 | §1.2 | add the status *"**Never allocated** — permanently excluded; refused as Reserved is"*; *"currently allocated codes (`0x00`–`0x09`)"* → *"the codes this table names"* |
| slip 3 | §4.10 | intro: (e)–(h) are MUSTs too; the table gains `rate_limited` `429` (§4.10 (h)) |
| slip 4 | §1.11 | *"§4.11 arm 5a"* → *"§9.1 pre-admission row, arm (5a)"* |
| slip 5 | §9.1 pre-admission arm (4) | *"(4) content-claim refusals, each with its cause's code"*, (4c)/(4d) named with theirs |
| **F142** 1–8 | CHANGELOG | each obligation that changed with no line gets one, in the `0.8.3.27` entry where it changed; item 7 moves there from `.28`'s *Fixed*. **Item 2** gets its line: a compiled handler the peer installs with an empty grant scope and no grant moves from `.26`'s `403` to dispatch. Item 4 (`request_id` unique **and unpredictable**) gets its line. Every Part B and Part D change gets its line in the folding revision's entry. |

## Part D — the choices, ruled

Each ruling below is the one built and tested at the reference implementation, with the sentences that test
added. The second build agreed with each, and measured the same inputs (§6).

**D-1. Member types on a connect operation — (a), with the identification sentence.** Member types first, in §4.7 too,
as a new **step 1a** after pre-admission and before `501`: *no later step can read a member it cannot type* (§5.2's
own reason), and it is the one rule every EXECUTE path already shares. **Added (the test found it):** *"Before
establishment, a frame is an `authenticate` when its `uri` and `operation` say so; every other member is judged by
member types, and an `authenticate` refused there is refused as §4.7 refuses an `authenticate`."* A frame whose `uri`
or `operation` is not text is *anything else* and ends the session. **§4.7 amended with it (F147):** step 4's *"an
operation name absent or not a text string"* moves to step 1a; step 3's *"has its parameters **not evaluated**"*
becomes *"has the fields of its parameters (step 4) not evaluated; the EXECUTE's own members, `params` among them,
are typed at step 1a"*. §9.1's connect refusal order gains step 1a.

**D-2. How deep member types goes — the EXECUTE's declared types, in full, and `params` binds.** Member types judges
every member of `execute.data` against its declared type (§3.2) **through every type that declaration names**:
`resource` is a `system/protocol/resource-target` whose `targets` and `exclude` are lists of `system/tree/path`;
`bounds`, `deliver_to` and `audience` likewise. It stops at `params.data`, whose type is the operation's
`input_type` and is the handler's to judge (`400 invalid_params`). **`params` is an entity whose `content_hash` binds
it (§1.8).** This is the requirement, not a floor: a floor lets `resource: {targets: 5}` be `400 invalid_request` at
one peer and something else at another.

*From the fundamentals:* §5.2's reason for putting member types first is that no later step can read a member it
cannot type, and `check_permission` reads `resource.targets`. A peer that types only the top level must decide what
a non-list `targets` means inside its authorization code, and one peer was measured skipping the resource dimension
there. Typing in full puts every malformed input at one step, before any authority is judged. The `invalid_path`
arms stay reachable: §2.6 types a path as a string, so typing checks string-ness and never calls
`validate_absolute_path` (F145 refutes DRAFT 1's contrary claim). A `params` whose embedded hash lies is the caller's
fault and is `400` at member types, never a store's `500`.

**What changes with it (F145):** §1.8's `params` row (*"SHOULD, MAY defer (§3.4) | — | no — witness only"*) becomes
*"MUST at member types (§5.2)"*; `result` keeps its row. §3.4's *Validation* paragraph says the same for `params` and
keeps the SHOULD and the deferral for `result`. §2.11 gains: *"Every level types the EXECUTE's own members (§5.2's
member types); the levels govern the validation of other entities."*

**D-3. TLS13: a ClientHello offering early data — (a).** Refuse-and-continue and abort are both conformant, and a
check accepts both. No conformant peer can observe the difference (§2 forbids a conformant initiator from offering a
PSK), and pinning one obliges a stack change for nothing.

**D-4. Precedence among receive-boundary causes — (a), cause-major:** size → framing → depth → non-canonical ECF →
closed wrapper → entity test over every entity → hash format over every hash → root binding → `included` key
bindings; the first failing cause's code is emitted. The `0.8.3.10` precedent (*"so that two conformant responders
never answer one input with two codes"*) decides it, and a map-order implementation was measured answering one
frame two ways from run to run. (DRAFT 1's *"one peer matches (a)"* was refuted by measurement and is withdrawn.)

**D-5. Two signatures over the root — (a).** Any signature with `target` = root and `signer` = `author` that verifies
suffices; other signatures over the root are ignored. **This is a security ruling.** Under first-match, a third party
on a `plain` path denies an honest request by adding **any** signature over its root, by any signer; this was
measured live on five of six seats. (b) would make that denial certain, against §4.0's *"no guarantee rests on the
channel"*. (a) is order-independent and still fail-closed: a request with no verifying signature by its author is
`401` as before. `find_signature` becomes `find_signature_by_signer(root, author)`, the form §5.2 already uses
elsewhere.

**Carried to every signature check by a named signer (F159, at the fold).** D-5's reason holds wherever a
signature is checked against a named signer. §5.5's single-signer chain link used the same first-match
`find_signature` by target alone. `find_signature_by_signer` is itself first-match, so a non-verifying signature
that names a constituent removes that constituent from a multi-signature count. All four sites (the request's own
signature, a single-signer link, each multi-signature constituent, and the writer check) now use one predicate,
*"any signature by this signer over this target verifies"*. **This only removes refusals:** anything accepted before
still has a verifying signature by its signer and is accepted after. So no conformant input changes its answer
except the attack's. `included` is outside the signed root, and on a binding that is not secure anyone on the path can
add to it.

**D-6. A connect EXECUTE carrying `author` or `capability` — (c), and the sender rule.** Refused `400
invalid_request` at §4.7 step 4. Ignoring it serves an authored, possibly carried `renew` as the carrier's own session
operation, which is the seam collapse §4.2a's partition exists to prevent; verifying it breaks pre-establishment
`authenticate`. **Added (the test found it):** §4.2a states the sender's half as a MUST: *"a connect EXECUTE is
**sent** with no `author` and no `capability`."* Today §3.2's sentence is only an exemption. Every implementation
checks its general execute path, not only its keepalive: two were measured authoring connect operations there.

**D-7 (F129). `once: true` on a connect operation — (b).** Judged at §4.7 step 4, where §4.7 already judges members:
a connect operation has no `author`, so §4.2b item 1 already refuses every `once: true` on one, and this places that
refusal in the order that governs connect operations. It adds no step. An unimplemented connect operation is `501`,
a second `authenticate` is `409`, `renew` is `400`. §6.5's diagram's `once` arm under the connect branch is deleted
and the branch cites §4.7. DRAFT 1's *"With D-1 (a) it is the same slot"* is false and is deleted: step 1a types
`once` (a `once: 5` is `400` there), step 4 refuses `once: true`.

**D-8 (F150). A refusal that read no `request_id`.** §3.3's schema makes `request_id` a required string, while §4.11,
§4.10 (a) and (d) and the drain's `503 session_closing` all emit refusals that may have read none. **Stated once for
the class:** *"A refusal that read no `request_id` carries the empty string, and a sender MUST NOT write the empty
string as a `request_id`."* It matches nothing, and no response is matched by `request_id` alone anyway (§3.3). The
sender's half is needed: `request_id` is unpredictable only for a `once` request (§4.2b item 8). No schema change. §6.5's drain arm
*"nothing in the request is read"* becomes *"nothing in the request is judged; a `request_id` read best-effort MAY
ride in it (§4.11)"*.

**D-9 (F149). A member an extension adds to the EXECUTE.** §2.10 decides the core's half: *"MUST NOT reject entities
because of unknown fields. Type validation checks defined fields only."* **Ruled:** core member types judges only the
members §3.2 declares. An extension MAY define an additional member: it is inside the signed root, and a peer not
running the extension ignores it. The extension judges it where it reads it, with its own code, after §5.2's order
has admitted the request. **A peer MUST NOT refuse an extension's member at core member types**, because that answers
one input with a code that differs by which extensions a peer runs, ahead of the signature, deadline and chain every
peer emits. A mistyped `deliver_token` is therefore not a core `400`.

**D-10 (F151). A `get` with no `resource` is checked on its prefix — `403`.** §6.3 item 2 makes the handler's
path check *"the sole enforcement for requests that omit `resource`"*, on *"the path it is about to touch"*, and no
sentence says whether a listing touches its own prefix. **Ruled: it does.** When `resource` is absent, the handler
checks the subject the request ranges over, as dispatch would have checked it had it been named: for `get`, the
listing's prefix, which for the empty target is the root. The check is row 1's (`check_caller_path`, §6.3 *Row 1 has
one algorithm*), not a single `check_path_permission` call on the caller's capability (F158). A denial is
**`403 capability_denied`**; the
listing filter then judges each entry as before. When `resource` is present, nothing changes: dispatch has checked
the prefix.

*From the fundamentals:* under the other reading, leaving out `resource` turns a request that naming the root refuses
at dispatch into a `200` with `count: 0`, so one intent gets two answers depending on how it is encoded, and the
enforcement that stands in for dispatch is weaker than the check it stands in for. §3.3's two-empties rule already
requires that the absent case is never answered with something wider than the present one. This ruling applies the
same rule to authority. And §3.3's fail-visible reason decides between the two: a refusal reaches the caller, while an
empty listing cannot be told apart from a root with nothing in it. No data crosses under either reading (the filter
holds), so this is a consistency ruling, not a confidentiality fix. **A grant that covers the root as a named target
covers it absent**: under a catch-all grant, `CORE-RESOURCE-TWO-EMPTIES-1` arm (a) is unchanged. §6.3 item 2 gains:
*"When `resource` is absent, the path checked is the subject the request ranges over — for a listing, its prefix
(§3.3, BROAD-RESULT) — and it is checked by row 1's algorithm (`check_caller_path`)."* **Scope:** core `get` only. The extension operations §3.3 names as BROAD-RESULT (`snapshot`,
`extract`) are the extension specifications' to rule, under the same principle.

**D-11 (F152). A stated minimum is member types: `targets: []` and `request_id: ""` are `400 invalid_request`.**
§3.2 states two minimums on the members D-2 types: `resource.targets` *"MUST contain at least one entry"* (NTS §9.4a
the same), and `request_id` is *"any non-empty string"*. No other declared type in §3.2 or §3.11 states one. **Member
types judges presence and cardinality, and both are structure**, as an absent required member is (so a `resource`
with no `targets` key is `400 invalid_request` at member types, which D-2 already decides). The value of a path stays
with admission (`400 invalid_path`), as D-2 says.

*From the fundamentals:* `check_resource_scope` loops over the effective targets, and on an empty list it returns
`true` without evaluating anything. The dispatch check is vacuous on that input, and caller-controlled input making an
authority check vacuous is the shape §6.3 item 2 calls out (`F68`). Refusing it before authority closes it at the step
D-2 already gives every malformed input. **The two empties are untouched:** `targets: [P], exclude: [P]` is well-typed
and narrowed to empty. It is admitted, and it stays `400 path_required` (§3.3). `request_id: ""` is the value D-8
reserves for a refusal that read none, so a request that carries it is answered with one, and `""` keeps its single
meaning.

**D-12 (F154). Inside D-4's hash-format cause: malformed before unsupported.** Each hash is classified as §6.3's
`put` admission already orders it: a hash that does not decode is `invalid_request`; one whose format the peer does
not run is `unsupported_content_hash_format`, whatever its length; one whose format the peer runs, at the wrong width,
is `invalid_request`. **Across the hashes of one envelope, the cause answers `400 invalid_request` if any hash is
malformed, and `400 unsupported_content_hash_format` otherwise.** *From the fundamentals:* a positional order is a
second D-4 problem inside one cause. It is no better than the map's order, and §1.2's format sets differ by peer. A
hash that does not decode is malformed at every peer, whatever formats it runs, so making that verdict win gives the
same answer for the same bytes at peers with different format sets. That is the reason F128 gives for admission
preceding authority.

**D-13 (F155 a). A connect EXECUTE carries none of the authoring members.** D-6 names `author` and `capability`. A
connect EXECUTE with only `audience` or `expires_at` has no disposition. **Ruled with D-6:** `author`, `capability`,
`audience` or `expires_at` on a connect EXECUTE is refused **`400 invalid_request`** at §4.7 step 4, and the sender
rule reads *"a connect EXECUTE is **sent** with none of `author`, `capability`, `audience` and `expires_at`"*. `once`
stays D-7's. *From the fundamentals:* each of the four binds a request to an author, and a connect operation has no
author and no signature, so on one they are claims nobody signed. A peer that honours an unsigned `expires_at` (`403`)
and a peer that ignores it (`200`) answer one input two ways. Step 4 follows steps 2 and 3, so an unimplemented
operation is still `501` and a second `authenticate` still `409`, whatever these members hold.

**D-14 (F155 b, F157). Resource admission admits every path the caller writes in `resource`.** §6.5 admits *"each
entry of `execute.resource.targets`"* and is silent on `exclude`, and it names only the `NEVER_MATCH` test. **Ruled:**
each entry of `targets` **and of `exclude`** is admitted. An entry that breaks §1.4's path rules as written (a null
byte; an empty segment, which is consecutive `/`) or canonicalizes to `NEVER_MATCH` is **`400 invalid_path`**. The
empty string names the root and has no empty segment (D-10's `targets: [""]`). `validate_absolute_path`'s peer-id test is not
an admission rule for an entry, because an entry may be a pattern and a pattern's first segment may be `*` (§5.4).
*From the fundamentals:* F128's reason covers both members: an inadmissible entry is a fault in the caller's own bytes,
the same for every caller. §1.4's *"Paths MUST NOT contain empty segments"* already binds every path the caller writes,
and admission is the step that has a caller to answer (§5.4, *Path validation is a property of the boundary*). The
other answer, an exclude that covers everything and empties the set, is fail-closed but tells the caller *supply a
resource* (`path_required`), which is wrong: they supplied one and wrote it wrong. §3.3 says the code selects the
remedy. §6.5's diagram and prose, and F128's §5.2 order entry, change to *"the resource's paths"*.

**The second layer, made true (F156).** D-14's premise is §5.4's *"`matches_scope` and `check_resource_scope` treat
an unmatchable `exclude` entry as covering everything"*. The pseudocode does this for a **grant** exclude. It does not
do it for the **caller's**: `effective_targets` tests each target with `is_covered_by(ct, caller_exclude, …)`, and
`matches_pattern(_, NEVER_MATCH)` is false, so the target survives and the caller's exclude is ignored. After
admission, a path reaches that predicate only on in-process sub-dispatch. There an ignored exclude makes the operation
wider than the request: still within authority, but it touches what the caller wrote the exclude to protect. *From
the fundamentals:* an exclude is a carve-out, and §5.4 already rules that an unmatchable carve-out fails open
(0.8.2.21). The safe reading of a carve-out that cannot be read is that it carves out everything. **Ruled:**
`effective_targets` gains the sentinel arm, before its loop: *"if any entry of `caller_exclude` canonicalizes to
`NEVER_MATCH`, return `[]`"*. No target is then a subject, and the request is the narrowed-to-empty case (§3.3,
`400 path_required`). §5.4's consumer table gains the row *"`effective_targets` (§5.2) — an unmatchable **caller
exclude** entry covers every target, evaluated before any target is tested"*, and *"Three of this document's
exclude-reading sites take the sentinel"* becomes four. §5.4's *"the scope check fails closed anyway"* is then true
as written. No inbound answer changes, because admission refuses the input first.

## §5 Not in this document

- **An authored tree `get` with no `resource` under a narrowed child.** Traced to the text and ruled: D-10.
- **Delegated relative patterns: the child granter's frame against the copied form.** **Decided by the text and
  changed by nothing here.** The earlier observation compared two inputs: §5.5a item 2 frames each side of a link by
  that link's own granter, and §5.6's `grant_subset` covers each child grant by some parent grant. A catch-all parent
  grant with no allowance covers a verbatim child's relative pattern. A parent grant that carries an allowance can be
  covered only by itself, in its own frame. Both seats measured follow the text.
- **What an extension answers for a malformed member it defines** (D-9 sends it there). This belongs to the extension
  specifications, not to this amendment.

## §6 The test this draft rests on

- **Built and tested at the reference implementation**, every DRAFT 1 leaning: D-4, D-5 and D-6 each fixed a measured
  defect there; D-1, D-2 and D-6 gained the sentences now in Part D.
- **Measured at six seats** on the Part B–D inputs, 52 rows on `plain`, with a control before each probe. The reference
  implementation matched every leaning. The five second-build peers held the landed text's readings, and they split
  among themselves on five inputs that the current check set cannot see.
- **DRAFT 2 built and measured.** The reference validator gained one row per Part D ruling (D-1–D-9, F128, F135, the
  zero grant token), each shown to fail against a defect planted for it. The second build built every ruling, each
  with a unit test per peer shown to fail with its fix reverted. All five then measured `900 · 0F` on the core
  profile, with the eleven new rows passing and no verdict of an existing check moved. The five splits are gone.
- **Two reference defects found by the second reading, against DRAFT 2's own text:** an authored connect operation
  is refused for its `author` ahead of `501` and `409` (§4.7 puts step 4 after steps 2 and 3; D-6, D-7, D-13); and a
  `resource` with no `targets` key answers `403` where D-2 and D-11 make it `400 invalid_request` at member types.
- **DRAFT 3 built and measured.** The reference implementation fixed both defects and built D-10–D-14, with a row for
  each ruling and the two defect rows added to D-2's and D-7's. Reverting only its dispatcher turned the five rows
  whose rulings needed code red. D-10's equivalence is now measured: under a catch-all grant, the absent case and
  `targets: [""]` give the same `200` and the same count, and under a narrowed child both give `403`. The second build
  built every ruling, with a unit test per peer shown to fail with its fix reverted. Before the build, each of its five
  peers failed only the new rows: D-10, D-11 and D-14 at all five, **D-12 at four** (every peer but one was
  positional), and **D-13 at four** (DRAFT 3's *"the two"* came from an undercount; the reference implementation
  served the input too). After it, all five measured `905 · 0F` on the core profile. The five new rows pass, no
  verdict of an existing check moved, and the sixteen amendment rows pass at the reference and at all five.
- **Three findings from that build, ruled in DRAFT 4:** F156 and F157 into D-14, and F158 into D-10. **F157 moves
  four second-build peers** (they admit an `exclude` with an empty segment). The reference implementation and the
  fifth peer already refuse it. F156 changes no inbound answer, so it gets a unit test per seat and no wire row.
  F158 changes nothing built: every seat built row 1's algorithm.

## Cell disclosure

**Read from:** `entity-core-keystone` `87632736` `2026-10-18` — `tools/scope-cell-table.py` (146 cells; 134 live; 38 with a named oracle vector).

| cell | state | ruling · what changes |
|---|---|---|
| `L2-RES-IN-trailingS` | driven | D-10: row 1's check on the listing's prefix, which D-10 adds as a subject when `resource` is absent. Driven by the reference row for D-10, whose narrowed child is a `trailing/*` pattern |
| `L2-RES-IN-concrete` | no vector | D-10, the same subject under a concrete grant pattern. No oracle vector drives it; the anchor's own probe does |
| `L1-RES-CX-NEVER_MATCH` | no vector | D-14: unreachable from an inbound request, because admission refuses it. Live for in-process sub-dispatch, where F156's arm makes it cover every target |

**F128:** admission precedes every `L1-RES-*` cell, and no cell's verdict changes. **D-11:** the empty target set is not
an operand the table models; the input is refused before L1. **D-1–D-9, D-12, D-13, Part B:** member types, the
receive boundary and the connect order are not scope cells. They are driven by the sixteen `session_amend_*` rows,
which pass at the reference and at the five second-build peers (`87632736`).

## Amendment log

- **FOLDED, 2026-10-18,** at DRAFT 4, as `0.8.3.29`. **Added at the fold:** F159, D-5 carried to every signature
  check by a named signer (D-5's text). Found while folding D-5's pseudocode and ruled by D-5's reason. It is a
  build item for every seat, with no expected change at a seat that already looks up by signer and verifies each
  candidate.
- **DRAFT 4, 2026-10-18.** From the second build's measurement of DRAFT 3. **Ruled:** F157 (admission applies §1.4's
  path rules to every entry, so an empty segment in an `exclude` is `400 invalid_path`) and F156 (`effective_targets`
  gains the sentinel arm: an unmatchable caller exclude covers everything), both into D-14. **Wording:** F158 (D-10's
  check is row 1's, `check_caller_path`). **Corrected:** §6's counts for D-12 and D-13 (four, not three and two); the
  disclosure's D-10 cell (the reference row drives `trailingS`, and `concrete` has no oracle vector). §6 records
  DRAFT 3's measurement.
- **DRAFT 3, 2026-10-18.** From the second build's measurement of DRAFT 2 (F151–F155) and its second reading. **Ruled:**
  D-10 (F151, `403`), D-11 (F152 and `request_id`, member types), D-12 (F154, malformed first), D-13 (F155 a, the
  connect EXECUTE is bare of all four authoring members), D-14 (F155 b, admission covers `exclude`). **Wording:** F153
  (`system/bounds` from core §3.11). F128's row gains §5.4's second statement of the flex. §5's frame question is
  recorded as decided by the text. §6 records DRAFT 2's measurement and the two reference defects. Cell disclosure
  written.
- **DRAFT 2, 2026-10-18.** Both reviews of DRAFT 1 adopted after every quotation was re-read against `537480f`. **Part D
  ruled**, each as built and tested, with D-1's identification sentence, D-2's binding and depth, and D-6's sender
  rule; D-8 and D-9 added. **Corrected:** F143 — the `once` step restored to §5.2's order; F144 — F128's reason is the
  handler half only, with `CORE-TREE-PATH-FLEX-1` and §6.5's prose amended; F135 moved from a `403` derivation to the
  `401` the text states; F145 — §1.8, §3.4 and §2.11 change with D-2; F146 — Part B's condition and every site; F147 —
  §4.7 steps 3 and 4 change with D-1; F148 — NTS Appendix B, F140d, F140e, F130's comment, F142 item 2's CHANGELOG
  line, F141's row. D-4's unmeasured claim about one peer withdrawn. Part A records that `once` reached the core by an
  authoring error.
- **DRAFT 1, 2026-10-17.** `once` stays as folded and is not ripped out. DRAFT 0's Part A (removal) is withdrawn; F129
  returns as D-7, F130 to Part C, F142 item 4 to the CHANGELOG rows. Renamed from DRAFT 0's
  `PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF-AND-ONCE-RETURNS-TO-ITS-OWN-PROPOSAL`.
- **DRAFT 0, 2026-10-17.** From the post-merge review of the fold. Every finding re-read against `537480f`.
