## Summary

Partial Lean formalization of [Aistleitner–Blomer–Radziwiłł on bounded gaps with Poissonian correlations](results/poisson-correlations-bounded-gaps/).

**Proved ([main theorem](results/poisson-correlations-bounded-gaps/PROOF.md)), with no hypotheses:**
- `main_theorem`: the explicit sequence `seq` is strictly increasing with $`\gamma_N/N\to1`$. Every consecutive gap is less than 3 and the limsup of the gaps is 3. For all bounded intervals, the ordered distinct-index pair statistic tends to $`\lvert I\rvert`$ and the triple statistic tends to $`\lvert I_2\rvert\lvert I_3\rvert`$.
- `exists_bounded_gaps_poisson_pair_triple`: the same statement as an existence theorem.

The sequence is built exactly as in the source: stage $`b`$ repeats the lexicographic list of words of length $`b`$, with $`M=3b^4`$ and $`P=bM^b`$, and decodes the letters into cell offsets. Bounded intervals are bounded order-connected sets, so open, closed, half-open, single-point and empty intervals are all covered. The weight identity $`\rho(c)+\rho(c+1)=2`$ is a finite check. One step differs from the source: closed intervals are widened by $`1/b`$ and open ones shrunk by $`1/b`$, in place of the continuous-uniform coupling and bounded convergence. FORMALIZATION.md says so.

**Not formalized:** the finite-order bounds $`\lceil k/2\rceil\le G_k\le k/2+O(\sqrt{k\log k})`$ and the interpolation note. See [FORMALIZATION.md](results/poisson-correlations-bounded-gaps/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡. The CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`3854b18a3`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head through #2684. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
