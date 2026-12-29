# Go Idioms

- **Naming**: `MixedCaps`; capitalization controls export. Short names suit short scopes. No `Get` prefix on getters, and no stutter (`http.Server`, not `http.HTTPServer`).
- **Tooling**: Code must be `gofmt`-formatted and pass `go vet`.
- **Errors**: Return `error` last and handle it immediately. Wrap with `%w` only when callers may inspect the cause, which makes it part of your API; otherwise use `%v`. Inspect with `errors.Is` and `errors.AsType` (1.26+; `errors.As` before). Keep `panic` for programmer errors.
- **Typed Nil**: Declare error results as `error` and return a literal `nil`. A nil `*MyError` inside an `error` is not `nil`.
- **Absence**: A nil slice is a valid empty slice; don't allocate `[]T{}` unless encoding needs it (`encoding/json` writes a nil slice as `null`). Signal a missing value with `(v, ok)`, not `-1` or `""`.
- **Flow**: Return early and keep the successful path unindented.
- **Exhaustiveness**: Type and constant switches aren't checked, so handle unknown cases in `default`, or dispatch through an interface.
- **Resources**: Use `defer` for cleanup.
- **Arguments**: With no named parameters, use an options struct; reserve functional options for APIs where most callers pass none. A leading `ctx` doesn't count toward the argument limit.
- **Interfaces**: Keep them small and define them where they are consumed. Accept interfaces, return concrete types.
- **Data**: Use plain structs and make the zero value useful.
- **Encapsulation**: The package, not the type, is the privacy boundary. Don't add getters or split packages just to hide fields from sibling code.
- **Concurrency**: Pass `context.Context` as the first argument. Every goroutine needs a known way to stop. Write synchronous functions and let the caller add goroutines.
- **Packages**: Name by what they provide; avoid `util` and `common`.
- **Tests**: Table-driven tests are the usual form for several cases. No assertion helpers: helpers set up (calling `t.Helper`) or return values and errors, and the test itself judges and reports got and want. A repository that uses an assertion library such as testify overrides this.
