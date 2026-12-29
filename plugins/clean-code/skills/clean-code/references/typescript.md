# TypeScript Idioms

Read [javascript.md](javascript.md) too; this file only adds to it.

- **Strictness**: Write for `strict` mode.
- **Escape Hatches**: Prefer `unknown` with narrowing to `any`. Avoid `as any` wherever possible: it switches off the checks the compiler is there to enforce. Each `as` or `!` assertion needs a reason.
- **Predicates**: Let TypeScript infer a type predicate where it can (5.5+). A hand-written `x is T` is as unchecked as `as`.
- **Indexed Access**: Even under `strict`, `arr[i]` and `record[key]` are typed as present. Check them, or enable `noUncheckedIndexedAccess`.
- **Modeling**: Use discriminated unions for states, so invalid combinations can't be expressed. Check exhaustiveness with `never`.
- **Literals and Enums**: A member of a literal union (`'asc' | 'desc'`) needs no named constant. Prefer unions or `as const` objects to `enum`, which `erasableSyntaxOnly` (5.8+) rejects.
- **Derived Types**: Derive types (`typeof`, `keyof`, `Pick`, a schema's inferred type) instead of restating them.
- **Structural Typing**: A type alias doesn't make a new type: `UserId` and `OrderId` strings interchange. Brand them where a mix-up is a real risk.
- **Interfaces**: A consumer can declare just the members it needs, or `Pick` them, with no `implements` or provider-side interface.
- **Privacy**: `private` is erased and bypassed by `obj['x']`; use `#field` when privacy must hold at run time.
- **Inference**: Annotate exported signatures and let locals be inferred. Prefer `satisfies` to `as` for checking a value against a type: it keeps the narrower inferred type. It doesn't narrow an existing value; use `typeof`, `in`, `instanceof` or a discriminant for that.
- **Boundaries**: Types vanish at runtime, so validate external input before trusting its type.
- **Immutability**: Use `readonly` and `as const` where mutation isn't intended. `readonly` is shallow and compile-time only, and a mutable alias can still change the data.
- **Naming**: `PascalCase` for types, with no `I` prefix on interfaces.
