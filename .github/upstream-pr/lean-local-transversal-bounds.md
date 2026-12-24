## Summary

A Lean formalization of Theorems 1 and 2 of the general proof of the [local transversal bounds](https://github.com/1337isnot1337/solved-conjectures/tree/761f003b4ce25d37de2d889e38883e06776c72f6/results/erdos-local-transversals), for every fixed cover size r. Namespace `LocalTransversalAsymptotics`:

- `theorem_two`: if T and k/T are large and a family of rank at most k has no transversal of at most T points, some subfamily of at most (1+α)(k/T)^r members has none of at most r points.
- `theorem_one_upper`: for large p and k/p^(1/r), a locally covered family has a transversal of at most (1+α)k/p^(1/r) points.
- `theorem_one_lower`: the matching lower bound, from a finite k-uniform family.

Ground sets are types in `Type`, families may be infinite, and the thresholds depend only on r and α. No theorem is assumed. The exactly-p variant, sharpness of Theorem 2, the two-point bound, the partition construction and the fixed-seven theorem are **not** formalized, so the status is partial.

The scope note lists where the Lean argument departs from the written one.

## Checks

- `scripts/verify_lean_target.py` on the `Main` module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The eight modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages, verification guide and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the statements adversarially against the written theorems. This is not independent human review.
- No existing Lean proof of these theorems was found in upstream `lean/` or `integrations/`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
