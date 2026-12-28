## Summary

Proves in Lean the written results on [the homomorphism threshold of K(1,2,3)](https://github.com/1337isnot1337/solved-conjectures/tree/e7e551982cd2e9b692ff12b8d0584d29971f9613/results/homomorphism-threshold-k123), which refute Conjecture 1.2 of Gishboliner, Huang and Liu.

- The homomorphism threshold of K(1,2,3) is at least 15/44. The conjecture predicts 1/3.
- The same bound holds if only graphs of bounded VC-dimension are considered.
- The general construction (Propositions 2 and 6) turns a suitable graph Q with a family of vertex sets into a lower bound for K(1,s,t).
- The known lower bound s/(1+s+t) follows for all 1 ≤ s ≤ t.

The exact threshold of K(1,2,3) stays open.

The status is **complete** (✅). No published theorem is assumed. The finite facts about the 21-vertex graph are checked in the Lean kernel, without `native_decide`. The remark that the threshold is at most 1/2 by the Erdős–Stone theorem is not formalized and not used. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e7e551982cd2e9b692ff12b8d0584d29971f9613/results/homomorphism-threshold-k123/FORMALIZATION.md).

## Checks

- The module compiles with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.K123HomThreshold` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The module is registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
