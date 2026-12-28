## Summary

Proves in Lean the written result on [touching graphs of balls](https://github.com/1337isnot1337/solved-conjectures/tree/4cf54923500a5660d2433d36b29ad053b0589b7c/results/ball-touching-graph-blowups), which solves the first listed special case of Open Problem 6 of Dvořák and Wood.

- For every d ≥ 2, the touching graph of n balls with disjoint interiors is contained in H ⊠ K_b, where H is an apex-forest, so of treewidth at most two, and b ≤ C·n^(1−1/d). The case d = 3 is the question of Dvořák and Wood.
- The same holds for fat convex bodies of bounded ply and for nearest-neighbour graphs.
- Theorem 2: a class of graphs with cuts of exponent p ≥ 2 has tree-partitions of width O(n^(1−1/p)) after deleting O(n^(1−1/p)) vertices.
- The order n^(1−1/d) is best possible for every bound on the treewidth of H.

The status is **complete** (✅). No published theorem is assumed. Not covered are Remark 2 and the sentence on minor-closed classes in Remark 3, which the written proof only cites, and the general Open Problem 6, which it does not answer. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4cf54923500a5660d2433d36b29ad053b0589b7c/results/ball-touching-graph-blowups/FORMALIZATION.md).

## Differences from the written proof

The construction is the same, with some steps organized in another way. One argument proves the counting lemma for all exponents p ≥ 2, so the case d = 2 does not need the lemma that the written proof takes from another folder.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.BallTouchingBlowups` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
