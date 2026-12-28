## Summary

Proves in Lean the written results on [adjacent gcds in permutations of the positive integers](https://github.com/1337isnot1337/solved-conjectures/tree/63684bbc3aee76c405cde3c52ffb132b8db60582/results/erdos-adjacent-gcd-permutations). They disprove a prediction of Erdős, Freud and Hegyvári from 1983.

For a permutation a of the positive integers let L(a) be the liminf of gcd(a_i, a_(i+1))/i. The prediction was that 1/2 is the sharp universal upper bound for L.

- There are permutations with L = 108/215 and L = 125/248. Both values are greater than 1/2.
- Every permutation satisfies L ≤ 13/24.
- The supremum of L is attained, and finite minimization problems approximate it with an explicit error that tends to zero.
- `exact_liminf` proves the statement of the goal file in `integrations/prove2me/missions/erdos-adjacent-gcd-liminf`. The goal file itself is unchanged.

The status is **complete** (✅). No published theorem is assumed. The earlier bounds of other authors that the text quotes are not formalized. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/63684bbc3aee76c405cde3c52ffb132b8db60582/results/erdos-adjacent-gcd-permutations/FORMALIZATION.md).

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.ErdosAdjacentGcdPermutations` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
