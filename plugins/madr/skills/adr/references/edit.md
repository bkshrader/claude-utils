# Edit an existing ADR

Read the whole ADR first and change only what was asked. Whether to edit in place
or supersede is decided by the first of these that applies:

1. The user specifically and unambiguously asks to edit or to supersede → do that, regardless
   of any other rule.
2. The decisions README defines rules for when to supersede (e.g. `draft` ADRs are edited,
   `accepted` ADRs must be superseded) → follow them.
3. Otherwise, for an ADR whose status is `accepted` (or otherwise settled):
   - Typos, clarifications, links, added consequences or confirmation, and status changes →
     edit in place.
   - A reversed or materially different outcome → write a new ADR (steps 4–7 of `SKILL.md`),
     set the old one's status to `superseded by ADR-NNNN`, and link the old ADR from the new
     one's More Information section.
   - If it is unclear which applies, ask.
