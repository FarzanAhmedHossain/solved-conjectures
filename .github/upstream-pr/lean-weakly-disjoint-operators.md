## Summary

Proves in Lean the written results on [weakly disjoint operators](https://github.com/1337isnot1337/solved-conjectures/tree/0cc683aaf04d3f3e44cfc534825990f25f9d23f0/results/weakly-disjoint-operators). They answer Questions 3.16 and 4.9 of Li, Liao and Ruan.

An operator is hypercyclic if some orbit is dense. Two operators are weakly disjoint if their direct sum is hypercyclic. An operator is mildly mixing if it is weakly disjoint from every hypercyclic operator.

- Question 3.16 asks whether every return set of a mildly mixing operator meets the differences of every IP-set. The answer is no. There are weighted backward shifts as counterexamples on c₀ and on all ℓᵖ with 1 ≤ p < ∞.
- Question 4.9 asks for a family 𝓕 of sets of integers such that an operator is 𝓕-transitive exactly when it is weakly disjoint from all 𝓕-transitive operators. Every maximal shift-invariant filter is such a family, and such filters exist.
- All powers of the operators in the first answer are mildly mixing.

The status is **complete** (✅). No published theorem is assumed. The three known facts that the written proof cites, among them Ansari's theorem on powers of hypercyclic operators, are proved here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/0cc683aaf04d3f3e44cfc534825990f25f9d23f0/results/weakly-disjoint-operators/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.WeaklyDisjointOperators` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
