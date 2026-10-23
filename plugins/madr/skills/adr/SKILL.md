---
name: adr
description: This skill should be used when the user asks to "write an ADR", "record this decision", "add a decision record", "document this architectural decision", "update ADR 0007", "supersede that ADR", "convert this doc to an ADR", or otherwise wants to create, edit, or convert a Markdown Architectural Decision Record (MADR). Gathers the decision context, finds or creates the project's decisions directory, and writes a numbered MADR file that follows the project's own conventions.
---

# adr

Create, edit, or convert a Markdown Architectural Decision Record (MADR 4.0.0). Work through
the steps in order. If an ADR for this decision already exists, steps 4–6 apply only when
creating a superseding ADR.

## 1. Gather decision context

Infer everything possible from the user's request, the conversation, the working tree, and any
source document being converted. Ask the user — in one batch — only for what remains missing.
If the user is unsure about something (typically the option to choose), lay out the options
with trade-offs and a recommendation.

Must have: **title**, **status**, **date**, **context and problem statement**, **considered
options**, and the **decision outcome** if one has been made.

If the user leans toward an option, or the context supports one, record it as the chosen option
with status `proposed`, even if it is not yet approved. Write "Not yet decided." under Decision
Outcome only when the user explicitly wants to circulate a genuinely undecided question for
others to weigh in on. This has a high bar: ask before using it unless the user said so.

**Status.** Use a status already used by ADRs in this project or listed in its decisions README,
or a canonical MADR status: `proposed`, `rejected`, `accepted`, `deprecated`,
`superseded by ADR-NNNN`. Use any other status only if the user names it or asks to invent one,
and document it in the decisions README. If the user asks for a status semantically close to an
established one (e.g. "approved" when `accepted` exists), ask whether they meant the
established status or want to define a distinct one.

**Date.** The record's author date, `YYYY-MM-DD`. Use the first that applies:

1. A date the user specified.
2. Today's date — only for a brand-new ADR that is not a modification or conversion of
   existing documentation.
3. The date stated in the source document.
4. The version-control author date of the source document (the commit that added it, e.g.
   `git log --follow --diff-filter=A --format=%aI -- <file>`).
5. The source file's creation date.
6. Today's date.

When editing an existing ADR, keep its date unless the user says otherwise.

**Optional fields.** `decision-makers`, `consulted`, and `informed` are omitted unless the user
says they are required or the project's README or existing ADRs require them. Do not prompt for
them otherwise.

## 2. Locate or create the decisions directory

Decisions are not always in the standard place. Look for, in this order of confidence:

- an existing directory holding files named `NNNN-*.md` or `adr-template*.md`
- common names: `docs/decisions`, `docs/adr`, `docs/adrs`, `doc/adr`, `adr`, `decisions`,
  `architecture/decisions`, `docs/architecture/decisions`
- a path mentioned in `CLAUDE.md`, the root README, or the contributing guide

Subdirectories of one decisions directory are categories with their own numbering; treat the
category the decision belongs to as the directory.

- Several candidates and no clear winner → ask which one before proceeding.
- None found → ask before creating anything; suggest `docs/decisions`. When approved, copy
  into it, from `${CLAUDE_PLUGIN_ROOT}/skills/adr/assets/`: `README.md`,
  `0000-use-markdown-architectural-decision-records.md`, and the `templates/` directory.

## 3. Read the decisions README

Read the README in the decisions directory. It may define the required template, statuses,
filename pattern, required frontmatter fields, language, or categories. Those rules override
anything in this skill. If there is no README, follow the conventions of the existing ADRs,
falling back to MADR defaults.

Project conventions that differ from MADR's belong in a `Project Conventions` section of this
README; when the user states such a convention, or you establish one, record it there. Read that
section and the `Statuses` table first.

## 4. Determine the next sequence number

Take the highest `NNNN` prefix among the ADRs in the directory (or category) and add one,
keeping the width already in use (MADR default: four digits, zero-padded). Do not fill gaps.

## 5. Generate the filename

`NNNN-kebab-case-title-no-filler.md`: lowercase, words joined by dashes, derived from the
title, dropping filler words (articles, "decision to", "about") but keeping the verb and the
subject, e.g. `0012-use-postgres-for-primary-storage.md`. If existing filenames use another
pattern, match it.

## 6. Choose the template

First that applies:

1. The template the user named.
2. The template the decisions README requires.
3. The template that matches the project's clear convention — judge by the sections and
   frontmatter that existing ADRs consistently use.
4. `adr-template.md` (full).

Templates: `adr-template.md` (all sections, with guidance), `adr-template-minimal.md`
(mandatory sections only, with guidance), `adr-template-bare.md` and
`adr-template-bare-minimal.md` (same, without guidance text).

## 7. Write the file

**Style guide**

This guide applies to every file you write or edit — new ADRs, edits, conversions, and the
decisions README. The mode references below add to it; they do not replace it.

- YAML frontmatter holds metadata (`status`, `date`, …); the H1 is a short title that
  represents the problem solved and the solution found, with no number in the headings.
- Do not bold or italicize line headings such as `Chosen option:` or `Good, because`.
- Section order: Context and Problem Statement, Decision Drivers (optional), Considered
  Options, Decision Outcome (with optional Consequences and Confirmation), Pros and Cons of
  the Options (optional), More Information (optional). The outcome comes before the detailed
  pros and cons.
- Options are named identically in Considered Options, Pros and Cons, and Decision Outcome —
  no letter or number identifiers.
- Decision Outcome reads `Chosen option: "<option>", because <justification>.`
- Consequences and pros/cons are `*` bullets starting `Good, because`, `Neutral, because`, or
  `Bad, because`.
- Links to other ADRs go only in More Information as plain markdown links. Do not invent your
  own heading or scatter links elsewhere. Prose should reference other records only by name,
  with the link in More Information serving as a footnote for the name mentioned in prose.
- Use `*` as the list marker. Formatters (e.g. prettier) may rewrite it to `-`. Whenever you
  find mangled list markers in an ADR, template, or README, tell the user, naming a formatter
  as the most likely cause.
- Assets used in an ADR (images, diagrams) sit beside it, are named
  `NNNN-hyphenated-slug.ext` with the ADR's sequence number, and are linked relatively (e.g.
  MADR's `0008-example-badge.png` for ADR-0008).
- Never characterize another record's status in prose. A record's own frontmatter is the only
  source of truth for its status; "ADR-0003 is not yet decided" rots when ADR-0003 is accepted.
- Never hedge about this record's status in prose. A `proposed` record reads exactly like an
  `accepted` one: changing `status` must not require changing the prose.
- Do not narrate past project state or drafting history. No references to the source document
  (when converting), to undocumented conversations, or to "an earlier draft of this decision".
  Such background belongs in Context and Problem Statement only if essential to understand the
  problem; more often it is a considered option, or it is omitted.
- Never assert current project state as fact. ADRs outlive project state. Confirmation
  describes what a conforming implementation looks like, never today's pass/fail status.
  Implementing an accepted decision must never require editing its record.
- One decision per record. If one decision has several inseparable axes, list each axis's
  options as bullets under Considered Options and state the chosen combination in Decision
  Outcome as "A and B" — no Cartesian product of combined options. Split separable decisions
  into separate records and link them in More Information (but when editing an existing ADR,
  do not split it).
- Keep prose simple and terse: short sentences, minimal jargon. Terse is not incomplete — keep
  the load-bearing facts, trim the padding.

**Prose or list, by section:**

| Section                       | Form                                                                                                                                   |
| ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- |
| Context and Problem Statement | Prose, always                                                                                                                          |
| Decision Drivers              | Bullets (when present), never prose                                                                                                    |
| Considered Options            | Bullets, never prose                                                                                                                   |
| Decision Outcome              | Almost always the single sentence `Chosen option: …`; may add prose after it only if needed, as a commit message body does             |
| Consequences                  | Bullets (when present), never prose                                                                                                    |
| Confirmation                  | Prose or a list, at the author's discretion (when present)                                                                                                         |
| Pros and Cons of the Options  | (when present) The text under an option heading (example, description, pointer) may be prose; the Good/Neutral/Bad list is never prose |
| More Information              | Prose, always (when present)                                                                                                           |

**Precedence.** The decisions README overrides any rule in this skill. Existing ADRs override
this skill only when the project has no decisions README.

If a new, non-canonical status was used, add it as a row in the `Statuses` table of the
decisions README with a one-line meaning. If the decisions folder has no README, ask the user
what to do: suggest adding one, or ask where else to record the status, if anywhere.

**Read the reference for the mode and follow it:**

- New ADR, or superseding an ADR: `${CLAUDE_PLUGIN_ROOT}/skills/adr/references/new-adr.md`
- Edit an existing ADR (including deciding whether to supersede it):
  `${CLAUDE_PLUGIN_ROOT}/skills/adr/references/edit.md`
- Convert a document: `${CLAUDE_PLUGIN_ROOT}/skills/adr/references/convert.md`

Converting also writes a new ADR, so read `new-adr.md` as well. Superseding is the same: read
`edit.md` to decide, then `new-adr.md` to write the new record.

Examples of well-formed records: `${CLAUDE_PLUGIN_ROOT}/skills/adr/references/examples/`
(read one when unsure how a section should look).

## 8. Report

Give the user one sentence summarizing what was written, then list every file path created or
changed (the ADR first; also the README, or any assets copied in step 2).
