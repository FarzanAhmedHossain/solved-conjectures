## Summary

Proves in Lean the written results on [discriminants of compact plane sets](https://github.com/1337isnot1337/solved-conjectures/tree/6521170ae9dfb520624acfb0c1e43bd45e4e73b4/results/discriminants-and-capacity). They answer Pommerenke's questions, Problem 7.1 of Hayman and Lingham.

Let E be a compact plane set of capacity κ, and let Δₙ(E) be the largest product of the n(n−1) distances between n points of E, where n ≥ 2.

- Δₙ(E) ≥ nⁿκ^(n(n−1)) for every compact set, with equality for discs.
- Δₙ(E) ≤ 16ⁿnⁿκ^(n(n−1)) for every connected compact set. The constant 16 cannot be replaced by a number below 4.
- A lower bound for the maximum of a polynomial in n variables on Eⁿ, which contains the first statement.
- The consequences on the page: bounds for the largest n-th diameter, the two inequalities as printed in Problem 7.1, of which the first is false for discs, and the error of Pommerenke's approximants.

The capacity is defined as the transfinite diameter. The equality with the capacity defined by logarithmic energy is proved.

The status is **complete** (✅). No published theorem is assumed. The proof constructs the exterior map of a lemniscate directly and uses the area inequality for single Faber polynomials in place of the Riemann mapping theorem and Grunsky's inequality.

Results of other authors that are quoted as background are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6521170ae9dfb520624acfb0c1e43bd45e4e73b4/results/discriminants-and-capacity/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.DiscriminantsAndCapacity` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
