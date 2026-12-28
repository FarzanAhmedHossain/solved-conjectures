## Summary

Formalizes in Lean the written results on [full stars with a bounded matching number](https://github.com/1337isnot1337/solved-conjectures/tree/dd7cebd0a78e85660e7513085ba4aac6dc731751/results/full-star-matching), which answer a question of Chen, Liu, Qi and Yang. The status is **partial** (🟡), because one part of Theorem 5 is missing.

Proved:

- **Theorem 1.** A finite list of quadratic formulas gives the exact maximum for every m, and every formula is attained by a construction. Above an explicit threshold there is one quadratic for each residue class.
- **Theorem 2.** The linear coefficient is the optimum of the linear programs (4). Both upper bounds in (5) hold.
- **Theorem 3.** For s = r² and s = r²−1, equality in (5) is equivalent to the existence of an affine plane of order r. The exact value (10) follows for both sizes. A plane is constructed for every prime power r.
- **Theorem 4.** For three leaves, the exact formula holds for m ≥ 100s³, with bounds for the two constants.
- **Theorem 5.** The error estimate, the structure of the extremal systems, the bounded template, and bounds for the threshold and the length of the list.

Not covered:

- the bound 2^poly(sq) for the number of bit operations. The list as defined in Lean does not meet it.
- two values quoted from Qi and Ding.

No published theorem is assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/dd7cebd0a78e85660e7513085ba4aac6dc731751/results/full-star-matching/FORMALIZATION.md).

## Difference from the written proof

The list in Theorem 1 comes from the bounded templates of Section 5, not from Ramsey's theorem and the recursion of Section 1.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.FullStarMatching` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
