# PROPOSAL — the v7.75 clock schedules a retirement that already happened under another name

**Status:** **FOLDED 2026-11-06 as `ENTITY-CORE-PROTOCOL` `0.8.3.31`, as carried into the stabilization fold 2026-10-22** by `PROPOSAL-POST-0.8.3.30-B-ONE-FLOOR-PEER-REACHES-EVERY-OTHER-AND-THE-CORE-STABILIZES-ON-IT` §4: retargeted to §6.9a.0 and §6.9a.4, with §6.9a's "debug-mode wildcards" added.  DRAFT
**Tier:** core
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` §4142 (`default` seed-policy entry), §4231
(`debug_open_grants` retirement)
**Provenance:** filed by `entity-core-keystone`, mechanism confirmed by `entity-system-generator`,
carried as `CF-4` and asked as `CQ-3` by `entity-system-conformance`. Held unruled across two
sessions because it was read as a date fix; it is not.

---

## 1. Motivation

### 1.1 The text

Two sentences in `ENTITY-CORE-PROTOCOL` schedule a future removal in a version that has shipped:

> §4142 — *"A `default → *` wildcard scope is permitted but corresponds to `debug_open_grants`;
> deprecated in v7.74, removed in v7.75."*
>
> §4231 — *"**`debug_open_grants` retirement.** `debug_open_grants` / `--debug-grants` is the
> degenerate seed policy `default → *`. Deprecated in v7.74; removed in v7.75."*

**v7.75 landed.** §4.8, §4.9 and §4.10 carry the `(v7.75)` label and §9.0's non-functional-floor
paragraph folds them into the floor at v7.75. The version that was going to remove the flag shipped
and did not remove it.

**And the clock cannot be re-set, because `v7.75` is a version in a scheme this document no longer
uses** — the header reads `0.8.2.21`. Nobody can plan against it. Two peer seats have already
withdrawn planning against it, correctly.

### 1.2 Why this was not rulable as a date fix

The obvious repair — pick a `0.8.2.x` and re-date — is wrong, and the reason is the substance of
this proposal: **the two sentences conflate two different things that share a name**, and only one
of them is retirable.

| | What it is | Status |
|---|---|---|
| **`debug_open_grants` as a hardcoded fork** | branch logic (`initialGrants()` / `openGrants()`) that bypasses seed-policy lookup entirely | **already non-conformant** — see §1.3 |
| **`default → *` as a declared seed-policy entry** | a wide policy expressed *through* the conformant mechanism | **permitted, and must stay permitted** — see §1.4 |

§4231 states the conflation outright: *"`debug_open_grants` … **is** the degenerate seed policy
`default → *`."* They are not the same. One is the absence of the mechanism; the other is the
mechanism configured wide.

### 1.3 The retirement already happened — as a floor row, in the same revision

§9.1 carries both halves already, landed:

> **Peer-owner capability at L0 (§6.9a)** — … A peer that ships without this entry (relying on
> `debug_open_grants` or equivalent hardcoded fork) **is non-conformant.**
>
> **Policy-derived authenticate grant (§6.9a / §6.9a.2)** — … hardcoded `initialGrants()` /
> `openGrants()` fork logic **is non-conformant.**

**That is the retirement, performed, at MUST tier, gated at the floor.** The thing §4142 and §4231
schedule for a future version is a thing §9.1 already forbids in the present tense. The two
sentences are not a pending deadline; they are **a stale plan for work that was completed by a
different mechanism and never struck.**

### 1.4 The other half must not be retired, and the blast radius is measured

If `default → *` as a *declared* entry were also removed, the retirement would land on the
conformance apparatus rather than on any peer's shipped posture. Measured independently by three
seats:

| Measurement | Source |
|---|---|
| 48 occurrences · **19 files** · **13 `SkipCheck` gates** in `validate-peer` that do not run without the wide posture — one of the nineteen in a **core** category (`universal_address_space`) | `entity-system-generator`, re-measured at `entity-core-go` `c3eaa82` after `entity-core-keystone` refuted their first count |
| **45 of 46** harnesses launch on `--debug-open-grants`; **0** on `--seed-policy` | `entity-system-conformance` census |
| the oracle's fixture posture is an undeclared input that decides which checks exist | `entity-core-keystone` (`CF-2`) |

**The oracle encodes the wide posture as a fixture assumption across nineteen files.** A peer is not
depending on this; the *measurement apparatus* is. Removing the declared entry would not harden any
deployment — it would delete the configuration under which the cohort's conformance evidence was
produced.

---

## 2. Design — the ruling

**A conformance posture is a declared input, not a deprecated feature.**

1. **`default → *` remains a permitted seed-policy entry**, at every version. It is a deployment's
   declaration that it trusts any authenticated identity broadly. That is a policy choice a
   specification does not overrule, and it is expressed through the same mechanism as any narrow
   policy.
2. **The hardcoded fork is and remains non-conformant**, by §9.1's two existing floor rows. Nothing
   changes here; the rows are the authority and this proposal adds none.
3. **The distinction that binds is `declared` versus `hardcoded`, never `wide` versus `narrow`.** A
   peer that reaches a wide grant by *looking up a declared policy that says `default → *`* is
   conformant. A peer that reaches the identical grant by *branching past the lookup* is not — and
   the two are indistinguishable from the outside, which is exactly why §6.9a puts the requirement
   on the artifact at `system/capability/policy/{self_identity_hash_hex}` rather than on the
   resulting authority.
4. **Therefore the posture is reported, not deprecated.** Per `PROPOSAL-CONFORMANCE-ORACLE-CONTRACT`
   §3(h) (`CF-2`, ruled), a suite declares the posture it measured in. A verdict produced under a
   wide posture is a valid verdict that says so.

### 2.1 Edits

**§4142** — replace the trailing clause:

> A `default → *` wildcard scope is permitted but corresponds to `debug_open_grants`; ~~deprecated
> in v7.74, removed in v7.75~~ **and is a deliberately wide policy. It is conformant: the floor
> requirement (§9.1, §6.9a) is that the authority is derived from a declared policy entry, not that
> the entry is narrow. A peer that reaches the same authority by hardcoded fork logic rather than
> by policy lookup is non-conformant however narrow its result.**

**§4231** — replace the paragraph. The heading goes with it; there is no retirement to head.

> **`debug_open_grants` and the declared wide policy (supersedes the v7.74/v7.75 retirement
> note).** `--debug-grants` / `--debug-open-grants` is conventionally the flag by which a host
> installs the degenerate seed policy `default → *`. **The flag is not the subject of a conformance
> rule; the derivation is.** Where it installs a declared policy entry and the peer's authority is
> derived from that entry by §6.9a.2's lookup, the peer is conformant and its posture is wide.
> Where it selects hardcoded `initialGrants()` / `openGrants()` branch logic that bypasses the
> lookup, the peer is non-conformant (§9.1). SDK builders ship `with_seed_policy(...)` and
> `with_owner_identity(...)` for embedder trust-bootstrap cases; these are the affordance for
> *expressing* a policy, not a migration away from a deprecated one.

### 2.2 What this does not do

**It does not touch §9.1.** Both floor rows are correct as written and this proposal adds, removes
and restates none of them — the whole finding is that they already say the thing the prose
schedules.

**It does not rule on whether the oracle should gain a narrow-posture fixture set.** Nineteen files
assume wide; whether a second posture is worth building is the anchor seat's call on evidence, and
`CF-2`'s §3(h) makes the current posture declarable in the meantime. **Declaring it is the fix that
unblocks; building a second one is a different proposal.**

---

## 3. Alternatives considered

**Re-date to a live `0.8.2.x`.** Rejected — this is `L9`'s shape. The clock is not stale evidence
for a pending action; the action was performed under another name and the remainder must not be
performed. Re-dating schedules a break that should never land and resets a clock that should be
deleted.

**Delete the two sentences without replacement.** Rejected — the `declared` versus `hardcoded`
distinction is the load-bearing content, and it currently exists only inside two §9.1 rows written
in floor vocabulary. A reader of §4142 arrives from the seed-policy design and should not have to
reach §9.1 to learn that a wide entry is legitimate.

**Deprecate the wide entry on a real schedule.** Rejected on the measurement in §1.4, and on
principle: a deployment's trust posture is not the specification's to narrow. The protocol's job is
to require that the posture be *derived from a declaration*; what the declaration says is the
operator's.

---

## 4. Impact on implementations

**No peer changes.** Every peer already conformant under §9.1 stays conformant; every peer with
hardcoded fork logic was already non-conformant and still is.

**Two seats unblock immediately.** `entity-system-conformance`'s verdict document gains a defensible
value for its posture field (`wide, declared`) instead of a field blocked on whether the posture is
deprecated. `entity-system-generator`'s bare arm stops carrying a scheduled break that was never
going to fire.

**One item routes onward, unchanged in substance:** `A-17` and `A-19` remain **unmeasured, not
unmeasurable** — the oracle's nineteen-file fixture assumption is the reason, and that is
`entity-core-go`'s surface.

## Cell disclosure

**Read from:** `entity-core-keystone` `785ef691` `2026-11-06`, `tools/scope-cell-table.py` (146 cells; 12 collapsed; 134 live). The vector column is the table's own source read of check names, not an execution.

**No cell:** §6.9a.0 and §6.9a.4 say which seed-policy derivation is conformant. That is policy configuration; the scope a declared entry grants is evaluated by the cells unchanged.
