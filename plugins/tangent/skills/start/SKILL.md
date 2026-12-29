---
name: start
description: This skill should be used when the user runs /tangent:start or asks to "start a tangent", "mark a tangent", or "set up a spike to branch into" before running /branch. Records the tangent's topic in this session's tangent index so a branched session can later report back with /tangent:conclude.
argument-hint: "[topic]"
allowed-tools: Bash(bash ${CLAUDE_PLUGIN_ROOT}/scripts/start.sh:*), Read, Write, Edit
version: 0.1.0
---

# Start a tangent

Register a tangent in this session's index. Next, the user runs `/branch` to work on the
tangent in a separate session. When the work ends, `/tangent:conclude` (in the branch) writes
a summary, and `/tangent:return` (back here) reads it.

This session is the **parent**. Its ID is `${CLAUDE_SESSION_ID}`.

## Baseline

The state directory is ready and a baseline of the working directory was recorded:

!`bash ${CLAUDE_PLUGIN_ROOT}/scripts/start.sh "${CLAUDE_PLUGIN_DATA}/tangents/${CLAUDE_SESSION_ID}"`

## Steps

1. **Choose the topic.** Use the topic argument if one was given; otherwise derive one from
   what the conversation was about to turn to. The argument, empty if none was given, is:
   $ARGUMENTS

    Normalize it to a short kebab-case slug (for example
   `retry-backoff-spike`). If the current index already has that topic, append `-2`, `-3`, and
   so on until it is unique.

2. **Update the index.** The index is the `index:` path above. If it does not exist, create it
   with exactly this layout:

   ```markdown
   # Tangents from session ${CLAUDE_SESSION_ID}

   | Topic | Status | Summary |
   | --- | --- | --- |
   ```

   Append one row: `| <topic> | incomplete | |`. Leave every other row untouched.

3. **Print the start marker.** End the response with this block, filled in, and nothing after
   it. The branched session inherits this conversation, and `/tangent:conclude` finds its
   parent, topic, and baseline by reading this block, so keep the format exact:

   ```
   Tangent started
   - Topic: <topic>
   - Parent session: ${CLAUDE_SESSION_ID}
   - Index: <index path>
   - Baseline: time=<time> vcs=<git|none> head=<head or none> branch=<branch or none>
   - Working directory: <cwd>
   - Baseline file: <baseline path or none>

   Next: /branch tangent-<topic>
   When finished, run /tangent:conclude in the branch.
   ```

Do not start working on the tangent itself here. The work belongs in the branch.
