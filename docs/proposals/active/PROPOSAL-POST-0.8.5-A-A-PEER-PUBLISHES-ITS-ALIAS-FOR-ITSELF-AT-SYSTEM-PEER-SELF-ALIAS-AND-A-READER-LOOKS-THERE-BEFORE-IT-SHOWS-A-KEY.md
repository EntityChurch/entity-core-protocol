# PROPOSAL — post-0.8.5 -A: core §3.13: a peer publishes its alias for itself at `system/peer/self/alias`, and a reader looks there before it shows a key

**Status:** DRAFT 1 — 2026-12-22. **For build now**: implementations build from this draft ahead of the fold; the
0.8.5 text does not change. It replaces the self-name in the architecture repository's REGISTRY self-alias draft, which
keeps only how a registry's name ranks against this one.
**Kind**: proposal · **Authority**: non-binding until folded · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Model:** none needed. One optional path in an optional section, and a reading rule.
**Target:** `ENTITY-CORE-PROTOCOL` §3.13, the first core revision after 0.8.5.
**Requirement:** a reader that holds only a peer's key can find the name the peer gives itself, without being able to
read any other alias the peer holds, and cannot be made to resolve or bind that name by the peer that chose it.
**Landed:** §3.13 types `system/peer/alias` and stores it at `system/peer/alias/{name}`, keyed by the name. A peer can
bind one naming itself there, but nothing places it where a reader holding only the key can find it, and listing the
table to find it discloses every other alias. So landed core has the shape and not the address. It is core's question,
not a use of core: the type and the peer's self-description (`system/peer/self`, `system/peer/self/status`) are both §3.13's.
**Counterparty:** n/a — §3.13 is SHOULD-tier self-description; a peer that does not populate the path, or a reader
that does not read it, is unaffected, and no wire form, type or operation changes.
**Contract:** every principle holds; the type is `system/peer/alias` unchanged, and the path is the peer's own tree.
**Rests on:** `ENTITY-CORE-PROTOCOL` §3.5 (`system/peer` is the key alone, so a name cannot be part of it), §3.13
(`system/peer/alias`; `system/peer/self` and `system/peer/self/status` as the peer's self-description), §3.6 (a grant's
`resources` scope names one path), §1.4 (a reader's copy of another peer's data is cached remote data) ·
`EXTENSION-TREE` §3.3a (the signed published root).

---

## §0 Why

**A peer has a key and, in core, the reader's own aliases for it** (`system/peer/alias/{name}`, *"an `/etc/hosts`
analog"*). What it lacks is its name for itself. A peer can already bind an alias whose `peer_id` is its own. No reader
can find it: the alias table is keyed by name, a reader holding only the key does not know the name, and listing the
table to find it would disclose every alias the peer holds for everyone else. **One fixed path closes that, and it is
the whole of the change.**

**Why core, and not an extension or an application convention.** The type is core's and is exactly the shape needed,
`{name, peer_id}`. §3.13 is where a peer already describes itself: `system/peer/self` is its key entity and
`system/peer/self/status` its runtime status. And with it, a peer that implements nothing above core still shows a
name for the peers it meets, and core's naming is the complete minimal pair: *my alias for you* and *my alias for me*.
Names others vouch for (registries) stay above core.

## §1 The amendment

§3.13's path table gains one row:

| Path | Content |
|------|---------|
| `system/peer/self/alias` | The local peer's alias for itself: a `system/peer/alias` whose `peer_id` is the local peer |

After the `system/peer/alias` type's paragraph, add:

> **A peer's alias for itself.** A peer MAY bind a `system/peer/alias` whose `peer_id` is its own at
> `system/peer/self/alias`. It is the name the peer gives itself, and like every alias it is a local convention, not a
> protocol identifier. The peer changes it by binding a new one there and removes it by removing the binding. Who may
> read it is the peer's grant: a `system/tree` `get` on that one path reaches nothing else.
>
> **A reader that holds no alias of its own for peer X SHOULD read `/{X}/system/peer/self/alias` before it shows X by
> its key**, and show the `name` it finds as X's name for itself. The person MAY adopt it by binding it as their own
> alias for X.
>
> **[MUST]** A reader takes the entity as X's alias for itself only when it was read at that path from X, or from any
> holder together with X's signed published root covering it (`EXTENSION-TREE` §3.3a), **and** its `peer_id` is X. A
> reader **MUST NOT** resolve any peer by another peer's alias for itself, and **MUST NOT** bind it at
> `system/peer/alias/{name}`, or anywhere a name resolves, except as an act the person takes. Offering it as the
> default in a field the person confirms is that act; binding it on arrival is not. A view that labels a peer **MUST**
> be able to tell the reader's own alias for it from the peer's alias for itself. A reader's own cached copy is §1.4's
> cached remote data: it may be shown as X's last-known name and is read again when X is next reached.

## §2 The failures the MUST prevents

- **Capture.** A peer chooses its own name, so it can choose one the reader already uses for a different peer. Bound
  on arrival, the stranger takes it, and the next *connect to home desktop* dials the stranger.
- **Mimicry.** A self-chosen name looks like the reader's own. A stranger that names itself after a peer the reader
  knows is read as that peer, unless the view can tell the two apart.
- **Relay.** An alias carries no signature. One relayed by a third party as *"X's name"* proves nothing, so it counts
  only under X's signed root, and one whose `peer_id` is not X counts not at all.

## §3 Rows

What a check set for this amendment must drive. The fixtures, bytes and runs are the implementations'.

| row | drives | a reader passes when |
|---|---|---|
| **ALIAS-S1** | §1 | holding no alias for X, it labels X with the `name` read at `/{X}/system/peer/self/alias`; after X binds a new one, the next read shows it; after X removes it, X is shown by its key |
| **ALIAS-S2** | §1 | X grants the reader `get` on that path alone: the read answers the alias, and a `get` of `/{X}/system/peer/alias/` is refused `403` |
| **ALIAS-S3** | capture | with an alias *home* bound to Y, a peer X whose alias for itself is *home* is read: `system/peer/alias/home` still names Y. **Mutation:** bind on arrival |
| **ALIAS-S4** | mimicry | holding its own alias for X and X's alias for itself, the view reports which is which |
| **ALIAS-S5** | relay | an entity at X's path whose `peer_id` is not X is not shown; one handed over by a third party with no root of X's covering it is not shown; the same bytes under X's signed root are shown |

## §4 Not decided here

- **Names others vouch for.** A registry's name for a peer, and how it ranks against the peer's own, are
  `EXTENSION-REGISTRY`'s (its self-alias draft, DRAFT 2).
- **A name for a person across their devices.** `EXTENSION-IDENTITY`'s.
- **An author's profile** (a picture, a line, pinned posts). The FEED profile draft's.

## §5 Realization

| rule | rests on |
|---|---|
| the alias is a record in the peer's tree | `system/tree` `put` / `get` / `remove`; §3.13's `system/peer/alias` |
| the peers it chooses read it, and nothing else | a `system/tree` `get` grant on one path (§3.6), written by `configure` (§6.2) |
| a relayed alias verifies | inclusion under the subject's signed root, `EXTENSION-TREE` §3.3a |

## §6 The fold

The first core revision after 0.8.5, when two implementations each publish an alias for themselves and each read the
other's, with `ALIAS-S1` to `ALIAS-S5` run between them. §1's text is the fold.

## §7 Amendments

None yet.
