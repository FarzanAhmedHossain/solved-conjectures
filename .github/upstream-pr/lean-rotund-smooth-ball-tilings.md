## Summary

Proves in Lean the written results on [tiling by rotund and smooth balls](https://github.com/1337isnot1337/solved-conjectures/tree/180e2bda9858dae50a2881668b129af1f059d7c2/results/rotund-smooth-ball-tilings). They answer Problem 6.5 of De Bernardi, Russo and Somaglia for normed spaces.

A norm is rotund if its unit sphere contains no segment, and smooth if it is Gâteaux differentiable away from zero. A tiling by balls is a covering by closed balls of positive radius with pairwise disjoint interiors.

- Every real normed space Y embeds isometrically in a normed space X that is tiled by pairwise disjoint closed unit balls. If Y is rotund, so is X. If Y is smooth, so is X.
- Some rotund and smooth normed space whose density is the continuum has such a tiling.
- Klee's bound is proved too: a normed space with a tiling by disjoint closed convex sets with nonempty interior has density at least the continuum. So the density above is the smallest possible.
- The spaces constructed are not complete. The question for Banach spaces stays open.

The status is **complete** (✅). No published theorem is assumed. The Lean construction keeps all norms on one vector space, where the written proof takes a union of increasing spaces. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/180e2bda9858dae50a2881668b129af1f059d7c2/results/rotund-smooth-ball-tilings/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.RotundSmoothBallTilings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
