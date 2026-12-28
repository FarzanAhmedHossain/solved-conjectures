## Summary

Proves in Lean the written results on [inverses of cliques in Cayley graphs](https://github.com/1337isnot1337/solved-conjectures/tree/59b5777ef9ee6a7d72b0132a8cb60a890ebb6183/results/inverse-cliques). They answer Problem 20 on Cameron's problem page with no.

The setting is a primitive permutation group G with a regular subgroup H, a G-invariant graph that is not complete or null, a clique A and an independent set B with |A|·|B| = |H|. The question is whether the inverse of A is also a clique. There are two families of counterexamples.

- The cells of an n×n grid, for every even n ≥ 4, with G the wreath product of Sₙ and S₂.
- The 2×2 matrices over a field with q = 2ᵏ ≥ 4 elements, with an affine group G that preserves no Cartesian structure.

In the grid, B can also be chosen so that the products of A and B do not cover H.

The status is **complete** (✅). No published theorem is assumed. The remarks on synchronizing and separating groups are cited in the text from the literature and are not formalized. The question whether the two properties agree is not answered. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/59b5777ef9ee6a7d72b0132a8cb60a890ebb6183/results/inverse-cliques/FORMALIZATION.md).

## Difference from the written proof

The written proof cites a book for the primitivity of the wreath product. The Lean proof shows it directly. The Lean proof that the matrix group is basic uses a counting argument in place of a cited criterion.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.InverseCliques` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
