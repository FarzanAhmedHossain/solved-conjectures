## Summary

Partial Lean formalization of [Erdős–Pomerance’s mean matching conjecture](results/erdos-pomerance-mean-matching/).

**Proved ([integer proof](results/erdos-pomerance-mean-matching/PROOF.md)), assuming two explicit hypotheses:**
- `mean_upper_bound_of_BFT_Mertens`: $`\frac1L\sum_{m=1}^{L}f(n,m)\le Cn(\log n)^2\log\log n/\log\log\log n`$ for all large $`n`$, where $`L=\mathrm{lcm}(1,\ldots,n)`$.
- `upper_tail_of_BFT_Mertens`: for every $`A\ge0`$ the proportion of $`m`$ exceeding that bound is $`O(n^{-A})`$.
- With no hypotheses: `f_le_iff` (so $`f`$ is the least admissible length), `f_le_sq`, periodicity, the rough-number encoding, CRT uniformity over primorial periods, the late-prime induction and the union bound.

**Hypotheses:**
- `BFTSieveHypothesis` is the sieve consequence of Banks, Ford and Tao (arXiv:1908.08613v3, (1.11)–(1.12) and Corollary 6.2) used in §2 of the proof. It is not a verbatim citation: it includes the proof's choice $`X=\exp\sqrt{W_y\log y}`$ and its deduction from the $`W_y`$ lower bound. FORMALIZATION.md lists these steps.
- `MertensProductHypothesis` is a Mertens product bound $`\prod_{u<p\le v}(1-1/p)\ge c\log u/\log v`$. Mathlib has no Mertens theorems.

**Not formalized:** the derivation of the sieve hypothesis, the lower bound $`n(\log n)^{1-o(1)}`$ and the prime-case asymptotic. See [FORMALIZATION.md](results/erdos-pomerance-mean-matching/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡. The CONTENTS row, the landing page, REVIEW.md, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`00e9b321f`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head, including #2673 and #2674. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
