## Summary

Proves in Lean the written results on [groups that contain all abelian groups of order p^m](https://github.com/1337isnot1337/solved-conjectures/tree/c989854192779b4065419487bfa95691e5c7f0c3/results/abelian-minimum-covers), a question on Cameron's problem page.

- For p = 2 the smallest abelian group with this property is smallest among all finite groups exactly for m = 1, 2, 3, 5. For m = 4 the least order is 2⁷ instead of 2⁸, and for m ≥ 6 a factor 2^⌊m/6⌋ is saved.
- For primes p > m, and for odd p with m ≤ 5, no smaller non-abelian group exists.
- For a finite family of abelian p-groups of rank at most p−1 a smallest abelian cover is smallest among all finite covers.
- Corollary 7.6 of the source paper on the smallest abelian cover is proved with its uniqueness.

The status is **complete** (✅) for Theorems 1, 2 and 3 and all stated answers. They assume no published theorem. Hall's theorem on regular p-groups is replaced by a direct proof, and the case of odd p with m ≤ 5 is proved without the theorem of Konvisser and Jonah.

One remark is conditional: the extension of the third point to rank at most 5 for odd p keeps the theorem of Konvisser and Jonah as an explicit hypothesis. Odd p ≤ m with m ≥ 6 is not settled, as in the written proof. The case q = 3 of Theorem 1 had an earlier Lean proof by others, which the page credits. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/c989854192779b4065419487bfa95691e5c7f0c3/results/abelian-minimum-covers/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AbelianMinimumCovers` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
