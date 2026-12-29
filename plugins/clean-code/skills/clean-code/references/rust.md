# Rust Idioms

- **Naming**: `snake_case` for functions, variables and modules, `PascalCase` for types and traits, `UPPER_SNAKE_CASE` for constants. Getters have no `get_` prefix.
- **Tooling**: Code should pass `rustfmt` and `clippy`. Suppress a lint with `#[expect(..., reason = "...")]` (1.81+) rather than `allow`, so you hear when the suppression is obsolete.
- **Errors**: Return `Result` and propagate with `?`. Don't `unwrap` recoverable failures; use `expect` for invariants, stating why they hold. Libraries expose typed errors.
- **Error Chains**: A wrapping error exposes its cause through `source()` or includes it in `Display`, not both. Messages are lowercase, without trailing punctuation.
- **Cleanup**: `Drop` can't report failure. Call `flush()`, or the explicit commit or close, and handle its error before a writer such as `BufWriter` drops.
- **Absence and State**: Use `Option` and enums so invalid states can't be expressed. Match exhaustively, without `_` arms on your own enums, so a new variant fails to compile.
- **Ownership**: Borrow where possible (`&str`, `&[T]`). Don't `clone` just to satisfy the borrow checker without considering the design.
- **Types**: Use newtypes to separate values of the same primitive. Derive standard traits.
- **Numbers**: `as` silently truncates or wraps, so convert with `From` or `TryFrom`. Where overflow is possible, say what you mean with `checked_*`, `saturating_*` or `wrapping_*`.
- **Flag Arguments**: Replace a `bool` or ambiguous `Option` parameter with separate functions or a named enum. Group optional settings in a struct or builder.
- **Control Flow**: Use iterator chains when clear, and `if let`, `let ... else` or let chains (`if let Some(a) = x && a.is_ready()`; edition 2024, 1.88+) to reduce nesting.
- **Unsafe**: Keep it small, with a `// SAFETY:` comment explaining why it is sound. Document an `unsafe fn`'s contract under `# Safety`, and still wrap each unsafe operation in its body in `unsafe {}`.
- **Tests**: Unit tests usually sit in a `#[cfg(test)]` module beside the code.
