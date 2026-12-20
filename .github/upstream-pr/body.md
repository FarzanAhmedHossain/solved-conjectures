## Summary

Partial Lean formalization of [Erdős’s distinct products problem at even orders](results/erdos-425-even-products/).

**Proved ([PROOF.md](results/erdos-425-even-products/PROOF.md)):** `erdos425_even_products`. For every even $`r\ge4`$ there is $`C`$ such that for all $`n\ge2`$ and every $`A\subseteq\{1,\ldots,n\}`$ in which no two disjoint $`r`$-element subsets have equal products,

```math
\lvert A\rvert\le\pi(n)+C\,\frac{n^{1/2+2/(3r)}}{(\log n)^{3/2+2/r}}.
```

The constant is chosen before $`n`$, which is a uniform form of the $`O_r`$ statement. `pi` is Mathlib’s `Nat.primeCounting`. The supporting bounds `crossed_bound`, `split_bound`, `L_bound` and `T_bound` follow the written proof.

**Hypotheses:** `JanzerRainbowCycleBound r` (Janzer, Theorem 1.4, with $`k=r/2`$) and `NaorVerstraeteBound r` (Naor–Verstraëte, the even case $`k=r`$). Both are published graph theorems that are not in Mathlib.

**Not formalized:** the square-product corollary and the odd-order remark. See [FORMALIZATION.md](results/erdos-425-even-products/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The entry is not in the ranked README table, so no emoji changes. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
