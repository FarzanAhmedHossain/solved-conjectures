## Summary

Proves in Lean the written results on [types that force unimodality](https://github.com/1337isnot1337/solved-conjectures/tree/5e6a9eb8e5ae9967e53b1899797124cab5de3b1d/results/pure-o-type-five). They answer Question 9.1(b) of Boij, Migliore, Miró-Roig, Nagel and Zanello.

A pure O-sequence counts, by degree, the members of a finite set of monomials that is closed under divisors and whose maximal members all have the same degree. The type is the number of maximal members. Pure O-sequences are the Hilbert functions of monomial level algebras. The question asks whether the largest type that forces unimodality in three variables is the same for pure O-sequences and for all level algebras.

- Every pure O-sequence of type at most five in at most three variables is unimodal.
- Over every infinite field and for every type t ≥ 5, some level algebra of codimension three and type t has a non-unimodal Hilbert function.
- So the answer is no. For level algebras the largest type exists and is at most four.

The status is **complete** (✅). No published theorem is assumed. The written proof cites Weiss for the non-unimodal level algebras, and they are constructed here. The inequality quoted from the result on unimodal level Hilbert functions is proved for monomial order ideals, the case that is needed. The module uses ZanelloLevelInterval. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/5e6a9eb8e5ae9967e53b1899797124cab5de3b1d/results/pure-o-type-five/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.PureOTypeFive` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
