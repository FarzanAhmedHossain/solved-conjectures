## Summary

Formalizes the written proof on [random monomial algebras and the weak Lefschetz property](https://github.com/1337isnot1337/solved-conjectures/tree/6e5b8b953999340932dbb89d1cbc5aeef416c994/results/random-monomial-lefschetz), including Conjecture 3.9 of Nagel and Petrović. The status is **complete** (✅): no published theorem is assumed.

**Proved**

- In at least three variables, random monomial algebras with p = 1/D² fail the weak Lefschetz property with probability tending to 1.
- In characteristic zero this happens exactly when p → 0 and pDⁿ → ∞.
- For random level algebras conditioned on a nonempty socle, the probability of the property does not tend to 1 for any fixed 0 < p < 1.
- Theorem 1, Corollary 2, Theorem 3, Theorem 4, Corollary 5, Lemmas 6 to 8, and the statements of Section 3.5.

**Proved rather than cited**

- The theorem of Stanley and Watanabe for monomial complete intersections, Harris's inequality and the tail bounds.

**Different from the text**

- Section 4.2 uses boxes of monomials instead of a Poisson limit, and Lemma 7 has a larger absolute constant.
- For Corollary 5, part 2, Lean shows that the probability is eventually at most 9/10 along a sequence, without the exact limiting value.

**Not covered**

- The computer samples and simulation tables on the result page.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6e5b8b953999340932dbb89d1cbc5aeef416c994/results/random-monomial-lefschetz/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RandomMonomialLefschetz` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
