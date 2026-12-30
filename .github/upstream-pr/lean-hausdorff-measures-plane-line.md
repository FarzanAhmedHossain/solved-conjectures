## Summary

Formalizes the written proof on [Hausdorff measures of the plane and the line](https://github.com/1337isnot1337/solved-conjectures/tree/e532dd2428e551427ae15175dbe41f0891ae193d/results/hausdorff-measures-plane-line), Fremlin's Problem 471Z(a). The status is **complete** (✅): no published theorem is assumed.

**Proved** for one-dimensional Hausdorff measure on the plane and ½-dimensional Hausdorff measure on the line

1. If the continuum hypothesis holds, the two measure spaces are isomorphic.
2. If some subset of [0,1] that is not null has fewer points than the number of null sets needed to cover [0,1], they are not isomorphic.
3. No isomorphism is a Borel map, and neither is its inverse.

Parts 2 and 3 are also proved for isomorphisms onto a subset of the line. The isodiametric inequality in the plane and the isomorphism theorem for infinite σ-finite measures without atoms are proved on the way.

**Hypotheses in the statements**

- The continuum hypothesis in part 1 and the inequality between the two cardinals in part 2 belong to the theorem. They are not assumed results. Lean also proves that they exclude each other.

**Not covered**

- The consistency of the hypothesis of part 2, for example after adding random reals, and the resulting independence from ZFC. These are statements about models of set theory.
- Remarks 1 and 3, which report results of other authors.

**Different from the text**

- Part 1 uses translates of a line and of a Cantor set instead of the theorem of Besicovitch and Davies.

See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e532dd2428e551427ae15175dbe41f0891ae193d/results/hausdorff-measures-plane-line/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HausdorffMeasuresPlaneLine` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
