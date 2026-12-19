## Summary

Partial Lean formalization of [Kohonen’s symmetry question for extremal two-stamp bases](results/kohonen-extremal-symmetry/), README rank 66. Its README emoji changes from ⬜ to 🟡.

**Proved, with no hypotheses (the finite upper bound of the [landing page](results/kohonen-extremal-symmetry/README.md)):**
- `KohonenExtremalSymmetry.finite_upper_bound`: if $`0\in A`$, $`K=\#A\ge100000`$, $`A+A\supseteq[0,N]`$ with $`N\ge\max A`$ and the end discrepancy $`d\le10^{-6}`$, then $`N\lt0.402995K^2`$. The `discrepancy` definition is the README’s $`d`$ exactly.
- `symmetric_upper_bound`: the same bound for symmetric bases ($`d=0`$ is proved by bijection).
- The proof follows the written argument: the finite comparison with discrete Abel summation and Riemann error (`claim`), and the three-frequency sign argument (`sign_argument`). The trigonometric numerics are exact-rational Taylor enclosures checked by kernel `decide` on subinterval grids. On each subinterval a first-order expansion replaces the source’s second-derivative interpolation; FORMALIZATION.md records this.

**Proved with an explicit hypothesis:** `extremizer_discrepancy` and `extremizer_not_symmetric` show that every extremal basis with $`K\ge100000`$ has $`d\gt10^{-6}`$ and is asymmetric. They assume `hlow`, a same-size basis with range at least $`0.402995K^2`$, which the separate [ordinary lower construction](results/rohrbach-finite-bases/README.md) supplies for large $`K`$. The replacement argument (every extremizer is admissible) is proved.

**Not formalized:** the separation for [restricted bases](results/kohonen-extremal-symmetry/restricted.md) and its kernel bounds.

## Checks

- `lake build Conjectures.KohonenExtremalSymmetry` succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`; `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode. The status row moved to `docs/lean-status.md` as Partial. CONTENTS, the landing page, the verification guide and HISTORY are updated.
- All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, and none overlaps. [#2580](https://github.com/1337isnot1337/solved-conjectures/pull/2580) formalizes the Rohrbach lower construction, not this upper bound; once both land, `hlow` could be discharged from it.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
