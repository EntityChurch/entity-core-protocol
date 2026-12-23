# Channel Binding Conformance Corpus — Changelog

**This file is the corpus's version.** A conformance citation names `(spec-version, corpus-name, artifact
sha256)`. Vectors are never removed. A vector that is wrong is corrected in place, and the correction is recorded
here.

---

## 2026-12-08 — the `ecs` known-answer set, with `ENTITY-CORE-PROTOCOL` `0.8.4.11`

| artifact | sha256 |
|---|---|
| `ecs-session-vectors.json` | `9039a18e24a9e549966259c2d77cefcb524b0782b0427bb8c3f8a20d028bf3a6` |

Three independent implementations computed the same values, and every implementation measured replays the set from both ends against the text.
`ENTITY-CHANNEL-ECS` 1.3, §7, names it.

## 2026-10-18 — the corpus is created, with `ENTITY-CORE-PROTOCOL` `0.8.3.29`

| artifact | sha256 |
|---|---|
| `tls13-exporter-vectors.json` | `7a548dc1c9fa7e7f18ffdd4cb81885457e1858e5fc9adec6837f40383b16efa5` |
| `plain-binding-vectors.json` | `7dc8943c23e942eb35e7eba1e9281e4ca428125c50722de2012212be0e1dea1e` |

Two TLS stacks agree on every value in the TLS 1.3 vector, and an independent computation from the draws reproduces
them. Every `plain` binding value was computed two ways. `ENTITY-CHANNEL-TLS13` 1.1 states the requirement this
vector serves: exporter correctness, which replay is one way to show.
