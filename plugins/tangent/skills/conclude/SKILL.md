---
name: conclude
description: This skill should be used when the user runs /tangent:conclude or asks to "conclude the tangent", "wrap up this tangent", "finish the spike", or "report back to the parent session" from a session created with /branch after /tangent:start. Writes a summary of the tangent for the parent session, marks it ready in the parent's tangent index, and tells the user how to return.
allowed-tools: Bash(bash ${CLAUDE_PLUGIN_ROOT}/scripts/changes.sh:*), Bash(ls:*), Read, Write, Edit, AskUserQuestion
version: 0.1.0
---

# Conclude a tangent

Summarize the work done in this branched session and hand it back to the parent session
through its tangent index. This session's ID is `${CLAUDE_SESSION_ID}`.

## 1. Find the tangent

Search this conversation for `Tangent started` blocks written by `/tangent:start`. Branches
can contain branches, so there may be several. Use the **most recent** block whose
`Parent session` is **not** `${CLAUDE_SESSION_ID}`. A block naming this session as parent
belongs to a tangent started *from* here, not to this one. Skip any block that still contains
placeholders such as `<topic>`: that is the template from the `/tangent:start` instructions,
not a filled-in marker.

Read the index at the block's `Index` path and find the row for its `Topic`.

- **No matching block:** stop. Say this session does not appear to be a tangent, and that
  `/tangent:start` must run in the parent before `/branch`.
- **Row status `incomplete`:** continue.
- **Row status `ready` or `read`:** another branch already concluded this topic. Ask whether
  to overwrite that summary or record this one as a new topic (`<topic>-2`, and so on).

## 2. Check file changes and agree on isolation

The branch shared the parent's working directory, so file changes made here are still there
when the user returns. Run, with values from the block's `Working directory`, `Baseline`, and
`Baseline file` lines, quoting each argument:

```
bash ${CLAUDE_PLUGIN_ROOT}/scripts/changes.sh "<working directory>" "<time>" "<head>" "<baseline file>"
```

In git, only the files under `changed during the tangent` and the commits since the start
belong to the tangent. Files already modified before the start are listed there only if the
tangent changed them again, and are marked as such. If nothing belongs to the tangent, skip to
step 3 and record the policy as `none needed`.

Otherwise warn **once**: list what changed, then ask with AskUserQuestion which isolation
policy to apply to this tangent. Offer the options that fit; do not recommend one, because a
tangent may be research to throw away or real work to keep.

**In a git repository:**

- **Keep:** leave everything as it is; the parent sees the changes.
- **Move to a branch:** commit the tangent's work on a new branch `tangent/<topic>`, then put
  the original branch back at the baseline `head`. Only offer this when the baseline had both
  a `head` and a `branch`.
- **Stash:** `git stash push -u -m "tangent: <topic>"`. Affects uncommitted changes only;
  commits made during the tangent stay.
- **Discard:** revert to the baseline. Name the exact files and commits that will be lost in
  the option's description.

**Not in a git repository:**

- **Keep:** leave everything as it is.
- **Archive copies:** copy the changed files into `<index directory>/<topic>-files/` and leave
  the originals in place.
- **Revert Claude's edits:** undo the edits this session made with Edit or Write, as
  recorded in this conversation. Say that edits made by shell commands or by the user are not
  covered.

Apply the chosen policy. A file already modified before the start mixes the tangent's edits
with earlier ones: never stash, discard, or move such a file without asking specifically about
it, and never touch the untouched pre-existing changes at all. If a step fails, stop and report it instead of improvising.

## 3. Write the summary

Find this session's transcript:
`ls "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"/projects/*/${CLAUDE_SESSION_ID}.jsonl`.

Write `<index directory>/<topic>.md`. The reader is the parent session, which already knows
everything up to the branch point, so cover only what happened **after** the start marker
and do not restate earlier context. Like a compaction summary, it must let the parent carry
on without reading the transcript. Use this layout:

```markdown
---
topic: <topic>
parent_session: <parent session ID>
branch_session: ${CLAUDE_SESSION_ID}
transcript: <transcript path>
started: <baseline time>
concluded: <current UTC time, ISO 8601>
isolation: <keep | move to branch tangent/<topic> | stash | discard | archive | revert | none needed>
---

# Tangent: <topic>

## Goal
## Outcome
## Decisions
## Changes
## Open questions
## Recommended next steps
```

- **Goal:** what the tangent set out to answer or build.
- **Outcome:** findings and results, with the evidence behind them. Separate what was
  verified from what was assumed.
- **Decisions:** what was chosen and why, including approaches rejected.
- **Changes:** files, commits, and branches touched, and where they ended up under the
  isolation policy. Write `None` if nothing changed.
- **Open questions** and **Recommended next steps:** what the parent should know before
  acting.

Omit a section only if it would be empty, except **Changes**, which is always present.

## 4. Update the index

In the parent's index, change the topic's row to
`| <topic> | ready | [<topic>.md](<topic>.md) |`. Leave every other row untouched.

## 5. Tell the user how to return

End with:

```
Tangent "<topic>" concluded. Summary: <summary path>

To return:
/resume <parent session ID>
/tangent:return
```
