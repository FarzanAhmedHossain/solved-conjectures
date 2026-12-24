## Summary

A Lean formalization of the sharp bound in the [six equal-norm rows](https://github.com/1337isnot1337/solved-conjectures/tree/b31569a417051ef88be5385c9c6137bc804e8cb3/results/gtz-real-submatrices) result, for real six-by-three matrices with orthonormal columns and every squared row norm 1/2. Namespace `GTZSixRows`:

- `exists_good_rows`: some three rows have squared least singular value at least `(1 - sin(π/5))/2`.
- `exists_better_rows`: if no two rows are orthogonal, the bound is strict.
- `attained`: some admissible matrix attains it.

No theorem is assumed. The identification of the equality parameters is **not** formalized, so the status is partial. The unrestricted conjecture is not addressed.

## Prior work

Evko's external Lean project already proves the equal-norm GTZ inequality with a weaker constant (9/50 for the squared least singular value) and records the sharp closed form as a measurement. We found no theorem there with the sharp constant at the commit the result page links, which was its latest. These modules do not import its code. The scope note credits it.

## Checks

- `scripts/verify_lean_target.py` on `Conjectures.GTZSixRowsSharp` passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The three modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages, verification guide and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- The branch is cut from upstream `main` at `13362d4af2`. Lean PRs append to the same lists, so it may need a refresh after other Lean batches merge.
- An agent reviewed the statements adversarially against the written theorem. This is not independent human review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
