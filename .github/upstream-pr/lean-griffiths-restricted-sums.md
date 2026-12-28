## Summary

Proves in Lean the written results on [Griffiths's question on consecutive restricted sumsets](https://github.com/1337isnot1337/solved-conjectures/tree/6b33cf64dd3e7cbd66346103b30e2df8660ab562/results/griffiths-restricted-sums). For a set A of n integers, let W_j be the number of distinct sums of j distinct elements and P_j = W_j / C(n,j). Question 1.2 asks whether P_(k+1) ≤ P_k whenever n > 2k.

- **Range theorem.** There are absolute δ, c > 0 such that for every large even n and every j with (1/2 − δ)n ≤ j ≤ n/2, some set of n positive integers has P_j − P_(j−1) ≥ c/√n.
- **Middle layer.** The case j = n/2 for multiples of eight is stated separately, as in the first written proof.
- So the question has a negative answer, for every k in an interval of length proportional to n. The equivalence with the printed form of the inequality is proved.

The status is **complete** (✅) for both written theorems.

## Difference from the written proof

The set is again a union of pairs with random offsets, but the offsets follow another law. This replaces the Fourier inversion in several dimensions by rank counting and a binomial local limit theorem. The internal lemma on uniform offsets and the asymptotic formulas for the expected difference are therefore not formalized; the theorems are unchanged. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/6b33cf64dd3e7cbd66346103b30e2df8660ab562/results/griffiths-restricted-sums/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.GriffithsRestrictedSums` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
