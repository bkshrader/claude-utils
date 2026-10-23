---
status: accepted
date: 2022-05-24
---
# Include 'Consulted' and 'Informed' of RACI

## Context and Problem Statement

MADR has a field for decision-makers, which intersects with [RACI](https://en.wikipedia.org/wiki/Responsibility_assignment_matrix).
Should MADR also include the "Consulted" and "Informed" fields of RACI?

## Decision Drivers

* MADR should contain fields important to the ADR decision process
* MADR template should be easy to understand
* MADR should be lightweight

## Considered Options

* Include 'Consulted' and 'Informed' of RACI
* Include all fields of RACI
* Do not include anything of RACI

## Decision Outcome

Chosen option: "Include 'Consulted' and 'Informed' of RACI", because comes out best (see below).

## Pros and Cons of the Options

### Include 'Consulted' and 'Informed' of RACI

* Good, because these two roles of RACI are well understood.
* Good, because the fields are optional, which keeps MADR lightweight.
* Bad, because it adds two additional fields.

### Include all fields of RACI

This would add "Responsible", "Accountable", "Consulted", and "Informed".

* Good, because the complete RACI is included.
* Bad, because it is easy to confuse who is "accountable" and who is "responsible".
* Bad, because if decisions are mostly taken by consensus in small committees, there might not be an "accountable" person.

### Do not include anything of RACI

* Good, because the template stays minimal.
* Bad, because MADR cannot record who was consulted or informed.

## More Information

MADR issue [#62](https://github.com/adr/madr/issues/62).
