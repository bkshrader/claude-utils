# JavaScript Idioms

- **Naming**: `camelCase` for functions and variables, `PascalCase` for classes and constructors.
- **Bindings**: `const` by default, `let` when reassigned, never `var`.
- **Order**: Use `function` declarations for helpers placed below their caller; a `const` function throws if called before its line runs.
- **Equality and Absence**: Use `===`. Use `?.` and `??`; `||` also replaces `0`, `''` and `false`.
- **Return Absence**: Return `undefined` for "not found" and `[]` for no items, and document it (JSDoc) where no types do. Parameter defaults apply to `undefined`, not `null`.
- **Modules**: Use ES modules. Export plain functions and objects; a class is for state with behavior.
- **Privacy**: Use unexported module bindings or `#fields`, not a `_` prefix.
- **Arguments**: Take an options object, destructured, when there are several optional values.
- **Data**: Don't mutate inputs. Use spread (a shallow copy), `map` and `filter`, or a loop when a chain gets hard to read. `sort`, `reverse` and `splice` mutate; `toSorted`, `toReversed` and `toSpliced` (ES2023) don't.
- **Async**: Use `async`/`await`. Leave no promise floating. Run independent work with `Promise.all`, which rejects on the first failure without canceling the rest; use `allSettled` when all must finish before cleanup or each outcome matters.
- **Async Loops**: `forEach` ignores returned promises. Use `for...of` with `await` for sequential work and `await Promise.all(items.map(...))` for concurrent work.
- **Return Await**: Inside `try`, write `return await`. A bare `return` lets a rejection skip `catch`, and `finally` runs before the work settles.
- **Cleanup**: Release disposable resources with `using` or `await using` where the runtime supports it (Node 24+, not yet every browser), otherwise with `try`/`finally`.
- **Errors**: Throw `Error` objects, not strings, and pass `{ cause }` when wrapping. Don't swallow rejections.
