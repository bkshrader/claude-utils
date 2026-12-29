# clean-code

Clean Code heuristics (adapted from Robert C. Martin's *Clean Code*) for writing, reviewing,
and refactoring code.

## Skills

- **clean-code** — rules for naming, functions, comments, error handling, design, and unit
  tests. Repository conventions typically take precedence, and Claude announces when it
  follows an undocumented one over a rule. Idiom references for C++, Go, Java, JavaScript,
  PHP, Python, Rust, TypeScript, and concurrency are read only when they apply.

## Install

```
/plugin marketplace add https://github.com/bkshrader/claude-utils
/plugin install clean-code@claude-utils
```

If you already have a user-scope copy at `~/.claude/skills/clean-code`, remove it after
installing so the skill isn't listed twice.

## License

MIT; see [skills/clean-code/LICENSE](skills/clean-code/LICENSE).

The rules are adapted from Robert C. Martin's *Clean Code*. This plugin is not affiliated
with or endorsed by the author or publisher.
