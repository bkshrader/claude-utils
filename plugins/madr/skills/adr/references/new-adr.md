# New ADR

Copy the chosen template to the new path with `cp` — from the project's local
templates directory (the decisions directory or its `templates/` subdirectory) if one exists,
otherwise from `${CLAUDE_PLUGIN_ROOT}/skills/adr/assets/templates/` — then fill it in. Remove
every placeholder, guidance comment, and `<!-- optional -->` marker; remove optional sections
and frontmatter keys with no content rather than leaving them empty.
