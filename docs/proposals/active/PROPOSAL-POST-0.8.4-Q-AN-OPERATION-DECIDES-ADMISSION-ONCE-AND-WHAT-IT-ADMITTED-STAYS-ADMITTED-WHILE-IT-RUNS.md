# PROPOSAL — post-0.8.4 -Q: an operation decides admission once, and what it admitted stays admitted while it runs

**Status:** DRAFT 1 — 2026-12-17. For build.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one paragraph in `ENTITY-CORE-PROTOCOL` §6.8, after *"The path is the one the operation names; the peer
never searches for one"* (§1), and one word read differently in that paragraph's last sentence.
**Target:** `ENTITY-CORE-PROTOCOL`, the next fourth-component revision after `0.8.4.16`.
**Requirement:** an operation never refuses an entity it has itself admitted earlier in the same operation, and it
learns nothing it could not read when it first relied on that entity.
**Landed:** §6.8 admits an entity reached by hash when it is *supplied* or *readable*, and decides *readable* against
the references a history keeps, *"provided the index gives the answer the walk would give now"*. It does not say when
*now* is. An operation that relies on an entity at one step and reads it again at a later step can ask twice, and a
concurrent operation can move a reference between the two.
**Depends:** `PROPOSAL-POST-0.8.3.33-L-A-HASH-THE-CALLER-NAMES-IS-AUTHORITY-TO-NOTHING` (implemented), whose rule this
reads at one moment.
**Counterparty:** the caller of an operation that runs in steps, such as a `pull` (fetch, then merge). Today it can be
refused `404 version_not_found` for a version its own operation fetched, and its retry hides the refusal.
**Contract:** DC-10 holds — what a caller is answered changes from a refusal of its own operation's work to that work's
result; no caller is answered anything it could not read when the operation first relied on it · DC-13 holds — no
mechanism is added; the existing test is read at one stated moment · every other principle holds.

## §0 The defect

A reference implementation's `pull` fetched a version, admitting its trie as *supplied* or *readable*, and then merged
it. Between the two steps another `pull` on the same peer rebound the remote reference, so the version was no longer
reachable from any reference. The merge asked §6.8's test again, found the version neither supplied (in its own step)
nor readable (from the moved reference), and refused it `404 version_not_found`. In the other shape, the transfer had
skipped fetching a node because the principal could read it locally, and by the merge a moved reference made it
unreadable.

Measured in a five-peer run: about 110 refusals a run in one build and 1–4 in another. Every one was retried by the
next sync, so no check failed and nothing reported it. **A peer that re-checks is correct by the letter of §6.8 and
refuses its own work.**

## §1 Proposed text

After *"The path is the one the operation names; the peer never searches for one `[MUST]`"*:

> **An operation decides an entity's admission once, when it first relies on it `[MUST]`.** An entity the operation
> admitted — supplied, readable when it first relied on it, or computed from entities it admitted — stays admitted for
> the rest of that operation, whatever a concurrent operation then does to the bindings or references it was reached
> through. **This carries no authority forward:** a check the operation makes later still needs a valid capability
> (*Capability validity*, below), and a revoked capability passes none.

And in that paragraph's last sentence, *"provided the index gives the answer the walk would give now"* reads **"…the
walk would give when the operation first relies on the entity"**.

## §2 Why this is the rule, from first principles

- **An operation is judged at one point.** Every other check in §6.8 is made once per operation and is not repeated
  between writes (*"Handlers are not required to add extra re-verification of already-checked capabilities between
  writes within a single operation"*). Admission had no stated moment, so two steps of one operation could judge one
  entity against two different histories.
- **Nothing is learned that was not readable.** An entity admitted at the first moment was supplied in this operation,
  readable by this principal then, or computed from such entities. Keeping it admitted while the operation runs gives
  the caller nothing it could not have read at that moment. A computation over admitted inputs reveals nothing beyond
  them, which §6.8's *supplied* already says.
- **Moving a reference is not revoking a grant.** References change because histories move. Whether a principal may
  read is its capability, and the capability is still checked at every point it is checked today.

## §3 Premise attack

- *"An administrator moves a reference to make a version unreachable, and an operation already running still uses
  it."* Yes, as a read that began before the move still returns. The move takes effect for every operation that first
  relies on the version after it. Withdrawing a principal's ability to read is done by its capability, and that is
  checked as before.
- *"An operation runs for a long time."* The rule binds what the operation admitted, not what it may do: each write is
  still under its path check and a valid capability. §6.8 already lets a handler re-verify capabilities in a
  long-running operation; that is unchanged.
- *"A peer could cache admission across operations."* No. Admission lasts for the operation that decided it, and the
  next operation decides again.

## §4 Conformance

| row | requirement |
|---|---|
| `ADMIT-ONCE-PER-OPERATION` | *in process.* A `pull` whose transfer admits a version, then a seam that moves the reference it was reached through before the merge: the merge completes and answers the version. **Red under a merge that re-checks admission** (`404 version_not_found`). Control: a new operation started after the move does not admit it |

## §5 Not changed

The *supplied* and *readable* tests, the path rule, *an inadmissible hash is answered as a hash not held*, and
*Capability validity*.
