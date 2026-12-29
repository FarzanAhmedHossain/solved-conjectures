## Summary

Formalizes the written solution of [Hou and Wang's problem on even linear stars](https://github.com/1337isnot1337/solved-conjectures/tree/b45fecf7a2b93c979f716aeec1b5bf0b97def9f1/results/hou-wang-even-linear-stars). The status is **complete** (✅): no published theorem is assumed.

**Proved** for every even k ≥ 4, every uniformity r ≥ 4 and all sufficiently large n

- **Linear stars.** The maximum number of edges without a linear k-star, and the unique extremal family up to isomorphism.
- **Stars and pairs of stars.** The same maximum and the same family when two disjoint linear (k−1)-stars are forbidden as well.
- **Expanded trees.** The maximum and all extremal families for the r-expansion of a tree whose smaller color class has minimum degree k.
- The remarks on the core graph and the extra trace for four petals, and the closed formula for k = r = 4.

**Different from the text**

- Direct arguments replace the theorem of Chung and Frankl on triple systems and the stability theorem of Füredi and Jiang.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/b45fecf7a2b93c979f716aeec1b5bf0b97def9f1/results/hou-wang-even-linear-stars/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HouWangEvenLinearStars` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
