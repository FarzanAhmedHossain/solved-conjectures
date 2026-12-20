## Summary

Partial Lean formalization of the [Matijasevick odd-target result](results/erdos-361/).

**Proved, from one explicit hypothesis ([PROOF.md](results/erdos-361/PROOF.md)):**
- `matijasevick_conjecture_9_4_of_freimanSparse`: for every fixed $`0\lt c\lt 1`$ there is $`T`$ such that for every odd $`t\ge T`$, $`F(\lfloor ct\rfloor,t)=\lfloor\lfloor ct\rfloor/2\rfloor`$, the even numbers up to $`\lfloor ct\rfloor`$ avoid $`t`$ and attain this size, and every avoiding set of that size equals them.
- `size_formula_of_freimanSparse` and the stronger `eventually_eq_evens_of_freimanSparse`.
- `F_self_of_odd`, with no hypothesis: $`F(t,t)=\lfloor t/2\rfloor`$ for odd $`t`$.

Roth's theorem comes from Mathlib (`roth_3ap_theorem_nat`). The popular-midpoint step, the midpoint replacement and the dense case of Freiman's lemma are proved in the module.

**Hypothesis:** `FreimanSparseLemma`, the case $`l\ge2k-2`$ of Freiman's $`3k-3`$ theorem for sets containing $`0`$ and their maximum $`l`$ with gcd one. The reviewer brute-force checked it on all 7,409 qualifying sets with $`l\le14`$.

**Not formalized:** Freiman's lemma itself, the uniform exact theorem in a range of least nondivisors, and the finite checks. See [FORMALIZATION.md](results/erdos-361/FORMALIZATION.md).

## Checks

- `lake build` of the module succeeds under the default lakefile, and the file compiles with `-DwarningAsError=true`.
- Every audited theorem depends only on `[propext, Classical.choice, Quot.sound]`. There is no `sorry`, `native_decide` or custom axiom.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh` by appending at the end of each list. `replay_plan` accepts the replay list, and `lean_delta.select` picks delta mode, with one new module.
- The status row moved from `docs/lean-status-written.md` to `docs/lean-status.md` as Partial. The README emoji changes from ⬜ to 🟡, and the CONTENTS row, the landing page, the verification guide and HISTORY are updated.
- The branch is cut from the current upstream `main` (`d1f6b6026`). All local repository validators pass. `check_github_math.py` is left to CI.
- An agent reviewed the formalization adversarially against the written proof and found no faithfulness defect. This is not independent human review.
- Duplicate check: I checked upstream `main` and every open PR head. None adds a Lean formalization of this result.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
