## Summary

Formalizes the combinatorial part of the written result on [Hegarty's conjecture on essential subsets](https://github.com/1337isnot1337/solved-conjectures/tree/f7debb971092aa3c88049abef0c46631bc88971d/results/hegarty-essential-subsets). The status is **partial** (🟡), and **Hegarty's asymptotic formula is not proved**.

Let E(h,k) be the largest number of essential sets of size k in an integer basis of exact order h. Let D_k(q) be the least t such that some k nonzero residues modulo q represent every residue as a sum of at most t of them.

**Proved, without assuming any published theorem**

- **Reduction to primes.** Let S(h,k) be the largest number of distinct primes q > k with ΣD_k(q) ≤ h − 1. For every k ≥ 2 there is a constant K with S(h,k) ≤ E(h,k) ≤ S(h,k) + k + K·h^((2k−1)/(2k+1)) for all h ≥ 1.
- **Upper bound.** Each essential set has a prime witness, and all but a few sets in any family are pairwise disjoint. The upper bound also covers all orders at most h and all sizes at most k.
- **Lower bound.** The Chinese remainder construction has exact order h.
- Algebraic steps of the two theorems on gaps and intervals of orders in prime cyclic groups.

**Not proved**

- The estimate of D_k(N) through simplex coverings, the evaluation of S(h,k), and so the asymptotic formula and its expansion.
- The extensions to monoids and to infinite abelian groups, and the full theorems on gaps and intervals.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f7debb971092aa3c88049abef0c46631bc88971d/results/hegarty-essential-subsets/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HegartyEssentialSubsets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
