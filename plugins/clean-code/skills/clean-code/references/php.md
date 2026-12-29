# PHP Idioms

- **Style**: Follow PSR-12 or its successor PER, with PSR-4 autoloading: `PascalCase` classes, `camelCase` methods.
- **Types**: Declare `strict_types=1` in every file and type parameters, returns and properties. Strictness follows the calling file, so a non-strict caller still gets scalar coercion.
- **Data**: Use typed objects over associative arrays, with constructor promotion (8.0+), `readonly` properties (8.1+) and enums (8.1+).
- **Properties**: Skip reflexive getter and setter pairs: use `public private(set)` or property hooks (8.4+). Hooks can't be combined with `readonly`.
- **Arrays**: Arrays are values, copied on assignment and passing, while objects are handles. Return a changed array rather than taking `&$array`.
- **Comparison**: Use `===`. Prefer `match` (8.0+) to `switch` for producing values.
- **Exhaustiveness**: `match` is checked only at run time (`UnhandledMatchError`) unless a static analyzer checks it. Over an enum, omit `default` so a new case fails instead of being absorbed.
- **Absence**: Declare nullable types, and use `??` and `?->`.
- **Native Failures**: Many built-ins return `false` or `null` instead of throwing. Test `=== false` where `0` or `''` is a valid result (not `!` or `?:`), and pass `JSON_THROW_ON_ERROR` to JSON functions.
- **Errors**: Throw specific exceptions and pass the previous one when wrapping. Don't suppress errors with `@`.
- **Named Arguments**: Callers may pass `name:` (8.0+), so parameter names are public API and renaming one can break them.
- **Dates**: Use `DateTimeImmutable`; `DateTime::modify()` changes the object every holder shares.
- **Dependencies**: Inject through the constructor instead of using globals or static state.
- **Security**: Use prepared statements and escape output for its context. Placeholders bind values only, so allowlist identifiers and generate one placeholder per `IN` item.
