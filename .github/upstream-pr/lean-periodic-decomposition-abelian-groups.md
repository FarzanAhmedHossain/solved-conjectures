## Summary

Formalizes the written proof on [sums of periodic functions on abelian groups](https://github.com/1337isnot1337/solved-conjectures/tree/a76de138875ef6b4e4ea49a51e49c07b284f5513/results/periodic-decomposition-abelian-groups), Problem 5.4 of Farkas and Révész. The status is **complete** (✅): no published theorem is assumed.

A group has the decomposition property for n periods if every bounded continuous real function that the product of the n difference operators sends to 0 is a sum of n bounded continuous functions, one for each period.

**Proved**

- The property fails for two periods in ℝᵈ for every d ≥ 2, already for the periods e₁ and √2 e₁. This is the negative answer to Problem 5.4.
- The locally compact abelian groups with the property for two periods are exactly those in Theorem 2.
- The property for three periods implies it for every number of periods, and Theorem 8 lists the groups that have it.
- A connected group has the property for all n exactly when it is compact or isomorphic to ℝ.
- All lemmas and propositions of the note, and the examples such as ℝ × ℤ, which has the property for two periods but not for three.

**Not covered**

- The comparison in Remark 3 with a published theorem on strongly continuous groups of operators.

**Different from the text**

- The structure theorem for locally compact abelian groups, duality, Banach limits and the Krein–Šmulian theorem are replaced by direct proofs of what is needed.
- That characters of a compact abelian group separate points comes from the existing modules in `MotzkinImported`.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a76de138875ef6b4e4ea49a51e49c07b284f5513/results/periodic-decomposition-abelian-groups/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PeriodicDecompositionAbelianGroups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
