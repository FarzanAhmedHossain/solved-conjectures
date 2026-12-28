## Summary

Proves in Lean the written results on [the covering index of convex bodies](https://github.com/1337isnot1337/solved-conjectures/tree/a4cc3d8323be44821f9151f60303eb78c7a5e1d0/results/covering-index-convex-bodies). They give negative answers to three questions of Bezdek and Khan.

For a convex body K let N(λ, K) be the least number of translates of λK that cover K. The covering index coin(K) is the infimum of N(λ, K)/(1 − λ) over 0 < λ ≤ 1/2.

- The index is not upper semicontinuous in any dimension d ≥ 2. This is proved for the Banach–Mazur distance, as in the question, and also for the Hausdorff distance.
- For all d ≥ 2 and n ≥ 2 there are n convex bodies whose Minkowski sum has a smaller index than each of them. Also coin(K + (−K)) < coin(K) is possible.
- The ball does not have the largest index in dimension d ≥ 26. For the disc D and k ≥ 2 the index of the product D^k is exactly 2 · 7^k.

The status is **complete** (✅). No published theorem is assumed. The formula for the measure of a spherical cap and the covering of the sphere by caps are proved. The third question stays open for 3 ≤ d ≤ 25. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a4cc3d8323be44821f9151f60303eb78c7a5e1d0/results/covering-index-convex-bodies/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.CoveringIndexConvexBodies` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
