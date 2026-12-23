# PROPOSAL — keystone cross-substrate hardening (the before-freeze bundle)

**Status:** FOLDED 2026-07-24 as spec amendment **0.8.1** — the clarifications/status-reconciliations
(A1, A2, B1, B2, C1, C3, D1 defects A+B, D2, F1, F2) are applied to `ENTITY-CORE-PROTOCOL.md` +
`ENTITY-NATIVE-TYPE-SYSTEM.md`. **Held:** **C2/W6** (mint-time absolutization — behavioral, gated on its §PR-8
demonstration); **Appendix-B systemic regen** (D1 `[K]`, mechanical); **Group E** editorial one-liners. Ratifies
on the 28-peer cohort re-run. _(Was: DRAFT 2026-07-21.)_
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` (v0.8.0) + `specs/ENTITY-NATIVE-TYPE-SYSTEM.md` (v4.2.1)
**Provenance:** the `entity-core-keystone` cross-substrate conformance sweep (findings F31–F48 + the named
RT-/W hand-offs), triaged in `entity-system-architecture/docs/research/reviews/ABSORPTION-keystone-findings-F31-F46-and-named-handoffs.md`. Each item below was surfaced by a specific generated peer failing (or vacuously passing) a real conformance run.
**Scope:** a bundle of **non-functional-hardening + editorial/consistency** amendments — no wire renumber, no
new opcode, no V8 semantic change. The wire core stays locked ([ADR-0002]). These are the "land before the
core freeze" items; bundling them into one proposal lets the cohort re-run the conformance matrix **once**.
**Impact:** every implementation follows (core changes are held to the strictest bar). Each amendment names
its conformance demonstration; the bundle ratifies only when the corpus + the keystone cohort exercise it.
**Verification:** spot-checked against the working tree this session; `[V]` = verified against spec text,
`[K]` = on keystone evidence pending an authoring re-read. §/line anchors are to `ENTITY-CORE-PROTOCOL.md`
v0.8.0. (The inline `v7.x` markers quoted below are the spec's **own** amendment annotations within the 0.8.0
text — its internal edit history — not a document version.)

---

## 0. Motivation

Four ground-up alien substrates (and the Unison peer) exercised the spec from angles the reference
Go/Rust/Py cohort shares a blind spot for. They surfaced two classes of latent defect: **(1) concurrency /
identity edges that are invisible on "easy" substrates** (a GC hides a refcount race; a buffered writer hides
frame interleave; a Go `hex.EncodeToString` default silently becomes de-facto spec), and **(2) internal
prose inconsistencies** where two sections of the spec disagree, so two conformant readings diverge across a
peer boundary. None is a wire-format defect — the wire core is correct; its *edges* are under-pinned. Left
unfixed, each is a cross-impl interop bug that passes prose review and is caught only by an implementation.

The amendments are grouped by surface. Group A (concurrency) and Group B (status/identity ordering) are the
highest-severity — each already caused a real crash or a real status divergence.

---

## Group A — concurrency-safety (the store-safety floor's blind edges)

The v7.75 §4.8 store-safety MUST and the §4.9 resilience floor already require a peer not to crash under
concurrent dispatch. Two peers crashed anyway, because the floor didn't name the specific data structures they
raced. These amendments make the existing floor *explicit* at the two edges that slipped through.

### A1 — RT-13a: §4.8 store-safety explicitly includes reference counts `[V]`

**Current (§4.8, "Store-safety under concurrent dispatch", v7.75).** "Implementations MUST make the **content
store and tree index** safe under concurrent access from per-request dispatch. A peer whose store data-races …
is non-conformant …"

**Problem.** The keystone C peer (`A-C-009`) hit a **use-after-free on a shared-entity reference count** under
the live §4.8 gate — it read "the content store" as the entity map and synchronized *that*, while the refcount
bookkeeping (a separate structure in a manual-memory substrate) raced. Passed S2/S3 green first; the race is
invisible on any GC/ARC substrate. §4.8 already forbids this in principle (a refcount is store bookkeeping),
but "content store and tree index" did not make an impl author see it.

**Proposed (clarify, not a new MUST).** Extend the §4.8 sentence: "… make the content store and tree index —
**including reference counts and any shared per-entity metadata (not only the entity map itself)** — safe under
concurrent access …" Add: "*On a manually-memory-managed substrate this specifically includes the refcount
used for content-store lifetime; an unsynchronized refcount decrement from concurrent dispatch is a
use-after-free, i.e. the §4.9 no-crash class.*"

**Conformance.** No new vector needed if §7b T2.1 sustained-load is run on a manual-memory peer; the existing
`concurrency` category catches it (the C peer crashed under T2.1 once the refcount raced). Note the substrate
dependency in the §7b generator-menu (already lists store-safety mechanisms).

### A2 — RT-13b: whole-frame write atomicity on a shared connection `[V]`

**Current (§6.11(a), reentrant dispatch).** "Multiple outbound EXECUTE calls on the same pooled connection
MUST be able to proceed concurrently" (and §6.11: inbound processing MUST NOT block on outbound dispatch).

**Problem — a genuine gap.** §6.11 *mandates* concurrent outbound on one connection but says nothing about the
**byte-level write**. The keystone Io peer (`A-IO-002`) used a yielding write primitive: two concurrently
dispatched frames **interleaved their bytes** on the wire → the receiver decoded garbage. So the spec both
requires concurrency (§6.11(a)) and, unstated, requires that concurrency not corrupt the framing — the
reconciliation is missing.

**Proposed (new MUST, §6.11 — the companion to (a)).** "**(a′) Frame-write atomicity.** While outbound
dispatch on a shared/pooled connection proceeds concurrently (a), each wire frame (§3.3) MUST be written to
the connection **atomically with respect to other frames** — the bytes of two distinct frames MUST NOT
interleave on the connection. Concurrency is at the dispatch/await layer; the byte-level write of a single
frame is serialized (a per-connection write lock, an internal writer queue, or an equivalent). This does
**not** reintroduce the §6.11(a) prohibition on holding serialization across the send+recv cycle — the lock is
held only for the duration of one frame's bytes, never across the await."

**Conformance.** New `concurrency` probe **T1.5 frame-integrity**: N concurrent outbound frames on one
connection; assert every received frame decodes as a complete, well-formed envelope (no torn/merged frames).
Catches the Io class; a correctly-architected peer passes unchanged.

---

## Group B — status-code & identity-ordering reconciliation

### B1 — F32: no/bad `author` is auth-class 401, not 403 `[V]`

**Current — a direct contradiction.**
- §4.4: "Every authenticated EXECUTE MUST include `author` and `capability` in data. Peers MUST reject
  requests missing **either** with status **403**."
- §5.2a discriminator (v7.71): "a request-time failure is **auth-class (401)** when the EXECUTE itself cannot
  be authenticated (**no/bad author**, no/bad/missing signature) … **authz-class (403)** when the verified
  signer's capability does not authorize the operation."

A missing-`author` EXECUTE gets **403** from §4.4 and **401** from §5.2a. Clients key off the status class
(retry-with-auth vs. give-up-forbidden), so this is a live cross-impl divergence.

**Proposed.** Replace §4.4's blanket clause with the split, deferring to §5.2a as authoritative:
"Every authenticated EXECUTE MUST include `author` and `capability` in data. A request **missing or carrying an
unverifiable `author` / signature** is an authentication failure → **401** (auth-class, §5.2a); a request that
authenticates but **lacks a covering `capability`** is an authorization failure → **403** `capability_denied`
(§5.2 / §5.2a). The §5.2a enumeration is authoritative for the (status, code) tuple." §5.2a is unchanged (it is
already correct); this makes §4.4 stop contradicting it.

**Conformance.** The §5.2a-enforcing `security`/`authz` vectors already assert 401 for no-author; add/keep a
`missing_author → 401` row so the §4.4-reading impls are gated. (Two impls, Nim/Julia, followed the stale
§4.4 prose — the vector pins the resolution.)

### B2 — UN-b (→ F48): hoist key_type validation ahead of identity binding `[V]` — *corrected*

**Corrected scope.** The `400 unsupported_key_type` MUST **already exists** — §4.6 line 1811: "MUST reject a
`key_type` outside the known/negotiated set with **400 `unsupported_key_type`**." (My first pass mis-reported
it absent; a truncated grep.) So this is **not** "define a missing status." The real defect is **placement +
ordering**: that MUST sits inside the **"Hardening (SHOULD)"** paragraph, and §4.6 does not state it runs
**before** the step-3 identity binding (which rejects `peer_id`↔`public_key` mismatch with `401
identity_mismatch`, line 1805). A peer that implements the numbered steps in order (Unison, `A-UN-016`) reaches
step 3 first and returns `401 identity_mismatch` for an unknown key_type — misleading (the identity was never
mismatched; the algorithm is unsupported) and divergent from a peer that runs the up-front check.

**Proposed (§4.6).** (1) **Hoist** the key_type-support check out of the "Hardening (SHOULD)" block into an
explicit **numbered step 0** of §4.6, MUST-level and ordered **before** step-3 identity binding: "MUST validate
`authenticate.key_type` is a supported allocated key_type (§1.5); an unsupported key_type → `400
unsupported_key_type` before any identity binding." (2) Keep the existing 400 status; add a §3.3 status-table
row if one is missing. (3) Note the decode obligation: the experimental range (`0xF0–0xFD`, §1.5) carries no
per-code string, so producing the 400 requires decoding the varint key_type — name it.

**Conformance.** The connect-surface vector `unknown_key_type → 400 unsupported_key_type` (already listed in the
§9 register) gates the ordering — it must fail a peer that returns `401 identity_mismatch`.

---

## Group C — capability & scope

### C1 — UN-a (→ F47): disambiguate the two "peer pattern" namespaces `[V]` — *keystone's proposed fix corrected*

**Finding (Unison, oracle `PEER-PATTERN-2`).** A peer implementing §3013 literally failed the oracle, which
expected a transitional Base58 peer_id form §3013 forbids. Keystone proposed **"add the Base58 form to §3013."**

**This proposal REJECTS that fix** — the direct read shows it would reopen a deliberately-closed hole:
- **§3013** `system/capability/policy/{peer_pattern}` is a **content_hash hex** segment with **exactly two
  forms** (the invariant-pointer hex, or the literal `default`). §3018 closes it — "partial-prefix matchers …
  are NOT valid; impls MUST NOT accept them" — *on purpose* (peer IDs are uniform random hashes; a prefix
  matcher is a typo-attack surface). Adding a Base58 form here reopens exactly that.
- The **transitional Base58** form (the ~§1156 rule-3 "lazy canonicalize") belongs to a **different
  namespace** — the capability **`peers:` scope** IdScope patterns (`peers: include = ["/{peer_id}/…"]`),
  which *are* peer_id Base58 and *do* accept a pending-canonicalization form.

They collide only in the **name** "peer pattern." **Proposed fix — disambiguate, don't merge:** (1) rename the
policy-path token in prose (e.g. `{caller_peer_hex}` everywhere, reserving "peer pattern" for the scope
namespace) and cross-reference both directions so no impl applies §3013's hex-only closure to the Base58 scope
patterns; (2) if the oracle's `PEER-PATTERN-2` tests a Base58 form against the **policy path**, it
**over-demands** — route that back to keystone as an oracle fix, not a spec change. No behavior change to
either namespace; both are already correct.

**Conformance.** No new vector (both behaviors are already gated); the fix is prose disambiguation + an oracle
correction routed to keystone.

### C2 — W6: mint-time resource absolutization `[K]`

**Finding.** The §PR-8 granter-frame canonicalization bug beat 6/6 reference impls because relative cap
resources canonicalize at **verify** time against the granter's frame. Absolutizing the resource **at mint**
(and matching absolute at verify) makes the whole bug class **structurally impossible**.

**Pressure-test (this session).** The `request`/`delegate` mint paths both have a **known granter frame** at
mint (the local peer signs). The one edge is a resource pattern that references an **as-yet-uncontacted peer**
(no pubkey yet) — which is the *same* case the ~§1156 rule-3 lazy-canonicalization already handles for
`peers:` scopes. So mint-time absolutization is feasible for the resource frame, with the uncontacted-peer
reference deferred to the existing pending-canonicalization machinery.

**Proposed (§5.5 / §5.5a — design amendment, conformance-gated).** At cap mint, absolutize the cap's resource
frame to the granter's absolute namespace and store the absolute form; verify matches absolute-to-absolute
(no verify-time granter-frame canonicalization). Uncontacted-peer references follow rule-3
pending-canonicalization. **This one requires the conformance demonstration before it lands** (the §PR-8
V1′-family vectors are the regression surface — `AUTHZ-ATTENUATION-FOREIGN-GRANTER-*`); it is the one item in
this bundle that is a behavioral change rather than a clarification, so it carries the strictest gate.

### C3 — F40: §5.2 scope matching is typed per-dimension, not "uniform" `[V]`

**Current (§5.2, line ~1031).** "The `matches_scope` algorithm accesses these fields structurally and works
**uniformly** across both [path-scope and id-scope] types."

**Problem.** The matching is **not** uniform — it is **typed per dimension**: `path-scope` dimensions
(handlers, resources) are **canonicalized per §1.4** before matching (§333, §1152–1155), while `id-scope`
dimensions (operations, peers) are **literal** string-compare. The SQL peer (`A-SQL-008`) read "uniform,"
applied one matcher to both, and produced a real **ALLOW** bug. Two impls guessing the typing diverge on ALLOW
across a peer boundary — a latent interop hazard.

**Proposed.** Replace "works uniformly across both types" with: "matches each dimension **by its scope type**:
`path-scope` values are canonicalized to absolute paths (§1.4) before comparison; `id-scope` values are
compared as literal identifiers. The two MUST NOT be interchanged — a path dimension matched literally, or an
id dimension canonicalized, is a conformance defect." 

**Conformance.** A `security`/`authz` vector pinning a path-dimension match that only succeeds under
canonicalization and an id-dimension match that only succeeds literal (the SQL peer's ALLOW bug is the
worked case).

---

## Group D — type system & path encoding

### D1 — F37: fix two dangling peer-id refs + the 14-vs-15 bootstrap count `[V]` (framing corrected on re-verification) + Appendix B regen `[K]`

> **⚠ DIRECTION REVERSED 2026-07-27 (supersedes the fix direction below; keystone ratify-precondition audit).**
> This section chose to reconcile onto **`system/identity/peer-id`** and asserted the oracle "already gates the
> registered `system/identity/peer-id` name." **Both were wrong.** Keystone's audit found the oracle core-type
> floor and 36 cohort peers gate **`system/peer-id`**, and `system/identity/` is the **EXTENSION-IDENTITY**
> namespace — the wrong home for a **core** protocol primitive (`peer-id` is bootstrap type #14, used in the
> connect handshake before any extension loads). **Resolution: canonicalize on the core name `system/peer-id`.**
> The type system + machine spec are reconciled to it (reversing F37's first pass); the cohort + oracle were
> already correct, so **no oracle change, no core-gate fingerprint move** (the F32/F48 pattern). The Defect-A/B
> analysis below stands; only the *target name* flips `system/identity/peer-id` → `system/peer-id`. See the
> `entity-core-protocol` CHANGELOG 0.8.1 F37 entry + `ARCH-RESPONSE-2026-07-27-0.8.1-ratify-preconditions.md`.

**Re-verification correction (2026-07-21) — the earlier framing was a grep artifact (third of this arc, cf.
RT-13a/UN-b).** The claim "two competing type definitions — `system/identity/peer-id` **and**
`system/peer-id := primitive/string`" does **not** hold against `ENTITY-NATIVE-TYPE-SYSTEM.md` v4.2.1: there is
**no** `system/peer-id := primitive/string` definition anywhere (a `:=` / `"name":` search for a bare
`system/peer-id` def is empty). `system/identity/peer-id` is the **sole** peer-id type (§4.8, "extends
`primitive/string`", bootstrap table row 14). The previously-cited straggler lines (1236/1249/…) were also
wrong. The actual, text-verified defects are smaller and concrete:

- **Defect A `[V]` — two dangling `type_ref`s to an undefined type.** The `system/peer` supporting type's
  `peer_id` field references `system/peer-id` — a type **defined nowhere** — in **both** its primary def
  (§10.1, line 1453) **and** its Appendix B copy (line 2399). Every *other* `peer_id` field already uses the
  canonical `system/identity/peer-id` (§4.8; lines 639/1082/1116/2225/2243). This is two typo'd dangling refs,
  not a competing definition. **Fix:** point both `system/peer.peer_id` refs at `system/identity/peer-id`.
- **Defect B `[V]` — the §4.4 bootstrap count contradicts its own table.** The table is titled "The complete
  set of **14** bootstrap types" and its footer says "treat these **14** types as built-in" (echoed at lines
  19, 134, 412, 1776), but it lists **15 numbered rows** (row 15 = bare `entity`). Keystone `A-PD-012`'s
  "14 vs 15-row" is correct. **Fix (recommended):** keep the **14** count and render `entity` as a **distinct,
  un-numbered primordial row** below the 14 — §2.7.1 already frames bare `entity` as the root that "precedes the
  namespacing entirely" (co-arising with the type system, *not* one of the namespaced bootstrap types), so it
  should not be numbered as "bootstrap type #15." (Alternative: bump every count to 15 — aligns the table at the
  cost of 5 prose edits and reclassifies `entity` against §2.7.1's framing; not recommended.) *Reconciliation
  call to confirm at fold.*
- **Appendix B systemic staleness `[K]` — not yet re-verified.** Keystone `A-PD-012` further reports Appendix B
  (line 2162, "Protocol Type Definitions") has drifted from the primary §9/§10 defs beyond Defect A
  (`primitive/any` vs `core/entity` slot typing, missing `extends`). Appendix B exists and Defect A confirms it
  mirrors at least one primary defect, but the *systemic* drift claim needs a full Appendix-B-vs-primary diff —
  a mechanical regen best done at fold. **Fix:** regenerate Appendix B from the primary defs so it cannot
  re-drift. Tagged `[K]` pending that diff.

**Conformance.** The `type_system` category (§9.5 floor) already gates the registered `system/identity/peer-id`
name; the fix makes the `system/peer` field refs, the §4.4 count, and Appendix B agree with it. Defects A and B
are editorial-direct; the Appendix B regen is a mechanical pass whose output the cohort `type_system` run
re-blesses.

### D2 — RT-14: lowercase-hex in tree paths is a general MUST `[V]`

**Current (§3.5).** Lowercase-hex in invariant-pointer paths is stated as a **convention** ("Hex encoding
convention"), and "**Convention, not requirement — except for chain-participating capabilities**" (v7.44).

**Problem.** For **general** tree paths the lowercase-hex is only de-facto — it holds because Go's
`hex.EncodeToString` defaults lowercase. The keystone Common Lisp peer (`A-CL-009`) emitted **uppercase** hex:
self-loopback passed (its own reads matched its own writes), but it failed the oracle (case-sensitive path
keys). This is the one confirmed "a Go default silently became the spec" instance.

**Proposed (§3.5).** Promote to a general MUST: "Content-hash hex in **any** tree path segment (not only
chain-participating capabilities) MUST be **lowercase**, format-code byte included. Path segments are
case-sensitive; uppercase hex is non-conformant." (Subsumes the existing chain-cap-specific MUST.)

**Conformance.** `universal_address_space` / `tree_operations` vector: store at a path with a content-hash
segment, read back with the canonical lowercase form; an uppercase-emitting peer fails. (The CL peer is the
worked case.)

---

## Group E — lower-severity clarity notes (batch; several are editorial-direct)

Each is a one-to-two-sentence clarification where the *behavior* is correct but the prose let an impl (often
several, independently) misread it. Per `CONTRIBUTING.md`, the purely editorial ones MAY land direct; they are
listed here so the bundle is complete and the cohort re-run covers them.

- **F36 — signature construction ambiguity `[K]` (§7.3 + ECF §E).** The corpus `signature` category signs the
  canonical ECF bytes `sign(seed, ECF{type,data})`; §7.3 signs the **content_hash**. Same word, two signed
  messages — an impl reading only §7.3 fails the corpus `signature` vectors with no pointer. **Add one line**
  distinguishing "ECF-signature" (codec/corpus) from "content_hash signature" (§7.3 protocol). Not a logic
  defect.
- **format_code=128 asymmetry `[K]` (§4.3/§4.7).** Construct-emits-vs-receive-rejects is correct but stated
  nowhere; **3 peers** (OCaml A-OC-004, CL A-CL-007, Prolog A-PL-011) independently escalated it. **Add the one
  clarifying sentence** on the emit/reject asymmetry.
- **F45 — request-root signature persistence `[K]` (§6.5).** `ingest_envelope_signatures` binds *every*
  included signature; the request's own author sig (`target == request root`, unique) is consumed inline by
  `verify_request` and never re-read → an unnecessary memory-primary store entry per request. **Optional
  one-line note:** signatures whose `target` is the request root are consumed inline and need not be persisted.
  Not a correctness defect.
- **F33 — silent-drop vs graceful slowdown `[K]` (§6.11/§4.9).** The §6.11 T2.1 "zero drops" assertion imports
  a de-facto throughput floor and conflates a §4.9(c) *silent drop* with a conformant *graceful
  slowdown/back-pressure*. **Distinguish late-vs-lost** in the prose (and/or model a back-pressurable producer
  in the probe, and document the required compiled-execution mode). Straddles clarity + probe design.
- **F46 — hello-transcript authentication `[K]` (§4.5/§4.6) — forward-looking.** §4.6 `authenticate` signs
  `{peer_id, public_key, key_type, nonce}` but **not** the §4.5 negotiated single-active-values. Benign today
  (no security-bearing negotiated parameter exists). **When frame-encryption or any security-bearing negotiated
  parameter is specified, bind negotiated params into the `authenticate` signature.** Record as a forward
  constraint; not a current defect.
- **RT-10 — continuation `suspend()` seam `[K]` (§6.13 ↔ EXTENSION-CONTINUATION §3.9).** The continuation
  `suspend()` seam + `chain_depth` counter is a *fourth* dispatcher seam mapping onto none of the three §6.13
  hooks. **Name the `suspend()` seam in §6.13 as an explicit MAY**, or state core dispatch has no suspension
  concept. (The `chain_depth` half is already in-flight via arch's `PROPOSAL-CONTINUATION-BOUNDS-PROPAGATION`;
  this is only the seam-naming decision — and it is open whether core should carry it at all.)

## Group F — red-team security items (before-freeze; from the retrospective/critical review)

Surfaced by keystone's `RED-TEAM-CRITICAL-REVIEW-2026-07-18` §6b and **dropped from the consolidated
`HANDOFF-TO-ARCH-2026-07-18` list** — which is why they were absent from the F31–F48 findings-log triage and
are added here after the arch retrospective review (`docs/research/reviews/REVIEW-keystone-retrospective-and-red-team.md`). These are the highest-severity of the whole pull-in — each is a real security posture gap that a conformant peer can exhibit.

### F1 — RT-6: nonce single-use MUST — **scoped to the interactive handshake** `[V]` (keystone red-team gap)

**Current — §4.6.** The nonce-*echo* check is MUST (line 1803). Nonce **freshness / single-use /
unpredictability** is only **SHOULD** (line 1811, "Hardening"). A peer that reuses/predictably generates its
nonce passes the echo-MUST while being replay-vulnerable *on the interactive connect handshake*.

**Scope correction (this proposal narrows keystone's RT-6).** The nonce is anti-replay **only for the
interactive `system/protocol/connect` req/response handshake** (§4.6). It provides **nothing** for the
protocol's non-interactive paths, where there is no challenge to echo:
- **Relay / forwarded** dispatch (§302, §1756) — the caller targets a relay handler; the origin never issued a
  nonce to the eventual verifier.
- **One-way cap re-verification "away from its issuer"** (§922, §3568/§3572) — a remote verifier validates a
  transported chain it was never in a handshake for; §3568 requires the *detached-signature* shape precisely
  because "a remote verifier cannot consult the issuer's local tree."
- **Async revocation / store-and-forward** (§2880 "observation is asynchronous") and subscription-delivered
  updates.
In those regimes the spec's own freshness model is **not the nonce** — it is content-addressing/dedup +
capability **TTL/`expires_at`/`not_before`** (§1019/§2569) + **revocation convergence** (§2880), and §210 states
it directly: *"Signatures prove authenticity… not freshness. Freshness requires re-fetching or a
subscription."*

**Proposed (two parts).** (1) **Interactive:** elevate the nonce single-use half to MUST **scoped to §4.6**:
"For the connect handshake, the issued nonce MUST be a fresh, unpredictable ≥32-byte CSPRNG value per
connection and MUST be single-use." (This is clearly right *here* — an interactive challenge that isn't fresh
is not a challenge.) (2) **Non-interactive:** do **not** extend the nonce there, and do **not** mandate one
freshness point. It is a **trade-off the deployment chooses**, not a hole — a relay *can* do challenge-response
(the verifier issues a nonce back through the relay; the origin re-signs), it just costs **extra round-trips**;
the cheaper TTL+revocation+dedup path is async-tolerant with a declared exposure window. This is the §4.10
pattern ("have and enforce finite bounds; the *values* are the deployment's call") applied to freshness. Route
to **W7**: name the per-topology mechanisms + costs, provide the knobs (a relay-challenge option; a
deployment-declared revocation-propagation bound — the RT-9 half, §F3), give operator guidance. RT-6 and RT-9
are the same surface seen twice; the interactive half lands now, the trade-off surface is W7's, not a mandate.

**Conformance.** `security` / connect-surface vector: a replayed `authenticate` against a reused nonce MUST be
rejected `401 invalid_nonce` (interactive half). The non-interactive freshness model is exercised by the
TTL/revocation vectors, not a nonce vector.

**Why this is a keystone-analysis gap (see the gaps review).** The red-team assessed anti-replay in the
interactive model only; the non-interactive topologies (relay/one-way/async) were not red-teamed, so RT-6 was
filed as a blanket nonce-MUST. Scoping it surfaces the real open surface.

### F2 — RT-8: handler-existence information leak (resolution-first dispatch) `[V]`

**Current — §6.7 (informative resolution-first paragraph) + §6.6.** Dispatch returns **`404
handler_not_found`** when no handler is registered vs **403** when denied, so **any connected peer can
enumerate a peer's installed handler patterns with zero grants** by probing paths and distinguishing 404 from
403. (The tempting *operation*-existence-via-501 expansion was traced and **refuted** — 501 is post
`check_permission`, so it leaks nothing.)

**Proposed (optional, MAY).** Add a spec-level masking option: "A peer **MAY** return `404 handler_not_found`
(rather than `403`) for an authorization-denied dispatch to a path the caller is not authorized to know exists,
to avoid leaking handler-pattern existence to an unauthorized peer. A peer that does so MUST be consistent
(the same path is always 404 to that caller)." Keep it a MAY — some deployments *want* discoverability;
the point is that existence-hiding is currently *impossible* to do conformantly.

**Conformance.** No new MUST vector (it is a MAY); an informative note in §6.7 + the `security` register.

### F3 — RT-9: revocation propagation exposure window `[V]` — **new work-stream W7**

**Current — §5.1/§5.2/§5.5.** The revocation *check* in `verify_request` is already MUST when
`supports_revocation` (line 2223, v7.63 F2). What is **unspecified** is the **cross-peer propagation latency**
— how long after a `revoke` a marker is guaranteed visible at a *remote* verifier — so a deployment **cannot
reason about its revocation exposure window**, and the validation-time re-check that would shrink that window
is not required at any particular frequency.

**Proposed (scope W7, don't over-pin here).** (1) State that revocation is an **eventual** property (the
OR-Set / remove-wins framing — the convergence handoff §3.2 formal frame), with an explicit, deployment-declared
bound on propagation, not "immediate." (2) Consider elevating the cross-peer-cap re-check from MAY toward
SHOULD. (3) **Verify §5.5** already gives membrane-style **region-scoped transitive revocation** (a revoked
link breaks every chain through it) and state it as a structural invariant (à la F41) — this is a concrete arch
task the convergence handoff explicitly requests. Tracked as **W7** (revocation posture); the exact
MAY→SHOULD/MUST call rides its own demonstration.

**W7 landed (2026-07-21) → `PROPOSAL-NON-INTERACTIVE-FRESHNESS-KNOBS.md`.** The exploration widened this from
"revocation posture" to the full non-interactive-freshness trade-off surface (RT-6 and RT-9 are two symptoms of
one topology-monoculture gap). RT-9's fix is **Knob 2** there — a deployment-declared `revocation_propagation_bound`
that ratifies the already-canonical "sync-latency-bounded" convention (`EXTENSION-IDENTITY.md` §9.5) into a
reason-about-able window — plus **Knob 3** (clock-skew tolerance, the net-new Gap-4 find) and **Knob 1** (the
handshake-over-a-relay-circuit strong end). Knobs 2+3 land on the same core cohort re-run as this bundle.

## Alternatives considered

- **UN-a "add the Base58 form to §3013"** (keystone's proposal) — **rejected**, see C1: it reopens the §3018
  typo-attack closure. Disambiguation is the correct fix.
- **RT-13a as a new MUST** — **rejected**: §4.8 store-safety (v7.75) already covers it; a duplicate MUST would
  fragment the floor. Clarification-in-place is correct.
- **Split into N single-item proposals** — rejected for the before-freeze set: one bundle = one cohort re-run.
  (W6 (C2) may split out if its behavioral demonstration slips the freeze; the rest are clarifications that
  land together.)

## Impact on implementations

All items but W6 (C2) are **clarifications or status/prose reconciliations** — a correct peer passes unchanged;
the value is gating the *next* generated peer (and pinning the two impls already on the stale reading). W6 is
the one behavioral change and carries the §PR-8 V1′ regression gate. New conformance probes: `concurrency`
T1.5 (frame integrity), a connect-surface `unknown_key_type` vector, a typed-scope `authz` vector, an
uppercase-hex `tree_operations` vector — all small, all catching a real cross-substrate defect.

## Conformance gate (the ratify bar)

Per `CONTRIBUTING.md`: this bundle ratifies only when demonstrated against the corpus + exercised by the
keystone cohort. Sequencing: land the prose/status clarifications (A1, A2, B1, B2, C1, C3, D1, D2) as one
corpus+cohort cycle; hold **C2 (W6)** for its own demonstration against the §PR-8 vectors. Route the UN-a
oracle over-demand (C1) and the F42/F43→F47/F48 renumber back to keystone.

## References

- Determination + verification ledger: `entity-system-architecture/docs/research/reviews/ABSORPTION-keystone-findings-F31-F46-and-named-handoffs.md`.
- Cross-team sequencing (this is Layer 1): `entity-system-architecture/docs/status/ROUTING-2026-07-21-cross-team-sequencing.md`.
- Keystone stewardship: `entity-core-keystone/research/stewardship/{SPEC-FINDINGS-LOG.md, HANDOFF-TO-ARCH-2026-07-17-AGGREGATE-F32-F41.md, -07-19-unison-peer-findings.md, -07-18-critical-review-outputs.md}`.
- Spec anchors (`ENTITY-CORE-PROTOCOL.md` v0.8.0): §1.5, §3.5, §3013/§3018, §4.4, §4.6, §4.8, §5.2/§5.2a, §5.5/§5.5a, §6.11; `ENTITY-NATIVE-TYPE-SYSTEM.md` v4.2.1 §4.8/§10.1/App-B.
