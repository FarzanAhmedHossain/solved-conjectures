## Summary

Proves in Lean the written results on [packing and covering constants of sums with ℓ₁](https://github.com/1337isnot1337/solved-conjectures/tree/019377788d713ca592a368c25b49be3fc5319247/results/l1-sums-packing-constant), which answer Problems 7.1 and 7.2 of De Bernardi, Russo, Sezgek and Somaglia.

- The constant γ is at least 2/√3 for Y ⊕₂ H, for any nonzero normed space Y and any nonzero Hilbert space H.
- It equals 2/√3 for ℓ₁(κ) ⊕₂ H if the density of H is at most κ. This includes ℓ₁ ⊕₂ ℝ and ℓ₁ ⊕₂ ℓ₂.
- It equals 1 for two copies of ℓ₁(κ) combined with any norm on the plane that depends only on absolute values. This includes ℓ₁ ⊕ₚ ℓ₁ for every p in [1, ∞].
- In all these cases of equality, the version γ* for subgroups has the same value.
- Both constants are 2/√3 for the Euclidean plane, with the hexagonal lattice as the example.

The status is **complete** (✅). No published theorem is assumed. H need not be complete, so the Lean statements are slightly more general. Remarks 2 and 3 in Section 5 are comments and are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/019377788d713ca592a368c25b49be3fc5319247/results/l1-sums-packing-constant/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.L1SumsPackingConstant` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
