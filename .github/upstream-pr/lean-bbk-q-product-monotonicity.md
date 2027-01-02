## Summary

Formalizes [two positivity conjectures of Banerjee, Bringmann and Keith](https://github.com/1337isnot1337/solved-conjectures/tree/59a98371bd301df1b623c1a2dfeb0dc022984d7b/results/bbk-q-product-monotonicity) (arXiv:2601.04014v1, Conjectures 5.1 and 5.2). The status is **complete** (✅): no published theorem is assumed, and the finite computations are checked by the Lean kernel.

**Proved**

- `theorem_1` (Conjecture 5.2): for n ≥ 1 and k ≥ n + 1 all coefficients of G(k, n) − G(k+1, n−1) are nonnegative.
- `G_coeff_nonneg` (Conjecture 5.1): all coefficients of every G(k, n) with k ≥ 1 are nonnegative.
- `theorem_2_iff`: for 1 ≤ a ≤ b the products P(a, b) have nonnegative coefficients exactly when (a, b) is not (2, 2).
- Lemma 2.1, Proposition 2.2, Lemmas 5.1 to 5.5, Lemma 8.1 and the numbered formulas of Sections 1, 4 and 5.

**How it differs from the written proof**

- The pairs (a, b) are divided differently so that each kernel computation stays small. Most submodules are such computations.
- The saddle point bound has its own constants, and it starts at degree 6400.

**Not covered as stated**

- The intermediate estimates (7.1) to (7.5) and (8.1) with their constants, and the interval certificates for them. The theorems do not need them.
- The bound 0.6 c of Section 3. Lean proves 0.61 c in the ranges it uses.
- The Python and C++ programs themselves.

The definitions and several lemmas come from the merged module `BbkNonnegativeNumerators`.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/59a98371bd301df1b623c1a2dfeb0dc022984d7b/results/bbk-q-product-monotonicity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BBKQProductMonotonicity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
