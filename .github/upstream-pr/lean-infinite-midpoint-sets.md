## Summary

Proves in Lean the written results on [infinite midpoint sets](https://github.com/1337isnot1337/solved-conjectures/tree/7f056634ec7c53325203646ee25b6f93419de1ac/results/infinite-midpoint-sets). They prove Conjecture 1 of Swanepoel (2011).

An M-set in a normed space is a set of vectors of norm greater than 1 such that the midpoint of any two of them has norm exactly 1.

- For every d ≥ 4 there is a smooth and strictly convex normed space of dimension d with an infinite M-set. The case d = 4 is the conjecture.
- If the unit sphere of a finite-dimensional space is a C² surface with positive curvature, then every M-set is finite.
- In dimension 1 an M-set has at most 2 points, and 2 is attained.

The status is **complete** (✅). No published theorem is assumed. Swanepoel's bounds in dimensions 2 and 3, which the written proof cites, are neither formalized nor assumed. See [FORMALIZATION.md](https://github.com/1337isnot1337/solved-conjectures/blob/7f056634ec7c53325203646ee25b6f93419de1ac/results/infinite-midpoint-sets/FORMALIZATION.md).

## Difference from the written proof

The written proof uses a published theorem of Azagra and Mudarra on extensions to convex C¹ functions. The Lean proof constructs the norm directly, from the support function of a strictly convex compact set.

## Checks

- The modules compile with `-DwarningAsError=true`.
- The audited theorems depend only on the standard axioms (`propext`, `Classical.choice`, `Quot.sound`). There is no `sorry`, `native_decide` or custom axiom.
- The local reproduction of the Lean gate, `scripts/verify_lean_target.py --root Conjectures.InfiniteMidpointSets` with headline theorems required, passed: strict source, every owned declaration and the stock-kernel replay.
- The modules are registered in `lean/Conjectures.lean`, `lean/ProofAudit.lean` and `scripts/verify_lean.sh`. The status row moves to `docs/lean-status.md`, the README marker and its Lean count line are updated, and `CONTENTS.md`, the result pages, the verification guide and `HISTORY.md` are updated. The README, Markdown, site and script tests pass.
- An agent reviewed the definitions and statements adversarially against the written pages. This is not independent human review.

The Lean gate ran a few upstream commits earlier. `main` was then merged in; it added separate modules, and the README, Markdown, site and script tests were rerun on the merged tree.

## Search for existing Lean

I checked upstream `main`, `lean/`, `integrations/`, open pull request refs and public Lean code (a bounded search) and found no proof of these theorems.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_0163mJm6YxY6ZcijSgYQXuaY
