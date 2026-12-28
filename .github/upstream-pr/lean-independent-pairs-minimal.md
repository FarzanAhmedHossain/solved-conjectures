## Summary

Proves in Lean the written results on [independent pairs in minimal systems](https://github.com/1337isnot1337/solved-conjectures/tree/e1b381dfdab4355ea393d9e9d4f5bd51db4cc30b/results/independent-pairs-minimal). They answer Question 4.38 in the survey of García-Ramos and Li.

Points of a dynamical system form an IT-tuple if all their neighbourhoods have infinite independence sets, and an IE-tuple if these sets can have positive density. The IN-tuples are the weakest of the three notions. The question asks whether points of a minimal system form an IT-tuple when all pairs among them are IT-pairs.

- The answer is no. For every k ≥ 3 there is a minimal subshift on k letters with k different points such that any k − 1 of them form an IT-tuple and an IE-tuple, while all k do not even form an IN-tuple.
- So the answer is no for all three notions, already for k = 3.
- For k = 3 no independence set for the three letters has more than 16 elements.

The status is **complete** (✅). No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/e1b381dfdab4355ea393d9e9d4f5bd51db4cc30b/results/independent-pairs-minimal/FORMALIZATION.md).

## Difference from the written proof

The written example is the image of a product of two minimal subshifts. The Lean example is the orbit closure of one sequence that combines both, so the minimality of the two factors is not a separate statement.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.IndependentPairsMinimal` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
