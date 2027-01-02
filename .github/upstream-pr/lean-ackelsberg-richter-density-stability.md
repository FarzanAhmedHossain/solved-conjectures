## Summary

Partial formalization (🟡) of the [answer to Question 16.7 of Ackelsberg and Richter](https://github.com/1337isnot1337/solved-conjectures/tree/77b62d8fc3e8b77386e8191ac7fc2eef1fdfdd68/results/ackelsberg-richter-density-stability). **Both stability theorems are derived in Lean from one published theorem that is an explicit hypothesis:** `GriesmerTheorem`, Theorem 1.15 of Griesmer's "Semicontinuity of structure for small sumsets in compact abelian groups" (arXiv:1807.01694), for all compact Hausdorff abelian groups.

**Proved from this hypothesis**, for sets A, B of positive integers with natural densities α, β > 0 and α + β < 1, where B meets every residue class

- `stability`: if A + B has density close to α + β along a sequence, then there are sets A', B' with the same densities whose sumset has natural density exactly α + β. They differ from A, B by density at most ε along a subsequence, and have one of two explicit forms.
- `linear_stability`: for small excess κ the changes are at most 2κ in the rotation form and 2κ/(1 − hα) in the sparse form.
- `question_16_7`: the answer in the form of the question.

**Proved without hypotheses**

- The finite comparison of local sumsets with cyclic sumsets. It replaces Theorems 8.7 and 9.1 of Ackelsberg and Richter, which are not assumed.
- Green's arithmetic removal lemma for x + y = z in finite abelian groups.
- The lower bound for the density of a sumset on prefixes.

**Not covered**

- A proof of Griesmer's theorem.
- The finite illustrations in `check.py`. They are not part of the proof.

The threshold for small excess is not explicit, as in the written result. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/77b62d8fc3e8b77386e8191ac7fc2eef1fdfdd68/results/ackelsberg-richter-density-stability/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.AckelsbergRichterStability` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status-partial.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
