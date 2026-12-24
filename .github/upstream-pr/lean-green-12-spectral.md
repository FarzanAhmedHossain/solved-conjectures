## Summary

A Lean formalization of the spectral and low-moment bounds in the [Green 12 Möbius ladder result](https://github.com/1337isnot1337/solved-conjectures/tree/0a849007385dbcba1bbc2c4801ea1a25cbc85109/results/green-12-abelian-mobius-ladder). Namespaces `Green12Spectral` and `Green12Variance`:

- `green12_spectral` (and `green12_spectral_all`): for a subset A of density p in a finite abelian group of order N, if every nonconstant Fourier coefficient of the indicator has magnitude at most (7/10)·p², then the labelled ladder count is at least p¹⁵·N¹⁰.
- `Host.spectral_ladder`: the general host form for every odd ladder length k ≥ 5, with `Host.one_le_bound` and `Host.one_lt_bound`. The proof uses a Jensen-type bound, a convex split and the Hadamard three-lines theorem from Mathlib.
- `green12_variance_bound` and `green12_of_moment_condition`: the low-moment bound L(A)/(p¹⁵N¹⁰) ≥ 1 + 5(x + x² + 2z − (√3/2)d²) and the resulting condition.

No theorem is assumed. The quarter-density theorem, the rooted operator bound, the flexible test, the Fourier-sum identification of the moments and the sparse examples are **not** formalized, so the status is partial. Green's Problem 12 remains open.

## Checks

- `scripts/verify_lean_target.py` on the root module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The 30 new modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the statements and definitions adversarially against the written proofs, including the ladder count and its normalisation. This is not independent human review.
- No existing Lean proof of these theorems was found in upstream `lean/` or `integrations/`. The linked external pull request is a conditional reduction, a different statement.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
