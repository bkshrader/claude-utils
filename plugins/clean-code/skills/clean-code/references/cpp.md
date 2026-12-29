# C++ Idioms

- **Naming**: Conventions vary widely, so match the codebase.
- **Ownership**: Use RAII for every resource. Prefer values, then `std::unique_ptr`, then `std::shared_ptr` for truly shared ownership. No owning raw pointers or manual `new` and `delete`.
- **Special Members**: Follow the rule of zero; if you must declare one, consider all five.
- **Parameters and Returns**: Pass cheap types by value and read-only others by `const&`. Take a value you will keep by value or `&&` and move it, and pass in-out arguments by `&`. Return results by value, without `return std::move(local)`.
- **Views**: Use `std::string_view` (17+) and `std::span` (20+) for non-owning views, minding lifetimes.
- **Const Correctness**: Mark what doesn't change `const`, and use `constexpr` where it applies. Leave `const` off data members of copyable or movable types, where it disables assignment, and off by-value returns, where it blocks moves.
- **Absence and Errors**: `std::optional` (17+) for absence; exceptions or `std::expected` (23+) for failure, as the project does. Destructors must not throw.
- **Optional References**: `T&` means required, and a non-owning `T*` is the normal optional reference, not an invisible null. `std::optional<T&>` needs C++26.
- **Ignored Results**: Mark error-returning types or functions `[[nodiscard]]` (17+).
- **Library**: Prefer standard containers and algorithms to hand-written loops and C arrays.
- **Types**: Use `enum class`, `nullptr`, `override` and named casts.
- **Exhaustiveness**: Switch on an `enum class` without `default:`, so `-Wswitch` reports missing cases. It is a warning, not an error.
- **Options Structs**: Name fields at the call site with designated initializers (20+), in declaration order.
- **Abstraction**: A function that needs only a type's public interface is a free function beside it, not a member. A `struct` suits data without invariants.
- **File-Local Helpers**: Put them in an unnamed namespace in the `.cpp`, not among the private members in the header.
