## Summary

Proves in Lean the written results on [the first half of level Hilbert functions](https://github.com/1337isnot1337/solved-conjectures/tree/92c963706a5f82a088c75b6b5863e53ad8a54b20/results/zanello-level-first-half). They answer parts (2) and (3) of Zanello's Question 6, for every type and over every field.

Let h be the Hilbert function of a level algebra of socle degree e with h(1) ≤ 3.

- h(i) ≤ h(j) whenever i ≤ j and i + j ≤ e. In particular h is flawless, that is, h(i) ≤ h(e − i) for i ≤ e/2.
- The first differences of h through degree ⌊(e+1)/2⌋ form an O-sequence.
- Multiplication by the forms of degree t does not lower the dimension of a subspace of the piece of degree i if 2i + t ≤ e.
- The sequence 1, 3, 6, 9, 10, 11, 13 satisfies Macaulay's bound but does not begin any such Hilbert function of socle degree at least 11.

The status is **complete** (✅). No published theorem is assumed. The proof uses the existing modules ZanelloLevelInterval and GorensteinHilbertMinima, where the cited facts on free skew fields and Macaulay's bound for monomials are proved. The common factor lemma is proved over infinite fields, while the written proof assumes an algebraically closed field. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/92c963706a5f82a088c75b6b5863e53ad8a54b20/results/zanello-level-first-half/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ZanelloLevelFirstHalf` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
