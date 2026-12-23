# The root-hash refusal has a code in the pseudocode and no row in the table, and a peer read the table

**Status:** **FOLDED 2026-09-16 as `ENTITY-CORE-PROTOCOL` `0.8.2.28`** (`3684c0b`) — §1.8 item 1, §3.4, §4.11 cause table, §9.1 inventory.
**Author:** architecture team
**Answers:** `CQ-16` / `F24`, filed by `entity-system-conformance`
**Supersedes nothing.** Adds one table row and scopes one `SHOULD`.

---

## 0. The ask, in the filing seat's own words

`entity-system-conformance`, `docs/status/FINDINGS-FROM-AUTHORING.md`, `F24`:

> **which received entities §1.8's "validate on receipt" binds, and no code for most of them**
>
> | Surface | Text | Code |
> |---|---|---|
> | EXECUTE root | §1.8 MUST; §6.5 *"Validate root entity hash"* | **none** |
> | `included` entities | §3.1 **MUST** *"validate each"* | **none** |
> | `params` / `result` | §3.4 **SHOULD**, *"MAY defer validation to handler processing time"* | none |
> | `system/tree:put` entity | §6.3 MUST | **`400 hash_mismatch`** |
>
> §3.4's SHOULD sits against §1.8's unconditional MUST. **Route:** arch — (1) which entities §1.8 binds;
> (2) a code for root/included mismatch, or a statement that any refusal (including a close) is conformant.

It blocks arch's own `DR-11` (`entity-core-go`'s merge-ingest code slot), which is why it is a
prerequisite and not just a row.

---

## 1. Two of the four rows have moved since `F24` was filed, and one of its two options has expired

**`F24` is dated 2026-09-12 and three revisions have landed against this surface since.** Re-measured
against the live text before ruling:

| Row | `F24` said | Live now |
|---|---|---|
| `included` entities | code **none** | **`400 hash_mismatch`** — landed `0.8.2.24`, rowed in §4.11's cause table, and `CQ-37` confirmed the scope |
| EXECUTE root | code **none** | **`400 hash_mismatch`** — but **only in §6.5's pseudocode.** No row in §4.11's cause table |
| `params`/`result` | SHOULD vs §1.8's MUST — *"sits against"* | **not a conflict** — different scopes (§3). But §3.4 does not say so |
| `system/tree:put` | `400 hash_mismatch` | unchanged |

⛔ **And the second of the two options `F24` offers arch — *"or a statement that any refusal (including a
close) is conformant"* — is no longer available.** `0.8.2.26` ruled, on that seat's own `CQ-45`, that
§4.11's **frame obligation reaches the root-hash refusal**: a bare close and a silent drop are each
non-conformant there. **A question's menu can expire between filing and ruling**, and answering from the
menu as filed would have re-opened a rule settled two days earlier.

---

## 2. ⭐ The defect: the code is in the pseudocode and not in the table, and that is measurable

§6.5's dispatch pseudocode routes the root arm explicitly:

```
  +- Validate root entity hash
  |   → 400 hash_mismatch, coded frame; MAY then close (§4.11, §5.2a)
```

§4.11's cause table — the **prose** home a reader consults for pre-admission refusal codes — carries a
row for *"Resolution integrity — an **`included`** entry whose key is not `content_hash({type, data})`
of the entity under it"* and **no row for the root entity's own `content_hash`.**

**The evidence that this is a real defect and not untidiness is that it already produced a false
negative in a peer's tree.** The filing seat wrote, in `CQ-45` on 2026-09-16:

> *"the code stays unasserted, because **no section assigns one** and inventing one is prohibition 2."*

That is a correct reading of §4.11's table and a **false statement about the corpus** — §6.5 assigns it,
and arch had already told them so in `CQ-37`'s ruling (*"the positive pin you asked for: root-hash
validation failure → `400 hash_mismatch`"*). A careful seat, citing a real home, declined to assert a
code that exists. **They were right to decline**: the table is where that answer is supposed to be.

⇒ **This is `L23`'s pseudocode axis in the mirror.** The known form is *a rule executes in a code block
and a token grep for it finds only the prose*. Here the inverse: **the rule executes in a code block and
the prose table that enumerates its class omits it**, so a reader who correctly consults the enumeration
concludes the rule does not exist. **Both directions are the same defect** — a class whose membership
list and whose implementation are maintained separately — and only this direction produces a confident
*absence* claim.

---

## 3. `params` / `result` — not a conflict, and §3.4 should say which scope it is in

`F24` reads §3.4's `SHOULD` as sitting against §1.8's unconditional `MUST`. **It does not, and the
reason is stated in §3.4 itself:**

> *"The outer EXECUTE/EXECUTE_RESPONSE content_hash covers the params/result bytes (including the
> embedded content_hash), so the EXECUTE hash is valid even if the params hash is not independently
> checked."*

**§1.8 item 1 binds at each receive boundary, and `params` does not cross one independently.** It is not
a separately received entity; it is bytes inside a received entity whose hash is validated at `MUST`.
Validating the root *already* establishes the integrity of the params bytes in transit. The embedded
`params.content_hash` is a **sender's claim about a sub-entity**, and it is not load-bearing for
transport at all.

**So the `SHOULD` is correctly placed — but it is incomplete, and the missing half is a `MUST` that
already exists.** The embedded hash becomes load-bearing the moment a handler **uses it as an address**,
and §1.8's second half already governs that case unconditionally:

> *"resolution integrity — an implementation MUST NOT resolve an entity used for any authority decision
> through an address it has not verified against that entity's content."*

⇒ **Two scopes, one already normative:**

| What the handler does with `params.content_hash` | Obligation |
|---|---|
| reads the params data; never uses the embedded hash as an address | §3.4 `SHOULD` validate; **MAY defer** — correct as written |
| **resolves anything through it for an authority decision** | **§1.8 resolution integrity, `MUST`.** `SHOULD` and *"MAY defer"* do not reach this case and never did |

**The defect is that §3.4 does not name the override**, so a reader who stops at §3.4 — which is the
section titled for the field — takes *"MAY defer validation to handler processing time"* as the whole
rule for an authority-bearing params entity. §3.4 gets one sentence pointing at §1.8; **no strength
changes anywhere.**

---

## 4. The ruling

> **§1.8 item 1 binds every entity the peer receives as an entity, at the boundary where it is
> received. Three surfaces, and their strengths are not uniform because their exposure is not:**
>
> | Surface | Strength | Code on failure | Scoreable as a refusal? |
> |---|---|---|---|
> | **EXECUTE / EXECUTE_RESPONSE root** | **`MUST`** (§1.8, §6.5) | **`400 hash_mismatch`** | **yes** — and a bare close is non-conformant (§4.11) |
> | **`included` entities** | **`MUST`** (§3.1, §1.8) — self-consistency *and* resolution integrity | **`400 hash_mismatch`** | **yes**, with the `0.8.2.26` carve-out: an **unreferenced** mis-keyed entry has no uniform verdict and MUST NOT be asserted either way |
> | **`params` / `result`** | **`SHOULD`**, MAY defer (§3.4) — the outer hash already covers the bytes | — | **no — witness only.** Unless the embedded hash is resolved for an authority decision, where §1.8's resolution-integrity `MUST` binds |
>
> **The code for both `MUST` surfaces is `400 hash_mismatch`** — one code, because it is one claim:
> *an address that does not bind its content*. §4.11's cause table gains the root row it was missing.

**The filing seat's own check design was already right on the third row** — `ECP-R3`/`ECP-R7` score the
refusal, `params` is witnessed only. This ruling confirms that split rather than changing it.

---

## 5. What folds

| § | Change |
|---|---|
| **§1.8 item 1** | The three-surface scope table above, stated at the rule's own home, so *"which entities does this bind"* is answerable without assembling four sections |
| **§3.4** | One sentence: the `SHOULD`/*"MAY defer"* is scoped to non-authority use; §1.8's resolution-integrity `MUST` governs the moment the embedded hash is resolved for an authority decision |
| **§4.11** | **The missing cause-table row** — root entity `content_hash` mismatch → `400 hash_mismatch` |
| **§9.1 inventory** | Arm (4) split so the root and `included` members are both enumerated, matching the table |

---

## 6. Alternatives considered

| | Rejected because |
|---|---|
| **Mint a distinct code for the root** (e.g. `root_hash_mismatch`) | Same remedy — *your claim about the content is false* — so §4.7's no-synonym rule applies. `CQ-37` already pinned the same code, and two codes would make an implementation's existing conformant behaviour wrong retroactively |
| **Answer `F24`'s second option: "any refusal, including a close, is conformant"** | **Expired.** `0.8.2.26` ruled a bare close non-conformant on this surface, on this seat's own `CQ-45`, two days before this ruling |
| **Raise §3.4 to `MUST`** | It would mandate re-validating bytes the outer hash already covers, at every dispatch, for no cross-peer-observable gain — and the case that genuinely needs a `MUST` already has one in §1.8 |
| **Fix §6.5's pseudocode to point at the table instead** | Backwards: the pseudocode is right and complete. The enumeration is what was missing a member |

---

## 7. Impact on implementations

| Seat | Impact |
|---|---|
| **all core peers** | **None.** No strength changes and no code changes; a row is added to an enumeration that was incomplete |
| **`entity-system-conformance`** | `ECP-R3` may now assert `400 hash_mismatch` on the root arm — the code it correctly declined to invent. `F24`'s `params` row is confirmed witness-only |
| **`entity-core-go`** | Unblocks arch's `DR-11`, their merge-ingest code slot |
