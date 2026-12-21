## Summary

Complete Lean formalization of the [three logarithmic densities in Klotz’s problem](results/klotz-logarithmic-density/). Both halves of the [theorem](results/klotz-logarithmic-density/proof.md) are proved with no unproved hypotheses.

- `klotz_range`: for every nonempty homogeneous system the finite limit $`c`$ exists, and $`0\le a\le b\le c\lt1`$.
- `klotz_realization`: every real triple in that range is attained by a system in which each forbidden set is a pair $`\{x,rx\}`$ with $`r\ge2`$. Single free sets attain $`a`$, as a limit, and $`b`$.
- `klotz_exact_range`: the two combined as an equivalence.

**Definitions.** A `HomogeneousSystem` is a nonempty set of nonempty finite sets of positive integers, closed under multiplication by positive integers. The densities $`a`$ and $`b`$ are suprema over all free sets, finite or infinite, with real cutoffs. `isGreatest_maxWeight` shows that the finite optimum is an attained maximum.

**Differences from the written proof.** The theorem is the same, but some steps are proved differently:
- The $`o(\log x)`$ bound for primitive sets multiplies by random primes instead of using Sperner’s theorem.
- The set of permanently forbidden ratios counts distinct prime divisors.
- The divisor-closed family uses weights $`2^{-p}`$.

The module imports `Conjectures.KlotzLinearEquation`, already on `main`, for its smooth-number lemmas and Mertens-type bound. See [FORMALIZATION.md](results/klotz-logarithmic-density/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile (`-M4500`). The imports are narrow, not `import Mathlib`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module. I did not run the full project audit or the kernel replay locally; they are left to CI.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Complete. The entry is a partial-results bullet, not in the ranked README table, so no emoji changes. The CONTENTS bullet, the result pages, the verification guide and HISTORY are updated.
- The branch is up to date with the current upstream `main` (`6d65ffe471`). The local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main`, every PR head from #2669 through #2714 and the `research` branch. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
