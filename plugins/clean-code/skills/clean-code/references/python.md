# Python Idioms

- **Naming**: `snake_case` for functions, variables and modules, `PascalCase` for classes, `UPPER_SNAKE_CASE` for constants. A leading underscore marks something private.
- **Types**: Annotate public signatures. Express absence as `X | None` (3.10+).
- **Signatures**: Accept abstract types (`Iterable`, `Sequence`, `Mapping`) and return concrete ones (`list`, `dict`). Ask for `Sequence` if you iterate twice.
- **Data**: Use `@dataclass` (`frozen=True` for values), `NamedTuple`, `TypedDict` or `Enum` over loose dicts and string constants. Freezing is shallow, so give values `tuple` or `frozenset` fields.
- **Organization**: Prefer module-level functions to classes that hold no state. Use plain attributes, and add `@property` only when access needs logic.
- **Entry Point**: Do no I/O or wiring at import time; do it in `main()` under `if __name__ == "__main__":`.
- **Errors**: Raise specific exceptions and chain them with `raise ... from err`. No bare `except:`, and no `except Exception: pass`. To ignore an expected error on purpose, use `with suppress(FileNotFoundError):`, naming only that error.
- **Asserts**: `-O` removes `assert`, so raise an exception for input validation and checks that must run.
- **Resources**: Use `with` and context managers.
- **Arguments**: Use keyword-only parameters (after `*`) for options; a flag that picks behavior still means two functions.
- **Defaults**: Defaults are evaluated once, at definition: no mutables, clock reads or reconfigurable settings. Default to `None` and resolve inside.
- **Control Flow**: Use comprehensions for simple transformations and a loop when one gets hard to read. `try` around the operation is often cleaner than checking first.
- **Exhaustiveness**: End an exhaustive `match` over a union or `Enum` with `case _ as unreachable: assert_never(unreachable)` (3.11+), so the type checker finds missed variants.
- **Match Constants**: In `case`, a bare `NAME` captures anything instead of comparing. Match constants by dotted name (`Status.ACTIVE`).
- **Parallel Iteration**: Use `zip(..., strict=True)` (3.10+) when the lengths must match.
- **Async**: Start tasks in an `asyncio.TaskGroup` (3.11+); the loop holds only a weak reference to a bare `create_task` result. Re-raise `CancelledError` if you catch it.
- **Abstraction**: Use `typing.Protocol` for structural interfaces; duck typing often needs none.
