## Summary

Proves in Lean the written results on [Yang's depth conjecture](https://github.com/1337isnot1337/solved-conjectures/tree/418fb046743a5a6bb0c3af70217b1f8552f9bcfd/results/yang-kappa-depth) (Conjecture 5.1 of the 2015 paper on reciprocal sums of sum-free sequences). The conjecture is false.

- An explicit sequence in the class κ₂₂ departs from the greedy sequence at index 82, and its reciprocal sum is larger by more than 10⁻⁶.
- Every positive iterate of Yang's operation has a reciprocal sum of at most that of the greedy sequence. So the sequence cannot be enlarged, although its depth is finite.
- The greedy sequence therefore does not have the largest reciprocal sum in its class.
- The same conclusion holds for the form of the recurrence that is printed in the paper.

The status is **complete** (✅). No published theorem is assumed. The κ₁ and κ₂₁ parts of the conjecture stay separate open questions, as in the written result. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/418fb046743a5a6bb0c3af70217b1f8552f9bcfd/results/yang-kappa-depth/FORMALIZATION.md).

## Difference from the written proof

Exact rational sums evaluated by the Lean kernel replace two logarithm estimates, and telescoping inequalities replace the tail integrals.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.YangKappaDepth` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
