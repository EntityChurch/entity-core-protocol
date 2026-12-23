# Core Protocol — Domain Roadmap (canonical, living)

**Status**: Active

**Target repo:** `entity-core-protocol`.
**What this domain is:** the irreducible protocol every peer must speak — the wire format,
the type system, the identity/capability/dispatch core, and the core tree operations. This is
the **mandatory convergence layer** (`--profile core`): agree on this and any two peers
interoperate at the substrate.

> **Canonical & living.** This roadmap is updated as the protocol moves. It is the
> **forward-looking, domain-scoped view**: the maturity ladder below and where each artifact
> currently sits on it.

**Protocol line:** V8, from Genesis `v0.8.0` · **Floor:** `--profile core`, implemented by the Go, Rust and Python
reference implementations, written independently, and by a cohort of generated peers that share one generation
process. Each publishes its own results, anchored on content digests, naming the core text it is built to; this
document does not restate them.

> **Versions are not restated here.** Each specification's own `**Version**:` header is
> authoritative for that document, and the three move on independent ladders. The table below
> records *maturity and trajectory*, which are this document's to state; for the number, open the
> specification. A number copied out of a document has nobody to keep it current, and this table's
> copies were a full release cycle stale before anyone checked them.

---

## The maturity ladder (recap)

`M0 Proposed → M1 Ratified → M2 Landed → M3 Implemented → M4 Peer-converged (3-way) →
M5 Validated (vectors) → M6 Keystone-converged (generated peers)`. The core specifications have
reached the strongest gate, **M6**: re-derived by keystone's generated peers in several languages as well
as by the three reference implementations. The text is still refined in small numbered steps, and each
step is re-measured by the implementations, whose own results say which text each reaches. The channel
bindings are below M6 (table).

## Artifacts & maturity

| spec | version line | maturity | trajectory | role |
|---|---|---|---|---|
| `ENTITY-CORE-PROTOCOL` | `0.x` — carries the release number | **M6** | 🟢 floor stable | the spec — Layers 0–4; the universal-tree model (§1.4/§1.7) |
| `ENTITY-CBOR-ENCODING` | `1.x` — independent | **M6** | 🟢 | ECF — the wire contract (App-E conformance corpus) |
| `ENTITY-NATIVE-TYPE-SYSTEM` | `4.x` — independent | **M6** | 🟢 | core type system + native types |
| `EXTENSION-TREE` | `4.x` — not in this repo | **M6** | 🟢 | **tree get/put = core** (§2); snapshot/diff/merge/extract/view ride along |
| `ENTITY-CHANNEL-ECS` | `1.x` — independent | **M4** | 🟢 | the channel binding every peer implements (§4.0, §4.0a) |
| `ENTITY-CHANNEL-PLAIN` | `1.x` — independent | **M4** | 🟢 | optional binding: no channel protection |
| `ENTITY-CHANNEL-TLS13` | `1.x` — independent | **M3** | 🟡 implemented by two of the three reference implementations | optional binding: TLS 1.3 |
| core `test-vectors/` | pinned by sha256, not numbered | **M6** | 🟢 | ECF + crypto-agility corpora (vendored to keystone); the channel-binding corpus (`tls13`, `plain`) |

~~`ENTITY-CORE-MACHINE-SPEC`~~ — **RETIRED 2026-08-31** and no longer published. **G3 is closed as
*retire*, not *make current*.** Its §1.8 is now `ENTITY-CBOR-ENCODING` §5.4 and its §6.4 was always
`ENTITY-CORE-PROTOCOL` §4.7; `.release-removals` carries the same note.

## Stages / phases

**Stage — Substrate (M6, refined in numbered steps).** Wire/type/identity/capability/dispatch/tree
converged on the V7 line: the v7.65→v7.77 amendment line (peer-entity canonicalization, crypto-agility
seed tables, authorization-error-code contract, concurrency gate, resilience + resource-bounds floor,
verdict-determinism errata) landed and re-converged. The 0.8 releases since refine the same surface,
proposal-first, and the implementations re-measure each one. It is current, not final.

**Stage — Release normalization (DONE, one item owed).**
- **Naming normalization** — folded on the V7 line as v7.77 (kebab namespaces / snake keys).
- **v7 → V8 cutover** — Genesis `v0.8.0` is the release marker; behaviorally a near-no-op
  (the naming work is already folded). *Forward item:* author the v7→v8 conversion doc (gap #7).
- **MACHINE-SPEC — RESOLVED 2026-08-31: retired** (gap G3 closed). The skew was never going to be
  paid down: a hand-maintained condensation of a specification ages on every edit to the source, and
  **nothing gates spec-against-spec**, so the drift is only reachable by a human reading both
  documents side by side. Retirement had been decided **2026-08-02** and its one precondition —
  relocating §1.8 to `ENTITY-CBOR-ENCODING` §5.4 — was met **2026-08-10**; the retirement itself then
  sat undone for four weeks and cost a fold (FM-1 found §6.4 and §6.2 both wrong). It is no longer
  published; `.release-removals` says where its two cited sections went.

**Stage — Hardening program (forward, post-release, proposal-first).** The substrate is
correctness-complete; the open frontier is non-functional (resilience, security-under-load,
per-language performance shape, distributed resilience). The P0 resilience floor + P1 resource
bounds landed (v7.75); P2 (perf shape) + P3 (distributed) are deferred, proposal-first.

## What is NOT core (boundary note)

The other extensions, the SDK, applications, and all guides are **not** in this domain — they
are the optional "agree → interoperate" layer in `entity-system-architecture`. TREE is listed above
because it defines the core get/put surface; its document is published in `entity-system-architecture`.

## Describing the core accurately

- **The core is small, current rather than final, and its `--profile core` floor is re-derived in
  several languages.** Say which evidence is which: keystone's generated peers share one generation
  lineage, so their agreement is consistency within that lineage, not independent convergence.
  The independent evidence is the three separately written reference implementations.
- "Crypto agility" lives here as a *validated* surface (Ed448/SHA-384 seed tables), but the
  dual-algorithm *requirement* is a keystone generator-stability requirement, not a core floor
  raise — don't describe SHA-384 as mandatory for v1 conformance.
