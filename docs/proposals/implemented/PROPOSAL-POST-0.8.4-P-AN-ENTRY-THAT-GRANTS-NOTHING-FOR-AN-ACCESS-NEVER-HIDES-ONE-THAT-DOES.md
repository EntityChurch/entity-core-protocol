# PROPOSAL — post-0.8.4 -P: an entry that grants nothing for an access never hides one that does

**Status:** FOLDED at `ENTITY-CORE-PROTOCOL` 0.8.4.16 — 2026-12-15 (§12), with the companion. DRAFT 4, Amendment 2 — 2026-12-15: both builds are in and the companion's model run holds (§11). **Amendment 2 (§11):** §1a's wording is exactly the premise the proof needs (three fixes from the model run), and §1 reads an ask at most at what the term's absence reads as. DRAFT 4, Amendment 1 — 2026-12-14: **Amendment 1 (§10):** an `allowances` value a handler cannot read is read as absent for that key, and the entry's other terms stand; an unreadable `constraints` value still makes the entry unreadable. Row P-11.
DRAFT 4 keeps DRAFT 3's rule unchanged and adds the premise its delegation argument rests on. The model run of DRAFT 3
holds M1–M5. It also found that §8's M2 argument assumes something about handlers that the core never requires and two
landed extensions break: a delegate may **add** a `constraints` key (§5.6), and COMPUTE and QUERY each admit **more**
with such a key than without it, so today a delegate can exceed its holder. That is true under the landed rule as much
as under this one. DRAFT 4 makes the premise a `[MUST]` at §3.6 (§1a). It moves P-7 off a depth the premise no longer
lets an entry grant, adds P-10, and corrects §8's bound to the one the run used. DRAFT 3 replaced DRAFT 2 whole. An
implementation's review of DRAFT 2 found four holes, each with a row that fails on it: a narrowing term was
bounded at the authorizing entry's own value rather than at what was asked, so a larger entry was hidden by order
(COMPUTE's limits); *"order never decides"* was overclaimed for a request no entry admits as asked; a bound evaluated
beside the capability was not said to carry no terms; and no property the rule must hold was named, so DRAFT 2's
*"Model: none needed"* was wrong. DRAFT 3 states the bound as the ask (§1), says what order decides (§0, §1), adds the
bound sentence (§1), the rows (§5) and the properties (§8). DRAFT 2 replaced DRAFT 1 whole. DRAFT 1
(same day, held, built by nobody) decided by `allowances` only: QUERY's `scope`, which the entry chooses and the request
never names, and its `type_scope` and `max_results` were still decided by whichever entry came first. DRAFT 2 states the
rule for every term an entry carries, and says what a request asks for.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Proposes:** one edit to `ENTITY-CORE-PROTOCOL` §5.2, the paragraph *"A handler applies the terms of the grant entry
that authorized the access"* (§1); one sentence at §3.6, on how a handler reads a key's presence (§1a); and one sentence
at §4.4 (§2).
**Model:** **run on DRAFT 3; DRAFT 4's premise is its result.** The rule changes who may do what, so it names the
properties it must hold (§8, M1–M5). The run holds all five for DRAFT 3's rule, bounded and unbounded, and holds M2 and
M3 only under the premise §1a states (§8). The companion's handler readings are re-checked before the fold, since the
premise binds them. The §4.4 sentence (§2) sits in P-9's section and does not bear on it: which end dialed still
confers nothing.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4.16` *(was `0.8.4.15`, which another fold took)*.
**Requirement:** a grant gives what each of its entries gives. **Every request that some entry admits as asked is
answered as asked, whatever other entries the grant holds and in whatever order.** Order decides only which of several
admitting entries authorizes, which cannot change the answer, and, when no entry admits the request as asked, which
entry's narrowing applies.
**Landed:** §5.2 picks one authorizing entry, the first that passes the check, and §3.6 makes absent `allowances` the
handler's most restricted mode. Together, an earlier entry that covers an access and grants nothing for it refuses the
access for the whole capability. §4.4 calls the handshake grant a union and gives it no order. §5.6
`grant_covered_by` already reads a grant as a union: a child entry is valid when **some** parent entry covers it,
`allowances` and `constraints` included.
**Depends:** `PROPOSAL-POST-0.8.4-G-A-GRANT-SCOPED-AWAY-FROM-THIS-PEER-AUTHORIZES-NONE-OF-ITS-PATHS` Amendment 2 (§11),
which this narrows. Its principle stands: each access has exactly one authorizing entry, and that entry's terms apply.
**Companion:** arch `PROPOSAL-EVERY-HANDLER-SAYS-WHAT-A-REQUEST-ASKS-OF-A-GRANT-ENTRY-AND-A-QUERY-NAMES-ITS-SCOPE`,
which states, for each extension whose handler reads an entry's terms, what a request asks for and which terms narrow.
**Counterparty:** the caller. Today a caller holding an entry that grants an access is refused it `403`, or answered
less than it asked, because an earlier entry in the same capability covers the access and grants less.
**Contract:** DC-10 holds — the answer a caller receives changes from a refusal, or a narrower answer, to the access its
grant names; and a delegate is answered no more than its holder (§1a) · DC-13 holds — no mechanism is added; the existing
rule picks a different entry, and §1a constrains how a handler reads terms it already reads · every other principle
holds.

## §0 Why

**The defect.** Core §5.2 makes the authorizing entry *"the first entry of the presented capability's `grants`, in
order, that passes every test of the check that authorizes it"*. The check tests handler, operation, peer and resource.
It does not test `allowances` or `constraints`, which the handler interprets (§3.6). So an entry that passes the check
and grants less than a later entry decides the access, and the later entry is never reached:

- **A refusal.** A capability `[{*, /*/*, *}, {host/process, host/process/*, run, allowances: {programs: ["X"]}}]`:
  the first entry covers `run` and starts no program (absent `allowances` is the most restricted mode). `run` of `X` is
  refused. This is the case that surfaced: under open access both implementations deliver the floor first and the
  policy entry after it, and §4.4's union behaves as an ordered list.
- **A choice of meaning.** QUERY reads `scope` (`tree` or `content_store`) from the first entry's `allowances`. The
  request never names it. The same query means two different things depending on which entry is first.
- **A narrower answer.** QUERY clamps its limit to the first entry's `max_results` and filters results by the first
  entry's `type_scope`. A later entry with neither is never reached, however the caller words the query.

**From first principles.**

1. **Each entry is authority its granter gave.** A grant is the union of what its entries grant. Adding an entry can
   only add. Order is fixed by the signature, so it may break a tie between entries that each grant the access. It must
   never decide whether the access is granted. When no entry grants exactly what a request asks and the handler narrows
   rather than refuses, order does pick which entry's narrowing applies; a caller that names every term gets an answer
   order cannot change.
2. **The core already says so, once.** §5.6 `grant_covered_by` admits a child entry when *some* parent entry covers it,
   `allowances` included. So today a holder of `[{*, /*/*, *}, {…programs: ["X"]}]` may delegate the second entry
   alone, and the delegate starts `X`, while the holder itself is refused `X`. Delegation and dispatch read the same
   grant two ways. This proposal makes dispatch read it the way delegation already does.
3. **An entry cannot be judged against an access until the access is stated.** "The first entry that admits it" needs
   the request to say what it asks for. Where a handler takes a choice from the entry instead (QUERY's `scope`), the
   entry decides what the request means, and no rule about entries can be order-free. So the request names every
   choice of meaning, and where it names no value for a term it asks for the handler's default. **And an access an
   entry admits is bounded at what was asked**, never at a larger value that entry allows: if it were, two entries that
   both admit the ask would give two answers, and order would decide between them.
4. **Terms are never mixed across entries.** One entry authorizes an access and all of its terms apply. Taking `scope`
   from one entry and `max_results` from another would grant a combination no granter wrote: an entry admitting
   `app/secret` with `max_results: 1` beside one admitting `app/user` with `max_results: 1000` must not answer 500
   secrets.

**Alternatives, and why not.**

- **Order the handshake union with the policy entry first.** That fixes one producer. A person writes layered grants
  the same way, and the shape returns at the first grant ordered otherwise.
- **Have the handler merge the passing entries' terms.** Item 4 forbids it.
- **Forbid overlapping entries.** The handshake's floor and policy entry overlap by design, and so do a delegated leaf
  and its parent's siblings. Nothing on the wire could check it.

## §1 The edit — §5.2

§5.2, the paragraph *"A handler applies the terms of the grant entry that authorized the access `[MUST]`"*. Its first
two sentences read:

> **A handler applies the terms of the grant entry that authorized the access `[MUST]`.** Each access has one
> authorizing entry: the first entry of the presented capability's `grants`, in order, that passes every test of the
> check that authorizes it.

They become:

> **A grant grants what each of its entries grants `[MUST]`.** An entry *passes* for an access when it passes every
> test of the check that authorizes it. It *admits* the access when it passes and its `allowances` and `constraints`,
> as the handler interprets them (§3.6), admit everything the request asks for. **A request asks for what it names, and
> where it names no value for a term, the handler's default for that term.** **A request's ask for a narrowing term is
> read at most at what that term's absence reads as (§3.6).** An access an entry admits is answered as
> asked: a term that narrows bounds it at what the request asked for, never at a larger value the entry allows. An entry's terms admit, refuse or narrow
> an access; they never choose what the request means. A handler that offers a choice of meaning takes it as a request
> parameter, which an entry's terms then admit or refuse.
>
> **A handler applies the terms of the grant entry that authorized the access `[MUST]`.** Each access has one
> authorizing entry: **the first entry, in order, that admits it.** When none admits it, and the handler narrows for
> some term rather than refusing (a limit it clamps, results it filters), the authorizing entry is the first that
> admits everything else, and its terms narrow the access; order decides which entry that is. Otherwise the access is
> refused, with the answer the first passing entry gives. **The authorizing entry is always an entry of the presented
> capability.** A bound the access is also evaluated under (the serve bound, §6.3, §6.8) decides whether it passes and
> carries no terms. **So every request some entry admits is answered as asked, whatever other entries the grant
> holds and in whatever order.** Each handler's specification states, for each term it reads, what a request asks for
> when it names nothing, and whether the term refuses or narrows.

The rest of the paragraph stands: which check's loop defines *passes* (`check_permission` for the request,
`check_path_permission` for a path the handler touches, in that check's frame), *"applies that entry's, and to that
access only"*, and *"never by matching grant fields itself"*. The handler reads the terms only of entries the check
passed, in order. It does not match the other dimensions itself.

## §1a The edit — §3.6

§3.6's `system/capability/grant` schema describes `constraints` as *"Adding a key narrows access"* and `allowances` as
*"Adding a key expands access"*. Nothing binds a handler to read them so, and §5.6 depends on it: a child entry may add a
`constraints` key its parent lacks and may drop an `allowances` key, so delegation stays within the parent's authority
only if neither move admits more. **Two landed readings break it.** COMPUTE reads an absent limit as the peer's default
and puts no ceiling on a present one, so a delegate that adds `max_compute_operations` above the default runs longer
than its holder. QUERY admits content-store scope only when `type_scope` is present, so a delegate that adds `type_scope`
reads a content store its holder is refused. Both are fixed in the companion; the rule that makes them defects goes
here, beside the schema it qualifies.

After §3.6's *Grant-entry fields* table, add:

> **A handler reads a grant entry's terms so that delegation cannot widen them `[MUST]`.** An entry with a
> `constraints` key present admits only accesses the same entry without that key admits, and answers none more
> broadly. An entry with an `allowances` key absent admits only accesses the same entry with that key admits, and
> answers none more broadly. §5.6 lets a delegate add the first and drop the second, so a handler that breaks either
> lets a delegate exceed its holder. So an absent limit reads as the largest value a present one may take, and a
> handler reads a present value above what the absent key reads as, as that value. That reading is chosen, not
> derived (making such an entry unreadable would also meet the rule), so that every handler answers one grant alike.
> **Where a handler relaxes §5.6's byte equality for a key, a value it accepts as an attenuation admits only accesses
> the parent's value admits, and answers none more broadly.**
> **An `allowances` value the handler cannot read is read as absent**, for that key only: the entry's other terms still
> grant what they grant. A `constraints` value it cannot read makes the entry unreadable for that handler, as a key it
> does not declare does. The two differ because absence differs: an absent allowance is the narrowest reading of that
> term, and an absent constraint the widest.

The last sentence is the general form of both landed defects. It follows from the rule, but it is stated so that a
handler author reaching for *"absent means the default, present means what it says"* sees why that reading is wrong.

## §2 The edit — §4.4

After *"The initial grant scope delivered to A is the **union** of the SHOULD floor above and the matched policy
entry's grants."*, add:

> The order in which a peer places the floor's entries and the policy entry's is not significant (§5.2: a grant grants
> what each of its entries grants).

## §3 What does not change

- **Admission at dispatch.** `check_permission` is unchanged and returns as today. An access no entry passes is refused
  by it as today. A handler that reads no terms takes the first passing entry, which admits.
- **The skips that already exist.** An entry that is unreadable, or whose `constraints` the target handler does not
  declare, does not pass (§3.6, §5.6), as today.
- **Delegation (§5.6).** Unchanged. It already reads the grant as this proposal does.
- **The policy table (§4.4, §6.2).** An exact-match policy entry suppresses `default`, and a dead one still matches and
  grants nothing. That decides *which record* governs a peer, not which entry of a capability authorizes an access.
  It is unchanged.
- **One authorizing entry per access, and its terms whole.** G's principle, kept.

## §4 What moves

| who | what |
|---|---|
| a handler that reads `allowances` or `constraints` | takes the first passing entry that admits the request as asked; when none does, the first that admits all but its narrowing terms; refuses with the first passing entry's answer otherwise |
| an implementation that hands a handler one matched entry | hands it the passing entries in order, or the handler re-runs the loop and keeps the passing ones. How is not specified (§6) |
| each extension whose handler reads terms | states what a request asks for by default and which terms narrow: the companion proposal does this for QUERY, COMPUTE and SUBSTITUTE; `host/process` and WORKLOAD state it in their own drafts |
| a handler whose term admits more with a `constraints` key present, or an `allowances` key absent (§1a) | reads it the other way. Today: COMPUTE's limits above the default, QUERY's `max_results` above `MAX_QUERY_LIMIT`, QUERY's content store gated on `type_scope`. The companion fixes all three, and **the release notes say a grant that set a limit above the default now gets the default** |
| a grant whose earlier entry was meant to cap a later one | the cap no longer applies to an access the later entry admits. It never did under delegation (§5.6): the holder could already delegate the later entry alone. A granter who means a cap writes it on the entry it caps. **The release notes for the fold say so**, as a change in what an existing grant answers |

## §5 Rows

The core holds no handler that reads `allowances`, so these rows are driven through the extensions that do. Each is a
cell the companion proposal names.

| row | input | expected | control |
|---|---|---|---|
| **P-1** an entry that grants less does not hide one that grants it | `[{*, /*/*, *}` no `allowances`, `{host/process, host/process/*, run, programs: ["X"]}]`; `run` of `X` | admitted | the second entry removed → refused |
| **P-2** order does not decide admission | P-1's entries reversed | admitted | — |
| **P-3** no entry admits it | P-1; `run` of `Y` | refused, the first passing entry's answer | — |
| **P-4** the authorizing entry's terms apply whole | `[{system/query, …, max_results: 1, type_scope: ["app/secret"]}, {system/query, …, max_results: 1000, type_scope: ["app/user"]}]`; `find` naming `type_filter: "app/secret"`, `limit: 500` | at most 1 result, every one `app/secret` | — |
| **P-5** a request that names nothing asks for the default | `[{system/query, …, type_scope: ["app/user"]}, {system/query, …}]` (no `type_scope`); `find` with no `type_filter` | results of every type | the second entry removed → `app/user` only, the first entry narrowing |
| **P-6** a narrowing term reaches the entry that admits as asked | `[{…max_results: 10}, {…max_results: 1000}]`; `find` naming `limit: 50` | up to 50 | the second entry removed → up to 10 |
| **P-7** an access is bounded at the ask, not at the entry's larger value | `[{system/compute, eval, max_compute_depth: 100}, {system/compute, eval}]`; an `eval` naming `max_depth: 500` that recurses 500 deep | completes, either order | the same `eval` recursing 600 deep → `depth_exceeded` at 500, though the second entry allows the default 1,024 |
| **P-8** order decides which entry narrows only when none admits as asked | P-4's grant; `find` naming no `type_filter`, `limit: 500` | at most 1 result, every one `app/secret` | the entries reversed → up to 500, every one `app/user`. Both answers are the rule working, on record |
| **P-9** a holder admits what its delegate admits | holder `[{*, /*/*, *}, {host/process, host/process/*, run, programs: ["X"]}]` delegates its second entry alone | the holder and the delegate both start `X` | — this is M3 (§8) on the wire, and fails on first-wins |
| **P-10** a constraint a delegate adds admits nothing its holder is refused (§1a) | holder `[{system/compute, eval}]` delegates `[{system/compute, eval, max_compute_operations: 1000000000}]`; an `eval` with `params.budget` and `bounds.budget` 500,000 needing 200,000 steps, on a peer whose default is 100,000 | both stopped at 100,000 | the companion's `Q-P-7` is the same row for QUERY's content store. Both admit the delegate under the landed text |

## §6 Not in this proposal

How an implementation passes the entries to its handlers. The text says which entry authorizes, not how it is found.
Each extension's defaults and narrowing terms: the companion proposal.

## §7 Questions for the reviewing implementations

1. **Where does your code pick the entry?** Name each site (`check_permission` returning a match, a handler re-running
   the loop, a context field) and whether any handler today decides from an entry other than the one `check_permission`
   matched.
2. **Is there a handler you hold that reads an entry's terms and is not in §4's list?**
3. **Is there a term whose default you cannot state**, so a request that names nothing has no defined ask?
4. **Does any grant your peer mints today rely on order to refuse something?** If a person meant the first entry to
   cap the second, that intent is not expressible under this rule, and it should be written as a narrower second entry.

## §8 The properties the rule holds

A rule about who may do what is right only if it holds what a grant is for. These five were checked by a model run
over entries carrying a resource, `allowances` drawn from {none, X, XY}, a narrowing cap drawn from {none, 1, 2} and an
optional extra `constraints` key, with delegation chains to length 3, every grant of up to three entries, and a proof
for every grant size and chain length. A bound with one cap value cannot reach M4's carve-out (P-8): no two entries
narrow differently there.

| | property | first entry that passes (landed) | this proposal |
|---|---|---|---|
| **M1** | adding an entry to a grant never removes an access it admitted | fails | holds |
| **M2** | every access a valid leaf of a chain admits, the chain's root admits | fails | holds |
| **M3** | a holder admits every access its valid delegate admits | fails | holds |
| **M4** | whether an access is admitted does not depend on entry order | fails | holds; which entry narrows a request none admits as asked does (P-8) |
| **M5** | an access is answered under one entry's terms, whole | holds | holds |

M2 holds because §5.6 covers each child entry by **one** parent entry, all of its terms together, and covering is
monotone in admission: the parent's scope contains the child's, its `allowances` are a superset with equal values, and
its `constraints` a subset with equal values, so the parent admits whatever the child does. **That last step is §1a.**
It is a promise about handlers, not about §5.6, and without it M2 and M3 fail: the run shows that where a handler
breaks it, a one-entry delegate exceeds its holder, under the landed rule and under this one. Union is across the
entries of the one capability presented, never across the links of a chain: a link that drops an allowance drops it for
every link below.

## §9 The review, answered

The reviewing implementation's answers to §7: (1) the entry is picked at dispatch and at local sub-dispatch, and
re-picked by COMPUTE and by the SUBSTITUTE consult gate; no handler decides from an entry other than the one matched.
(2) SUBSTITUTE §8 reads the matched entry's `constraints` and was not in DRAFT 2's list; the companion adds it.
(3) COMPUTE's limits had no ask a request could state; P-7 and the companion. DRAFT 3 also let an entry grant more
than the default, which §1a now forbids: a limit above the default is read as the default. (4) An open-access grant minted as `[a query entry carrying allowances.scope:
"content_store", a general entry]` made every query a content-store query; under the companion a query naming no
`scope` is a tree query there, a change in answer the release notes name.

## §10 Amendment 1 — 2026-12-14: an unreadable allowance is absent; an unreadable constraint is not

**From two implementations' builds of the companion's content-store allowance.** Given an entry whose
`allowances.content_store_types` is unreadable (an unknown field inside the id-scope, or not an id-scope), one
implementation read the allowance as absent: the content-store query is refused `content_store_requires_types`, and a
tree query under the same entry is admitted. The other made the whole entry unreadable, so the tree query was refused
too. Both fail closed, and they answer one grant two ways on the wire.

**Landed:** core §3.6, *Constraints and allowances*: a `constraints` key the target handler does not declare makes the
entry unreadable for that handler, and a handler that declares a structured key understands every field of it; an
allowance is *"absent means most restricted — the handler applies its safest defaults"*. Landed core says nothing about
an `allowances` value a handler cannot read, so both readings above are conformant today. That is the gap.

**From first principles.** §1a's rule is that a term's presence never admits more than its absence when the term is a
constraint, and its absence never admits more than its presence when it is an allowance. Core §3.6 already makes an
unreadable `constraints` value poison the entry, and that follows: the only safe reading of a constraint is one at
least as narrow as what the granter wrote, and reading it as absent is the widest. An allowance is the mirror. Its
absence is the narrowest reading, so reading an unreadable allowance as absent never admits more than the granter
wrote. Refusing the entry's other terms as well refuses accesses the granter wrote that do not depend on the unreadable
value, which second-guesses a grant's reach.

**The change** is the sentence §1a now ends with. The companion's QUERY reading follows it (`content_store_types`
unreadable → `content_store_requires_types`, the entry's other terms stand).

*Row.* **P-11:** `[{find, allowances: {scope: "content_store", content_store_types: {include: ["*"], frobnicate: 1}}}]`.
A `find` naming `scope: "content_store"` → `403 content_store_requires_types`. A `find` naming no `scope` → admitted,
tree-bound results. Control: the same entry with `constraints: {type_scope: {include: ["*"], frobnicate: 1}}` → both
`find`s refused (the entry is unreadable for QUERY).

## §11 Amendment 2 — 2026-12-15: §1a says exactly the premise, and an ask is read at most at the absent reading

**From the model run over the companion's handler readings.** The run holds M1–M5, the Requirement and both answer
properties for QUERY 1.13 and COMPUTE 3.42 as the companion leaves them, with each companion amendment load-bearing:
removing either fails a property on its own control. It also checked §1a against what the proof needs (`CoverMonotone`,
which the proof shows is exact) and found three places the wording falls short. Each is wording; none changes a reading
the companion states.

| | §1a said | now | why |
|---|---|---|---|
| 1 | *admits no access the same entry without that key would **refuse*** | *admits **only** accesses the same entry without that key **admits*** | An entry that does not admit an access refuses **or narrows** it (§1). Under *"would refuse"*, an entry whose keyless form narrows an ask satisfies the clause while its keyed form admits it, which is COMPUTE 3.41's defect |
| 2 | *a present value above **that default** as the default* | *a present value above **what the absent key reads as**, as that value*, stated as the reading chosen | QUERY has two values: the default ask (100) and what an absent `max_results` reads as (10,000). Read literally, the old sentence clamps at 100 and disagrees with the companion on every grant between the two. *"Therefore"* presented a choice as a derivation |
| 3 | nothing about a value §5.6's relaxation lets a child change | one sentence: an accepted attenuation admits only what the parent's value admits | §1a spoke only to a key's presence. QUERY §5.5.4's relaxation meets the premise, but nothing required the next handler's to |

**Landed:** core 0.8.4.15 §5.2 names *the first entry that passes* and says nothing about an ask above a term's ceiling; §3.6's schema comments say a `constraints` key narrows and an `allowances` key expands, and bind no handler to read them so. Neither decides the three wording questions, which are about this proposal's own text, and neither says how an ask above every entry's ceiling is read, which is the gap the ask clamp closes.

**The ask clamp, once, in §1 (the run's recommendation, taken).** §1a makes the value an absent key reads as the
largest any entry grants, so an ask above it is one no entry admits as asked, and §1's fallback then lets order pick
which entry narrows. Both landed handlers met this independently, and the companion's Amendment 2 fixes each in its own
pseudocode. The run shows the defect is generic: it follows from §1a plus a raw ask, for any handler with a ceiling.
**§1 now says it once:** *a request's ask for a narrowing term is read at most at what that term's absence reads as.*
Both implementations already build it, as the companion states it for both handlers, so nothing moves.

**Two corrections to this document.**
- Its **target** was `0.8.4.15`, which another fold took. It is `0.8.4.16`.
- **§10** (Amendment 1) cites the landed *Constraints and allowances* paragraph as §3.6's. It is §5.6's. §1a's
  placement is §3.6, after the *Grant-entry fields* table, the schema's prose, and §1a now says so.

**Rests on:** §1, §1a, §8 · the companion's §7 (Amendment 2). **No new operation; no wire form.**

---

## §12 Folded — 2026-12-15

**§1, §1a and §2 fold at `ENTITY-CORE-PROTOCOL` 0.8.4.16**, as amended by §10 and §11, with the companion's QUERY 1.13,
COMPUTE 3.42 and SUBSTITUTE 1.6 in the same release.

| item | site |
|---|---|
| §1 | §5.2: *"A grant grants what each of its entries grants"*; the paragraph *"A handler applies the terms of the grant entry that authorized the access"* now names the first entry that admits. The clause on which check defines *passes* moves into the definition of *passes*, unchanged |
| §1a | §3.6, after the *Grant-entry fields* table: *"A handler reads a grant entry's terms so that delegation cannot widen them"* |
| §2 | §4.4: the order of the floor's entries and the policy entry's is not significant |

**The fold condition, met:** two implementations built the rule and the companion, each with rows red under their
mutations, and the model run over the companion's readings holds M1–M5 (§11). The rule's text has one home. A search of
the core for *authorizing entry*, *first entry*, *first passing* and *the entry that authorized* finds only §5.2.

**What the release notes carry (§4):** a grant that set a limit above the handler's default now gets the default; an
earlier entry meant to cap a later one no longer caps an access the later entry admits.

## Cell disclosure

**Read from:** `entity-core-keystone` `378eeb1a` `2026-12-13` — `tools/scope-cell-table.py` (last changed `c8a45b12`).

**No cell:** the table's cells are the relations of `check_permission`, `check_path_permission` and `scope_subset` over
the four scope dimensions (`handlers`, `resources`, `operations`, `peers`); none names `constraints` or `allowances`.
`-P` changes no scope match. It changes how a handler reads the two term maps (§1a) and which of the entries those
checks passed authorizes the access (§1). `check_permission` is unchanged (§3).

