# PROPOSAL — post-`0.8.3.25`: what the session fold left open (the `0.8.3.26` close-out)

**Proposes:** the catch-up for `0.8.3.26`. It is the defects, contradictions and unanswered asks found in the folded
text and in the cohort's builds of it, each with a recommended ruling. **It changes no design.** Two changes are
design, and each has its own proposal:

- **who may author a frame on a session (replay):**
  `PROPOSAL-POST-0.8.3.26-A-REQUEST-CARRIED-BY-ANOTHER-IS-VERIFIED-ON-ITS-OWN-AND-THE-CORE-KEEPS-NO-REQUEST-STATE`;
- **the secure channel as a binding:**
  `PROPOSAL-POST-0.8.3.26-THE-SESSION-IS-A-CORE-CONTRACT-AND-THE-SECURE-CHANNEL-UNDER-IT-IS-A-BINDING`.

An item those proposals rewrite is listed here as **theirs**, so it is not edited twice.

**Status:** **FOLDED 2026-10-16 as `ENTITY-CORE-PROTOCOL` `0.8.3.27` + `ENTITY-CBOR-ENCODING` 1.14 + `ENTITY-NATIVE-TYPE-SYSTEM` 4.8, with the channel bindings `ENTITY-CHANNEL-ECS`, `ENTITY-CHANNEL-TLS13` and `ENTITY-CHANNEL-PLAIN` 1.0, together with the channel proposal and the carried-request proposal. B-1 is not ruled and stays open. Further findings go to amendments of this proposal, recorded in its amendment log, and fold as a later revision.** **DRAFT 4, 2026-10-15. RULED, and BUILT at go and at keystone's five M1 peers, C-10 included.** DRAFT 4
narrows B-2's no-grant case to **compiled** handlers (py SA-PY-92) and confirms go's two readings of C-10; see the
amendment log. The operator ruled DRAFT
2 as recommended on 2026-10-13, C-10 excepted. DRAFT 3 took what the two builds showed:
- **B-2 is split.** A grant minted at a caller's `register` is always written.
- **C-10 is ruled:** the rename, plus a refusal.
- **What "declares no scope" means** (B-2) is ruled.
- **Two homes C-2 had missed** are added.

The core check set is green on both builds. rust and py build from this document when they reach the session. **It
folds with, or before, the channel proposal, when the operator says.** The rulings below were recommendations until
the operator ruled them on 2026-10-13. DRAFT 1 was a holding list (B-1 to B-8), and now carries every open ask from
the cohort's reports on `0.8.3.26`.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: the core tier, keystone, the extension authors.

**Requirement:** `0.8.3.26` is internally consistent, and every ask the cohort sent against it has an answer.
**Origin:**
- the cohort's build reports on revisions 14 and 15 and on `0.8.3.26`:
  - `entity-core-go` `ROUTING-2026-10-13-b-entity-system-architecture-entity-core-keystone-revision-15-and-the-companion-are-built-at-go`
  - `entity-core-go` `ROUTING-2026-10-13-c-entity-core-keystone-entity-system-architecture-your-five-oracle-rows-two-fixed-one-was-go-s-own-peer-two-are-arch-s`
  - `entity-core-keystone` `ROUTING-2026-10-13-a-entity-core-go-m1-is-built-to-0-8-3-26-the-session-on-all-five-and-what-the-fold-left-in-the-text-and-in-the-oracle`
  - `entity-core-py` `ROUTING-2026-10-12-a-entity-core-go-entity-system-architecture-entity-core-rust-entity-core-keystone-revisions-11-to-14-are-built-at-py-gate-green-and-s-15-rule-3-was-inert-at-this-seat-until-the-gate-said-so`
  - `entity-core-rust` `ROUTING-2026-10-10-a-entity-core-go-entity-system-architecture-entity-core-py-revision-10-is-built-at-rust-and-reading-c-is-satisfied-by-asking-the-peer-to-mint-it` (R-10-3b)
- keystone's design review of `0.8.3.26` (D-3 to D-7);
- keystone's review of DRAFT 1:
  `entity-core-keystone` `ROUTING-2026-10-13-b-entity-system-architecture-b-is-clean-but-c-9-inverts-m-e-and-the-channel-binding-hold-with-nine-points`;
- arch's audit of 2026-10-13.

**Layer:** core text only, plus the extension reconciliation listed in §3.
**Overturns:** nothing ruled.
**State:** none added. C-2 removes a durable write.
**Removes:** B-6 (a proposed gate).
**Term:** replay proposal — the first sibling named above; not a term
**Term:** channel proposal — the second sibling named above; not a term
**Term:** extension reconciliation — §3's list; not a term

---

## §1 Core items — recommended rulings

| id | item | source | recommended ruling |
|---|---|---|---|
| **C-1** | §3.3 contradicts itself on `capability_expired`: the 403 row and the code-discipline paragraph list different code sets | go -13-b #1, keystone -13-a #1 | **Editorial.** One list, at §5.2a's verdict table, and §3.3 points to it (`L23`: one home per rule) |
| **C-2** | §3.13 has a peer SHOULD-write `system/connection/{peer_id}/{session}` on establishment. That is a durable write caused by any stranger's `authenticate`, and contradicts *"a connection writes nothing durable"* | keystone -13-a §3.13 | **The entity lives as long as its session.** It is written at establishment and removed at close or failure, and **it is never persisted: a peer holds no `system/connection` entry at boot** (DRAFT 2: a crash is a failure no close runs for). No closed entries are kept. The count is bounded by §4.10 (e)'s session bounds. *State follows the authority that caused it*, and a stranger's handshake causes none that outlives the handshake. **Two more homes** (DRAFT 3, found by building it): `system/connection.status` loses `"closed"`, because no closed entry exists to carry it. `system/peer/status.connection` (*"its most recent session"*) becomes **its live session, absent when none is live**. The status entry outlives the session, and otherwise it points at nothing after close |
| **C-3** | `EXTENSION-NETWORK` §6.6's persistent `system/peer/session/{peer}`: does it stand? | go -13-c B-K10 | **Same rule as C-2.** It is removed from NETWORK, or made session-lived. One home: core §3.13 |
| **C-4** | A connect operation other than `authenticate` **before** establishment: §4.7's refusal order says `501` *"in any state"*, while §4.2 and §6.5 end the session with no frame | keystone -13-a #7 | **§4.2 governs.** Before establishment nothing can be answered as a request, because the requester is not authenticated. §4.7 step 2's *"in any state"* becomes *"on an established session"* |
| **C-5** | *"the included proof"* is singular. A frame carrying two `session-proof`s is undefined | keystone -13-a #8 | **Exactly one.** At the responder, more than one is `401 authentication_failed` at step 1: a verifier that picks one has let the sender choose which proof is checked. **At the initiator** (DRAFT 2), more than one on the responder's first frame ends the session with no frame, as any failed proof there does: the initiator has nothing outstanding a `401` could answer |
| **C-6** | An authored EXECUTE without `audience` has no refusal code | keystone -13-a #3 | **`400 invalid_request`** at the address gate. `audience` is required with `author` (§3.2), so its absence is structure |
| **C-7** | `ENTITY-NATIVE-TYPE-SYSTEM` 4.7 §9.4's `system/protocol/execute` lacks `audience` | keystone -13-a #2 | **Editorial.** Add it. (And `expires_at` and `once`, if the replay proposal folds; the edits go together) |
| **C-8** | §6.2's handler-manifest example still lists `hello` as an operation | keystone -13-a #6 | **Editorial.** Remove it: `hello` is the responder's first frame, not an operation |
| **C-9** | A handshake under a **dead** policy entry (expired or revoked). Does the floor-only token inherit the entry's `expires_at`? go and keystone's M1 built different readings | go -13-b #2, keystone -13-a #4, go -13-c | **DRAFT 2, re-ruled. A dead entry keeps its restrictions and loses its allowances.** It still matches, so it still suppresses `default` (§6.2, a restriction). Its `ttl_ms` still sets the token's lifetime (a restriction). Its `grants` contribute nothing (an allowance). Its `expires_at` does not cap the floor-only token: it bounded what the entry granted, and the entry now grants nothing. **Why DRAFT 1 was wrong** (keystone F100): *"contributes nothing"* drops `ttl_ms` too, and with `default` suppressed nothing else supplies one, so by §4.4 the token has no `expires_at`. The same entry alive gave a one-hour token, and dead it gives an unbounded one. **The dead entry's lifetime is the withdrawal latency the operator chose for that identity, so its death is when it matters most.** Taking `ttl_ms` can only shorten a token, so the rule never widens. go's reading (the past `expires_at` caps the token, born expired) is rejected for DRAFT 1's reason, which stands: a named identity's floor would be *worse than a stranger's*. **§4.4's sentence becomes:** *"An entry that is expired, or whose `parent` is expired or revoked, still matches and grants nothing (§6.2); a token minted under it carries the entry's `ttl_ms` as above and is not bounded by the entry's `expires_at`."* Observable to go (it changes); M1's five peers already build this |
| **C-10** | `parent` has two meanings. In S-15's mint rule it is *"not a §5.5 chain link"*, yet a stored grant presented as a `deliver_token` is read as one and fails linkage | go -13-b #4 | **RULED (DRAFT 3), after go's review: the rename, and a refusal beside it.** `parent` keeps §5.5's meaning only. S-15's field is **`minted_under`**. **A presented capability that carries `minted_under` is refused `403 capability_denied`** (§5.2 step 3; one new row in §5.2a). **Why the rename alone is unsafe** (go's review, shown by a test): today a stored grant presented as a token is chain-walked across `parent` and fails linkage, so the path fails closed. Rename the field and the walker sees no link. The same grant, signed by the peer, then verifies as a **root** token, and the registering token is never consulted: the path fails open. **With the refusal, (b)'s rule (*a stored grant is never presented*) can be seen from the field and checked by any verifier**, which answers the objection to (b). A stored grant is the handler's dispatch authority, not a bearer credential: its grantee is the peer itself, so presenting it remotely names the wrong grantee anyway. Observable to go and keystone: a rename, and one refusal row in the core check set. **DRAFT 4, go's two readings confirmed.** (1) *Presented* means **every link of the presented chain**, not the leaf alone: a stored grant reached as an ancestor is still presented, and (b) says it never is. (2) The rename reaches **every field S-15 rule 3 stamps**, the policy entry's (`configure`) included: one meaning, one name |
| **C-11** | §9.0's core-profile category list does not name the session, so `session_layer` is outside `--profile core` | go -13-c B-K9, keystone -13-a §3 #5 | **Add it.** The session is core (SE-1). A core profile that omits it is a conformance claim without its channel |
| **C-12** | §1.4's replay paragraph holds two models | arch audit R-1 | **Theirs: the replay proposal.** It rewrites the whole paragraph |
| **C-13** | §3.2's *"`(author, request_id)` uniquely identifies"* vs §4.2a's *"per session"* | keystone D-5 | **Theirs: the replay proposal** (it rewrites *Request ID*) |
| **C-14** | A non-connect EXECUTE with no `author`: is it `not_session_author` (§4.2a) or `authentication_failed` (§6.5)? | keystone -13-a #5 | **Theirs: the replay proposal** retires `not_session_author`. Until then: `401 authentication_failed`, because §5.2's signature step is what an absent author fails |
| **C-15** | §3.13's `system/transport.protocol` lists `"udp"` | keystone D-4 | **Theirs: the channel proposal** (§6 table) |
| **C-16** | `EXTENSION-NETWORK` §6.5.2c: live `http` is a bare plaintext POST and has no conformant definition | keystone D-3 | **Theirs: both.** The channel proposal says a POST is not a channel. The replay proposal makes a POSTed request a carried request. The NETWORK companion writes it |
| **C-17** | A receiver cannot lower the 65,535-byte message unit | keystone D-7 | **Theirs: the channel proposal.** It becomes a binding parameter; `tls13` can lower it |

## §2 The former B-items

| id | item | recommended ruling |
|---|---|---|
| **B-1** | S-15's *"the peer's own acts"* names no discriminator a mint site can read (py SA-PY-89) | **Analysis owed.** The question is whether any mint exists that no caller asked for. Today the handshake's mint is bounded by its policy entry, and no bootstrap operation mints. If that stays true, the sentence is a definition (*a mint with no presented capability*) and the discriminator is *"no `capability` on the request"*. **To be confirmed against go's `TestEveryMintSiteNamesItsAuthority`, which still has 70 unclassified write sites** |
| **B-2** | Every handler that declares no scope mints a byte-identical empty grant, so one revocation marker names all of them (py SA-PY-90) | **RULED (DRAFT 3, split after go's build): a handler the peer installs ITSELF whose grant scope is empty receives no grant. A grant minted at a caller's `register` is always written, empty or not.** **Own handlers:** an entity that authorizes nothing and exists only to be identical to its neighbours is state without a job, and one revocation marker names all of them (SA-PY-90). §6.8's serve bound reads the absence as admitting nothing, as the empty grant did. **A caller's `register`:** that grant is not identical to its neighbours (it carries `minted_under` and an `expires_at`, C-10), and **it has a job.** Its `minted_under` is S-15 rule 3's only link from the installed handler back to the token that authorized it. With no grant there is no link, and revoking the registering token no longer stops the handler. **The discriminator is §6.2's own:** no presented capability (`presented is null`), the same one B-1 names. **"Declares no scope" means the grant scope is empty**, i.e. `requested_scope` and `internal_scope` (§6.2 step 3) are both absent or empty. **`max_scope` does not count:** it is the serve bound, and it *"confers nothing"* (§6.8). It never enters the grant, so it neither causes one nor is one. So `system/tree`, which declares `max_scope` alone, receives no grant; its serve bound is its `max_scope`. **The homes this reaches (`L23`):** §6.2 *"five normative writes"* (four for an own handler with an empty scope; a caller's `register` still writes five), with the same count at §6.2 step 4's comment, §6.13 (a) and §9's `register` floor row; §6.2 step 3's comment *"receives an empty grant"*; the *Grant issuance contract*'s *"MAY be empty"* (now for a caller's `register` only); §6.8's *"A handler grant is mandatory at every dispatch"* (except an own handler with an empty scope, whose absence admits nothing). `register-result.grant` stays required, because a `register` at a caller's request always writes one. Built in the same oracle cut as B-6's probe (DRAFT 2). Observable to go, keystone and py: they stop writing the own-handler empty grant. **DRAFT 4 (py SA-PY-92): the no-grant case is a COMPILED own handler only, one with no `expression_path`.** An entity-native handler always receives its grant, empty or not, and **dispatch refuses an entity-native handler whose grant is absent, `403 permission_denied`** (landed §6.8's *"absent or invalid is `permission_denied`"*, kept for them; `GUIDE-COMPUTE-PROGRAMMING` §6.6 teaches it). *Why the line falls there, and not at who installed the handler:* nothing in the stored state records the installer, so a rule keyed on it cannot be checked. What the state does record is whether the handler's code came from the tree. A handler with no `expression_path` runs only code the peer bound itself; one written into the tree directly has no body and is `501` (§6.1, *No runnable body*), so its missing grant opens nothing. A handler with an `expression_path` runs code from the tree, and **its grant is the only evidence it came through `register`.** Without the refusal, a party holding tree write at a path, and not `register`, could make tree-supplied code dispatchable there and have it run with each caller's authority up to its own `max_scope`. Installing code is a different authority from writing data, and the grant is where the two are told apart. The residue of SA-PY-90 is the peer's own entity-native handlers with an empty scope, whose grants differ by `created_at`. **§6.8's home becomes:** *"A handler grant is mandatory at every dispatch, except for a compiled handler the peer installed itself with an empty grant scope, whose absence admits nothing."* |
| **B-3** | S-15's rules 1–3 against `EXTENSION-ROLE`'s assign and derive, `EXTENSION-COMPUTE`'s `installation_grant`, and `EXTENSION-SUBSCRIPTION`'s delivery tokens | **Extension reconciliation** (§3) |
| **B-4** | Subscription delivery authority (the peer-root delivery hold) | **Extension reconciliation** (§3) |
| **B-5** | The extension drafts written against revisions 1–4 | **Parked.** Each is re-read after the replay and channel proposals are ruled, because three of the four name the carrier or the session |
| **B-6** | A mechanical check that no text grants a handler authority it did not declare | **Dropped.** The text has no default left to detect. *"No default grant `[MUST]`"* is enforced by a conformance check that registers a handler with no scope and probes it. That belongs in the check set, not in a corpus gate |
| **B-7** | `EXTENSION-NETWORK`'s `nonce_required` names a removed mechanism | **Theirs: the channel proposal** (it owns the vocabulary) |
| **B-8** | S-10's persistence rule against `EXTENSION-SUBSCRIPTION`'s and `EXTENSION-COMPUTE`'s stored grants | **Extension reconciliation** (§3) |

## §3 Extension reconciliation (arch's tree, one companion)

These are B-3, B-4, B-8, and the stale cross-references:

- **The `Depends` floors.** INBOX, RELAY and CONTINUATION each declare a `v7.x` core floor while citing `0.8.3.26`
  features.
- **Stale version citations.** RELAY §6.1 and §6.2 cite INBOX 5.9 and CONTINUATION 1.20, and ENCRYPTION §13.3 cites
  INBOX 5.9.
- **CONTINUATION's header line** *"delivery is how a suspended chain resumes"*. Only `resume` resumes one (§3.7).
- **CONTINUATION §6.1 vs §3.7.** *"restricted to managing continuation entities"* vs *"the handler declares the
  whole dispatch space"*.
- **INBOX §3.2 and §3.3 dispatch `advance` without `reactive_trigger`.** Read literally under CONTINUATION §3.1b,
  that is an administrative advance and is refused. This is a pre-existing defect, not the fold's.

**INBOX 5.10's carried admission and RELAY 1.6's terminal hop are NOT in this companion.** They are the replay
proposal's, through arch's exploration of what INBOX, RELAY and CONTINUATION are for. Patching them here would be
the move the audit names: repairing a consequence instead of questioning its cause.

## §3a The order of the build (DRAFT 2, keystone §4)

C-14's code and B-2 contradict landed `0.8.3.26` text, so M1 building them before go's oracle changes would be red
rows against the pin. **The order:**

1. the operator rules this document;
2. go cuts its oracle: C-14's row (`session_unauthored_non_connect_401`), C-11's core profile, B-6's no-scope probe;
3. go and M1 build C-2, C-9, C-14 and B-2, and M1 re-pins. **Done** (DRAFT 3): go's core check set and M1's are
   green with B built.
4. **Next, C-10** (DRAFT 3): go's oracle carries the refusal row first, then go and M1 rename and refuse. go also
   removes its two sites that present a stored grant; M1 has none.
5. **rust and py** build B as it stands here when they reach the session, rather than the landed text it corrects.

## §4 Unanswered asks that belong to the design proposals

They are recorded here so they are not lost. They are ruled where they are owned.

- **go -13-b #5.** Carried admission: what the depositor gets when step 5 refuses after the record is written; the
  payload shape; the polled-entry horizon with no declared inbox.
- **go -13-b #6.** A terminal relay for a destination with no declared `inbox` has no code (go suggests
  `502 no_inbox`).
  - **Both lapse if the replay proposal is adopted.** Otherwise the extension companion rules them. *(DRAFT 4: the
    replay proposal came off hold on 2026-10-15, and is at DRAFT 3, built at go.)* Neither blocks B or the channel.
- **rust R-10-3b.** Which key a relayed or stored envelope is sealed to, and how it rotates.
  - Arch said it owed this on 2026-10-11 and has not ruled.
  - It is **the exploration's**, with keystone D-2 (no sealed round trip) and D-6 (stale ENCRYPTION text).
- **STD-1.** The fetch-vs-read-only wording in `AGENTS-STANDARD`. Sent to the operator at revision 11; no
  resolution is recorded. **The operator's.**

## Cell disclosure

**Read from:** `entity-core-keystone` `8378fafe` `2026-10-16`, `tools/scope-cell-table.py` (L1 `check_permission`, L2
`check_path_permission`, L3/L4 `scope_subset`, across the four dimensions). The vector column is the table's own
source read of check names, not an execution.

**No cell:** no item changes how a grant dimension is matched. C-10 adds one refusal at §5.2's chain step (a presented
capability carrying `minted_under`) and renames a stored field; B-1 and B-2 decide whether a grant is written, not how
one is matched, and §6.8's serve bound reads an absent grant as admitting nothing, as it read the empty one. C-1,
C-4 to C-9, C-11 to C-17 are status, code, type, session and wire text. B-3, B-4 and B-8 are extension reconciliation
with no change to `scope_subset`'s rule. B-5 to B-7 are housekeeping.

## Amendment log

- **Amendment 1, DRAFT 1, 2026-10-17 (folded 2026-10-18 as `ENTITY-CORE-PROTOCOL` `0.8.3.29`, at the amendment's DRAFT 4).** In `PROPOSAL-POST-0.8.3.28-THE-FOLD-IS-CORRECTED-WHERE-IT-CONTRADICTS-ITSELF` Part B: the fold wrote B-2's no-grant case at §6.8 item 1 and §6.1 for every compiled handler, not only one with an empty grant scope (F142 item 2).

- **DRAFT 4, 2026-10-15.**
  - **B-2 narrowed (py SA-PY-92).** The no-grant case is a compiled own handler only. An entity-native handler always
    has a grant, and dispatch refuses one whose grant is absent. The discriminator is `expression_path`, which is in
    the state, and not the installer, which is not. go's `entity_native.missing_grant_fail_closed` is right as it
    stands. py restores the refusal for entity-native handlers only.
  - **C-10:** go's two readings confirmed (every link of the chain; every field rule 3 stamps).
  - §4: the replay proposal is no longer held.

- **DRAFT 3, 2026-10-14.** From the builds at go and M1, and go's and keystone's reviews:
  - **B-2 split:** no grant for an own handler with an empty scope; a caller's `register` always writes its grant,
    whose `minted_under` is rule 3's revocation link (go).
  - **"Declares no scope"** means an empty grant scope. `max_scope` does not count (keystone F107: M1 and go had read
    it two ways, and the wire cannot tell).
  - **C-10 ruled:** the rename plus `403 capability_denied` for a presented capability carrying `minted_under`. The
    rename alone fails open (go, with a test; keystone agrees).
  - **C-2's two further homes:** `status: "closed"`, and `system/peer/status.connection` (go).
  - §3a: steps 3–5.

- **DRAFT 2, 2026-10-13.** Keystone's review of DRAFT 1. C-9 re-ruled: a dead entry keeps its `ttl_ms` and its
  suppression of `default`, and loses its grants and its `expires_at` (F100: DRAFT 1's reading inverted the
  lifetime). C-2: never persisted, none at boot. C-5: the initiator's side. B-2: conditional on B-6's probe in the
  same oracle cut. §3a: the build order. Every other ruling is unchanged and keystone agrees with it.
