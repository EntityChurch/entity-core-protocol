# PROPOSAL — post-0.8.3.38 -C: a receiver declares its frame maximum, and a sender reads it

**Status:** DRAFT 1 — 2026-11-27, **Amendment 1 — 2026-11-27 (§7): the bound is on every inbound frame, and M counts the payload**. For build. It folds when two implementations each declare `max_payload` in the
handshake and each bounds a response to the other's declared value, and a check set drives C-a to C-d below over the
wire at both.
**Tier:** core.
**Requirement:** the bound a receiver enforces under §4.10 (a) is a number the sending end can read on the session it
sends on.
**Proposes:** one optional member on `system/protocol/connect/hello` and `system/protocol/connect/authenticate`
(§3.8), and a paragraph in §1.6 defining a session's frame budget from it.
**Origin:** a check set that could not drive two required rows of an extension's frame-budget rule, because no peer's
budget can be set from outside it. Read against §1.6, §3.8, §4.6 and §4.10 (a) as landed at 0.8.3.38.
**Layer:** §1.6 *Wire Frame* · §3.8 the connect declarations · §4.10 (a).
**State:** additive. A peer that sends no declaration, and a peer that ignores one, behave as today.
**Rests on:** §4.10 (a) (the receiver's finite maximum, and `413 payload_too_large`) · §4.6 (the session proof covers
the declarations, P-4) · §4.0a (each binding's largest `DATA` body) · `ENTITY-CHANNEL-TLS13.md` §3 (*"a constrained
receiver lowers that bound separately, by declaring a smaller §4.10 (a) maximum"*).
**Term:** **frame budget** — the largest frame one end of a session may send the other: the receiving end's declared
`max_payload`, else the sending end's own §4.10 (a) maximum. `EXTENSION-CONTENT` §6.2 uses the term and never
defines it; this gives it its home, in §1.6.

---

## §0 The verdict

| id | change | home |
|---|---|---|
| **C1** | `hello` and `authenticate` gain `max_payload: {type_ref: "primitive/uint", optional: true}`: the declaring peer's §4.10 (a) maximum for a frame it receives on this session, in bytes | §3.8 |
| **C2** | A session's **frame budget** toward a peer is that peer's declared `max_payload`, else the sender's own §4.10 (a) maximum. Every rule that bounds what a peer sends by "the connection's frame budget" reads this number `[MUST]` | §1.6 |
| **C3** | A declared `max_payload` is at least **65,536** `[MUST]`. A smaller one is refused at the handshake | §3.8, §4.6 |

## §1 The question

§4.10 (a) requires every peer to refuse an inbound EXECUTE above *its configured maximum*, and requires that maximum to
be finite. Extension specifications then require a responder to build its response within *"the connection's
configured frame budget"* (`EXTENSION-CONTENT` §4.2, §6.2), and they forbid reading a hardcoded 16 MiB instead. **The
number they name is the receiver's, and the responder is the sender. Nothing on the wire carries it from one to the
other.** §1.6 says *"peers negotiate or agree on limits"*, and no negotiation exists.

So today a responder can only bound a response by its **own** maximum. That is correct exactly when the two ends have
the same maximum, and every implementation ships the same recommended default, so the gap has never been seen. It
opens at the first receiver that lowers its bound — the constrained receiver `ENTITY-CHANNEL-TLS13.md` §3 tells to do
exactly that. That receiver refuses, by §4.10 (a), the response a conformant responder built for it, and a transfer
that defers correctly at every budget cannot complete at this one. **"The connection's budget" is one number at each
end and a different number across the seam.**

### Why this was set aside before, and why that no longer holds

An earlier core revision considered a frame-size member in `hello` and declined it: frame limits were transport
specific, and a transport that needed one could add it. That premise is gone. A frame now spans transport messages
(§4.0 C-5): each binding fixes its own largest `DATA` body (§4.0a), and none bounds the frame. The frame's bound is
§4.10 (a), which is the core's, so the core is where it has to be declared.

## §2 From first principles

- **The receiver sets the bound, so the receiver states it.** A rule that obliges a sender to stay under a number
  only the receiver holds cannot be obeyed. Any other source for the number — a default, a convention, an
  out-of-band agreement — is the collapse §1 describes.
- **It is a declaration, so the session proof covers it.** §4.6 binds every declaration member into its sender's
  proof (P-4). An attacker on the path cannot lower a peer's declared maximum to starve a session, or raise it to get
  a frame refused, without breaking the proof.
- **A small declaration costs only the declarer.** A peer that declares a small maximum receives smaller responses
  and asks again more often. Every round trip is one it asked for and paid a frame to make, and a responder that
  defers makes progress on every response, so the cost is bounded by the number of hashes the caller asks for.
- **The floor is the one value that cannot break the session.** A declaration so small that no response fits makes
  every bounded operation fail at the declarer's own request. 65,536 bytes is at least the largest `DATA` body of
  every registered binding, so any frame one transport message can carry fits any session. It is a floor on the
  declaration, never a recommended value. The recommended maximum stays §4.10's.
- **Absent means "not stated", never a value.** A peer that declares nothing has stated nothing. Its counterpart
  uses its own maximum. Inventing a value for the absence would make *"declared 16 MiB"* and *"said nothing"* the
  same observable.

## §3 Proposed text

**§3.8, `system/protocol/connect/hello` and `system/protocol/connect/authenticate`, add:**

```
    max_payload:  {type_ref: "primitive/uint", optional: true}   ; bytes: this peer's §4.10 (a) maximum
                                                                 ; for a frame it receives on this session
```

**§1.6, after *"The bound is §4.10 (a), and the largest `DATA` body is the binding's (§4.0a)"*, add:**

> **A session's frame budget `[MUST]`.** Each end MAY declare its §4.10 (a) maximum as `max_payload` in its `hello` or
> `authenticate` (§3.8). The **frame budget** for frames one end sends the other is the receiving end's declared
> `max_payload`, or, where it declared none, the sending end's own §4.10 (a) maximum. A rule in this specification or
> an extension that bounds what a peer sends by the connection's frame budget reads this number. A declared
> `max_payload` MUST be at least 65,536 and MUST NOT exceed the maximum the declaring peer enforces: it is the bound it
> applies, stated, not a request.

**§4.6 step 4 (*Structure*), add to the members it names:** *a `max_payload` below 65,536.* **And to the initiator's
check of the responder's first frame:** *a `hello` whose `max_payload` is below 65,536 ends the session with no frame.*

## §4 The checks this moves

| row | setup | asserts | mode |
|---|---|---|---|
| **C-a** | the check set declares `max_payload` = M (small, at least the floor) in its `authenticate`; asks for a set whose ideal response exceeds M | every response frame is at most M bytes | two peers |
| **C-b** | the same session; one held entity larger by itself than M | the extension's *too large for this connection* answer for that entity (`EXTENSION-CONTENT`'s `too_large`), never a frame over M | two peers |
| **C-c** (control) | no `max_payload` declared | the responder bounds by its own maximum, as today | two peers |
| **C-d** (control) | `max_payload` below 65,536 | the handshake refuses it: `400 invalid_request` at `authenticate`; no session from a `hello` | one peer |

C-a and C-b are the drive that `EXTENSION-CONTENT`'s and `EXTENSION-REVISION`'s frame-budget rows lacked. With them,
an over-budget entity is constructed without a test-only control: the check set ingests it under the peer's own
maximum and asks for it on a session where it declared a smaller one.

## §5 Open, for the build

1. **A response that cannot be bounded.** C2 defines the number. It does not say what a responder does when one
   response it cannot divide exceeds the budget, for an operation outside the extensions that already defer. Today
   that frame is refused at the receiver. The lean: the responder answers a coded `413 payload_too_large` itself
   rather than sending a frame it knows will be refused. Build it, and report the cases met.
2. **`max_payload` above what the receiver enforces.** §3's text forbids it. A check cannot observe the violation
   without exceeding the bound, so it is a rule with no check. Say whether any seat finds a way to drive it.

## §6 Not in this proposal

- **Which number a deployment picks.** §4.10's recommended default is unchanged, and a check set MUST NOT assert one.
- **Renegotiating mid-session.** The declaration is made once, at the handshake. A peer that wants another bound opens
  another session.

## §7 Amendment 1 (2026-11-27): the bound is on every inbound frame, and M counts the payload

A review of DRAFT 1 found three things. Each is taken.

1. **§1's premise read §4.10 (a) wider than its text.** (a) says *"reject an inbound EXECUTE whose wire size exceeds
   its configured maximum"*. §1.6 says the bound is §4.10 (a) and that it exists *"to bound memory allocation for
   incoming messages"*. Two homes of one rule disagree. From first principles allocation safety does not depend on
   the frame's kind: an oversized response forces the same allocation as an oversized request. **So (a)'s bound is on
   every inbound frame.** §3 adds to (a):

   > The maximum bounds every frame the peer receives on a session. A frame that can be answered is refused as
   > above. A received `EXECUTE_RESPONSE` over the maximum is not read: the receiver fails the request it answers
   > locally, as a response it could not accept, and goes on serving.

   C2's *"every rule that bounds what a peer sends by the connection's frame budget"* then reads a number the
   receiver enforces on that very frame, which is what §1 assumed.
2. **M is the value of §1.6's `length` field**: the CBOR payload's size in bytes, without the 4-byte prefix. That is
   the number a receiver reads at the prefix, and the prefix is where (a) refuses before buffering. C1's comment
   becomes *"bytes of the frame's payload, the value its length prefix carries"*. C-a asserts it the same way: every
   response frame's length field is at most M.
3. **The fold moves `hello`'s and `authenticate`'s type hashes at every implementation**, so two `type_system`
   descriptor rows move with it. The fold and those descriptors ride one cut.
