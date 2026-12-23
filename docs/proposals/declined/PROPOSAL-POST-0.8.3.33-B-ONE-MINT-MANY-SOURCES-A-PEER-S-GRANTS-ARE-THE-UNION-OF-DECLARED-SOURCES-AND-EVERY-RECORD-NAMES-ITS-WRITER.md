# PROPOSAL — one mint, many sources: a peer's grants are the union of declared sources, and every record names its writer

**Status:** **DECLINED — 2026-11-12.** Graded against `PROPOSAL-POST-0.8.3.26-THE-CORE-STATES-THE-DESIGN-CONTRACT-EVERY-CHANGE-IS-GRADED-AGAINST`, it **breaks DC-13 and DC-20**. It adds kernel machinery (four types, a write-trigger obligation, an issued-token record, undo) to serve extensions that mint, instead of the extensions using what the core already reads. No core gap was proved first. **The core stays at 0.8.3.33.** The extension work it served continues with no core change (`EXTENSION-ROLE` on the landed policy table). Nothing here is built.
`PROPOSAL-POST-0.8.3.33-A-A-GRANT-MINTED-FOR-A-THIRD-PARTY-IS-PRESENTED-AT-ITS-GRANTER-ENDS-WITH-WHAT-IT-WAS-MINTED-UNDER-AND-IS-DELIVERED-AT-THE-HANDSHAKE`,
which is withdrawn (§8).
**Tier:** core, with two extension companions to follow: `EXTENSION-ROLE` and `EXTENSION-IDENTITY` each become a
source and stop minting (§7).
**Target:** `ENTITY-CORE-PROTOCOL` §3.6 (`system/capability/token`: `minted_under` replaced by `written_by`;
`system/capability/policy-entry`: `minted_under` replaced by `written_by`, `written_at`, `undo_writes`; four new types)
· §4.4 (what the handshake and `renew` deliver) · §5.2 step 3 and the request-time refusal row · §6.2 *Capability
handler — baseline policy surface*, *Resolution*, *Evaluation contract for `request`*, *Mints at a caller's request*
rules 2 and 3 · §6.8 item 1 (handler-grant validation) · §5.10 (Layer-1 inputs) · the conformance checklist rows for
mints at a caller's request.
**Byte format:** `system/capability/token` loses `minted_under` and gains optional `written_by`.
`system/capability/policy-entry` loses `minted_under` and gains `written_by`, `written_at` and optional
`undo_writes`. Four types are added: `system/capability/source`, `system/capability/contribution` (with its entry type) and
`system/capability/alias`. **The handshake,
`renew`, `request` and every response keep their shapes.** No code is added or withdrawn.
**Rests on:** §4.4 (the handshake delivers floor ∪ the granter's grants for that identity) · §6.2 `request` (subset
of the caller's capability and the peer's own grants for it) · §5.1 (markers, the only revocation authority) · §5.2
step 3 (a capability's `grantee` is its `author`: tokens are not bearer credentials) · §5.5 *Root trust* · §5.6
`grant_subset` · §5.7 `delegation_caveats` · §6.2 rules 1 and 2. **Nothing on the verification side is new.**
**Configuration space:** a source's ceiling and its `delegation_caveats` are the owner's choices. Nothing else here
is a choice.
**Term:** source — a declared origin of grants at a peer, with a ceiling; the policy table is the built-in one
**Term:** source ceiling — the grant scope outside which a source's contributions issue nothing
**Term:** contribution — the grants one source gives one peer, as attributed entries
**Term:** issuance set — the grants a peer issues to one grantee: floor ∪ each source's live entries for it, each within its source's ceiling
**Term:** alias source — a source whose record declares `alias: true`, and so may write aliases
**Term:** alias — a declared fact, written by an alias source, that a grantee key acts for a principal at this peer
**Term:** writer — the identity that caused a record to be written, as authenticated by the handler that wrote it
**Provenance:** a review of how a peer is associated with its grants across the core, `EXTENSION-ROLE` and
`EXTENSION-IDENTITY`, with every candidate design attacked; the attacks that shaped this draft are in §9.

---

## §0 The problem

**Three mints.** The capability handler mints a peer's tokens at the handshake, at `renew` and at `request`.
`EXTENSION-ROLE` mints role-derived tokens itself (§5.1, signed by the peer, rooted at it). `EXTENSION-IDENTITY`
mints controller capabilities itself (§6.0a, §6.0e). Each extension mint rebuilt, privately, what the capability
handler already does: issue, index, deliver, re-issue and revoke. Each grew its own machinery for it (ROLE's linkage
entities, re-derive cycle, grace windows and delivery mechanisms; IDENTITY's binding slots, its *"name every cap
it has granted"* index and its marking cascade), and ROLE's delivery has never worked: an assignee with no
capability cannot read its own token, and the handshake delivers only the policy entry.

**The cause is in this core.** The capability handler's issuance has one input, the policy table, one entry per
peer, and no place for an extension to contribute. An extension that decides who gets what had no road through the
capability handler, so it minted beside it.

**The tether is fragile.** Rule 3 of *Mints at a caller's request* ties every record a peer creates at a caller's
request to the caller's token (`minted_under`) and asks *"whatever reads it"* to check that link. The set of readers
is named by example, so the rule holds only if every reader, named or not, performs the check. And because a
token's `grantee` must be its `author` (§5.2 step 3), a token is useless without its grantee's key: **the security
subject is the key, not the token.** Tying records to tokens ties them to the wrong thing.

## §1 Item 1 — one mint, many sources

**Only the capability handler mints the tokens a peer issues to a grantee**, at the handshake, at `renew` and at
`request`, as today. An extension that decides who gets what is a **source**, and never mints.

**A source is declared.** `system/capability/sources/{source}`:

```
system/capability/source := {
  fields: {
    writer:             {type_ref: "system/tree/path"}
                        ; the handler pattern allowed to write this source's contributions
    ceiling:            {array_of: {type_ref: "system/capability/grant-entry"}}
                        ; no contribution of this source issues anything outside it
    delegation_caveats: {type_ref: "system/capability/delegation-caveats", optional: true}
                        ; carried onto every token this source contributes to (§5.7)
    alias:              {type_ref: "primitive/bool", optional: true}
                        ; this source may write aliases (§1a)
    notes:              {type_ref: "primitive/string", optional: true}
  }
}
```

Writing a source record is administration of everything its ceiling covers, and is granted as administration, like
writes to `system/capability/policy/` (§6.2). **The policy table is the built-in source**, the owner's, with no
ceiling. It keeps its path, its type and its resolution.

**A contribution is declarative state.** `system/capability/sources/{source}/{peer_pattern}`, with `peer_pattern`
in the policy table's three forms (§6.2) and its resolution: exact match, then the Base58 form, then `default`.

```
system/capability/contribution := {
  fields: {
    entries: {array_of: {type_ref: "system/capability/contribution-entry"}}
    ttl_ms:  {type_ref: "primitive/uint", optional: true}
  }
}
system/capability/contribution-entry := {
  fields: {
    grants:     {array_of: {type_ref: "system/capability/grant-entry"}}
    written_by: {array_of: {type_ref: "system/hash"}}
                ; every writer of a record this entry is derived from (an assignment's
                ; writer and the role definition's writer, for example)
    written_at: {type_ref: "primitive/uint"}   ; the latest of those records' write times
    expires_at: {type_ref: "primitive/uint", optional: true}
  }
}
```

Only the source's `writer` writes its contributions. A source compiles its contributions from its own records, and
**only from records admitted at this peer** (§4).

**The issuance set.** For grantee G, the issuance set is the floor (§4.4) ∪, over every source, each live entry of
that source's matching contribution for G, each entry's `grants` taken within the source's ceiling. An entry is
**live** when it is unexpired and **none** of its `written_by` is undone (§3). The handshake and `renew` deliver one token
granting the issuance set. Its `expires_at` is the least defined of the contributing entries' `expires_at`, and
`created_at` plus the least defined `ttl_ms`, because a restriction never lapses (§6.2). Its `delegation_caveats`
are the most restrictive combination of the contributing sources' caveats: `no_delegation` if any source sets it,
otherwise the least `max_delegation_depth` and the least `max_delegation_ttl`.

**§4.4's sentences change** from *"the union of the SHOULD floor above and the matched policy entry's grants"* to
*"the issuance set (§6.2)"*, and §6.2's `request` step 3 bounds the ask by **the caller's presented capability and
the issuance set**, in place of *"the matched policy entry's grants"*. The topology stays the same: the handshake
builds up, and `request` narrows down.

## §1a Item 1a — a key that acts for a principal

A source may give grants to a **principal** (an identifier whose keys change, defined by an extension) rather than
to one key. The core does not know what a principal is. It knows only aliases:

```
system/capability/alias := {
  fields: {
    principal:  {type_ref: "system/hash"}
    expires_at: {type_ref: "primitive/uint", optional: true}
  }
}
; Persisted at system/capability/aliases/{source}/{grantee_hex}/{principal_hex}.
; Written only by the declared writer of {source}, whose source record
; declares it an alias source (alias: true).
```

**The issuance set for grantee G includes every source's contributions for each principal G has a live alias to**,
exactly as if they named G. A live alias is unexpired, and its source is declared. The token still names G, the key,
which is the only party that can present it (§5.2 step 3). **An alias reaches one level:** a principal is never itself
an alias's grantee. A principal id in a contribution or policy path takes the identity hash's form (the floor format,
§4.5a item 1a).

An alias source decides which keys act for which principal. It is administration of everything every principal it
aliases is given, and it is declared and bounded like any source: a removed alias is a loss (§2), so the key's
tokens are marked; an alias's `expires_at` bounds every token built through it, and so bounds how stale the alias
source's knowledge may be. Rotation changes only aliases. **No source that grants to a principal needs to know its
keys.**

**What bounds an alias.** Grants that reach G through an alias are taken within the alias source's ceiling as well as
the contributing source's: the owner bounds how much any key can receive by acting for anyone. Several alias sources
may exist; their aliases are a union. **Withdrawing a principal** (an exact-match empty policy entry keyed by its id)
removes its contributions from every key aliased to it. Undo is per key (§3), because `written_by` names the key that
wrote: a principal's compromise is undone key by key, for each of its keys the owner judges compromised.

## §2 Item 2 — the peer records what it issued, and ends what no longer holds

**The capability handler records every token it issues, by grantee**, at
`system/capability/issued/{grantee_hex}/{token_hash}`. §4.4's *"a granter MAY return a previously minted token"* now
rests on a record the peer is required to keep.

**When a grantee's issuance set loses something, the peer marks every token it recorded for that grantee** (§5.1).
*Loses something* means a token minted now would not cover the one already issued: its grants do not cover the
old grants by `grant_subset` (§5.6), or its `expires_at` is earlier, or its `delegation_caveats` are more
restrictive. Whatever caused it counts: a
contribution rewritten, a ceiling lowered, a source removed, an entry's writer undone, a withdrawal. **A set that only
grows marks nothing**, because the old token grants nothing beyond the new one. The grantee's next request under a
marked token is **403 `capability_revoked`**, and it calls `renew` (§4.4).

**The obligation is the peer's, not one handler's.** Every change to `system/capability/sources/` or
`system/capability/policy/`, by any write path, raw `tree:put` included, is followed by this check. A write that
bypasses it would leave a wider token valid.

Expiry needs no marking: a token's `expires_at` is already no later than every entry it was built from.

## §3 Item 3 — the owner's withdrawal, and undoing a key's writes

**An exact-match policy entry with empty `grants` withdraws its peer from every source.** Today that entry suppresses
`default` and grants nothing from the policy table. It now also removes the peer's entries from every other source's
contributions in the issuance set. Sources issue within ceilings the owner set: a source's grant that survived the
owner's explicit withdrawal would put a delegate above the owner. `default` withdraws nothing from other sources,
because it states nothing about any one peer.

**Withdrawal is bounded by rule 1.** A withdrawal removes a peer's grants from every source, so the caller of the
`configure` that writes it MUST cover that peer's whole issuance set; otherwise **403 `scope_exceeds_authority`**.
A caller who could not have given those grants cannot take them away. The local peer cannot be withdrawn, and an
exact-match entry naming it is refused **400 `invalid_params`**.

**`undo_writes: true` on that entry undoes the key's writes.** Its caller MUST also cover every grant those records
confer (rule 1), or the `configure` is refused **403 `scope_exceeds_authority`** and nothing is undone. From the
moment the entry is written, every record naming that peer in `written_by` grants nothing: its contribution entries are not live (§1), a policy entry it wrote
contributes nothing, and a handler grant it caused grants nothing (§6.8 item 1). The checks happen at two named
sites, issuance and handler-grant validation, and nowhere else.

**What the undo reaches, and what it reports.** It reaches records the key itself wrote. A record written by a
second key whose authority came from one of those records is that second key's write, and it stands. The capability
handler's response to the `configure` that sets `undo_writes` lists **every grantee whose issuance set lost
something** as a result, so the owner can see who held authority the undone key gave them, and withdraw them in turn.
Repeating the act reaches any depth. No walk runs at issuance.

A compromise is a key's compromise (§0), so this is the response to one: withdraw the key, and undo its writes. A
planned rotation is not a compromise, and the records the old key wrote stand within their own `expires_at`.

## §4 Item 4 — records: what bounds them, who wrote them, and how they arrive

**Rule 3's tether is withdrawn.** Rules 1 and 2 stay as written, for every record a peer creates at a caller's
request: a handler's grant at `register`, a policy entry at `configure`, and any record an extension writes that
confers authority. **Rule 3 becomes:**

> **3. Attribution.** It records its writer, the caller's authenticated identity, as **`written_by`**, and its write
> time as **`written_at`**, set by the handler and never by the caller. A presented chain any link of which carries
> `written_by` is refused **403 `capability_denied`** (§5.2 step 3): a record is the peer's stored authority, never a
> bearer credential. The owner's withdrawal of the writer can undo it (§3).

**Rule 2 is what stops temporary authority becoming permanent.** A one-hour token can write a record that lasts at
most an hour, whoever it names, the writer included. Durable records are written under durable authority.

**A record arriving by sync confers nothing until this peer admits it.** It is admitted only if it is signed by
every key in its `written_by`, and each writer's authority **at this peer** covers it under rules 1 and 2, judged
here. Sync carries records for visibility; admission confers authority. **A record meant to replicate is therefore
authored and signed by its writer**: the operation that writes it takes the writer's signed record and keeps the
signature (§6.2 `system/signature:keep`), so another peer can verify who wrote it without trusting the peer it came
through.

**A record not admitted waits.** It is judged again whenever its writer's issuance set at this peer changes, and is
admitted the first time it is covered. Once admitted, it stands until it expires or its writer is undone; it is not
re-judged on every change. Two peers that receive the same records in a different order can therefore differ for a
while about a record. Each peer's authority is its own (local view), so that is permitted, and it converges when both
have seen the writer's authority. A peer that compiled every arriving record
would give anyone who can write a replicated context on any peer authority on every peer that replicates it.

**§5.2 step 3's loop** keeps its place and its code, keyed on `written_by` in place of `minted_under`.

## §5 What does not change

Verification, linkage, attenuation, `delegation_caveats`, markers and *Root trust* are unchanged. The handshake,
`renew` and `request` keep their shapes. `delegate` keeps its meaning: a holder lends a narrowed child, verified on
the chain at its root, bounded by its parent's `delegation_caveats`, which a source now sets.

## §6 Required checks

Stated as properties.

| id | setup | must observe |
|---|---|---|
| **S-1** | a source with ceiling C contributes an entry wider than C for G | G's token grants the entry ∩ C, nothing outside C |
| **S-2** | two sources contribute to G | G's token grants the union |
| **S-3** | an exact-match empty policy entry for G; another source contributes to G | G receives the floor only |
| **S-4** | `default` empty; another source contributes to G | G receives that source's grants |
| **S-5** | G holds a token; a contribution for G is rewritten narrower | G's next request **403 `capability_revoked`**; `renew` delivers the narrower token |
| **S-6** | G holds a token; a contribution for G grows | G's token stays valid |
| **S-7** | a contribution for G is rewritten by raw `tree:put` | as S-5 |
| **S-8** | K writes a contribution entry and a handler registration; the owner sets `undo_writes` on K | the entry is not live, the handler's grant grants nothing (**403 `permission_denied`**), and the response lists every grantee whose set lost something |
| **S-9** | a caller holding a token expiring at T writes a record conferring authority | the record's `expires_at` ≤ T |
| **S-10** | a record arrives by sync, signed by a writer whose authority here does not cover it | it confers nothing here |
| **S-11** | a presented chain contains a handler grant (carries `written_by`) | **403 `capability_denied`** |
| **S-13** | an alias source aliases G to principal P; a source contributes to P | G's token grants P's contribution |
| **S-14** | the alias is removed | G's next request **403 `capability_revoked`** |
| **S-15** | an alias names a principal that is itself aliased | the second level contributes nothing |
| **S-12** | a source sets `no_delegation`; another does not; both contribute to G | G's token carries `no_delegation` |

## §7 The companions

**`EXTENSION-ROLE`** becomes a source. Definitions, assignments, exclusions and templates stay its records; RL2 stays
its admission rule on `define` and `assign`; its exclusion withdraws its own contributions in that context. It loses
its mint (§5.1), its linkage entities (§2.4), the re-derive token cycle and grace (§5.5), its delivery mechanisms,
the startup derivation path (§4.5) and `:delegate` (§5.6). **The principal extension**
(`PROPOSAL-A-PRINCIPAL-IS-A-HASH-CHAINED-LOG-AND-ITS-KEY-STATE-IS-THE-FOLD-OF-THE-EVENTS-HELD`, which retires
`EXTENSION-IDENTITY`'s controller certificate and key lifecycle) becomes the alias source: it aliases each agent key in
a principal's fold to that principal, and its per-extension minted set is replaced by this draft's one mint, issued
record and loss marking. Until it lands, `EXTENSION-IDENTITY`'s controller-cap mint is a third mint of the kind §0
describes, and is retired with it. Each extension change is its own proposal.

## §8 Withdrawn by this draft

`PROPOSAL-POST-0.8.3.33-A-A-GRANT-MINTED-FOR-A-THIRD-PARTY-IS-PRESENTED-AT-ITS-GRANTER-ENDS-WITH-WHAT-IT-WAS-MINTED-UNDER-AND-IS-DELIVERED-AT-THE-HANDSHAKE`:
its third-party mints, its walk and its `held` field exist only because an extension minted. With one mint there is
nothing to walk and nothing extra to deliver.

## §9 The attacks that shaped it

- **Two writers on one entry.** Routing an extension through the single policy entry per peer would let it overwrite
  the owner's restriction, a fail-open. Sources write only their own contributions.
- **A bad write into a source.** A contribution never issues outside its source's ceiling, so a bad write is capped
  at what the owner already gave that source.
- **`define` plus `assign`, and self-assignment.** An extension's admission rule (ROLE's RL2) requires the caller to
  cover what it writes, so writing to oneself gains nothing in scope.
- **Laundering temporary authority.** RL2 checks scope only, so a one-hour helper could write itself a permanent
  assignment. Rule 2 on records closes it.
- **The tether, under one mint.** A token is reissued and the old one marked whenever its holder's grants shrink.
  A record tied to its writer's token would end whenever the writer lost anything at all. It is replaced by
  attribution to the key, which is the subject a compromise is about.
- **A delegate overruling the owner.** The owner's exact-match withdrawal reaches every source.
- **One source denying another's grants.** That would put a source above another source the owner configured, and
  require path overlap across independent grant sets. A source withholds only what it gives.
- **Every extension that grants to a person rebuilding key fan-out.** An alias is one place where keys meet
  principals. Rotation rewrites aliases and nothing else.
- **Replicated records.** Compiling every synced record would grant cross-peer escalation. Admission is local.
- **A bypassing write.** The loss check is the peer's obligation on any write to its inputs.
- **Losing delegations on every change.** Marking only on loss keeps a growing set's delegations alive.
- **A narrow configurer withdrawing a broad grantee, or the owner.** Withdrawal and undo are bounded by rule 1, and
  the local peer cannot be withdrawn.
- **A role definition's writer undone, its assignments untouched.** An entry names every writer it derives from.
- **Arrival order across peers.** An unadmitted record waits and is judged again; local view permits a transient
  difference.

**Costs accepted, and why.** One source's `no_delegation` stops delegation of everything the token grants, because
caveats are per token and a token per source would need a wire change: restriction is the safe direction. A raw
`tree:put` into a contribution can forge `written_by`; write access there is administration of the source, and a bad
grant of it is a bad grant.

## §10 Open questions

- **Q1 — signature form for synced records.** The draft uses a `system/signature` over the record's content hash,
  kept like any other. An extension whose operation builds the record from parameters (ROLE's `assign` today) must
  instead accept the writer-authored record. That is the companion's change.
- **Q2 — the undo's report.** The `configure` response lists the affected grantees. Is that bounded (§4.10), and how
  does a large list page?
- **Q3 — constraints that compose.** `constraints` and `allowances` still compare byte-equal (§5.6), so a source cannot
  narrow a numeric constraint. That gap is separate from this draft and does not block it.
