# PROPOSAL — at-most-once, at the author's request: the requirement question (ANSWERED)

**What this is.** `once` (core §4.2b) folded at `0.8.3.27`. This file held the one question nobody answered on the
record: **what requirement does `once` meet, and does the core need it?**

**Status:** **ANSWERED 2026-11-28: no requirement was named, and `once` leaves the core**
(`PROPOSAL-ONCE-LEAVES-THE-CORE-AND-AT-MOST-ONCE-IS-AN-EXTENSION-IF-A-USE-IS-NAMED`, folded at 0.8.3.40). The rule
lives on in `EXTENSION-ONCE`, required by nothing. Kept as the record of the question. Held 2026-10-14; banked 2026-10-22.

**How `once` reached the core while held.** It was §6 of
`PROPOSAL-POST-0.8.3.26-A-REQUEST-CARRIED-BY-ANOTHER-IS-VERIFIED-ON-ITS-OWN-AND-THE-CORE-KEEPS-NO-REQUEST-STATE`. The
hold was recorded on that proposal as a whole. When its other parts, `plain` and signed responses, were approved
(2026-10-15), the proposal came off hold and `once` came off with it, though nothing lifted the hold on `once` itself.
**A held part lives in its own file, so it cannot ride along with anything.**

**Proposes:** no text change. It held a question; the change is the active proposal named above.
**Kind**: proposal · **Authority**: non-binding · **Governed-by**: `SPECIFICATION-FORMAT.md`

## Where it stands

**No use case has been demonstrated.** The carried proposal's arguments for `once` are scenarios, not requirements:
nothing in the system today needs it, and none was traced to an operation that does.

- **"After a lost connection the author cannot tell whether its request ran."** It can: it reads the result in the
  remote peer's tree. The outcome of an operation is state, and state is readable.
- **"A carried request can be presented again within its deadline."** The author bounds that by the deadline it signs,
  and an operation whose repetition matters is written to be idempotent (core §1.4, §4.2a).

**Owed before it is lifted:** a concrete operation, in this system, that needs at-most-once and that idempotency, the
signed deadline and reading the tree do not already cover. Without one, it is not a requirement. None was named.

## Amendment log

- **2026-10-17.** Written to hold the requirement question; `once` stays as folded. No use case has been shown; the
  recorded arguments are scenarios, and the author learns an outcome by reading the remote peer's tree.
- **2026-11-28.** Answered: no requirement was named, and `once` leaves the core.
