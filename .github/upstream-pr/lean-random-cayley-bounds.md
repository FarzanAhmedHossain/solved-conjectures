## Summary

A Lean formalization of the main theorems of [sparse random Cayley graphs and forbidden sums](https://github.com/1337isnot1337/solved-conjectures/tree/0da278b7a88294f69c19bb9647a4a4bf8c6a6bc6/results/random-cayley-independence). Namespace `RandomCayleyIndependence`:

- `ForbiddenSums.forbidden_sums_hit` and `forbidden_sums_independence`: for every finite abelian group of order n and every 1 ≤ t ≤ n there are t forbidden sums giving independence number at most (n/t)·2^(C·E), with C = 1800000, E = L^(2/3)(log₂ 2L)^(1/3), L = log₂ 2n. The whole construction is proved, including the extractor.
- `rectangle_estimate`, `rectangle_estimate_degree`: the two-sided rectangle estimate.
- `independence_bound`, `cayley_independence`, `sum_graph_independence`, `empty_rectangle`: the random-generator consequences.
- `weight_sq_le`, `overlap_resample`, `polynomial_scores`: the resampling estimates.

No theorem is assumed. **Not** formalized: the f₂ application, the non-sumset corollary (it uses an external lower bound), some side remarks and the sharpness example. `selection_low_degree` takes the projection identity as a hypothesis. The status is partial, and both full conjectures remain open.

The scope note lists the departures from the written proofs: constants, a smaller extractor threshold with a weaker seed bound, and a different proof of the matrix concentration step.

## Checks

- `scripts/verify_lean_target.py` on the root module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The 24 modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages, verification guide and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- `docs/lean-status.md` is at 203,809 bytes after this change, about 1 KB under its limit.
- An agent reviewed the statements adversarially against the written proofs. This is not independent human review.
- No existing Lean proof of these theorems was found in upstream `lean/` or `integrations/`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
