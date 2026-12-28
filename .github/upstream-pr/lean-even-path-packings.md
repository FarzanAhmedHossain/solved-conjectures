## Summary

Proves in Lean the written results on [packings of even paths](https://github.com/1337isnot1337/solved-conjectures/tree/4f3d9f3e8ef4604f9c34952e35c12479158b7f21/results/even-path-packings), which concern a conjecture of Füredi, Riet and Tyomkyn.

- For every k ≥ 6 the conjecture is false. The counterexamples are bipartite graphs of degeneracy exactly 2 in which every maximal collection of edge-disjoint paths of length 2k has a vertex that is an end of at least (m − 1)/4 paths.
- For 1 ≤ k ≤ 4 the conjecture is true, with an explicit constant.
- The question of the same paper about trees with even distances between leaves has a negative answer.

The status is **complete** (✅) for the written theorems. No published result is assumed; the case k = 1, which the text cites to Füredi and Lehel, is proved here. The case k = 5 is open and is not treated. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/4f3d9f3e8ef4604f9c34952e35c12479158b7f21/results/even-path-packings/FORMALIZATION.md).

## Difference from the written proof

The selection lemma is proved without random labels, so its constant differs. The case analysis for k = 2, 3, 4 is a finite check in the Lean kernel that finds the paths of the written proof.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.EvenPathPackings` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
