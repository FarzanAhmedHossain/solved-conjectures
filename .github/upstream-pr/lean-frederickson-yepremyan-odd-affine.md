## Summary

Formalizes the written proof on [odd-length affine equations](https://github.com/1337isnot1337/solved-conjectures/tree/ca4a91aa1ee7b3beeb1e33ec3fd2344ffe7958c9/results/frederickson-yepremyan-odd-affine), Question 8.2 of Frederickson and Yepremyan. The status is **complete** (✅): no published theorem is assumed.

**Proved**, for every prime power q ≥ 3 and sets in the space 𝔽ⁿ over the field with q elements, where N = qⁿ

- The answer to Question 8.2 is yes for odd q and no for even q.
- For even q there are sets with ½·N^(1/log₂q) elements and no generic solution of any equation in an odd number of variables with nonzero coefficients.
- For odd q and k ≥ 3, a set without generic solutions of the equations in 2k+1 variables has fewer than C·N^(1/max(2,⌊k/2⌋)) elements, for every n, with C depending only on q and k.
- The greedy lower bound, and the comparison of the two exponents, whose ratio tends to 4.
- Every numbered statement of the note.

**Not covered**

- The side remark that positive savings for k = 1, 2 follow from work of Sauermann. The theorem does not use it.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/ca4a91aa1ee7b3beeb1e33ec3fd2344ffe7958c9/results/frederickson-yepremyan-odd-affine/FORMALIZATION.md), which also lists the places where the Lean proof takes a different route.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FredericksonYepremyanOddAffine` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
