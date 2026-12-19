## Summary

Full Lean formalization of the [quadratic bound for short monochromatic odd cycles](results/erdos-609-short-odd-cycles/), a partial result on Erdős problem 609. The growth order itself remains open; this PR formalizes the written theorem, not a resolution of the problem.

**Proved, with no hypotheses ([PROOF.md](results/erdos-609-short-odd-cycles/PROOF.md)):**
- `erdos609_short_odd_cycle`: for every $`k\ge1`$ and every `TopEdgeLabeling V (Fin k)` with `Fintype.card V = 2^k+1`, some colour class contains a walk `v → v` that is an `IsCycle` of odd length at most $`16384k^2`$.
- `exists_short_odd_cycle_of_cover`: a slightly stronger form for covers by $`k`$ graphs.

**Structure:** Section 1, the dimension bound (`Tensor`, `Dimension`); Sections 2–3, the weights and levels (`Prob`); the double-cover distances and the passage from an odd closed walk to an odd cycle (`Graph`, `Labels`); the Jordan–Wigner matrices and projections (`Clifford`, `Blocks`); and the positive semidefinite Cauchy matrix (`Cauchy`).

**Differences from the written proof** (listed in [FORMALIZATION.md](results/erdos-609-short-odd-cycles/FORMALIZATION.md)): discrete weights $`4^j`$ (an intermediate constant of $`60k`$ instead of $`32k`$), a finite Cauchy-matrix factorization in place of $`L^2[0,\infty)`$, and finite coordinate matrices. The final bound is unchanged.

**Not formalized:** the Shannon-capacity remark, which is not part of the theorem, and the finite checker `verify.py`.

## Checks

- `lake build Conjectures.Erdos609ShortOddCycles` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with twelve new modules (the root and eleven supporting files).
- The status row moved to `docs/lean-status.md` as Complete. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated. The entry is not in the ranked README table, so no emoji changes.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
