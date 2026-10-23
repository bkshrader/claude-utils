# madr

Write and edit [Markdown Architectural Decision Records](https://adr.github.io/madr/) (MADR
4.0.0) from Claude Code.

## Skills

- **adr** (`/madr:adr`) — create a new decision record, edit an existing one, or convert
  existing documentation into one. Infers what it can from the conversation and repo, asks for
  the rest, finds the project's decisions directory (or offers to create one seeded with the
  MADR README, decision 0000, and templates), picks the right template, numbers and names the
  file, and follows the conventions in the project's decisions README.

## Install

```
/plugin marketplace add https://github.com/bkshrader/claude-utils
/plugin install madr@claude-utils
```

## Bundled assets

`skills/adr/assets/` holds a copy of MADR's `template/` directory (upstream: <https://github.com/adr/madr>),
with the decisions README extended by `Statuses` and `Project Conventions` sections.

## Attribution

The bundled templates, decision 0000, the decisions README, and the example records in
`skills/adr/references/examples/` are adapted from
[MADR](https://github.com/adr/madr) by Oliver Kopp and Olaf Zimmermann, copyright (c)
2017-2022, used under the MIT license.
