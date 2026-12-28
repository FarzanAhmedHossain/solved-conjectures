## Summary

Proves in Lean the written result on [Fremlin's question on permutation-invariant lower densities](https://github.com/1337isnot1337/solved-conjectures/tree/9355a67896c5fbccf3a77829a933845764e783fe/results/permutation-invariant-lower-density) (*Measure Theory*, Problem 346Z(b)).

- **Theorem.** Let Z be a probability space with an event of probability strictly between 0 and 1, and let I be any infinite set. The product measure on Z^I has no lower density that is invariant under all permutations g of I with g³ = 1. The same holds for the completed measure.
- **Fremlin's question.** The usual measure on {0,1}^ℕ, completed or not, has no lower density invariant under all permutations of ℕ.
- No linear lifting is invariant under these permutations either (Remark 2).
- Invariant lower densities do exist for countable groups (Remark 3). In particular, there is one for the coin-tossing measure that is invariant under all permutations with finite support, so the negative theorem is not vacuous.

The status is **complete** (✅) for the theorem, with nothing assumed. For Remark 3 in full generality the known existence of some lower density stays an explicit hypothesis. It is proved here for countably generated σ-algebras. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9355a67896c5fbccf3a77829a933845764e783fe/results/permutation-invariant-lower-density/FORMALIZATION.md).

## Difference from the written proof

Lemma 1 uses a slightly different set of colourings with Chebyshev's inequality in place of Hoeffding's. The measurable choice in Lemma 2 is not needed, because the colours are fixed before the values are chosen.

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PermutationInvariantLowerDensity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
