## Summary

Proves in Lean the written results on [an interval of blowup thresholds](https://github.com/1337isnot1337/solved-conjectures/tree/f2e2a839913eb9449e56eabd37f206353f52b4e1/results/blowup-threshold-interval), which confirm Conjecture 4.8 of Huang and Liu and answer Question 5.3 of Huang, Liu and Rong.

- The graph H(k,N) of the written proof has blowup threshold (N+k)/(3N+k+2) whenever this number is at least 2/5, for k ≥ 2 and N ≥ k−1.
- These numbers are exactly the rational numbers in [2/5, 1/2). So each of them is the blowup threshold of a connected graph with chromatic number 3.
- The blowup thresholds of graphs with chromatic number 3 are dense in [2/5, 1/2].
- The bounds and the corollary also hold for the variant of the definition in which the template need not be H-free.

The status is **complete** (✅). No published theorem is assumed. The triangle removal lemma and the Andrásfai–Erdős–Sós theorem come from Mathlib. That a graph with many triangles contains a blowup of a triangle is proved here. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f2e2a839913eb9449e56eabd37f206353f52b4e1/results/blowup-threshold-interval/FORMALIZATION.md).

## Difference from the written proof

The error terms O(β) of the written proof have explicit constants.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BlowupThresholdInterval` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
