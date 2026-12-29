## Summary

Formalizes in Lean most of the written result on [packing constants of renormed Hilbert space](https://github.com/1337isnot1337/solved-conjectures/tree/a3165d55f412da764e0387a14856c27d309d31cb/results/hilbert-renorming-packing-constant). It concerns Problem 7.4 of De Bernardi, Russo, Sezgek and Somaglia: does ℓ₂ have an equivalent norm with simultaneous packing and covering constant above √2?

Proved without assumptions:

- If a finite-dimensional space Y has constant above √2, then so does the maximum sum of Y with any infinite-dimensional Hilbert space. The gain over √2 depends only on Y.
- That sum always has constant at least √2.
- The constant of n-dimensional Euclidean space is at least δ^(−1/n) when every packing of unit balls has density at most δ.
- The first positive zero of the Bessel function J₂₀₀ is below 423/2, and the numerical inequality for dimension 400.

Proved from published theorems, which are explicit hypotheses:

- **Levenshtein's bound** on sphere packing densities gives the answer yes to Problem 7.4, with the maximum of the Euclidean norms of the first 400 coordinates and of the rest.
- **The Kabatiansky–Levenshtein bound** gives the same for all large numbers of coordinates.
- **Swanepoel's theorem** gives the converse remark.

The status is **partial** (🟡) because these three theorems are not proved in Lean. The page explains why. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/a3165d55f412da764e0387a14856c27d309d31cb/results/hilbert-renorming-packing-constant/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.HilbertRenormingPackingConstant` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
