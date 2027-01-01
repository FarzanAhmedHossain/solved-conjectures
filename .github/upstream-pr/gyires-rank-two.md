Lean proof of the rank-two theorem in `results/gyires-rank-two`, for orders at least 16.

**What is proved**
- `gyires_rank_two`: for a non-flat doubly stochastic matrix `A` of order `n ≥ 16` and rank at most two, `per(A Aᵀ) · n!/nⁿ < per(A)²`.
- `gyires_rank_two_transpose`: the same for `per(Aᵀ A)`.
- `gram_bound`, `central`, `peak`: the Gram bound and the probability estimates used, with no cut hypothesis.

**Assumption**
Both theorems take the cut estimate of `cut.md` (L. Eriksson, Theorem 4(a)) as the hypothesis `CutBound n`. It is not proved in Lean, so the result is marked partial.

**Not covered**
Orders at most 15 (Goyal), the moment and spectral theorems on the same result page, and the three-term form of the inequality.

**Checks run locally**
`scripts/verify_lean_target.py` on `Conjectures.GyiresRankTwo.Main` passed (strict source, owned declarations, kernel replay). README, Lean documentation and site builds passed. The full `verify_lean.sh` run is left to CI.

No independent review.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_01PLRG5fD12c9rmMGyMWjJdS
