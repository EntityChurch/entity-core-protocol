# PROPOSAL — non-interactive freshness knobs (the topology-freshness trade-off surface)

**Status:** FOLDED 2026-07-24 as spec amendment **0.8.1** — **Knob 2** (`revocation_propagation_bound`,
§2881/§5.1), **Knob 3** (cross-clock skew-tolerance `δ`, §2966/§5.10), and the **Knob-1 informed-deferral security
note** (§210) are applied to `ENTITY-CORE-PROTOCOL.md`. The strong non-interactive freshness mechanism (Knob 1)
stays deferred to a future extension (rides RELAY Mode C). Ratifies on the 28-peer cohort re-run
(`revocation_window` + `clock_skew` probes). _(Was: DRAFT 2026-07-21.)_
**Target:** `specs/ENTITY-CORE-PROTOCOL.md` (v0.8.0) — Knobs 2 + 3 (core). Knob 1's normative text lands in the
**arch** extension specs `EXTENSION-RELAY.md` (Mode C follow-on) + the planned `EXTENSION-ENCRYPTED-SESSION.md`;
this proposal states its shape + the core-side clarification only (see §Knob-1).
**Provenance:** W7, the single most valuable *new* investigation the keystone pull-in produced — surfaced by
red-teaming keystone's *method* (substrate-broad, topology-narrow), not the design.
`entity-system-architecture/docs/research/explorations/EXPLORATION-NON-INTERACTIVE-FRESHNESS-AND-ANTI-REPLAY.md`
(the design record) + `docs/research/reviews/REVIEW-gaps-in-keystone-analysis.md` (Gap 1 + Gap 4). Routed here
from `PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING.md` §F1 (RT-6, scoped) + §F3 (RT-9 → W7).
**Scope:** three **additive, deployment-elected** knobs — no wire renumber, no new opcode, no V8 semantic
change; the locked wire core is untouched ([ADR-0002]). This is the §4.10 pattern (*have and enforce finite
bounds; the values are the deployment's call*) **applied to freshness**: provide the mechanism + the knob,
mandate the bound *exists and is declared*, leave the *value* to the deployment.
**Verification:** `[V]` = verified against spec text this session (two exhaustive absence-sweeps across the core
corpus + 25 extension specs + 40 guides — recorded in the session handoff). §/line anchors are to
`ENTITY-CORE-PROTOCOL.md` v0.8.0. The inline `v7.x` markers are the spec's own amendment annotations, not a
document version.

---

## 0. Motivation

Keystone proved **substrate** diversity (~45 language/runtime substrates) but exercised almost entirely **one
communication topology: the interactive request/response handshake.** The protocol's freshness/anti-replay
story is complete there — the §4.6 connection nonce (RT-6, scoped to it in the hardening bundle §F1) — and
**deliberately absent everywhere else**, which is correct as a *floor* but leaves three knobs a real deployment
needs and cannot express today. The spec states the soft edge itself: §210 `[V]` — *"Signatures prove
authenticity… They do not prove freshness… Freshness requires re-fetching from the authoritative peer or
receiving updates through a subscription."* The non-interactive topologies (relay §302/§1756; one-way cap
re-verification "away from its issuer" §922; store-and-forward; async revocation §2880) rely on that weaker
model, and **the harness never drove them** — a monoculture, not a substrate gap. Left unaddressed, each is a
security surface an operator cannot reason about.

The three gaps, each a bare absence confirmed by full-corpus sweep:

| # | Gap | Evidence `[V]` |
|---|-----|----------------|
| 2 | Revocation-propagation latency is **unbounded** — the exposure window is un-reason-about-able | §2880 ("observation is asynchronous"), and the property is canonical-but-unquantified across extensions (`EXTENSION-IDENTITY.md` §9.5 "the window matters"; `EXTENSION-GROUP.md` ×4 "sync-latency-bounded"; `EXTENSION-REGISTRY.md` open question) |
| 3 | The temporal check assumes **unsynchronized wall clocks** but states no model and carries **no skew tolerance** | §2965 (issuer-stamped `server wall-clock`) vs §2569–2570/§2481 (bare `expires_at < t` against the *verifier's* `t`); `EXTENSION-CLOCK.md` makes sync an explicit non-goal |
| 1 | **No strong non-interactive freshness mechanism** — relay/one-way/store-and-forward have only TTL + revocation | the §4.6 nonce is connection-scoped; `challenge` appears nowhere else in the corpus; `EXTENSION-ATTESTATION`'s `is_attestation_live` is structural, not a recency proof |

**v1 = Knobs 2 + 3 + a security note.** Knobs 2 and 3 *ratify and quantify* conventions the spec already states
qualitatively and land in the core spec now. **Knob 1 (strong non-interactive freshness) is deferred to a future
extension** — a first-principles + landscape decision recorded in
`entity-system-architecture/docs/research/explorations/ANALYSIS-NON-INTERACTIVE-FRESHNESS-CRITICALITY.md`; v1
carries only its informed-deferral security note. Rationale summarized in §Knob-1.

---

## Knob 2 — a deployment-declarable revocation-propagation bound `[V]`

**Current.** §2880 (v7.76) makes revocation a **convergent** Layer-1 input: "observation is asynchronous (a
peer may not yet have synced a marker another peer has)." Cross-peer determinism holds "given the same set of
*observed* revocation entries among peers of the same revocation-support tier." The window between a revocation
and a given peer observing it is **nowhere bounded**. The property recurs, un-quantified, across the extension
family: `EXTENSION-IDENTITY.md` §9.5 calls the convergence window "**an adversarial surface**… the window's
bound is the convergence latency… For deployments with higher-threat models… the window matters," and "a real
exposure that the architecture **bounds rather than eliminates**"; `EXTENSION-GROUP.md` repeats "sync-latency-
bounded" four times (deferring to IDENTITY §9.5 as canonical); `EXTENSION-REGISTRY.md` leaves "how fast does the
revocation propagate?" an explicit open question ("per-backend").

**Gap.** A high-threat operator is *told the window matters* and given **no protocol handle to bound it**. The
exposure window is `min(TTL granularity, revocation-propagation latency)` and the second term is unbounded, so
the window is un-reason-about-able — you cannot state your revocation SLA in protocol terms.

**Proposed (the §4.10 "ratify observed convergence" move).** Promote the already-canonical "sync-latency-
bounded" property into a **declared, enforced** value. Add to §5.1 (revocation support) / §2880:

> **Revocation-propagation bound (normative, deployment-declared).** A peer that participates in cross-peer
> capability flows MUST declare a finite `revocation_propagation_bound` — the maximum latency, in milliseconds,
> it commits to between a revocation marker becoming observable at its authoritative source and this peer
> observing it (honored via its sync/subscription cadence). The *value* is a deployment choice; the requirement
> to **have, declare, and honor** a finite bound is the floor. Given a declared bound `B`, the revocation
> exposure window for a cap verified at this peer is `min(TTL_granularity, B)` — a quantity the deployment can
> reason about. A peer MAY expose `B` in its `system/bounds`-adjacent surface for peers that condition on it. A
> peer that declares no bound is `supports_revocation`-tier-floor only (treats its observed revocation set as
> empty per §2880) and MUST NOT advertise reason-about-able revocation.

This unifies the scattered GROUP/IDENTITY/REGISTRY language into one core statement instead of re-deriving it
per extension, exactly as §4.10 ratified the observed 16 MiB / depth-64 convergence.

**Conformance demonstration.** A `revocation_window` probe: revoke at peer A, measure the observed-vs-declared
propagation at peer B against B's declared `revocation_propagation_bound`; assert B observes within `B`
(keeps-honest, not a throughput test). Rides the same matrix as the corpus-gap vectors.

**Impact.** Additive; a peer that already syncs revocations on a cadence simply *declares* the cadence it
already meets. No wire change.

---

## Knob 3 — a declared clock model + skew-tolerance term `[V]`

**Current.** Temporal validity is a **bare comparison against the verifier's own sampled `t`, with zero
tolerance**: `t = now()` sampled once per verdict (§2481, §5.10 L2876–2878); `if t < not_before: DENY` /
`if expires_at < t: DENY` (§2569–2570). Timestamps are **issuer-stamped wall-clock epoch ms** — "set by the
handler from **server wall-clock** at the moment the entity is constructed" (§2965). `EXTENSION-CLOCK.md` makes
clock synchronization an explicit **non-goal** ("NTP, PTP — external"; "no global clock — peers maintain local
clocks"; "Monotonicity is not guaranteed") and routes strong ordering to logical/vector clocks.

**Gap (the Gap-4 seam).** §5.10 correctly handles the *single-verdict* case — two peers near a TTL boundary may
legitimately differ because `t` is a *declared input*, not concealed state. But it says nothing about the
**relationship between the issuer's TTL-origin clock and the verifier's `t` across a hop**. Across any relayed /
one-way / store-and-forward flow, an **issuer-clock** `expires_at` is compared to a **verifier-clock** `t` with
**no reconciliation clause anywhere in the corpus**. If the clocks are skewed by δ, every relayed TTL is
silently lengthened or shortened by δ — an unstated, unbounded correctness/security perturbation on exactly the
non-interactive paths.

**Proposed (a *tolerance*, not a *synchronization* — so CLOCK's non-goal stands).** State the clock model once
at the temporal check and give it a deployment-declarable leeway. Add to §5.5 / §5.10:

> **Cross-clock temporal model (normative).** `expires_at` / `not_before` are wall-clock epoch timestamps
> stamped by the **issuer's** clock (§2965); the temporal check evaluates them against the **verifier's**
> independently-sampled `t` (§5.10). The two clocks are **not synchronized** (`EXTENSION-CLOCK.md` non-goal); a
> verdict's temporal correctness is therefore accurate only to within the peers' relative clock skew. A
> deployment MUST declare a finite **skew-tolerance `δ`** (ms; default 0 for a single-administrative-domain
> deployment) applied symmetrically at the boundary: `expires_at + δ < t → DENY`, `t + δ < not_before → DENY`.
> The effective validity window of a relayed cap is thus `[not_before − δ, expires_at + δ]` — **declared, not
> silent.** `δ` is a Layer-1 input alongside `t` (it does not reintroduce concealed state); two peers with
> different declared `δ` may differ at the boundary, permissibly, the same way different `t` does (§5.10). For
> ordering that must not depend on wall clocks at all, use logical/vector clocks (`EXTENSION-CLOCK.md`).

This makes the relayed-TTL composition honest without adding clock synchronization: the operator declares the
skew they tolerate, and the exposure accounting (Knob 2's window) composes with it as `TTL ± δ`.

**Conformance demonstration.** A `clock_skew` probe: verify a relayed cap with the verifier's clock offset by
±δ near the TTL boundary; assert the verdict boundary tracks the declared `δ` (deterministic given `(chain, t,
δ)`), not the raw clock.

**Impact.** Additive; `δ = 0` reproduces today's exact behavior, so a single-domain deployment is unchanged. A
cross-domain / relayed deployment gains a declarable, auditable window. No wire change.

---

## Knob 1 — strong non-interactive freshness: **deferred to a future extension** (informed, not silent) `[V]`

**Decision (from `ANALYSIS-NON-INTERACTIVE-FRESHNESS-CRITICALITY.md`, 2026-07-21).** Strong non-interactive
freshness is **deferred out of v1**, DPoP-pattern; v1 adds only the security-consideration note below. This is a
first-principles + landscape call, not a punt:

- **Not a divergence risk — the opposite.** Absence of Knob 1 is a *uniform verify floor* (every conformant peer
  does sig+chain+`TTL±δ`+revocation, identically — nothing to read two ways). *Adding* an optional
  challenge-response would **manufacture** a MAY/SHOULD handshake surface to pin across the peer boundary — the
  exact interop hazard this repo guards against. The real cross-peer-observable freshness surface is Knobs 2/3,
  which v1 lands.
- **Not critical.** The residual threat is replay of a *non-idempotent, relayed* op within
  `min(TTL, revocation_bound) ± δ`. The architecture already assigns replay defense to **handler idempotency**
  (`GUIDE-MULTISIG.md` §"Why caps can't enforce at-most-once": caps are stateless by design; handlers own
  at-most-once natively) + short TTL + revocation. The niche Knob 1 would serve is narrow and
  deployment-controllable.
- **Cost is asymmetric.** Adding buys that niche a defense it can **already build at the app layer with zero
  protocol change** (a nonce in the operation payload + a handler duplicate-check), at the price of new
  types/verifier-logic/conformance/interop surface and a second freshness path the eventual mechanism supersedes.
- **Landscape agrees.** OAuth **DPoP is an *extension* to the bearer core, and its nonce challenge is the
  *optional stricter* tier** (RFC 9449); Biscuit/Macaroons (V7's stateless-cap family) rely on short TTL +
  attenuation and add nonces only for revocation; the one mandatory-freshness system, **Kerberos**, requires
  precisely the two things V7 refuses — a stateful replay cache and synchronized clocks (with a declared ±5-min
  skew tolerance, which independently validates Knob 3).

**The eventual shape (when it lands).** Reuse the **§4.6 handshake end-to-end over a relay *circuit*** — the
connection nonce is the freshness proof, so nothing is added to the stateless cap layer. It composes with two
currently-deferred/sibling pieces: RELAY **Mode C (Circuit)** (`EXTENSION-RELAY.md` §1/§3.4, deferred §11.1) as
the transparent bidirectional vehicle, and `EXTENSION-ENCRYPTION.md` peer-mode / the planned
`EXTENSION-ENCRYPTED-SESSION` (Noise XK / MLS, §20/§35) for confidentiality over an untrusted relay. It is
**interactive-only** (both peers online); the origin-offline async case stays Knobs 2/3. The async two-message
challenge-response is **rejected** even as a v1 bridge (see Alternatives) — it is a weaker, soon-superseded
second path.

**v1 addition — the informed-deferral security note (the only Knob-1 change in v1; near-free, no divergence
surface).** Add at §210 / the §4.6 boundary:

> **Non-interactive replay window (security consideration).** A capability delivered over a relay or other
> non-interactive path is authenticated and authorized but **not proven fresh** (§210): within
> `min(TTL_granularity, revocation_propagation_bound) ± δ` an authentic, in-window message can be replayed —
> bounded, not eliminated. Deployments reduce it, in order of leverage: (1) **handler idempotency** for
> non-idempotent operations (the primary replay defense — caps are stateless by design; handlers own at-most-once
> natively); (2) **short TTLs** on relayed caps; (3) a tight **`revocation_propagation_bound`** (Knob 2);
> (4) a **direct (non-relayed) connection** for the highest-value operations, where the §4.6 handshake nonce
> gives interactive freshness. Strong non-interactive freshness (challenge-response over a relayed circuit) is a
> **future extension** (DPoP-analogous; composes with RELAY Mode C + `EXTENSION-ENCRYPTED-SESSION`),
> deliberately not mandated in the stateless cap core.

**Conformance demonstration.** None for v1 (a non-normative consideration). The eventual mechanism ships its
relay/one-way freshness matrix with Mode C.

**Impact.** v1: one security-consideration paragraph, no wire/type/conformance surface. Deferred mechanism: no
new cap machinery when it lands (reuses the handshake).

---

## Alternatives considered (and rejected)

- **A nonce-cap / consumed-nonce registry** (zcap-LD / biscuit style) for non-interactive replay defense —
  **rejected**, it contradicts the settled stateless-cap decision (`GUIDE-MULTISIG.md`: unbounded registry,
  domain-specific pruning, doesn't compose with handler idempotency). Knob 1 keeps freshness in *connection*
  state, never the cap.
- **Mandating one freshness point for all non-interactive traffic** — rejected as an over-reach that ignores
  the real trade-off (async-tolerance ↔ freshness strength ↔ round-trips). The §4.10 posture is knobs, not a
  mandate.
- **Adding clock synchronization to the protocol** — rejected; it reopens `EXTENSION-CLOCK.md`'s explicit
  non-goal. Knob 3 declares a *tolerance*, leaving sync external.
- **A new `freshness_assertion` entity type** (this proposal's own earlier sketch, superseded 2026-07-21 after
  the relay/encryption review) — rejected in favor of reusing the §4.6 handshake, which needs no new artifact.
- **An async two-message challenge-response as a v1 bridge** (verifier forwards a nonce via Mode F, origin
  replies via INBOX correlation §6.2) — **rejected outright**, not merely deferred
  (`ANALYSIS-NON-INTERACTIVE-FRESHNESS-CRITICALITY.md` A4): it is a *weaker* mechanism the eventual
  handshake-over-circuit form and `EXTENSION-ENCRYPTED-SESSION` both dominate, so shipping it creates a dual
  freshness path we later deprecate — while manufacturing the very MAY/SHOULD interop surface deferral avoids,
  for a benefit an app can already get at the payload+handler layer.

---

## Conformance & ratify gate

Per the CDN-corridor meta-rule, **none of these knobs is validated until the cohort exercises the non-interactive
topology mode** — prose review does not catch a freshness claim. Knobs 2 + 3 ratify on the core matrix
(`revocation_window` + `clock_skew` probes) on the next core cohort re-run — the same run as the hardening
bundle. The gaps-review Gap-5 monoculture fix (a `validate-peer` non-interactive-topology category exercising
relay + one-way re-verification) ships **with the deferred Knob-1 mechanism / Mode C**, not with this proposal —
v1 here is Knobs 2 + 3 + the security note, none of which needs the new topology category. Sequence: **land 2 + 3
now; the strong-freshness mechanism + its conformance category ride the Mode C follow-on.**

## References

- Design record: `entity-system-architecture/docs/research/explorations/EXPLORATION-NON-INTERACTIVE-FRESHNESS-AND-ANTI-REPLAY.md`.
- Red-team seed: `.../docs/research/reviews/REVIEW-gaps-in-keystone-analysis.md` (Gap 1, Gap 4, Gap 5).
- Routed from: `PROPOSAL-KEYSTONE-CROSS-SUBSTRATE-HARDENING.md` §F1 (RT-6, scoped interactive) + §F3 (RT-9).
- Core anchors (`specs/ENTITY-CORE-PROTOCOL.md` v0.8.0): §210, §302/§1756, §922, §2481/§2569–2570 (temporal
  check), §2876–2880 (`t` + revocation Layer-1), §2965 (issuer wall-clock stamp), §3568 (§6.9a.0 detached-sig),
  §1862 (§4.10 bounds pattern).
- Extension anchors (`entity-system-architecture/specs/extensions/`, `guides/`): `EXTENSION-RELAY.md` §1/§3.4/
  §6.2/§11.1 (modes, Mode C deferred, async correlation), `EXTENSION-ENCRYPTION.md` §1/§20/§35/§510 (relay-E2E,
  session sibling), `EXTENSION-CLOCK.md` §Non-goals, `EXTENSION-IDENTITY.md` §9.5, `EXTENSION-GROUP.md`,
  `EXTENSION-REGISTRY.md`, `GUIDE-MULTISIG.md` §"Why caps can't enforce at-most-once".
