# Channel Binding Conformance Vectors

Known-answer vectors for the channel bindings registered in `ENTITY-CORE-PROTOCOL.md` §4.0a. Each one fixes the
inputs of a binding's exchange and gives the values a conformant stack computes from them.

| artifact | binding | what it pins | sha256 |
|---|---|---|---|
| `tls13-exporter-vectors.json` | `ENTITY-CHANNEL-TLS13.md` | the binding value (the RFC 9266 exporter, computed as RFC 8446 §7.5 defines it) and the signed session proof (`ENTITY-CORE-PROTOCOL.md` §4.6) for one fixed handshake | `7a548dc1c9fa7e7f18ffdd4cb81885457e1858e5fc9adec6837f40383b16efa5` |
| `plain-binding-vectors.json` | `ENTITY-CHANNEL-PLAIN.md` | the binding value for fixed openings, including §2's known-answer vector | `7dc8943c23e942eb35e7eba1e9281e4ca428125c50722de2012212be0e1dea1e` |

**Cite a vector as `(spec-version, corpus-name, artifact sha256)`**, the same form as `ecf-conformance`. The
corpus name is `channel-bindings`. This corpus holds no `ecs` vectors:
`ENTITY-CHANNEL-ECS.md` §7 states what a conformant `ecs` stack emits and accepts.

**The TLS 1.3 vector's inputs are the values each random draw produced, never a seed** (`ENTITY-CHANNEL-TLS13.md`
§6). A stack whose draws can be fixed reproduces the vector byte for byte. A stack whose draws cannot be fixed shows
exporter correctness as §6 states it.

**Status.** Each file's `status` field records how it was checked when it was produced. Both name a recomputation
"beside this file", and that recomputation is not yet published in this corpus. The sha256 above identifies each
artifact. Each file's `protocol_text` names the revision it was computed against, and the bindings' derivations did
not change at `ENTITY-CORE-PROTOCOL` `0.8.3.29`.

`CHANGELOG.md` in this directory is the corpus's version.
