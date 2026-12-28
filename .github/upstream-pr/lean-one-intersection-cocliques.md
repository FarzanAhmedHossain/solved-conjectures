## Summary

Proves in Lean the written results on [families with no intersection of size one](https://github.com/1337isnot1337/solved-conjectures/tree/86d0a4b4c6b31b23ad8647b8bcd242d3770babdc/results/one-intersection-cocliques). They prove Conjecture 6.1 of Aljohani, Bamberg and Cameron from 2017, which is also Problem 17 on Cameron's list.

Let n = k² − k + 1. How many k-element subsets of an n-set can be chosen if no two of them meet in exactly one element? One way is to take all k-sets that contain two fixed elements.

- For every k ≥ 4 this is the largest possible size, and there are no other families of this size.
- If two k-sets are joined when they meet in exactly one element, the graph has chromatic number at least n + 1.
- For k = 3 and n = 7 there are other families. All 56 largest families are classified: 21 of the first kind and 35 others.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/86d0a4b4c6b31b23ad8647b8bcd242d3770babdc/results/one-intersection-cocliques/FORMALIZATION.md).

## Difference from the written proof

The bound from the least eigenvalue is proved in the same way. For uniqueness the written proof averages over the sets inside the union of two members and then applies Wilson's theorem on 2-intersecting families. The Lean proof uses a direct exchange argument instead, so Wilson's theorem is not needed.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.OneIntersectionCocliques` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
