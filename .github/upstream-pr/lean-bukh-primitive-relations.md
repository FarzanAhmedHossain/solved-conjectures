## Summary

Proves in Lean the written results on [matrices with few distinct entries](https://github.com/1337isnot1337/solved-conjectures/tree/9f820c2aea91ac4adbcb7493fe9ae34a093ce4fc/results/bukh-primitive-relations). They prove a conjecture of Bukh.

Fix a finite set L of elements of a field. Let N(r, L) be the largest order of a square matrix of rank at most r with zero diagonal and all other entries in L. A primitive linear relation on L is an integer combination of its elements that vanishes and has coefficient sum 1.

- If L has a primitive linear relation, then there are symmetric matrices of this kind of every order n with rank O(√n). So N(r, L) grows at least quadratically, over every field.
- Otherwise N(r, L) ≤ |L|(r + 1) for all r, if L is not empty. This half is due to Bukh and is proved here as well.
- For an explicit set of four elements the quadratic order is exact.

The status is **complete** (✅). No published theorem is assumed. The finite tables are checked by `decide` in the Lean kernel. The bounds of other papers that the account of earlier work quotes are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/9f820c2aea91ac4adbcb7493fe9ae34a093ce4fc/results/bukh-primitive-relations/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BukhPrimitiveRelations` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
