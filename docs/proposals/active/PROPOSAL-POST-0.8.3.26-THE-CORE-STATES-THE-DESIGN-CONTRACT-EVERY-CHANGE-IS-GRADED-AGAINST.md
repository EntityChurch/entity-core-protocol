# PROPOSAL — post-`0.8.3.26`: the core states the design contract every change is graded against

**Proposes:** the core specification gains a short opening section, *Design contract*. It holds the principles the
protocol is built on, each with three things:

- the failure it prevents;
- where it is already written;
- what a proposal must say when it bends one.

**Every principle below is already written somewhere in this ecosystem, and none is new.** They are in four places:
an architecture document, a design register, two explorations and a guide. **None of them is in the core**, so no
core proposal has ever been checked against them.

**Status:** **ADOPTED 2026-11-12 — it governs now.** Its §0 text folds with `PROPOSAL-POST-0.8.3.33-C-THE-CORE-STATES-ITS-OWN-MINTS-NAMES-NO-EXTENSION-AND-ADOPTS-ITS-DESIGN-CONTRACT`. It was banked on 2026-10-22 with four questions held for a ruling. All
four are ruled in §4 below; none needed a fact that only one party holds. **It is the gate for every core proposal
from this revision on, and for every extension proposal that touches authority** (§3). Its §2 text folds as an
informative §0, which changes nothing in any peer.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Audience**: everyone who writes or reviews a change to the core; every implementer, as the reason behind the rules.

**Requirement:** a change to the core is graded against stated principles, by its author before review and by its
reviewers. A change that bends a principle says so, and a change that breaks one goes to the operator.
**Origin:** the operator, 2026-10-13: *"we need to organize these design principles … some sort of way to grade and
understand."* `AUDIT-2026-10-13-the-replay-requirement-was-ours-and-the-session-is-structure-where-the-standing-rule-says-data`
§8 found that the 0.8.3.26 fold broke three principles written elsewhere, and that no core text named them.
**Layer:** core, a new informative §0. It is normative for proposals through the authoring process, not for peers.
**Overturns:** nothing.
**State:** none.
**Removes:** nothing.

**Term:** design contract — the principles in §1 of this proposal, as a set; not a term elsewhere
**Term:** holds — a grade a proposal gives itself per principle (§0)
**Term:** bends — a grade a proposal gives itself per principle (§0)
**Term:** breaks — a grade a proposal gives itself per principle (§0)
**Term:** session proposal — `PROPOSAL-POST-0.8.3.25-A-CONNECTION-IS-ONE-MUTUALLY-AUTHENTICATED-ENCRYPTED-SESSION-AND-EVERY-STATUS-IS-DECLARED`; not a term

---

## §0 How to read this

**A principle here is not a rule a peer implements.** It is a reason a rule exists, and a test a new rule must pass.

Each principle is stated together with **the mechanism that fails when it is broken**, because consistency alone is
evidence of a convention, never of a necessity. A principle with no failure behind it is a preference, and it does not
belong here.

**Grading.** A core proposal states, per principle: **holds**, **bends**, or **breaks**.

- **Holds** — nothing to say.
- **Bends** — a sentence on why, and what is lost.
- **Breaks** — the principle is named in the proposal's *Overturns* line, and the proposal goes to the operator
  before any revision is built.

## §1 The principles

| id | principle | the failure it prevents | already written | broken by |
|---|---|---|---|---|
| **DC-1** | **Derive before you mechanize.** A rule starts from the property it protects (Regime I: what any designer would arrive at). Only then does it pick a mechanism. A precedent is evidence for a derivation, never a reason in itself | A composite of other systems' mechanisms, each defensible alone and incoherent together | `EXPLORATION-THE-THREE-CONSTRAINT-REGIMES` §1; `SYSTEM-ARCHITECTURE.md` §13.5a | the session proposal's per-rule *Precedent* line, which sourced mechanisms from about 36 systems without a layer test |
| **DC-2** | **Point-in-time technology enters as data behind a registry, never as structure.** Hash functions, signature schemes, encodings and channel protocols are each named by an entry the core's structure reads | A broken or superseded technology forces a core revision, and through it a change in every peer's idea of what the core is | `SYSTEM-ARCHITECTURE.md` §13.5a (*"Regime III complexity is kept out of Regime I and II structure"*); core §1.2 (hash formats), §1.5 (key types); `ENTITY-CBOR-ENCODING.md` as a companion | `0.8.3.26` §4.0, which wrote one channel protocol into the core |
| **DC-3** | **Each layer provides what it can provide completely, and the layer above reads only its contract.** A property belongs to the lowest layer that can guarantee it end to end. No layer depends on how the layer below works | A layer that leans on another's mechanism moves when that mechanism moves, and a guarantee given at the wrong layer is both too much and too little (the end-to-end argument) | `0.8.3.26` §6.7 *Security Layers*; core §1.11's boundary contract | `0.8.3.26` §4.2a, which made the channel the request layer's only replay defense; `EXTENSION-INBOX` 5.10, which made a mailbox an executor |
| **DC-4** | **A thing verifies by its own bytes, whatever carried it.** An entity by its hash; a statement by its signature; a request by its signature, `audience`, lifetime and capability. A carrier is never trusted for what it carries | The protocol becomes tied to a medium, and anything carried by a relay, a store or a file stops working | `DESIGN-REGISTER` OR-30 (the protocol is *"frozen across every transport"*, sneakernet included); core §4.0 *Scope* | `0.8.3.26` §4.2a (a request is valid only on its author's own session) |
| **DC-5** | **The core keeps no per-request state that no author asked for.** A capability is stateless. At-most-once is asked for by the author, who knows the meaning, and is the handler's where the meaning is richer; a record an author asked for ends at the deadline it signed (replay proposal DRAFT 1, §6) | Every peer stores every request for every operation, idempotent or not, and must then specify restart, storage pressure and eviction. The record still misses an intent signed twice | `guides/GUIDE-MULTISIG.md` *"Why caps can't enforce at-most-once"*; core §1.4 (`0.8.1`); `ANALYSIS-NON-INTERACTIVE-FRESHNESS-CRITICALITY` | revisions 1–12 of the session proposal (a per-request record in every peer) |
| **DC-6** | **Every durable write names the authority that caused it, and lives no longer than that authority.** A token grants what it grants; a write nobody's token authorized is a write nothing bounds | Strangers cause unbounded state, and then each bound invented for it (quotas, payers, chosen sets) needs another | the session proposal at revision 12 (*"a token grants what it grants"*); `DESIGN-REGISTER` SE-25 | revisions 4–11 (token-less writes, then quotas, payers and chosen sets to bound them); `0.8.3.26` §3.13's durable `system/connection` (close-out C-2) |
| **DC-7** | **Least authority.** Nothing is granted that was not declared or presented, and a mint never exceeds the capability that asked for it | A default grant is root access; a mint that amplifies is a confused deputy | `SDK-OPERATIONS` (*"MUST NOT silently default to a wildcard grant — that is the capability equivalent of running as root"*); core `0.8.3.26` §6.2 | the whole-store default self-grant, `0.8.2.3` to `0.8.3.25` |
| **DC-8** | **What a verifier cannot read, it refuses.** An unknown restriction denies, and an unreadable grant grants nothing | A restriction added by a newer peer is silently ignored by an older one, so the restriction fails open | core `0.8.3.24` (*"a grant the verifier cannot read grants nothing"*); `0.8.3.26` S-13 | — |
| **DC-9** | **A protection is never negotiated off, and agility is by name, never by fallback.** | Whoever is on the path picks the weakest option offered | `DESIGN-REGISTER` SE-1, SE-13 | — |
| **DC-10** | **The core legislates what a counterparty can observe, or what harms a counterparty.** Everything else is the peer's | Rules nobody can test, which drift between implementations unseen | core §1.11; `DESIGN-REGISTER` SE-25 | — |
| **DC-11** | **Say what is not provided.** A property not stated as provided is not provided, and what is deliberately left out is written down | Readers assume a property nothing gives them | core §1.12 (*"A property with no row is not provided"*) | — |
| **DC-12** | **A rule states the failure it prevents.** If it cannot name one, it does not enter the core | Growth without purpose: the session proposal went from 35 KB to 263 KB in five days before a rewrite cut it to 67 KB | `SPECIFICATION-FORMAT.md` §4.1 (*"A constraining requirement states the failure it prevents"*) | revisions 3–11 (the mechanisms that came and went are listed in arch's process audit) |
| **DC-13** | **The core is irreducible.** Nothing is in the core that could live in an extension without losing a property every peer needs | A core that grows by accretion: every mechanism added "for now" becomes an obligation on every peer, forever | a project principle stated 2026-11-06; it answers Q-2's *the core is small* | `once` (in by accident, 0.8.3.27; no consumer named) |
| **DC-14** | **An agility claim is demonstrated, not asserted.** Every axis on which the core claims agility (channel binding, hash format, signature key type, KEM suite) has at least two, preferably three, published and built variants. DC-13 is read with it: the core is the smallest thing that supports the variants | An extension point with one occupant is never exercised, so it silently hard-codes its occupant while claiming not to, and the first real replacement is a protocol rework | a project principle stated 2026-11-06 | SHA-256 as the only hash in use: five structural sites read it by literal (§4.5a 1a and 1b, the envelope name, the peer-id `hash_type`, `plain`'s binding value) |
| **DC-15** | **A token is not a bearer credential.** A capability works only for the key it names as `grantee`, and that key must author the request. The security subject is the key | A stolen token is a stolen authority; every copy, cache and carrier becomes a place authority leaks | core §5.2 step 3 | — |
| **DC-16** | **Revocation has one mechanism: a marker on a content hash, read at every link.** Nothing else revokes, and no path, index or record absence is evidence of revocation | Several revocation mechanisms, each with its own coverage, so a grant one of them misses stays live | core §5.1 *Revocation model* (0.8.3.26) | — |
| **DC-17** | **The Layer 1 verdict is a function of the presented chain, the markers and the clock.** It consults no extension state. Every conformant peer gives the same verdict for the same bytes at the same instant | A verdict that differs between peers on the same chain: cross-peer recipes cannot be debugged and peers do not converge | core §5.10 *Layer 1*, *Extension contract* | — |
| **DC-18** | **Each peer is the root of its own authority, and extension state refuses but never grants.** The local peer is the granter of everything honoured at it. An extension may add a Layer 2 gate that denies; it never adds authority beside the chain | Authority that arrives from somewhere the owner never configured: an identity, a group or a synced record that grants by itself | core §5.5 *Root trust*; §5.10 *Extension contract* | `EXTENSION-IDENTITY` §12.3's v3.8/v3.9 history (the worked failure §5.10 cites) |
| **DC-19** | **Attenuation only.** Every link grants at most what its parent grants, in every dimension, time included. A mint at a caller's request grants at most what the caller presented | A confused deputy: a party gets more by asking someone else to act | core §5.6; §6.2 *Mints at a caller's request* | — |
| **DC-20** | **An extension never mints, verifies or revokes authority with its own machinery.** It states its decisions through what the core already reads: the policy table (`configure`), `request`, `delegate`, `revoke`, handler grants at `register`, and Layer 2 refusals. An extension that cannot do so is claiming that the core has a gap; that claim is proved in its own core proposal, graded against this contract, before any extension is built on it | Each extension rebuilds part of the kernel (issue, index, deliver, re-issue, revoke) privately; each copy has its own defects, and confidence in the core says nothing about them | `EXTENSION-ROLE` 1.0 (*"Roles are a management abstraction over the capability system … grants remain the enforcement mechanism"*); the core/ROLE boundary ruling (*"capability does the simple thing … role keeps everything else"*) | `EXTENSION-ROLE` 2.x (its own mint, link records, re-derive cycle and delivery); `EXTENSION-IDENTITY` §6.0a/§6.0e (its own controller-capability mint and marking cascade); core `-A` and `-B` (kernel machinery added to serve those mints) |

## §2 Proposed core text

> **§0 Design contract (informative).** This protocol is built on the principles below. A rule in this document
> exists to keep one of them, and names the failure it prevents. A change to this document states, for each, whether
> it holds, bends or breaks it.
>
> *(DC-1 to DC-20, the first three columns of §1, as a list.)*

**The "already written" and "broken by" columns stay in the proposal.** The first is rationale, and the second is
history. Neither belongs in a specification read by people who never saw either (core authoring rule: spec text is
not our log).

## §3 What the proposal template gains

Every core proposal's header carries:

- *Requirement*
- *Origin*
- *Layer*
- *Overturns*
- *State*
- *Removes*

It also carries a **grading** block with one line per principle that bends or breaks.

**This document's own grading:** every principle holds.

## §4 The four questions, ruled

Each was held for a ruling. Each is settled from what the contract is for.

- **Q-1. Informative, not normative, for peers.** A principle is a reason and a test for a rule. Most of them cannot
  be asserted by a conformance check, and the rules that express them already are normative where they live. The
  contract **is** binding on proposals, through the authoring process (§3).
- **Q-2. The set is DC-1 to DC-20.** *"The core is small"* is DC-13. *"Timeless"*, in the sense of independence from
  point-in-time technology, is DC-2. DC-15 to DC-19 state the security properties the capability core rests on,
  each already normative in core text. DC-20 states, for extensions, what DC-13, DC-17 and DC-18 imply.
- **Q-3. One text, here, governing the extensions as well.** `SYSTEM-ARCHITECTURE` cites it and does not copy it.
  One home per rule.
- **Q-4. The author grades, in the header. The first reviewing seat checks the grading before building anything. A
  *breaks* stops the proposal** until it is rewritten to hold, or the break is the explicit point of the proposal and
  is named in its *Overturns* line.

## §5 The contract applied to the work it should have gated

| proposal | grade | the principle, and why |
|---|---|---|
| core `PROPOSAL-POST-0.8.3.33-A-A-GRANT-MINTED-FOR-A-THIRD-PARTY-IS-PRESENTED-AT-ITS-GRANTER-ENDS-WITH-WHAT-IT-WAS-MINTED-UNDER-AND-IS-DELIVERED-AT-THE-HANDSHAKE` | **breaks** DC-13, DC-20 | adds a chain walk and a `held` field to the core's grant type so that an extension's own mint can be verified |
| core `PROPOSAL-POST-0.8.3.33-B-ONE-MINT-MANY-SOURCES-A-PEER-S-GRANTS-ARE-THE-UNION-OF-DECLARED-SOURCES-AND-EVERY-RECORD-NAMES-ITS-WRITER` | **breaks** DC-13, DC-12 | four new types, a write-trigger obligation, an issued-token record and an undo mechanism, to serve extensions; no gap in the core was proved first. **Declined** |
| `EXTENSION-ROLE` 2.x | **breaks** DC-20 | its own mint, link records, re-derive cycle and delivery mechanisms |
| `EXTENSION-IDENTITY` §6.0a, §6.0e, §6.4 | **breaks** DC-20 | its own controller-capability mint, binding index and marking cascade |

## Amendment log

- **2026-11-12.** **Unbanked and made the gate.** Q-1 to Q-4 ruled (§4). DC-15 to DC-20 added, and §5 applies the
  contract to the proposals it should have gated. The bank was the defect: the four questions had answers in this
  document, and while they waited, two core proposals were written and one was built without being graded.

- **2026-10-13, after the replay proposal's DRAFT 1.** DC-5 is narrowed to state no author asked for. The operator's
  correction showed the receiver-side record was the failure, not every record: a record the author asks for, ending
  at a deadline it signed, is bounded and is the one at-most-once a session cannot give.
- **2026-11-06.** **DC-13 and DC-14 added.** DC-13 gives Q-2's *"the core is small"* candidate the written source it
  lacked. DC-14 is new: an audit of `0.8.3.31` graded `tls13` and `plain` as reducible because they are optional, but they
  are the channel axis's second and third variants, which is what shows the channel seam is real. The proposal stays
  **banked**. No gate enforces the contract yet.
