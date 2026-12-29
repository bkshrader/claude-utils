---
name: clean-code
description: "Clean Code heuristics (Robert C. Martin). Use when writing new code, reviewing pull requests, refactoring legacy code to remove code smells, or improving team coding standards."
license: MIT
---

# Clean Code

> "Clean code can be read, and enhanced by a developer other than its original author." — "Big" Dave Thomas

These rules are adapted from Robert C. Martin's *Clean Code*. Follow the intent of each one: where applying it literally would make the code harder to read or change, don't.

**Never set a rule aside silently.** Tell the user which rule and why. The only exceptions that need no mention are unambiguous or written down: what the autoformatter dictates, a documented project convention, or an idiom in one of this skill's references. An undocumented convention gets the louder banner under Precedence.

## Using This Skill
If you are writing code, follow these principles. If you are reviewing code, state which principles are violated and where.

### Scope
Treat what follows as judgment aids for design. They don't hold in every language, and they never justify changing what the code does. How to report failures, treat null, shape a parameter list or pace testing varies with the technology and the job. Keep comments that record a reason, a security concern or licensing terms. Limit refactoring to the task, and check that the affected behavior still works.

**The Boy Scout Rule:** Leave the code you touch cleaner than you found it. Keep cleanup small and within the task's scope; report other problems instead of fixing them.

### Precedence
Where guidance conflicts, follow this order:
1. **The project's configured autoformatter.** Where it disagrees with a rule here, follow the formatter and ignore that rule silently; no convention announcement is needed.
2. **Repository conventions**, which typically win over this skill.
3. **This skill**, in the idiom of the technology at hand. An idiom in a reference shows how a rule translates, so following it needs no announcement. Departing from an idiom for a repository convention is treated like departing from any other rule.

There is a fine line between a convention and a bad habit. A convention the project has written down, as in CLAUDE.md, a contributing or style guide, or linter configuration, needs no announcement. Never silently follow one you only inferred from a pattern in the code over a Clean Code principle. **Announce it loudly**, under its own heading in your response to the user:

> ⚠️ **CONVENTION OVER CLEAN CODE**
> - **Principle:** the heuristic you set aside
> - **Convention:** what the repository does instead, with `file:line` evidence
> - **Cost:** what the code would gain by following the principle
> - **Verdict:** deliberate convention or possible bad habit, and why

### References
Before writing, reviewing or refactoring code, read every reference below that applies. With no matching reference, use the technology's standard practices.

| Code involved | Reference |
|---|---|
| C++ | [references/cpp.md](references/cpp.md) |
| Go | [references/go.md](references/go.md) |
| Java | [references/java.md](references/java.md) |
| JavaScript | [references/javascript.md](references/javascript.md) |
| PHP | [references/php.md](references/php.md) |
| Python | [references/python.md](references/python.md) |
| Rust | [references/rust.md](references/rust.md) |
| TypeScript | [references/typescript.md](references/typescript.md) |
| Concurrency: threads, async tasks, processes or shared state | [references/concurrency.md](references/concurrency.md) |

## How to Work
### Make It Work, Then Make It Clean
Clean code is rarely written in one pass. A rough first draft is fine, but working code is not finished code. Once it works, refine it against the rules below: rename, extract, remove duplication and delete what the draft no longer needs. Work in small steps and check that the behavior still holds after each.

- **Understand the Algorithm**: Passing tests isn't enough; know why the code is correct.
- **Don't Override Safeties**: Don't silence warnings or checks to get a pass.

### Simple Design
In order of priority, a design:
1. **Passes All the Tests**: It verifiably does what is intended.
2. **Contains No Duplication** (DRY): This is one of the most important rules. Look for copied code, repeated conditionals and parallel algorithms.
3. **Expresses Intent**: The next reader can tell what it does and why.
4. **Has the Fewest Classes and Functions**: Don't let the other rules multiply them out of dogma.

Also:
- **Consistency**: Do similar things the same way.
- **Dead Code**: Delete unreachable branches and unused functions.
- **Nothing Speculative**: Production code exists because a requirement needs it, not because it might be useful later (YAGNI). Unneeded code still has to be read, tested and maintained.

## Code Rules
Apply these in the idiom of the technology at hand.

### Meaningful Names
- **Say What It Holds**: A reader should not have to trace a value to learn what it is: `retryDelaySeconds`, not `t`.
- **Name the Purpose, Not the Mechanism**: Say what something does for its caller, not how this implementation does it: `settings.load()` rather than `settings.readJsonFile()`, when callers shouldn't care where settings are stored.
- **Don't Mislead**: A name must not promise a different type or shape than it has, such as `userArray` for a set.
- **Differences Must Mean Something**: If `OrderRecord` and `OrderObject` sit side by side, nobody can tell which to use.
- **Easy to Say and to Find**: You should be able to speak a name aloud and search for it. `cstmrRcdTs` fails both.
- **Type Names**: Name a type for the thing it represents, usually a noun such as `Invoice` or `RouteTable`. Catch-all words like `Helper` or `Info` say little.
- **Function Names**: Start an action with a verb (`sendReceipt`, `closeSession`). Where the language or framework names things differently, such as properties, predicates or UI components, follow it.
- **One Word per Concept**: Don't mix `fetch`, `get` and `retrieve` for the same idea, or use one word for two ideas.
- **Domain Names**: Choose terms that help the reader. Use the domain's established word for a domain concept and the standard programming term for a technical one, but don't stack jargon or abbreviations where plain words are just as precise.
- **Context**: A name should make sense where it is read. If `state` alone is ambiguous, group it with its companions in a type such as `Address`, or use a clearer name. Don't repeat what the surroundings already say: inside `Address`, write `city`, not `addressCity`.
- **Match Length to Scope**: The wider the scope, the longer and more precise the name. `i` is fine in a three-line loop; a retry limit used across a module should be `maxRetryAttempts`, not `max`.
- **Name Side Effects**: A name says everything the function does, as in `createOrReturnSession`.
- **No Encodings, Puzzles or Jokes**: No type or scope prefixes, names the reader must translate, or cleverness.
- **Magic Values**: Name unexplained numbers and strings as constants.
- **Explanatory Variables**: Break dense calculations into well-named intermediate values.

### Functions
- **Small, but Not Fragmented**: Keep a function short enough to take in at once. Extract a block when you can give it a name that says more than the code does. Don't add wrappers that only pass through, or split logic into pieces that only make sense when read together.
- **Single Purpose**: Each function has one job. If describing it takes an "and", consider splitting it.
- **One Level of Abstraction**: A function's statements should all be steps of equal detail, one level below what its name promises. `registerUser` might validate the form, save the account and send a welcome email; the regex that checks the address belongs inside validation, not beside those steps.
- **Readable at the Call Site**: `hasExpired(token)` explains itself where `validate(token)` leaves the reader to open the function. Prefer a longer clear name to a short vague one; if none fits, the function is probably doing too much.
- **Few Parameters**: The fewer the better. One or two are comfortable; from three up, have a solid reason. Named parameters or an options object can ease reading, but don't excuse a function that does too much.
- **No Hidden Side Effects**: Changing state is fine when the name or signature makes it clear. Don't surprise the caller: `checkPassword` shouldn't also start a session.
- **No Flag Arguments**: A boolean or selector that picks the behavior means the function does more than one thing, and `render(true)` tells the reader nothing. Split it into functions such as `renderForSuite` and `renderForTest`.
- **Prefer Return Values to Output Arguments**: Readers expect arguments to be inputs. Writing into a parameter is fine where the language idiom calls for it or performance demands it, such as reusing a buffer in a hot path; make the mutation obvious from the name or signature, but avoid it altogether when possible.
- **Command-Query Separation**: A function either changes state or answers a question, not both. An operation that must be atomic, or that returns what it removed or replaced, may do both.
- **Argument Objects**: When several arguments describe one concept, prefer passing it as a named type: `makeCircle(center, radius)` rather than `makeCircle(x, y, radius)`.
- **Shallow Nesting**: More than one or two levels of indentation is a sign to extract. Deep nesting drives up cognitive complexity.
- **One Switch per Choice**: If `calculatePay`, `isPayday` and `deliverPay` each switch on employee type, adding a type means finding and editing all three. Switch once, when creating the object or choosing the handler, and let each variant supply its own behavior. A single switch is fine, as are repeated matches that a compiler or type checker verifies are exhaustive. Don't add a default case that defeats that check.
- **Conditionals**: Extract complex ones into named predicates, and prefer positive phrasing.
- **Encapsulate Boundary Conditions**: Compute each edge value, such as `level + 1`, in one place.
- **Hidden Temporal Coupling**: If calls must happen in order, make each take what the previous one produced.
- **Obvious Behavior**: Implement what a reader would reasonably expect from the name.

### Comments
- **Fix the Code First**: When code needs a comment to be followed, try clearer names or structure before writing one. "Don't comment bad code—rewrite it" (Kernighan and Plauger).
- **Let Names Carry the Meaning**: Replace a comment that restates a condition with a name that states it. Instead of
  ```python
  # Skip orders that can still be canceled
  if order.status == "paid" and order.shipped_at is None:
  ```
  write
  ```python
  if order.is_cancelable():
  ```
- **Worth Writing**: Why a choice was made, what a dense expression such as a regex matches, how a confusing external API behaves, what could go wrong, a detail a reader might wrongly dismiss, legal notices, public API docs and TODOs.
- **Worth Deleting**: Comments that repeat the code, ramble, mislead, exist only because a rule demands them or serve as section banners.
- **Write Comments Well**: A comment worth writing is brief, precise and carefully worded.
- **Keep Comments Local**: Describe the code beside the comment, not distant behavior or defaults set elsewhere, and leave out detail the reader doesn't need there.
- **Don't Commit Commented-Out Code**: Delete it before committing; version control remembers what was committed before. Never discard uncommitted work of the user's without asking, however, since there is no other copy.
- **Fix or Remove Obsolete Comments**: A wrong comment is worse than no comment at all.
- **Leave History to Version Control**: No changelogs or author bylines in comments.

### Formatting
- **Read Top-Down** (the Newspaper Metaphor and Stepdown Rule): High-level concepts come first and details last, so the code reads as a narrative. Where the language allows, a called function follows its first caller.
- **Keep Related Lines Together**: Don't let unrelated statements or stray comments separate code that works together.
- **Declare Locals Near Use**: Inside a function, declare a variable close to where it's first used. Fields, constants and other shared declarations go where the language and project conventionally put them, often at the top.
- **Indent to Show Structure**: Nesting should be visible at a glance, even for one-line bodies where the language allows the choice.
- **Vertical Openness**: Separate distinct ideas with blank lines.
- **Keep Lines Short**: Long lines are harder to read.
- **Split Long Files by Responsibility**: A long file is a prompt to check for a second responsibility, not a problem in itself. Don't split a cohesive unit just to shrink it.

### Error Handling
- **Use the Idiomatic Mechanism**: Exceptions, result types or error returns, whichever the language favors. Never silently ignore a failure or signal it with a magic value.
- **Keep the Main Path Readable**: Separate error handling from core logic, using guard clauses or error propagation.
- **Define the Failure Scope First**: Decide what state a failed operation leaves behind, and release resources with the language's construct for it.
- **Give Errors Context**: Say what was attempted and keep the underlying cause.
- **Make Absence Explicit**: Don't return or pass a null the type system can't see. Use optional or nullable types, or an empty collection.
- **Define Error Types for the Caller**: Distinguish errors only where callers handle them differently.
- **Keep Special Cases in the Normal Flow**: For an expected case, return an object or value that handles it (Special Case pattern) instead of raising an error.
- **Be Precise**: Handle the cases your decisions create; don't use floating point for money or assume a query returns one result.

### Objects and Data Structures
- **Hide Representation**: Callers should work with what a value means and stay unaware of how it is stored.
- **The Law of Demeter**: Talk to immediate collaborators. A chain like `order.customer.wallet.balance` ties the caller to every link in it. Fluent builders, pipelines and traversal of plain data are fine.
- **Plain Data**: Use the language's plain construct (record, struct, data class, typed object) for data without behavior.
- **Data/Object Anti-Symmetry**: Objects make new types easy to add; plain data with functions makes new operations easy to add. Choose by which change you expect.
- **No Hybrids**: Don't build types that are half object and half data structure.

### Classes and Modules
These apply to any unit that groups state and behavior: classes, modules, components and the like.
- **Single Responsibility**: Keep it small, with one reason to change.
- **Small Interfaces**: Expose as little as callers need. Fewer methods and fields mean less coupling.
- **Measure Size by Responsibilities**: Not lines. If you can't name it concisely, or describe it in about 25 words without "if", "and", "or" or "but", it is probably too big.
- **Cohesion**: Keep state small, with most functions using most of it. When a subset of functions shares a subset of the state, extract it.
- **Organization**: Follow the language and repository order for members. Otherwise put constants and state first, then the public interface, with each private helper after its first caller.
- **Encapsulation**: Keep state and helpers private. Widening access for a test is a last resort.
- **Organize for Change**: Favor designs you can extend without modifying working code (Open-Closed Principle), but don't restructure until a change calls for it.
- **Isolate from Change**: Depend on abstractions rather than concrete details (Dependency Inversion Principle) where there is a real need, such as an external service or a second implementation. Don't put an interface in front of everything.
- **Keep Levels Apart**: A general module or base type shouldn't hold details of, or refer to, the specific ones built on it.
- **Separate Construction from Use**: Wire dependencies at startup, not lazily inside the logic that uses them.
- **Grow the Architecture**: Keep concerns separate so decisions can wait until you know enough to make them. Don't design the whole system up front.
- **Feature Envy**: A function that mostly works on another object's data probably belongs there.
- **Misplaced Responsibility**: Put code where a reader would expect to find it.
- **Make Dependencies Explicit**: Don't assume what a collaborator can handle; ask it, or have it passed in. A reporter shouldn't hardcode the page size its formatter supports.
- **Configuration at the Top**: Define defaults at a high level and pass them down.
- **Structure over Convention**: Where you can, enforce a design decision with types or the compiler instead of a naming rule or a comment.

### Boundaries
- **Contain Third-Party Code**: Keep a library's interface behind a few wrappers or adapters rather than passing it around. Not every standard type needs one.
- **Test Your Assumptions**: Write tests showing that a dependency behaves as you rely on it to, so upgrades that break them are caught.
- **Define the Interface You Need**: When a dependency doesn't exist yet, code against your own interface and adapt to the real one later.

## Unit Tests
**Automated testing applies only when the project already has tests or the user asks for them.** If neither is true, don't add test files or tooling, here or for any other rule in this skill; verify behavior another way. In a greenfield project, also recommend testing to the user, and set it up if they agree.

Write tests and production code in whatever order suits the task. What matters is that the finished change has these properties:

- **Behavior is Covered** (Timely, F.I.R.S.T.): Every behavior you add or change has a test, delivered with the change. An untested behavior can break without anyone noticing. Tests put off until later often never get written.
- **Tests Can Fail**: Each new test has been shown to fail for the right reason. If you wrote it after the code, prove it another way, such as mutation testing or temporarily breaking the behavior. A passing test means nothing if failing is impossible.
- **Tests State Intent**: Derive expected values from the requirements, not from whatever the code currently returns. A test copied from the code's output certifies its bugs.
- **Tests Survive Refactoring**: Assert observable behavior, not implementation details. Tests that break when behavior hasn't changed discourage cleanup and teach people to edit tests without thinking.
- **Fast** (F.I.R.S.T.): Tests run quickly enough to run after every change. Slow tests get run less often.
- **Independent** (F.I.R.S.T.): No test relies on another test or on run order. A failure should point to one cause, not to whichever test ran earlier.
- **Repeatable** (F.I.R.S.T.): Same code, same result, in any environment. Flaky results teach people to ignore failures.
- **Self-Validating** (F.I.R.S.T.): Each test passes or fails without manual inspection. Judging output by hand is slow and error-prone.

**Write tests to this standard:**
- **Keep Test Code Clean**: Test code is as important as production code. Tests that are hard to read stop being maintained.
- **One Concept per Test**: Each test checks one behavior.
- **Build, Operate, Check**: Set up the data, act on it, then verify the result. Extract helpers that hide irrelevant detail.
- **Test the Boundaries**: Cover edge and corner cases, not only the typical one.
- **Test Thoroughly Near Bugs**: Bugs cluster, so when you find one, test the whole function.
- **Find Gaps with Coverage**: Where coverage tooling is set up, use it to find untested paths. Covered lines alone don't show that behavior is tested.
- **Raise Ambiguity**: When the requirements don't settle a behavior, ask. Don't bury a guess in a test.
- **Don't Ignore Failures**: Investigate every failing or intermittent test. Disabling one counts as editing it.
- **One Command**: The whole suite runs with a single command.
- **One-Step Build**: A fresh checkout should build with one command, with no manual steps. Enforce this only when the task deals with build tooling directly, such as setting up testing in a greenfield project or changing a CI pipeline that builds or tests.

**Pin behavior before refactoring untested code.** A refactor changes no behavior, so first write characterization tests that record what the code does now. Here expected values do come from the current output: label these tests as characterization tests, show that they can fail, and report anything that looks like a bug instead of silently preserving or fixing it.

**Never edit a test without justifying it.** Before changing or deleting an existing test, state why: the requirements changed, the test was wrong (say how), or the code or test changed only in structure, such as a rename, a new signature or test cleanup, and the test asserts the same behavior as before. When claiming a test is wrong, first build the steelman for it being right, then argue against that. If none of these applies, you are weakening a good test, so leave it alone and fix the code. Report every such edit to the user with its reason. An unexplained edit can silently remove the protection a test provided.

**When a property can't feasibly be met, don't fake it and don't silently skip it.** It is infeasible when meeting it would take effort or risk out of proportion to the change, such as building new test infrastructure, reaching hardware or live services you don't have, or restructuring code outside the task. Mere difficulty or tedium doesn't qualify. Meet the property as far as you reasonably can, then tell the user:
- which property fell short
- what stands in the way
- what you verified instead, and what remains unverified
- what it would take to meet it

If that work seems worth doing, propose it and ask before starting.

## Before You Finish

### Required
- [ ] Did I read the idiom references that apply?
- [ ] Did I stay in scope and verify the behavior?
- [ ] Did I announce every place I followed an undocumented convention over this skill?
- [ ] If I wrote code, did I clean it up after it worked?

If the project has tests or the user wants them:
- [ ] Is every changed behavior covered by a test I've shown can fail?
- [ ] Did I justify and report every edit to an existing test?
- [ ] Did I report any test property I couldn't feasibly meet?

### Worth a Second Look
These are judgment calls. A "no" is fine if there's a good reason; tell the user what it is.
- [ ] Do names tell the reader what they need?
- [ ] Does each function do one thing at one level of abstraction?
- [ ] Could any argument list, flag or nesting be simpler?
- [ ] Is any knowledge duplicated?
- [ ] Does each comment say something the code can't?
- [ ] Does each class or module have one responsibility?
- [ ] Are failures handled, not swallowed?
