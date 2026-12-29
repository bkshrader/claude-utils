# Concurrency

Applies to threads, async tasks, processes and anything else that can interleave.

- **Separate Concurrency from Logic**: Keep scheduling and synchronization apart from the work being done, so the work can be written and tested sequentially first.
- **Limit Shared Data**: Encapsulate it and update it in as few places as possible. Better, share nothing: give each task its own data or a deep or immutable copy, and merge the results.
- **Every Suspension Is a Gap**: A single thread is not mutual exclusion. State checked before an `await` or `yield` may be stale after it, so recheck it or guard the span.
- **Use the Library**: Prefer the platform's thread-safe collections, executors, queues and other primitives to hand-built ones.
- **Know the Problem Shape**: Recognize producer-consumer, readers-writers and resource contention (dining philosophers), with their risks of deadlock, livelock and starvation.
- **Keep Critical Sections Small**: Guard everything that must be guarded, and nothing more.
- **Make Compound Operations Atomic**: Two safe calls in a row are not safe together. Offer one operation that does both, or hold a lock across them.
- **Calling Out Under a Lock**: A callback run under a lock can re-enter it, take other locks or block. Release the lock first where you can. Where atomicity requires the call to stay inside, document what the callback must not do, or better, enforce it structurally.
- **Lock Ordering**: Acquire multiple locks in one consistent order.
- **Locks Stop at the Process**: For files, databases and remote state, use the store's atomic operation, constraint, row lock or a suitable isolation level. A transaction alone may not protect a read followed by a write.
- **Give Every Task an Owner**: Something must await it, receive its errors and be able to cancel it. Prefer scoped task groups to fire-and-forget.
- **Design Shutdown Early**: Every task needs a way to stop, including one that is blocked waiting on another.
- **Pass Cancellation On**: Hand the caller's deadline and cancel signal to child work. Clean up, but don't swallow the cancellation.
- **A Timeout Doesn't Mean It Didn't Happen**: The operation may still have succeeded. Retry only if repeating it is safe.
- **Bound What Piles Up**: Cap in-flight tasks and queue length, and decide what happens when they're full.
- **Don't Dismiss One-Off Failures**: Treat a failure that doesn't reproduce as a possible race.
- **Test Under Varied Conditions**: Where the project tests, vary task counts, timing, ordering and target platforms to expose interleavings. Run a race detector where there is one; it sees only the code that executes. Synchronize tests on events or a fake clock, never on sleeps.
