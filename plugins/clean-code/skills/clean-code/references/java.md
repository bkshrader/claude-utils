# Java Idioms

- **Naming**: `camelCase` for methods and variables, `PascalCase` for types, `UPPER_SNAKE_CASE` for constants.
- **Data**: Use records (16+) for immutable data, enums for fixed sets and sealed types (17+) for closed hierarchies, with pattern-matching `switch` (21+).
- **Exhaustiveness**: Switch over an enum or sealed type with a `switch` expression and no `default`, so a new variant fails to compile. An old-style enum `switch` statement isn't checked.
- **Immutability**: Make fields `final` where possible. Don't generate getters and setters by reflex.
- **Record Copies**: Records are only shallowly immutable. Copy mutable collections with `List.copyOf` and its siblings (they reject `null` elements) in the compact constructor. Array components also break `equals`.
- **Absence**: Return an empty collection, `Optional` or, in `@NullMarked` (JSpecify) code, a `@Nullable` type; never an unmarked `null`. Don't use `Optional` for fields or parameters.
- **Errors**: Throw specific exceptions and keep the cause. Use checked exceptions only when the caller can realistically recover, but don't switch to unchecked just to avoid a `throws` clause. Never leave a `catch` empty.
- **Interrupts**: Propagate `InterruptedException`, or call `Thread.currentThread().interrupt()` and stop. Logging and carrying on loses the cancellation.
- **Resources**: Use try-with-resources, including for `Files.lines`, `list` and `walk`, whose streams hold handles open.
- **Money**: Build `BigDecimal` from a `String` or `valueOf`, never `new BigDecimal(double)`. Compare with `compareTo`, since `equals` distinguishes `2.0` from `2.00`.
- **Collections**: Declare by interface (`List`, `Map`). Use streams for clear transformations, without side effects, and loops otherwise.
- **Abstraction**: Prefer composition to inheritance. Don't create an interface for a single implementation without a reason.
