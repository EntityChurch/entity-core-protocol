# PROPOSAL — post-0.8.4 -B: the core text states each rule once, and its history lives beside it

**Status:** DRAFT 1 — 2026-12-06. **A cleanup: no obligation moves.** Nothing here is for a peer to build.
**Proposes:** three passes over the core corpus that change how it is written and not what it requires: version
stamps and history move out of the normative text into a provenance file beside each specification (§2); every
restatement that agrees with its home becomes a reference to that home (§3); and each pass is proven equivalent by a
check, not by review (§4).
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`
**Tier:** core.
**Model:** none needed. No rule, code, order or bound changes; §4 says how that is checked.
**Target:** `ENTITY-CORE-PROTOCOL` `0.8.4` (sha256 `79f84bb1b76d3e05dfbba9690b745bda845f9965eab1fa6cb2d9e35157548668`) ·
`ENTITY-NATIVE-TYPE-SYSTEM` 4.14 · `ENTITY-CBOR-ENCODING` 1.18 · the three channel bindings.
**Requirement:** an implementer reads each rule once, in one place, without the record of how it came to read that way.
**Depends:** the corpus-wide rule this applies to the core: `PROPOSAL-EVERY-NORMATIVE-RULE-HAS-ONE-HOME-AND-EVERY-OTHER-MENTION-IS-A-REFERENCE`
(in the architecture repository).

## §0 Why

`ENTITY-CORE-PROTOCOL` `0.8.4` is 109,014 words. An independent review of the full text classified every line of it:

| | share |
|---|---|
| wire-observable rules and the model they need | 58.6% |
| restatement of a rule whose home is elsewhere | 10.1% |
| rationale | 8.5% |
| rules on a peer's internals that no observer can see | 7.3% |
| conformance apparatus | 6.5% |
| history and provenance as primary content | 6.2% |

Threaded through the rest are **1,071 version tokens** (`(0.8.3.27)`, `(v7.75)`) and the passages that record what a
rule read before it was corrected. A restated rule is a second copy that can drift: of 171 restating passages compared
with their homes, 95 are faithful, 52 are narrower, and **24 disagree** — 11 contradict their home, 6 say more than
it, 7 cite the wrong home. Three of the 24 give two conforming peers different answers on the wire. The defects are in
the copies.

The text has to be cleaned before its substance is worked again: every rule implemented from it is implemented by
every peer, and every rule that moves afterwards is moved at every peer.

## §1 The claim, and its limit

**No edit made under this proposal changes what a conforming peer must do.** It is a claim about every edit, so it is
checked on every edit (§4), and anything that cannot be shown equivalent is not made here:

- **Where two copies of a rule disagree, this proposal does not pick one.** The 24 are ruled first, as findings, in
  their own proposal; deleting a disagreeing copy here would silently choose the winner.
- **A sentence that accepts an old format by naming its version** (*"pre-v7.65 chains remain verifiable"*, *"the
  pre-v7.64 SHA-256 form"*) carries a rule. It is not a stamp, and it is ruled separately.
- **History that carries a rule keeps the rule.** A passage written as history can hold a live requirement (one that
  records retired codes also says a peer MUST NOT emit them); the history leaves and the requirement stays.

## §2 Pass 1 — stamps and history move beside the specification

- **Version stamps** that stand alone in a parenthetical or a bracket are removed: `[MUST]` (0.8.3.26) → `[MUST]`,
  (§5.1, 0.8.3.34) → (§5.1).
- **History passages** — what a rule previously read, which revision narrowed it, why a reading was withdrawn — are
  removed sentence by sentence.
- **References** that resolve to nothing are repaired where the right home is unambiguous: sections that do not exist,
  citations into retired pre-`0.8` documents, a section cited for a derivation that lives in another. Where the right
  home is not unambiguous, the reference is a finding, not a repair.
- **Nothing removed is discarded.** Each stamp is recorded under its section with the sentence it sat on, and each
  history passage verbatim, in a provenance file per specification beside the repository's `specs/`
  (`docs/provenance/<SPEC>.provenance.md`). The file is the record for anyone digging into why the text reads as it does; it is
  not part of the specification.

Measured before any edit, on a scratch copy of `0.8.4`: the stamp pass removes 743 stamps from
`ENTITY-CORE-PROTOCOL`, 5 from `ENTITY-NATIVE-TYPE-SYSTEM` and 4 from `ENTITY-CBOR-ENCODING`, and the core's 689 MUST
tokens are 689 after it. 329 version tokens remain inside sentences and history passages, for the history pass.

**Pass 1 is wording only.** It is committed as `Spec-Change: hygiene`, and no version header moves.

## §3 Pass 2 — a restatement that agrees with its home becomes a reference

- The 147 restating passages that agree with their home (faithful, or narrower than it) are each replaced by a
  reference that names the home and says what it is for (*"how a frame ends before establishment: §4.2"*), and adds
  nothing normative.
- **Each is re-read against its home before it is replaced.** A passage that turns out to say more than its home is
  not replaced here; it joins the findings of §1.
- **Thirteen passages carry text no home has.** Each stays, or its text moves into its home in the same edit.
- A **ledger** records each replacement: the `0.8.4` lines it occupied, its home, a quote from the home that still
  states the rule, the verdict, and what replaced it. `0.8.4` is released and pinned by its sha256, so its line numbers
  are a permanent address and the ledger never needs re-keying. It lives beside the provenance file
  (`docs/provenance/<SPEC>.ledger.md`, internal), and a commit replacing restatements says so with
  `Spec-Change: one-home`, which is checked and exempts nothing.
- **A unit is replaced whole and in place**, keeping the line count, so its lines read exactly what replaced it.

**Pass 2 ends with one increment of `ENTITY-CORE-PROTOCOL`'s fourth version component**, the signal that the cleaned
text is the text to build against. The two other documents move on their own axes if they change.

## §4 How each pass is proven

| pass | check | what fails it |
|---|---|---|
| 1 | `spec hygiene`, on every commit: the text is compared word by word with its base | a removed or added rule token (MUST, SHALL, SHOULD, MAY, REQUIRED, RECOMMENDED, OPTIONAL), a status code, any word of pseudocode, wording added to a normative line, or removed text that is not in the provenance file |
| 2 | the ledger check: every normative line a commit removes appears in the ledger, with a home that still carries it | a removed rule with no ledger row, or a home that does not say it |
| both | the review is re-run on the result: the classification above, and a blind reader that writes an implementation checklist from the text alone | history or restatement left in the text; an open question that the cleanup added |

An exception to pass 1's check is written as a commit trailer naming the base line (`Hygiene-Ack: L2264 — the history
quotes the rule it replaced`) and is printed in every report.

**No peer builds anything to validate this proposal**, because nothing it changes is observable at a peer. Test sets
that quote the text re-run their quotation checks against the new text, and every quotation that moved resolves to
its home.

## §5 What this does not do

- Rule any of the 24 disagreeing restatements, or any place the text does not decide. Those are findings, in their own
  proposal, and they come after pass 2.
- Move a rule on a peer's internals to an observable outcome, simplify a mechanism, or split the conformance section.
  Each of those changes what is tested, and is its own proposal.
- Clean the extension corpus. The same rule applies there, document by document, after this.

## §6 Open

1. Where the conformance section's test-suite mechanics go when §9 is reduced to references and drive notes: a
   suite document beside the specification, or the conformance guide. (The rules §9 states nowhere else move into the
   body either way.)
2. Whether a reader tool that inlines a section's references is shipped with the cleaned text, so that replacing a
   restatement costs a reader nothing.
