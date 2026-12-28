## Summary

Proves in Lean the written results on [the largest degrees in intersecting families](https://github.com/1337isnot1337/solved-conjectures/tree/f132903355e0a6d93e740369383ba062661b4aaf/results/intersecting-family-degree). They answer Question 5.1 of Huang and Rao.

- There is a k₀ such that for all k ≥ k₀ and n ≥ 2k+2 the (k+2)-nd largest degree of an intersecting family of k-subsets of an n-set is at most C(n−2, k−2). Full stars attain equality.
- For n = 2k+1 the bound fails for every k ≥ 3, with exact degrees for the example.
- There is an absolute constant M such that the bound holds for all k ≥ 1 and n ≥ 2k+M. The example of Huang and Rao with k = 4 and n = 10 shows that M ≥ 3.

The status is **complete** (✅). No published theorem is assumed. The Kruskal–Katona and Erdős–Ko–Rado theorems come from Mathlib. The cited theorems of Huang and Rao, of O'Donnell and Wimmer and of Frankl and Wang are replaced by statements that are proved in the module. The values of k₀ and M are not computed, and the question whether M = 3 is enough stays open, as in the written proof. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/f132903355e0a6d93e740369383ba062661b4aaf/results/intersecting-family-degree/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.IntersectingFamilyDegree` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
