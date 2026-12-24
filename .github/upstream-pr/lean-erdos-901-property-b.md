## Summary

A Lean formalization of the internal codegree theorem of the [Erdős–Lovász Property B result](https://github.com/1337isnot1337/solved-conjectures/tree/11474c2057673933e91c5c8fc7a109db0d1e8b4a/results/erdos-901-property-b). Namespace `PropertyB`, for finite vertex types and uniform families with no proper two-colouring:

- `codegree`: for every n ≥ 512 and 0 < β < 1 there is a subfamily J of at least 2^n/(1024·n^a) edges, a = 1/(2−β), where each edge has a list of ⌊βn⌋ distinct vertices and every t-subset of the first j of them has degree at least 2^(n−j)/(n^5·C(N,t)) in J. No bound on the number of edges is assumed.
- `deg_of_goodList` and `codegree_asymptotic`: for at most 2^n·n^α edges, exponential codegrees 2^((1−β−c(α+a)−ε)n) on every ⌊cn/log₂n⌋-subset.
- `codegree_example`: the n·2^n case with exponent 1/6 − ε.
- `two_edges_large_intersection`: two different edges meet in at least (1/(α+1/2) − ε)·n/log₂n vertices.

No theorem is assumed. The written completion step uses continuous ranks, and the Lean proof uses uniform ranks in a large finite set with events excluding ties. The "Exact intersections at many edges" section and the finite check scripts are **not** formalized, so the status is partial. The minimum size in Erdős Problem 901 remains open.

## Checks

- `scripts/verify_lean_target.py` on the top module passes: warnings-as-errors compile, audit of every declaration and kernel replay.
- The theorems depend only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom. One lemma raises `maxHeartbeats`.
- The five modules are registered in the usual places and `lean_delta.select` picks delta mode. The full project audit is left to CI.
- Status rows, CONTENTS, result pages, verification guide and HISTORY are updated. Local repository validators and the math rendering check on the changed pages pass.
- An agent reviewed the statements adversarially against the written proofs. This is not independent human review.
- No existing Lean proof of these theorems was found in upstream `lean/` or `integrations/`. The Komjáth Property B mission under `integrations/prove2me` concerns infinite families and a different statement.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
