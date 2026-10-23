---
status: accepted
date: 2023-06-16
---
# Use "Confirmation" as Heading

## Context and Problem Statement

In MADR, we want to include some sort of check that the decision was implemented.
How to name the heading for the explanation?

## Decision Drivers

* Consistent with terms used in IT
* Common word

## Considered Options

* "Confirmation"
* "Validation"
* "Verification"

## Decision Outcome

Chosen option: "Confirmation", because "validation" is out of scope of the template.

There is a process leading to a "valid" ADR.
The other term "verification" is often bound to a formal tool or formal procedure.
We wanted to enable also less formal checks.

### Confirmation

A conforming template has a section headed "Confirmation" that explains how to check that the decision was implemented.
The shipped templates and at least one shipped example use that heading, and none uses "Validation" or "Verification" for it.
