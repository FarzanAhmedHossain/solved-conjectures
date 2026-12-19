## Summary

Partial Lean formalization of the [Hegyvári–Hennecart–Plagne bounded-gap threshold](results/hhp-restricted-sumset-gaps/). The repository's lower-bound construction is formalized unconditionally. The upper bound uses two external theorems, which enter as explicit, precisely stated hypotheses.

**Definitions:** `hFoldSums` (exactly $`h`$ terms, repetition allowed); `distinctSums A k` (sums of $`k`$-element subsets); `HasBoundedGaps`; `IsBasisOfOrder` (positive, with $`hA`$ cofinite); `threshold`; and `kHHP h`, the supremum of the thresholds, which is shown to be attained under the hypotheses.

**Proved unconditionally ([PROOF.md](results/hhp-restricted-sumset-gaps/PROOF.md)):**
- `exists_basis_unbounded_gaps`: for $`h\ge5`$, a basis of order $`h`$ (Gao's mixed-radix denominations, used anew at every block scale) whose exact distinct sums have unbounded gaps at every arity up to $`P/2`$, where $`\log\log P=h\log2+O(1)`$.
- `exists_basis_exact_order_unbounded_gaps`: the same, with ordinary order exactly $`h`$. The minimum-cost step uses a subadditive digit cost with a carry lemma, a different route to the same bound as the written normalization.
- `boundedGaps_of_progression`: the padding step.

**Hypotheses:**
- `HHPDensityTheorem`: Hegyvári–Hennecart–Plagne's published density theorem, $`\underline d(R_h(A))\ge h^{-h}e^{-\pi\sqrt{2h/3}}\,\underline d(hA)`$.
- `GaoRobustProgression C`: the case $`E=\varnothing`$ of Theorem 1 of Gao's manuscript (27 November 2026, unrefereed), with an absolute constant $`C`$. The written proof uses the same input.

**Proved from these hypotheses:** `kHHP_bounds` and `kHHP_tendsto`, which give $`\log\log k(h)/h\to\log2`$.

**Not formalized:** the two hypotheses themselves and the finite checks in `verify.py`.

## Checks

- `lake build Conjectures.HHPRestrictedSumsetGaps` succeeds under the default lakefile, and every file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved to `docs/lean-status.md` as Partial. The CONTENTS bullet, the landing page, the verification guide and HISTORY are updated. The entry is not in the ranked README table, so no emoji changes.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
