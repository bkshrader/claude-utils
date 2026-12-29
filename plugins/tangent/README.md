# tangent

Explore a tangent or spike in a branched session, then bring a summary of it back to the
session it came from.

## Workflow

| Step | Session | Command |
| --- | --- | --- |
| 1 | parent | `/tangent:start [topic]`: adds the topic to the parent's index as `incomplete` |
| 2 | parent | `/branch tangent-<topic>`: switches into a copy of the conversation |
| 3 | branch | Work on the tangent |
| 4 | branch | `/tangent:conclude`: writes a summary, marks the topic `ready`, prints the parent's session ID |
| 5 | branch | `/resume <parent-session-id>` |
| 6 | parent | `/tangent:return [topic]`: reads `ready` summaries and marks them `read` |

Tangents can nest: running `/tangent:start` inside a branch makes that branch the parent of
the next tangent.

## State

```
${CLAUDE_PLUGIN_DATA}/tangents/<parent-session-id>/
├── index.md       # | Topic | Status | Summary |, status: incomplete → ready → read
└── <topic>.md     # summary, with the branch session ID and transcript path in frontmatter
```

## File changes

A branch shares the parent's working directory. When it concludes, `/tangent:conclude` lists
any file changes made since the start and asks once what to do with them: keep, move to a
`tangent/<topic>` git branch, stash, or discard. Outside git, the choices are keep, archive
copies, or revert Claude's own edits. Nothing changes until you choose.
