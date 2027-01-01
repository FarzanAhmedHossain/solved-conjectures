## Summary

Formalizes the written results on [Berndtsson's conjecture on zeros close to the reals](https://github.com/1337isnot1337/solved-conjectures/tree/33d4ca0aa389a9cccf81bac9b948bc8457d2192e/results/berndtsson-zeros-near-reals). The status is **complete** (✅): no published theorem is assumed.

**Proved**

- Theorem 1: in every dimension n ≥ 2, one nonzero bounded analytic function on the tube makes the conjectured integral infinite for every admissible width. It vanishes on a separated set of real points in the smaller cone whose sum of |a|⁻ⁿ diverges.
- The version on a product of half-planes, with all coordinates of the points except one being integers.
- Theorem 2: the squares of the shell densities are summable for every function in Berndtsson's class. The exponent 2 is best possible.
- Corollaries 1, 2 and 3: the uniqueness statement with its sharpness, and the two Müntz–Szász statements on the unit square.

**Differences from the text**

- The results of Berndtsson, Lelong and Ronkin cited in the text are replaced by direct arguments, so the auxiliary lemmas for Theorem 2 have no exact Lean counterparts.

**Not covered**

- Berndtsson did not write his conjecture as a formula. The Lean statement uses the reading explained in the written proof.
- The description of the Riesz measure as 2π times the area of the zero set, and the remarks on earlier work.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/33d4ca0aa389a9cccf81bac9b948bc8457d2192e/results/berndtsson-zeros-near-reals/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BerndtssonZeros` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
