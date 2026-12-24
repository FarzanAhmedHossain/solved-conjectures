## Summary

A Lean formalization of the [almost-all routing theorem](https://github.com/1337isnot1337/solved-conjectures/tree/a87e82c4acd1f3783b01b78930c302a8654f8348/results/szymanski-almost-all) for hypercube permutations. Namespace `SzymanskiRouting`:

- `almost_every_request`: with an absolute constant C, for every n ≥ 1 and every permutation, one distribution on routings serves each request with probability at least 1 − C·n^(−1/1000000). Paths are simple, of length at most 4n/3, and no directed edge is used twice.
- `Serves.exists_weighted` and `almost_every_request_card`: one routing serving that fraction of any nonnegative weights, or of all requests.
- `almost_every_partial_request`: the partial-permutation form.

No theorem is assumed. A finite discrete-time Markov chain replaces the continuous-time packing of the written proof. Szymanski's conjecture remains open, and the side notes on the result page are **not** formalized, so the status is partial.

## Checks

- `scripts/verify_lean_target.py` on the `Main` module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The eight modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages, verification guide and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the statements adversarially against the written proof. This is not independent human review.
- No existing Lean proof was found in upstream `lean/` or `integrations/`. The linked Formal Conjectures pull request states the conjecture only.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
